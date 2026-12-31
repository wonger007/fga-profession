local _, AMT = ...

-- Flip: buys an item at a good price and lists it at the advised one, at the auction house. Each click of
-- the player does one thing: look at the live listings, buy exactly what is shown, or list exactly what is
-- shown. Nothing is bought or listed without a click; the game wants it that way, and so do its rules.
AMT.Flip = {}
local Flip = AMT.Flip
local Data, Advice = AMT.Data, AMT.Advice

local RETRY = 0.3          -- seconds between tries while the auction house is busy
local TRIES = 40           -- of them, then give up
local ANSWER = 6           -- seconds for the listings to come; an item nobody sells may get no answer
local RESULT = 12          -- seconds for a purchase or listing to be confirmed
local PAGES = 20           -- times to ask for more listings of one item
local LATE = 30            -- seconds more in which a late answer is still taken for ours
local SETTLE = 0.6         -- seconds a new offer can't be clicked, so that a double click doesn't take it unseen
Flip.HINT = "Flip looks up the live price of an item. A second click buys it, and later List puts it up for sale."

local BUSY = "The auction house is busy, maybe with a scan. Try again when it is done."

local open = false         -- whether the auction house is
local job                  -- what is being bought or listed; see Flip.Buy and Flip.Sell
local serial = 0           -- counts the jobs and searches, so that a late timer knows it is out of date

function Flip.OnChange() end          -- set by the window: the texts or the button changed
function Flip.OnBought() end          -- (id, count, total): a purchase went through
function Flip.OnListed() end          -- (id, count, price each): a listing went through
function Flip.Left() end              -- set by the window: what your limit for Flip leaves to spend, nil without one

local function Money(copper) return AMT.ExactMoney(copper) end -- what is paid, to the copper

-- Show a step: "search", "ready" (there is an offer to click), "sent" (clicked, no answer yet), "lost" (clicked,
-- and the answer never came or was a failure) or "over".
local function Show(step, text)
    job.step, job.text = step, text
    Flip.OnChange()
end

local function Over(text)
    job.offer = nil
    Show("over", text)
end

local function After(seconds, fn)
    local mine = serial
    C_Timer.After(seconds, function()
        if mine == serial and job then fn() end
    end)
end

-- Listings ------------------------------------------------------------------------------------

