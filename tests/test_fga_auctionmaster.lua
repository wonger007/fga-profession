-- Tests of the fga-auctionmaster addon outside the game: loads it with stand-ins for WoW's frames and item
-- functions and small made-up price data, then checks the advice and the window.
-- Run from the repository's top folder: lua tests/test_fga_auctionmaster.lua
local root = arg[1] or "fga-auctionmaster"
unpack = unpack or table.unpack

local now = 1000000000
time = function() return now end

-- Timers run when a test calls pump.
local timers = {}
C_Timer = { After = function(seconds, fn) timers[#timers + 1] = { seconds = seconds, fn = fn } end }
-- Run what is waiting, and what that starts; with upTo only the timers of at most so many seconds.
local function pump(upTo)
    for _ = 1, 200 do
        local due, kept = {}, {}
        for _, timer in ipairs(timers) do
            local list = timer.seconds <= (upTo or math.huge) and due or kept
            list[#list + 1] = timer
        end
        if #due == 0 then return end
        timers = kept
        for _, timer in ipairs(due) do timer.fn() end
    end
    error("timers never stop")
end

-- Frames. An unknown method is an error, so a mistyped one is noticed.
local frames, Methods = {}, {}
function Methods:SetScript(event, fn) self.scripts[event] = fn end
function Methods:HookScript(event, fn) self.scripts[event] = fn end
function Methods:RegisterEvent(event) self.events[event] = true end
function Methods:SetText(text) self.text = text end
function Methods:GetText() return self.text end
function Methods:HasFocus() return self.focus end
function Methods:ClearFocus() self.focus = false if self.scripts.OnEditFocusLost then self.scripts.OnEditFocusLost(self) end end
function Methods:SetEnabled(enabled) self.enabled = enabled end
function Methods:AddLine(text) self.lines[#self.lines + 1] = text end
function Methods:IsShown() return self.shown end
function Methods:Hide() self.shown = false end
function Methods:Show()
    if self.shown then return end
    self.shown = true
    if self.scripts.OnShow then self.scripts.OnShow(self) end
end
for _, name in ipairs({ "SetSize", "SetPoint", "SetWidth", "SetHeight", "SetJustifyH", "SetTexture", "SetHighlightTexture",
        "SetFrameStrata", "SetClampedToScreen", "SetMovable", "EnableMouse", "RegisterForDrag", "EnableMouseWheel",
        "SetChecked", "LockHighlight", "UnlockHighlight", "SetOwner", "SetHyperlink", "StartMoving", "SetAutoFocus" }) do
    Methods[name] = function() end
end
function CreateFrame(_, name)
    local frame = setmetatable({ scripts = {}, events = {}, lines = {}, shown = true }, { __index = Methods })
    frames[#frames + 1] = frame
    if type(name) == "string" then _G[name] = frame end
    return frame
end
function Methods:CreateFontString() return CreateFrame() end
function Methods:CreateTexture() return CreateFrame() end
UIParent, GameTooltip, ItemRefTooltip = CreateFrame(), CreateFrame(), CreateFrame()
UISpecialFrames, SlashCmdList = {}, {}

-- The game: a Horde character on a Normal realm (auction house 114).
local gold, vendor, asked, bags, highestBag
GetMoney = function() return gold end
UnitFactionGroup = function() return "Horde" end
C_GameRules = { GetCurrentGameModeRecordID = function() return 15 end }
C_Item = {
    GetItemInfo = function(id)
        asked[id] = true
        return "item" .. id, nil, 1, 1, 1, "", "", 1, "", 0, vendor[id]
    end,
    IsItemDataCachedByID = function(id) return vendor[id] ~= nil end,
    GetItemIconByID = function() return 1 end,
}
NUM_TOTAL_EQUIPPED_BAG_SLOTS = 4
C_Container = {
    GetContainerNumSlots = function(bag)
        highestBag = math.max(highestBag, bag)
        return bag == 0 and 10 or 0
    end,
    GetContainerItemInfo = function(_, slot) return bags[slot] end,
}

-- AuctionMaster's data format: base 64 numbers, each line's item id as the difference to the one before.
local DIGITS = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/"
local function Encode(number)
    if number == 0 then return "0" end
    local text = ""
    while number > 0 do
        local digit = number % 64
        text = DIGITS:sub(digit + 1, digit + 1) .. text
        number = math.floor(number / 64)
    end
    return text
end

-- items: { id, price, median, days, sold (per day) }, ascending ids; every day's price is the median.
local function MarketData(items, age)
    local data, history, last = {}, {}, 0
    for _, item in ipairs(items) do
        data[#data + 1] = table.concat({ Encode(item.id - last), item.price and Encode(item.price) or "",
            Encode(item.price and 50 or 0), Encode(item.median), Encode((item.sold or 50) * 100), Encode(80), Encode(5000) }, ",")
        local line = { Encode(item.id - last) }
        for _ = 1, item.days or 18 do line[#line + 1] = "0" end
        history[#history + 1] = table.concat(line, ",")
        last = item.id
    end
    return { version = 2, region = "us", houses = { [114] = { time = now - (age or 3600),
        data = table.concat(data, "\n"), history = table.concat(history, "\n") } } }
end

local HERB = { { id = 100, price = 600, median = 1000 } } -- sells at 900, worth buying up to 743

local function Fire(event, ...)
    for _, frame in ipairs(frames) do
        if frame.events[event] and frame.scripts.OnEvent then frame.scripts.OnEvent(frame, event, ...) end
    end
end

-- Log in with the addon. options: items, age (of the data), vendor, bags, bought, gold.
local function Login(options)
    options = options or {}
    timers, frames, asked, highestBag = {}, {}, {}, 0
    vendor, bags, gold = options.vendor or {}, options.bags or {}, options.gold or 10000000
    FGAAuctionMasterDB = { bought = { us114 = options.bought } }
    local addon = {}
    for _, name in ipairs({ "Data", "Advice", "Flip", "UI" }) do
        assert(loadfile(root .. "/" .. name .. ".lua"))("fga-auctionmaster", addon)
    end
    AuctionMasterData = MarketData(options.items or HERB, options.age)
    Fire("ADDON_LOADED", "AuctionMasterData_US")
    AuctionMasterData = nil
    Fire("ADDON_LOADED", "fga-auctionmaster")
    Fire("PLAYER_ENTERING_WORLD")
    pump()
    return addon
end

local function Open(addon, tab)
    addon.Open(tab)
    pump()
end

local function Shows(text)
    for _, frame in ipairs(frames) do
        if frame.shown and tostring(frame.text or ""):find(text, 1, true) then return true end
    end
    return false
end

local function HoverEveryRow()
    for _, frame in ipairs(frames) do
        if frame.row and frame.scripts.OnEnter then frame.scripts.OnEnter(frame) end
    end
end

local failed = 0
local function Test(name, fn)
    local ok, problem = pcall(fn)
    if not ok then failed = failed + 1 end
    print((ok and "ok    " or "FAILED ") .. name .. (ok and "" or ": " .. tostring(problem)))
end

local LONG_AGO = now - 8 * 86400

Test("data over two weeks old says so instead of failing", function()
    Open(Login({ age = 15 * 86400 }))
    assert(Shows("over two weeks old"))
end)

Test("a cheap item is listed to buy", function()
    Open(Login())
    assert(Shows("1-1 of 1"))
end)

Test("without a price there is no advice to vendor", function()
    assert(Login({ vendor = { [7] = 500 } }).Advice.Sell(7, 1) == nil)
end)

Test("a price without a vendor value is a sale", function()
    local row = Login({ items = { { id = 8, price = 900, median = 900, days = 3 } } }).Advice.Sell(8, 1)
    assert(row and row.action == "sell" and row.price == 900)
end)

Test("reselling is advised over a vendor that pays less", function()
    local row = Login({ vendor = { [100] = 650 } }).Advice.Buy(100, 1e7)
    assert(row and not row.vendor and row.sellAt == 900)
end)

Test("a vendor is advised when it pays more than reselling", function()
    local row = Login({ vendor = { [100] = 2000 } }).Advice.Buy(100, 1e7)
    assert(row and row.vendor)
end)

Test("held too long: the vendor when it pays more than the going price", function()
    local row = Login({ vendor = { [100] = 700 } }).Advice.Sell(100, 1, { price = 500, at = LONG_AGO })
    assert(row.action == "vendor" and row.price == 700)
end)

Test("held too long: otherwise the going price", function()
    local row = Login({ vendor = { [100] = 10 } }).Advice.Sell(100, 1, { price = 500, at = LONG_AGO })
    assert(row.action == "sell" and row.price == 600)
end)

Test("a slow seller is called slow, but not when it goes to a vendor", function()
    local slow = { { id = 100, price = 1000, median = 1000, sold = 1 } }
    local row = Login({ items = slow }).Advice.Sell(100, 1)
    assert(row.action == "sell" and row.slow)
    row = Login({ items = slow, vendor = { [100] = 990 } }).Advice.Sell(100, 1)
    assert(row.action == "vendor" and not row.slow)
end)

Test("something bought without a price stays listed, away or in the bags", function()
    local note = { [555] = { price = 5, count = 2, at = now } }
    Open(Login({ bought = note }), "sell")
    assert(Shows("1-1 of 1") and asked[555])
    Open(Login({ bought = note, bags = { { itemID = 555, stackCount = 2 } } }), "sell")
    assert(Shows("1-1 of 1"))
end)

Test("every row has a tooltip", function()
    local addon = Login({ vendor = { [100] = 700 }, bought = {
        [555] = { price = 5, count = 2, at = now }, [100] = { price = 500, count = 1, at = LONG_AGO } } })
    Open(addon, "sell")
    HoverEveryRow()
    Open(addon, "buy")
    HoverEveryRow()
end)

Test("the footer and message name the limit when it leaves everything out", function()
    Open(Login({ gold = 100 }))
    assert(Shows("1 cost more than your limit per item") and Shows("Nothing worth buying costs less"))
    assert(not Shows(".  1 cost"))
end)

Test("with all your gold as the limit, the message does not say to raise it", function()
    local addon = Login({ gold = 100 })
    FGAAuctionMasterDB.share = 100
    Open(addon)
    assert(Shows("costs less than the gold you have") and not Shows("Raise the limit"))
end)

Test("the item tooltip names the vendor when it pays more than reselling", function()
    local function Lines(vendorPrice)
        GameTooltip = CreateFrame()
        Login({ vendor = { [100] = vendorPrice } })
        GameTooltip.GetItem = function() return "item100", "item:100" end
        GameTooltip.scripts.OnTooltipSetItem(GameTooltip)
        return table.concat(GameTooltip.lines, " ")
    end
    assert(Lines(900):find("vendor", 1, true) and not Lines(900):find("sell at", 1, true))
    assert(Lines(10):find("sell at", 1, true))
end)

Test("only equipped bags are read", function()
    Open(Login(), "sell")
    assert(highestBag == 4, highestBag)
end)

Test("item names arriving do not restart the search", function()
    local addon = Login()
    Open(addon)
    local searches, find = 0, addon.Advice.FindBuys
    addon.Advice.FindBuys = function(...) searches = searches + 1 return find(...) end
    Fire("GET_ITEM_INFO_RECEIVED", 100, true)
    pump()
    assert(searches == 0)
end)

Test("/fga with anything unknown prints the commands", function()
    Login()
    local printed, original = nil, print
    print = function(text) printed = text end
    local ok, problem = pcall(SlashCmdList.FGAAUCTIONMASTER, "?")
    print = original
    assert(ok, problem)
    assert(SLASH_FGAAUCTIONMASTER1 == "/fga" and printed and printed:find("/fga buy", 1, true))
end)

-- Flip: a made-up auction house that notes what it is asked to do and answers only when a test says so. ----------

local clock, calls, live, ready, isCommodity, addonFlip
GetTime = function() return clock end
Enum = { AuctionHouseSortOrder = { Buyout = 1 }, ItemCommodityStatus = { Unknown = 0, Item = 1, Commodity = 2 } }
ItemLocation = { CreateFromBagAndSlot = function(_, bag, slot) return { bag = bag, slot = slot } end }
local function Call(name) return function(...) calls[#calls + 1] = { name, ... } end end
C_AuctionHouse = {
    MakeItemKey = function(id) return { itemID = id } end,
    GetItemKeyInfo = function() return { isCommodity = isCommodity } end,
    IsThrottledMessageSystemReady = function() return ready end,
    SupportsCopperValues = function() return true end,
    SendSearchQuery = Call("search"), SendSellSearchQuery = Call("search"),
    GetNumCommoditySearchResults = function() return #live end,
    GetCommoditySearchResultInfo = function(_, i) return { unitPrice = live[i][1], quantity = live[i][2], numOwnerItems = live[i].own and live[i][2] or 0 } end,
    HasFullCommoditySearchResults = function() return true end,
    GetNumItemSearchResults = function() return #live end,
    GetItemSearchResultInfo = function(_, i) return { buyoutAmount = live[i][1], auctionID = live[i][2], itemLink = live[i].link, containsOwnerItem = live[i].own } end,
    HasFullItemSearchResults = function() return true end,
    PlaceBid = Call("bid"), StartCommoditiesPurchase = Call("start"),
    ConfirmCommoditiesPurchase = Call("confirm"), CancelCommoditiesPurchase = Call("cancel"),
    IsSellItemValid = function() return true end,
    GetItemCommodityStatus = function() return isCommodity and 2 or 1 end,
    GetAvailablePostCount = function(location) return bags[location.slot].stackCount or 1 end,
    CalculateCommodityDeposit = function() return 25 end, CalculateItemDeposit = function() return 25 end,
    PostCommodity = Call("post"), PostItem = Call("post"),
}
C_Item.GetItemLink = function() return "[item100]" end

local function Count(name)
    local count, last = 0, nil
    for _, call in ipairs(calls) do if call[1] == name then count, last = count + 1, call end end
    return count, last
end
local function Button(label)
    for _, frame in ipairs(frames) do
        if frame.shown and frame.scripts.OnClick and tostring(frame.text or ""):find(label, 1, true) then return frame end
    end
end
local function Press(label)
    local button = assert(Button(label), "no button " .. label)
    assert(button.enabled ~= false, label .. " is disabled")
    button.scripts.OnClick(button)
end
-- Only the timers that are due at once: the search goes out, its time-out doesn't run.
local function Answer()
    clock = clock + 1
    if isCommodity then Fire("COMMODITY_SEARCH_RESULTS_UPDATED", 100) else Fire("ITEM_SEARCH_RESULTS_UPDATED", { itemID = 100 }) end
    clock = clock + 1
    addonFlip.OnChange()
end
local function AtTheHouse(options, tab)
    clock, calls, ready, isCommodity = 100, {}, true, not options.gear
    live = options.live or { { 600, 5 }, { 700, 3 }, { 2000, 9 } }
    local addon = Login(options)
    addonFlip = addon.Flip
    FGAAuctionMasterDB.flipLimit = options.limit
    Fire("AUCTION_HOUSE_SHOW")
    pump()
    addon.Open(tab or "buy")
    pump()
    timers = {}
    return addon
end
local function Note() return FGAAuctionMasterDB.bought.us114 and FGAAuctionMasterDB.bought.us114[100] end

Test("Flip buys only after a second click, and only up to the price to pay", function()
    AtTheHouse({})
    Press("Flip")
    assert(Count("search") == 1)
    Answer()
    assert(Shows("Buy 8 for") and Count("start") == 0) -- 5 at 600 and 3 at 700, none at 2000
    Press("Buy 8")
    Fire("COMMODITY_PURCHASE_SUCCEEDED") -- of something bought elsewhere: ours isn't confirmed yet
    assert(not Note())
    local starts, call = Count("start")
    assert(starts == 1 and call[2] == 100 and call[3] == 8 and Count("confirm") == 0)
    Fire("COMMODITY_PRICE_UPDATED", 638, 5100)
    assert(Count("confirm") == 1 and not Note())
    Fire("COMMODITY_PURCHASE_SUCCEEDED")
    assert(Note().count == 8 and Note().price == 638)
    Fire("COMMODITY_PURCHASE_SUCCEEDED") -- not counted twice
    assert(Note().count == 8)
end)

Test("Flip buys nothing when the total went up", function()
    AtTheHouse({})
    Press("Flip") Answer() Press("Buy 8")
    Fire("COMMODITY_PRICE_UPDATED", 700, 5101)
    assert(Count("confirm") == 0 and Count("cancel") == 1 and Shows("nothing was bought") and not Note())
    Fire("COMMODITY_PURCHASE_SUCCEEDED") -- somebody else's
    assert(not Note())
end)

Test("Flip offers nothing over the price to pay, of your own, or when nobody sells", function()
    for _, case in ipairs({ { { { 744, 5 } }, "Don't buy" }, { { { 600, 5, own = true } }, "Nobody else" }, { {}, "Nobody else" } }) do
        AtTheHouse({ live = case[1] })
        Press("Flip") Answer()
        assert(Shows(case[2]) and not Button("Buy "), case[2])
    end
end)

Test("Flip takes one auction of gear for each click", function()
    AtTheHouse({ gear = true, live = { { 700, 12 }, { 600, 11 } } })
    Press("Flip") Answer() Press("Buy 1")
    local _, call = Count("bid")
    assert(call[2] == 11 and call[3] == 600)
    Fire("AUCTION_HOUSE_PURCHASE_COMPLETED", 99)
    assert(not Note())
    Fire("AUCTION_HOUSE_PURCHASE_COMPLETED", 11)
    assert(Note().count == 1 and Note().price == 600 and Count("bid") == 1 and Count("search") == 2)
end)

Test("a double click does not buy, nor does a click while the house is busy", function()
    local addon = AtTheHouse({})
    Press("Flip")
    Fire("COMMODITY_SEARCH_RESULTS_UPDATED", 100)
    addon.Flip.Click()
    assert(Count("start") == 0 and Button("Buy ").enabled == false)
    clock, ready = clock + 1, false
    addon.Flip.Click()
    assert(Count("start") == 0 and Shows("busy"))
    ready = true
    addon.Flip.Click()
    addon.Flip.Click()
    assert(Count("start") == 1)
end)

Test("the limit holds back what Flip buys, and counts what it spent", function()
    AtTheHouse({ limit = 1300 })
    Press("Flip") Answer() Press("Buy 2")
    Fire("COMMODITY_PRICE_UPDATED", 600, 1200)
    Fire("COMMODITY_PURCHASE_SUCCEEDED")
    assert(FGAAuctionMasterDB.flipSpent.us114 == 1200 and Shows("Flip spent"))
    Answer()
    assert(Shows("Your Flip limit has") and not Button("Buy "))
    Press("Reset")
    Press("Flip") Answer()
    assert(Button("Buy 2"))
end)

Test("a limit lowered while an offer is shown stops the purchase", function()
    AtTheHouse({})
    Press("Flip") Answer()
    FGAAuctionMasterDB.flipLimit = 100
    Press("Buy 8")
    assert(Count("start") == 0 and Shows("over your Flip limit"))
end)

Test("the limit is read as gold, or as gold, silver and copper; nonsense keeps the old one", function()
    AtTheHouse({})
    local box
    for _, frame in ipairs(frames) do if frame.scripts.OnEnterPressed then box = frame end end
    for _, case in ipairs({ { "5", 50000, "5g" }, { "1.5", 15000, "1g 50s" }, { "2g 50s", 25000, "2g 50s" }, { "40s", 4000, "40s" },
            { "lots", 4000, "40s" }, { "5,000", 4000, "40s" }, { "0", 0, "0" }, { "", nil, "none" } }) do
        box.text = case[1]
        box.scripts.OnEnterPressed(box)
        assert(FGAAuctionMasterDB.flipLimit == case[2] and box.text == case[3], case[1])
    end
end)

Test("without an answer to a purchase, Flip says to look in the mail and still counts a late one", function()
    AtTheHouse({})
    Press("Flip") Answer() Press("Buy 8")
    Fire("COMMODITY_PRICE_UPDATED", 638, 5100)
    pump(12)
    assert(Shows("Look in your mail") and not Note())
    Fire("COMMODITY_PURCHASE_SUCCEEDED")
    assert(Note().count == 8)
end)

Test("Flip needs the auction house, and leaving it cancels what isn't confirmed", function()
    AtTheHouse({})
    Press("Flip") Answer() Press("Buy 8")
    Fire("AUCTION_HOUSE_CLOSED")
    assert(Count("cancel") == 1)
    Fire("COMMODITY_PRICE_UPDATED", 600, 5100)
    assert(Count("confirm") == 0)
    local addon = Login()
    Open(addon)
    calls = {}
    Press("Flip")
    assert(Shows("Open the auction house first") and Count("search") == 0)
end)

local function Unanswered()
    AtTheHouse({})
    Press("Flip") Answer() Press("Buy 8")
    Fire("COMMODITY_PRICE_UPDATED", 638, 5100)
    pump(12)
end

Test("what you buy elsewhere after an unanswered purchase isn't counted for Flip", function()
    for _, between in ipairs({ function() pump() end, function() Fire("COMMODITY_PURCHASE_FAILED") end,
            function() Fire("COMMODITY_PRICE_UPDATED", 5, 5) end,
            function() Fire("AUCTION_HOUSE_CLOSED") Fire("AUCTION_HOUSE_SHOW") end }) do
        Unanswered()
        between()
        Fire("COMMODITY_PURCHASE_SUCCEEDED")
        assert(not Note() and not FGAAuctionMasterDB.flipSpent.us114)
    end
end)

Test("the price to pay is shown to the copper", function()
    local addon = AtTheHouse({})
    local function Plain(copper) return (addon.ExactMoney(copper):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
    assert(Plain(1059999) == "105g 99s 99c" and Plain(10001) == "1g 1c" and Plain(0) == "0c" and Plain(300) == "3s")
    local real = addon.ExactMoney
    addon.ExactMoney = function(copper) return "<" .. copper .. ">" end
    Press("Flip") Answer()
    assert(Button("Buy 8 for <5100>"))
    addon.ExactMoney = real
end)

Test("a limit typed but not entered counts when you click", function()
    AtTheHouse({})
    Press("Flip") Answer()
    for _, frame in ipairs(frames) do
        if frame.scripts.OnEnterPressed then frame.text, frame.focus = "1s", true end
    end
    Press("Buy 8")
    assert(FGAAuctionMasterDB.flipLimit == 100 and Count("start") == 0)
end)

Test("listings that are still coming in are waited for", function()
    AtTheHouse({ live = { { 500, 5, own = true } } })
    local more, full = 0, C_AuctionHouse.HasFullCommoditySearchResults
    C_AuctionHouse.HasFullCommoditySearchResults = function() return #live > 1 end
    C_AuctionHouse.RequestMoreCommoditySearchResults = function() more = more + 1 end
    Press("Flip") Answer()
    assert(more == 1 and Shows("Looking up") and not Shows("Nobody else"))
    live[2] = { 600, 5 }
    Answer()
    assert(Button("Buy 5"))
    pump(12)
    assert(Button("Buy 5")) -- no timer of the first part takes the offer away
    live[2] = nil
    Press("Flip")
    ready = false
    Answer()
    assert(more == 1) -- not while the house is busy: it would drop the request
    ready = true
    pump(0.3)
    assert(more == 2 and Shows("Looking up"))
    pump(6)
    assert(Shows("Nobody else"))
    Press("Flip")
    for _ = 1, 30 do Answer() end
    assert(more == 22 and Shows("Nobody else")) -- it doesn't ask for ever
    Press("Flip")
    ready = false
    Answer()
    pump(0.3)
    assert(more == 22 and Shows("The auction house is busy"))
    ready = true
    C_AuctionHouse.HasFullCommoditySearchResults = full
end)

Test("a purchase the game doesn't take leaves nothing stuck", function()
    AtTheHouse({})
    Press("Flip") Answer()
    local start = C_AuctionHouse.StartCommoditiesPurchase
    C_AuctionHouse.StartCommoditiesPurchase = function() error("no") end
    Press("Buy 8")
    C_AuctionHouse.StartCommoditiesPurchase = start
    assert(Shows("Nothing was bought"))
    Press("Flip")
    assert(Shows("Looking up"))
end)

Test("gear is bought for a vendor only at what a vendor pays for that very version", function()
    AtTheHouse({ gear = true, vendor = { [100] = 2000 }, live = { { 600, 11 }, { 700, 12, link = "poor" }, { 800, 13, link = "good" } } })
    vendor.poor, vendor.good = 500, 900
    Press("Flip") Answer()
    assert(Button("Buy 1") and Shows("A vendor pays 9"))
    Press("Buy 1")
    assert(select(2, Count("bid"))[2] == 13)
end)

local BAG = { { itemID = 100, stackCount = 20 } }

Test("List puts it up at the live price after a second click", function()
    AtTheHouse({ bags = BAG, live = { { 950, 5 } }, bought = { [100] = { price = 600, count = 20, at = now } } }, "sell")
    Press("List") Answer()
    assert(Shows("Deposit") and Count("post") == 0)
    Press("List 20 at")
    local posts, call = Count("post")
    assert(posts == 1 and call[3] == 2 and call[4] == 20 and call[5] == 950)
    assert(not Note().listed)
    Fire("AUCTION_HOUSE_AUCTION_CREATED")
    assert(Note().listed.count == 20 and Shows("Listed 20"))
end)

Test("List waits when the live price is low, and warns of a loss", function()
    AtTheHouse({ bags = BAG, live = { { 500, 5 } } }, "sell")
    Press("List") Answer()
    assert(Shows("Wait: the cheapest is") and not Button("List 20"))
    AtTheHouse({ bags = BAG, live = { { 950, 5 } }, bought = { [100] = { price = 940, count = 20, at = now } } }, "sell")
    Press("List") Answer()
    assert(Shows("That is a loss"))
end)

Test("gear is listed one at a time, with the price as the buyout", function()
    AtTheHouse({ gear = true, bags = { { itemID = 100 }, { itemID = 100 } }, live = { { 950, 5 } } }, "sell")
    Press("List") Answer() Press("List 1 at")
    local _, call = Count("post")
    assert(call[4] == 1 and call[5] == nil and call[6] == 950)
end)

Test("listings of the item that come while the game still loads it don't raise an error", function()
    AtTheHouse({ bags = BAG, live = { { 950, 5 } } }, "sell")
    local status = C_AuctionHouse.GetItemCommodityStatus
    C_AuctionHouse.GetItemCommodityStatus = function() return 0 end
    Press("List") Answer()
    assert(Shows("Looking up the item") and not Button("List 20"))
    C_AuctionHouse.GetItemCommodityStatus = status
    pump(0.3) Answer()
    assert(Button("List 20 at") and Count("search") == 1)
end)

Test("the next piece of gear follows, and can be stopped", function()
    local two = { { itemID = 100 }, { itemID = 100 } }
    for _, stop in ipairs({ false, true }) do
        AtTheHouse({ gear = true, bags = two, live = { { 950, 5 } }, bought = { [100] = { price = 600, count = 2, at = now } } }, "sell")
        Press("List") Answer() Press("List 1 at")
        Fire("AUCTION_HOUSE_AUCTION_CREATED")
        if stop then Press("Close") end
        pump(1)
        assert(Count("search") == (stop and 1 or 2))
        if not stop then
            Answer() Press("List 1 at")
            Fire("AUCTION_HOUSE_AUCTION_CREATED")
            assert(Note().listed.count == 2)
        end
    end
end)

Test("a listing refused late isn't mixed up with one of your own", function()
    AtTheHouse({ bags = BAG, live = { { 950, 5 } }, bought = { [100] = { price = 600, count = 20, at = now } } }, "sell")
    Press("List") Answer() Press("List 20 at")
    pump(12)
    assert(Shows("Look at your auctions"))
    Fire("AUCTION_HOUSE_POST_ERROR")
    assert(Shows("refused the listing"))
    Fire("AUCTION_HOUSE_AUCTION_CREATED")
    assert(not Note().listed)
end)

Test("gear waits for its own kind among the listings", function()
    AtTheHouse({ gear = true, bags = { { itemID = 100 } }, live = { { 500, 5, link = "[other]" } } }, "sell")
    local full = C_AuctionHouse.HasFullItemSearchResults
    C_AuctionHouse.HasFullItemSearchResults = function() return false end
    Press("List") Answer()
    assert(Shows("Looking up"))
    live[2] = { 950, 6, link = "[item100]" }
    Answer()
    assert(Shows("List 1 at"))
    pump(12)
    assert(Shows("List 1 at"))
    live[2] = nil
    Press("List")
    for _ = 1, 30 do Answer() end
    assert(Shows("Wait: the cheapest is")) -- none of its kind: by the others then
    C_AuctionHouse.HasFullItemSearchResults = full
end)

Test("the limit is only shown where it is used", function()
    local addon = AtTheHouse({})
    assert(Shows("Flip limit"))
    Open(addon, "sell")
    assert(not Shows("Flip limit"))
end)

Test("in any order of events, Flip buys only what was clicked, keeps the limit and never gets stuck", function()
    math.randomseed(7)
    local random = math.random
    local hasFull, hasFullItems = C_AuctionHouse.HasFullCommoditySearchResults, C_AuctionHouse.HasFullItemSearchResults
    local full = true
    C_AuctionHouse.HasFullCommoditySearchResults = function() return full end
    C_AuctionHouse.HasFullItemSearchResults = function() return full end
    C_AuctionHouse.RequestMoreCommoditySearchResults, C_AuctionHouse.RequestMoreItemSearchResults = function() end, function() end
    local bought, listed, waited = 0, 0, 0
    for _ = 1, 1500 do
        local limit = random(2) == 1 and random(500, 6000) or nil
        local gear = random(2) == 1
        local addon = AtTheHouse({ gear = gear, limit = limit, gold = 100000,
            bags = { { itemID = 100, stackCount = gear and 1 or 20 }, gear and { itemID = 100 } or nil } })
        local shown, paid, log = nil, 0, {}
        local function Orders() return Count("start") + Count("bid") + Count("post") end
        for _ = 1, 25 do
            local did, before = random(14), Orders()
            -- Half of the time something that fits, so that purchases and listings get to their end.
            local said, button = addon.Flip.State()
            if random(2) == 1 then
                if button then did = random(3) == 1 and 13 or 6
                elseif said:find("Buying", 1, true) then did = paid > 0 and 9 or gear and 10 or 8
                elseif said:find("Listing", 1, true) then did = 12
                elseif said:find("Looking up", 1, true) then did = 3
                else did = random(2) end
            end
            log[#log + 1] = did
            local offered = select(2, addon.Flip.State())
            local confirms = Count("confirm")
            if did == 1 then addon.Flip.Buy({ id = 100, buyMax = 743, want = 8, budget = 50000, sellAt = 900 })
            elseif did == 2 then addon.Flip.Sell({ id = 100, count = 2 })
            elseif did <= 5 then
                live, full = {}, random(3) > 1
                for i = 1, random(0, 4) do
                    live[i] = { random(300, 1100), gear and i or random(5), own = random(4) == 1, link = random(2) == 1 and "[item100]" or "[other]" }
                end
                if gear then Fire("ITEM_SEARCH_RESULTS_UPDATED", { itemID = 100 }) else Fire("COMMODITY_SEARCH_RESULTS_UPDATED", 100) end
            elseif did <= 7 then
                clock = clock + 1
                addon.ExactMoney = function(copper) return tostring(copper) end
                local label = select(2, addon.Flip.State())
                addon.Flip.Click()
                if Orders() > before then
                    assert(label and Orders() == before + 1, "one click, one order")
                    shown = tonumber(label:match("(%d+)$"))
                    local bid = select(2, Count("bid"))
                    if Count("bid") > 0 and label:match("^Buy") then assert(bid[3] == shown) end
                end
            elseif did == 8 then
                local quote = random(300, 6000)
                Fire("COMMODITY_PRICE_UPDATED", 1, quote)
                if Count("confirm") > confirms then assert(quote <= shown, "paid more than shown") paid = quote end
            elseif did == 9 then
                -- The game reports a purchase only when one was made: ours, if it was confirmed.
                local spent = FGAAuctionMasterDB.flipSpent.us114 or 0
                if paid > 0 then
                    Fire("COMMODITY_PURCHASE_SUCCEEDED")
                    local more = (FGAAuctionMasterDB.flipSpent.us114 or 0) - spent
                    assert(more == 0 or more == paid, "counted what it didn't pay")
                    if more > 0 then bought = bought + 1 end
                    paid = 0
                end
            elseif did == 10 then
                local bid = select(2, Count("bid"))
                if bid then Fire("AUCTION_HOUSE_PURCHASE_COMPLETED", bid[2]) end
            elseif did == 11 then Fire(({ "AUCTION_HOUSE_SHOW_ERROR", "COMMODITY_PURCHASE_FAILED", "AUCTION_HOUSE_POST_ERROR" })[random(3)])
            elseif did == 12 then
                Fire("AUCTION_HOUSE_AUCTION_CREATED")
                if addon.Flip.State():find("^Listed") then listed = listed + 1 end
            elseif did == 13 then
                ready = random(3) > 1
                pump(({ 0.3, 1, 6, 12 })[random(4)])
                ready = true
                local now = select(2, addon.Flip.State())
                if offered then assert(now == offered, "an offer changed by itself") waited = waited + 1 end
            elseif random(4) == 1 then Fire("AUCTION_HOUSE_CLOSED") Fire("AUCTION_HOUSE_SHOW") end
            assert(did == 6 or did == 7 or Orders() == before, "ordered without a click")
            local spent = FGAAuctionMasterDB.flipSpent.us114 or 0
            assert(not limit or spent <= limit, "over the limit")
            assert(addon.Flip.State() ~= "", "nothing said")
        end
        pump()
        local text, label, _, stoppable = addon.Flip.State()
        assert(text == addon.Flip.HINT or stoppable, "stuck: " .. tostring(text) .. table.concat(log, " "))
        addon.Flip.Stop()
        assert(addon.Flip.State() == addon.Flip.HINT)
    end
    assert(bought > 100 and listed > 100 and waited > 100, string.format("too little tried: %d, %d, %d", bought, listed, waited)) -- else this test proves nothing
    C_AuctionHouse.HasFullCommoditySearchResults, C_AuctionHouse.HasFullItemSearchResults = hasFull, hasFullItems
end)

if failed > 0 then
    print(failed .. " test(s) failed")
    os.exit(1)
end
print("All tests passed")