-- The listings that can be bought out, cheapest first: { price (each), count, auctionID, link, own }.
local function ReadCommodity(id)
    local found = {}
    for i = 1, C_AuctionHouse.GetNumCommoditySearchResults(id) do
        local result = C_AuctionHouse.GetCommoditySearchResultInfo(id, i)
        if result then
            local own = result.numOwnerItems or 0
            if own > 0 then found[#found + 1] = { price = result.unitPrice, count = own, own = true } end
            if result.quantity > own then
                found[#found + 1] = { price = result.unitPrice, count = result.quantity - own }
            end
        end
    end
    return found
end

local function ReadItem(key)
    local found = {}
    for i = 1, C_AuctionHouse.GetNumItemSearchResults(key) do
        local result = C_AuctionHouse.GetItemSearchResultInfo(key, i)
        if result and (result.buyoutAmount or 0) > 0 then
            found[#found + 1] = { price = result.buyoutAmount, count = 1, auctionID = result.auctionID,
                link = result.itemLink, own = result.containsOwnerItem or result.containsAccountItem }
        end
    end
    return found
end

local function IsGear(id)
    local class = C_Item.GetItemInfoInstant and select(6, C_Item.GetItemInfoInstant(id))
    return class == 2 or class == 4
end

local OnListings

-- Ask for the live listings of the job's item.
local function Search(prefix)
    serial = serial + 1
    job.offer, job.prefix, job.asked, job.found, job.pages = nil, prefix or "", false, nil, 0
    Show("search", job.prefix .. "Looking up the live price...")
    local tries = 0
    local function try()
        local key = C_AuctionHouse.MakeItemKey(job.id)
        local info = C_AuctionHouse.GetItemKeyInfo(key) -- nil until the game has loaded the item
        tries = tries + 1
        local ready = C_AuctionHouse.IsThrottledMessageSystemReady()
        if not ready and tries >= TRIES then
            Over(BUSY)
            return
        elseif not ready or (not info and tries < TRIES / 4) then
            After(RETRY, try)
            return
        end
        local order = Enum and Enum.AuctionHouseSortOrder
        local sorts = {}
        if order and not (info and info.isCommodity) then sorts[1] = { sortOrder = order.Buyout, reverseSort = false } end
        job.asked = true
        if IsGear(job.id) then
            C_AuctionHouse.SendSellSearchQuery(key, sorts, false) -- the search that finds every version of it
        else
            C_AuctionHouse.SendSearchQuery(key, sorts, false)
        end
        After(ANSWER, function()
            if job.step == "search" then OnListings(job.found or {}, job.foundCommodity, true) end
        end)
    end
    try()
end

-- Offers --------------------------------------------------------------------------------------

-- What one click buys of the listings, or nil and why not. The third value is true when listings that
-- haven't come in yet could change that.
local function BuyOffer(found, commodity)
    local left = Flip.Left()
    local funds = math.min(job.budget, GetMoney() or 0, left or math.huge)
    local cheapest, dear
    local count, total = 0, 0
    for _, listing in ipairs(found) do
        local worth, vendor = true, nil
        if job.vendor and not commodity then -- another version of the item can be worth less to a vendor
            local getInfo = C_Item.GetItemInfo or GetItemInfo
            vendor = listing.link and select(11, getInfo(listing.link)) or 0
            worth = vendor > listing.price
        end
        if not listing.own and worth then
            cheapest = cheapest or listing.price
            if listing.price > job.buyMax then break end
            local take = math.min(listing.count, job.want - count, math.floor((funds - total) / listing.price))
            if take < 1 then dear = true break end
            if not commodity then
                return { count = 1, total = listing.price, auctionID = listing.auctionID, link = listing.link, back = vendor }
            end
            count, total = count + take, total + take * listing.price
            if count >= job.want then break end
        end
    end
    if count > 0 then return { count = count, total = total } end
    if dear and left and left < cheapest then
        return nil, string.format("Your Flip limit has %s left and the cheapest costs %s. Raise it or click Reset to go on.", Money(math.max(0, left)), Money(cheapest))
    end
    if dear then return nil, "It costs more than your limit per item allows. Nothing to buy." end
    if cheapest then
        return nil, string.format("The cheapest is now %s, over the %s to pay at most. Don't buy.", Money(cheapest), Money(job.buyMax))
    end
    return nil, "Nobody else is selling it right now.", true
end

local function BuyText(offer)
    local back = (offer.back or job.sellAt) * (job.vendor and 1 or 1 - Advice.CUT) * offer.count
    local text = string.format("%s: %d for %s. ", offer.link or job.name, offer.count, Money(offer.total))
    if job.vendor then
        text = text .. string.format("A vendor pays %s for that.", Money(back))
    else
        text = text .. string.format("Listed at %s each, that makes about %s if it sells.", Money(job.sellAt), Money(back - offer.total))
        if offer.total / offer.count < job.sellAt * Advice.TOO_CHEAP then
            text = text .. " |cffff9933Unusually cheap: its price may be falling.|r"
        end
    end
    return text
end

-- A bag slot with the item that can be listed; with a link, only one just like it.
local function FindInBags(id, link)
    for bag = 0, NUM_TOTAL_EQUIPPED_BAG_SLOTS or NUM_BAG_SLOTS or 4 do
        for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
            local info = C_Container.GetContainerItemInfo(bag, slot)
            if info and info.itemID == id and not info.isBound then
                local location = ItemLocation:CreateFromBagAndSlot(bag, slot)
                if C_AuctionHouse.IsSellItemValid(location, false) and (not link or C_Item.GetItemLink(location) == link) then
                    return location
                end
            end
        end
    end
end

local function NameIn(link) return link and link:match("%[(.-)%]") end

-- How long to list for: what you chose last in the game's own window (1: 12 hours, 2: 24, 3: 48).
local function Duration()
    local chosen = tonumber(GetCVar and GetCVar("auctionHouseDurationDropdown"))
    return (chosen == 1 or chosen == 3) and chosen or 2
end

-- What one click lists, given the live listings, or nil and why not.
local function SellOffer(found, commodity, complete)
    local location = FindInBags(job.id, job.link)
    if not location then return nil, "It isn't in your bags any more." end
    job.link = C_Item.GetItemLink(location)
    -- Gear "of the Bear" competes with its own kind first.
    local name, cheapest, same = NameIn(job.link), nil, nil
    for _, listing in ipairs(found) do
        cheapest = cheapest or listing.price
        if name and NameIn(listing.link) == name then same = same or listing.price end
    end
    if not commodity and name and not same and not complete then return nil, "", true end
    local row = Advice.Sell(job.id, job.count, job.bought, same or cheapest or false)
    if not row then return nil, "No price is known for it, so list it yourself." end
    if row.action == "vendor" then return nil, string.format("Sell it to a vendor for %s: that is more than you'd get here.", Money(row.price)) end
    if row.action == "wait" then
        return nil, string.format("Wait: the cheapest is %s now. List it once that is at %s.", Money(row.now), Money(row.price))
    end
    local count = 1 -- of gear and the like, one listing for each click
    if commodity then
        local ok, available = pcall(C_AuctionHouse.GetAvailablePostCount, location)
        count = ok and available or job.count
        local sold = row.plan and row.plan.sold
        if sold then count = math.min(count, math.max(1, math.ceil(sold))) end -- what sells in a day
    end
    if count < 1 then return nil, "It can't be listed right now." end
    local step = C_AuctionHouse.SupportsCopperValues and not C_AuctionHouse.SupportsCopperValues() and 100 or 1
    local price = math.max(step, math.floor(row.price / step) * step)
    local duration = Duration()
    local ok, deposit
    if commodity then
        ok, deposit = pcall(C_AuctionHouse.CalculateCommodityDeposit, job.id, duration, count)
    else
        ok, deposit = pcall(C_AuctionHouse.CalculateItemDeposit, location, duration, count)
    end
    deposit = ok and deposit or nil
    if deposit and deposit > (GetMoney() or 0) then return nil, "You don't have the " .. Money(deposit) .. " for the deposit." end
    return { count = count, price = price, duration = duration, deposit = deposit, commodity = commodity }
end

local HOURS = { 12, 24, 48 }
local function SellText(offer)
    local text = string.format("%s: %d at %s each for %d hours. Deposit %s, lost if it doesn't sell.", job.link or job.name, offer.count,
        Money(offer.price), HOURS[offer.duration], offer.deposit and Money(offer.deposit) or "unknown")
    if job.bought and offer.price * (1 - Advice.CUT) < job.bought.price then
        text = text .. string.format(" |cffff5555That is a loss: you paid %s each.|r", Money(job.bought.price))
    end
    return text
end

-- Live listings came in. complete: there are no more to come; else more() asks for them.
function OnListings(found, commodity, complete, more)
    if not job or not job.asked or (job.step ~= "search" and job.step ~= "ready") or (#found == 0 and not complete) then return end
    table.sort(found, function(a, b) return a.price < b.price end)
    local make = job.kind == "buy" and BuyOffer or SellOffer
    if #found == 0 and job.kind == "sell" then commodity = job.commodity end
    complete = complete or job.pages >= PAGES
    local offer, why, unsure = make(found, commodity, complete)
    serial = serial + 1 -- whatever still waited for listings is answered; the time for the next ones starts anew
    if unsure and not complete then
        job.found, job.foundCommodity, job.pages = found, commodity, job.pages + 1
        if job.step == "ready" then
            job.offer = nil
            Show("search", job.prefix .. "Looking up the live price...")
        end
        local tries = 0
        local function ask() -- as soon as the auction house takes another request
            tries = tries + 1
            local ready = C_AuctionHouse.IsThrottledMessageSystemReady()
            if not ready and tries < TRIES then After(RETRY, ask) return end
            if not ready then Over(BUSY) return end
            After(ANSWER, function() OnListings(job.found, job.foundCommodity, true) end) -- go by these if no more come
            if more then more() end
        end
        ask()
        return
    end
    if not offer then Over(job.prefix .. why) return end
    local old = job.offer
    if not old or old.count ~= offer.count or old.total ~= offer.total or old.price ~= offer.price or old.auctionID ~= offer.auctionID then
        job.usable = GetTime() + SETTLE
        C_Timer.After(SETTLE + 0.05, function() Flip.OnChange() end)
    end
    job.offer = offer
    Show("ready", job.prefix .. (job.kind == "buy" and BuyText or SellText)(offer))
end

-- Starting ------------------------------------------------------------------------------------

local function Start(new)
    if job and job.step == "sent" then return end
    serial = serial + 1
    job = new
    job.name = (C_Item.GetItemInfo or GetItemInfo)(job.id) or "This item"
    if not open then
        Over("Open the auction house first.")
        return false
    end
    return true
end

-- Look for something to buy: { id, buyMax (each), want (how many), budget (copper), sellAt, vendor (whether that
-- is a vendor's price) }.
function Flip.Buy(target)
    target.kind = "buy"
    if Start(target) then Search() end
end

-- Look what to list something in your bags for: { id, count, bought (your note of buying it or nil) }.
function Flip.Sell(target, prefix)
    target.kind = "sell"
    if not Start(target) then return end
    local tries = 0
    local function try()
        local location = FindInBags(job.id, job.link)
        if not location then Over((prefix or "") .. "It can't be listed: it isn't in your bags, or can't be sold here.") return end
        local status, known = C_AuctionHouse.GetItemCommodityStatus(location), Enum.ItemCommodityStatus
        tries = tries + 1
        if status == known.Unknown then
            if tries >= TRIES then Over("The game doesn't know this item yet. Try again.") return end
            Show("search", "Looking up the item...")
            After(RETRY, try)
            return
        end
        job.commodity = status == known.Commodity
        Search(prefix)
    end
    try()
end

function Flip.Stop()
    if job and job.step == "sent" then return end
    serial = serial + 1
    job = nil
    Flip.OnChange()
end

-- What to show: the text, the button's text (nil without one), whether it can be clicked, and whether
-- there is something to stop.
function Flip.State()
    if not job then return Flip.HINT end
    if job.step ~= "ready" then return job.text, nil, false, job.step ~= "sent" end
    local offer = job.offer
    local label = job.kind == "buy" and string.format("Buy %d for %s", offer.count, Money(offer.total))
        or string.format("List %d at %s", offer.count, Money(offer.price))
    return job.text, label, GetTime() >= job.usable, true
end

-- The click ------------------------------------------------------------------------------------

-- Whether it went through isn't known. The game doesn't say what a late answer is about, unless it is for
-- one auction, so after a while it isn't taken for ours any more.
local function Failed(text)
    Show("lost", text)
    if job.offer and not job.offer.auctionID then After(LATE, function() job.offer = nil end) end
end

-- Take the offer shown. Has to run in a click of the player.
function Flip.Click()
    if not (job and open and job.step == "ready" and GetTime() >= job.usable) then return end
    local offer = job.offer
    if not C_AuctionHouse.IsThrottledMessageSystemReady() then
        Show("ready", "The auction house is busy. Click again in a moment.")
        return
    end
    serial = serial + 1
    if job.kind == "buy" then
        local left = Flip.Left()
        if left and offer.total > left then Over("That is over your Flip limit. Nothing was bought.") return end
        if (GetMoney() or 0) < offer.total then Over("You don't have enough gold for it any more.") return end
        Show("sent", "Buying...")
        local ok
        if offer.auctionID then
            ok = pcall(C_AuctionHouse.PlaceBid, offer.auctionID, offer.total)
        else
            ok = pcall(C_AuctionHouse.StartCommoditiesPurchase, job.id, offer.count)
        end
        if job.step ~= "sent" then return end -- answered within the call
        if not ok then Over("The game didn't take the purchase. Nothing was bought.") return end
        After(RESULT, function()
            if job.step ~= "sent" then return end
            if not offer.auctionID and not offer.confirmed then
                offer.cancelled = true
                C_AuctionHouse.CancelCommoditiesPurchase()
                Over("The auction house didn't answer. Nothing was bought.")
            else
                Failed("The auction house didn't answer. Look in your mail before you try again.")
            end
        end)
        return
    end
    local location = FindInBags(job.id, job.link)
    if not location then Over("It isn't in your bags any more.") return end
    Show("sent", "Listing...")
    local ok, asks
    if offer.commodity then
        ok, asks = pcall(C_AuctionHouse.PostCommodity, location, offer.duration, offer.count, offer.price)
    else
        ok, asks = pcall(C_AuctionHouse.PostItem, location, offer.duration, offer.count, nil, offer.price)
    end
    if job.step ~= "sent" then return end -- answered within the call
    if not ok then
        Over("The game didn't take the listing. List it in the auction house's own window.")
    elseif asks then -- true: the game wants a confirmation first, which is the player's to give
        Over("The game wants you to confirm this one. List it in the auction house's own window.")
    else
        After(RESULT, function()
            if job.step == "sent" then Failed("The auction house didn't answer. Look at your auctions before you try again.") end
        end)
    end
end

-- Answers -------------------------------------------------------------------------------------

local function Bought()
    local offer = job.offer
    local text = string.format("Bought %d for %s. ", offer.count, Money(offer.total))
    Flip.OnBought(job.id, offer.count, offer.total)
    job.want, job.budget = job.want - offer.count, job.budget - offer.total
    if job.want > 0 and open then
        Search(text)
    else
        Over(text .. (job.vendor and "Take it from your mail and sell it to a vendor." or "Take it from your mail, then click List in When to sell."))
    end
end

local function Listed()
    local offer = job.offer
    local text = string.format("Listed %d at %s each. ", offer.count, Money(offer.price))
    Flip.OnListed(job.id, offer.count, offer.price)
    local left = job.count - offer.count
    if left < 1 or offer.commodity then
        Over(text .. (left > 0 and "That is about what sells in a day; list the rest later." or "Collect the money from your mail once it sells."))
        return
    end
    serial = serial + 1
    local id, bought = job.id, job.bought
    job.offer, job.asked = nil, false
    Show("search", text)
    After(1, function() Flip.Sell({ id = id, count = left, bought = bought }, text) end) -- the bags need a moment
end

-- Whether a click of ours still waits for its answer. A late one counts too.
local function Waiting(kind)
    return job and job.offer and job.kind == kind and (job.step == "sent" or job.step == "lost")
end

local handlers = {}

function handlers.AUCTION_HOUSE_SHOW()
    open = true
    if job and job.step == "over" then
        Flip.Stop()
    elseif job and job.step == "lost" then -- still worth reading, but no answer comes any more
        serial = serial + 1
        Over(job.text)
    end
end

function handlers.AUCTION_HOUSE_CLOSED()
    open = false
    if Waiting("buy") and not job.offer.auctionID and not job.offer.confirmed then
        job.offer.cancelled = true
        C_AuctionHouse.CancelCommoditiesPurchase()
        job.step = "over"
    end
    if job and job.step == "sent" then
        Failed("You left before the auction house answered. Look in your mail and at your auctions.")
    elseif job and job.step ~= "lost" then
        Flip.Stop()
    end
end

function handlers.COMMODITY_SEARCH_RESULTS_UPDATED(id)
    if job and id == job.id then 
        OnListings(ReadCommodity(id), true, C_AuctionHouse.HasFullCommoditySearchResults(id), function()
            if C_AuctionHouse.RequestMoreCommoditySearchResults then C_AuctionHouse.RequestMoreCommoditySearchResults(id) end
        end)
    end
end

function handlers.ITEM_SEARCH_RESULTS_UPDATED(key)
    if job and type(key) == "table" and key.itemID == job.id then
        OnListings(ReadItem(key), false, C_AuctionHouse.HasFullItemSearchResults(key), function()
            if C_AuctionHouse.RequestMoreItemSearchResults then C_AuctionHouse.RequestMoreItemSearchResults(key) end
        end)
    end
end

-- The total for what was clicked: taken if it is no more than was shown, else nothing is bought.
function handlers.COMMODITY_PRICE_UPDATED(_, total)
    if not Waiting("buy") then return end
    local offer = job.offer
    if offer.confirmed and job.step == "lost" then job.offer = nil return end -- somebody buys something else now
    if offer.auctionID or offer.confirmed or offer.cancelled then return end
    if job.step == "sent" and total <= offer.total then
        offer.confirmed, offer.total = true, total
        C_AuctionHouse.ConfirmCommoditiesPurchase(job.id, offer.count)
    else
        offer.cancelled = true
        C_AuctionHouse.CancelCommoditiesPurchase()
        Search(string.format("The price went up to %s, so nothing was bought. ", Money(total)))
    end
end

function handlers.COMMODITY_PURCHASE_SUCCEEDED()
    if Waiting("buy") and job.offer.confirmed then Bought() end
end

function handlers.AUCTION_HOUSE_PURCHASE_COMPLETED(auctionID)
    if Waiting("buy") and job.offer.auctionID and auctionID == job.offer.auctionID then Bought() end
end

local function NotBought()
    if Waiting("buy") and not job.offer.auctionID then
        serial = serial + 1
        Over("Someone else was faster, or the price changed. Nothing was bought. Click Flip to look again.")
    end
end
handlers.COMMODITY_PURCHASE_FAILED, handlers.COMMODITY_PRICE_UNAVAILABLE = NotBought, NotBought

-- Any error the auction house shows. It doesn't say of what, so a late success of what was paid for still counts.
function handlers.AUCTION_HOUSE_SHOW_ERROR()
    if Waiting("buy") and job.step == "sent" then
        if not job.offer.auctionID and not job.offer.confirmed then
            job.offer.cancelled = true
            C_AuctionHouse.CancelCommoditiesPurchase()
            Over("The auction house refused. Nothing was bought. Click Flip to look again.")
            return
        end
        Failed("The auction house refused; it may be sold already. Click Flip to look again.")
    elseif Waiting("sell") and job.step == "sent" then
        Over("The auction house refused the listing. Try again, or use its own window.")
    end
end
handlers.AUCTION_HOUSE_POST_ERROR = function()
    if Waiting("sell") then
        serial = serial + 1
        Over("The auction house refused the listing. Try again, or use its own window.")
    end
end

function handlers.AUCTION_HOUSE_AUCTION_CREATED()
    if Waiting("sell") then Listed() end
end

local events = CreateFrame("Frame")
for event in pairs(handlers) do pcall(events.RegisterEvent, events, event) end -- a client may lack one
events:SetScript("OnEvent", function(_, event, ...) handlers[event](...) end)
