local _, FGA = ...

-- What to buy, the most to pay, and when to sell. The numbers were chosen by replaying the rules
-- on 18 days of prices, up to 2026-12-23, from the addon's earlier price source (AuctionMaster).
FGA.Advice = {}
local Advice = FGA.Advice
local Data = FGA.Data

Advice.CUT = 0.05          -- the auction house's share of a sale
Advice.SELL_SHARE = 0.9    -- sell a little under the usual price: it is reached sooner and more often
Advice.MIN_PROFIT = 0.15   -- the least profit after the cut, as a share of what you pay
Advice.TOO_CHEAP = 0.5     -- cheaper than this share of the sell price: more often a falling price than a bargain
Advice.HIGH = 1.1          -- this far over usual, prices mostly fell within the week
Advice.MIN_SOLD = 3        -- sales per day
Advice.SUPPLY_DAYS = 3     -- days in which all that is listed sells, or yours waits too long among them
Advice.MIN_DAYS = 10       -- days of prices
Advice.DAY_SHARE = 0.25    -- buy at most this share of a day's sales, so you can sell it all again
Advice.HOLD_DAYS = 7       -- how long to wait for the sell price

local function Quantile(sorted, share)
    return sorted[math.floor(share * (#sorted - 1) + 0.5) + 1]
end

local function Median(values)
    local n = #values
    return (values[math.floor((n + 1) / 2)] + values[math.ceil((n + 1) / 2)]) / 2
end

-- What to list something for that usually costs so much, and the most to pay for it.
local function Bounds(usual)
    local sellAt = math.floor(usual * Advice.SELL_SHARE)
    return sellAt, math.floor(sellAt * (1 - Advice.CUT) / (1 + Advice.MIN_PROFIT))
end

local plans = {}

-- One item's prices to act on, nil without enough days:
--   usual     the lower of the last week's and the whole period's median, so a fading price counts as it is now
--   sellAt    what to list it for; buyMax the most to pay for it
--   reached   days of known on which the price was at sellAt or more
--   safe      sells often enough, and its price doesn't jump around
function Advice.Plan(id)
    if plans[id] ~= nil then return plans[id] or nil end
    plans[id] = false
    local days, last = Data.Days(id)
    local sold = Data.SoldPerDay(id)
    local _, listed = Data.Current(id)
    local all, week = {}, {}
    for day = 1, last do
        if days[day] then
            all[#all + 1] = days[day]
            if day <= 7 then week[#week + 1] = days[day] end
        end
    end
    if #all < Advice.MIN_DAYS or #week < 4 then return nil end
    table.sort(all)
    table.sort(week)
    local usual = math.min(Median(all), Median(week))
    local sellAt, buyMax = Bounds(usual)
    if sellAt < 1 then return nil end
    local reached = 0
    for _, price in ipairs(all) do
        if price >= sellAt then reached = reached + 1 end
    end
    local plan = {
        id = id, usual = usual, sellAt = sellAt,
        buyMax = buyMax,
        reached = reached, known = #all, sold = sold, -- nil while it isn't known, never 0 for that
        sells = sold ~= nil and sold >= Advice.MIN_SOLD and (listed or 0) <= sold * Advice.SUPPLY_DAYS,
        steady = Quantile(all, 0.25) >= 0.6 * sellAt and Quantile(all, 0.75) <= 1.6 * sellAt,
    }
    plan.safe = plan.sells and plan.steady
    plans[id] = plan
    return plan
end

-- What a vendor pays for one, once the game has the item's data.
function Advice.VendorPrice(id)
    local getInfo = C_Item and C_Item.GetItemInfo or GetItemInfo
    local cached = not (C_Item and C_Item.IsItemDataCachedByID) or C_Item.IsItemDataCachedByID(id)
    local price = cached and getInfo and select(11, getInfo(id))
    return price and price > 0 and price or nil
end

-- Whether a price is low enough to buy at and sell on, at the auction house or to a vendor.
local function Resells(plan, price, vendor)
    -- A vendor only when it pays more than selling on, as Advice.Sell says later.
    return plan and plan.safe and price <= plan.buyMax and price >= plan.sellAt * Advice.TOO_CHEAP
        and plan.sellAt * (1 - Advice.CUT) > (vendor or 0) or false
end

local function Judge(plan, price, vendor, selling)
    if not selling and (Resells(plan, price, vendor) or (vendor and price < vendor)) then return "buy" end
    if vendor and vendor >= math.max(price, plan and plan.sellAt or 0) * (1 - Advice.CUT) then return "vendor" end
    if not plan then return nil end
    if price >= plan.usual * Advice.HIGH then return "now" end
    return price >= plan.sellAt and "sell" or "wait"
end

-- What to do with an item at its price now, as What to buy and When to sell have it: "buy", "vendor" (sell it to
-- one), "now", "sell" or "wait". Nil when it isn't known.
function Advice.Verdict(id)
    local price = Data.Current(id)
    return price and Judge(Advice.Plan(id), price, Advice.VendorPrice(id))
end

Advice.SAME_PRICE = 0.15 -- prices this close count as agreeing: the two sources measure them differently

-- What TSM, the less accurate one, makes of an item: its verdict and price, and whether each agrees (nil where one of
-- the two has none). Only to be shown, never to act on. How well it sells is only known from Better Price Tracker, so
-- that part is the same for both. With row, a row of When to sell, it is about selling and goes by what the row says to
-- do. Nil without TSM or its price.
function Advice.Opinion(id, row)
    local other, usual = FGA.Second.Prices(id)
    if not other then return nil end
    local price, plan, vendor = Data.Current(id), Advice.Plan(id), Advice.VendorPrice(id)
    local theirs
    if usual then
        local sellAt, buyMax = Bounds(usual)
        theirs = sellAt >= 1 and { usual = usual, sellAt = sellAt, buyMax = buyMax, safe = plan and plan.safe } or nil
    end
    local mine = price and Judge(plan, price, vendor)
    if row then mine = price and not row.held and row.action or nil end -- TSM doesn't know how long you held it
    local opinion = { verdict = Judge(theirs, other, vendor, row ~= nil), price = other }
    if mine and opinion.verdict then
        local function Side(verdict) return verdict == "now" and "sell" or verdict end -- both say to sell
        opinion.sameVerdict = Side(mine) == Side(opinion.verdict)
    end
    if price then opinion.samePrice = math.abs(other / price - 1) <= Advice.SAME_PRICE end
    return opinion
end

Advice.CONFIDENCE_DAYS = 30
-- How often a price was reached within a week, in percent, by the share of the 30 days before that it was at that or
-- more (rows: never, then in fifths) and by how far it is over the price now (columns: not at all, up to 15%, up to
-- 30%, more). From the recorder's daily prices of 5,980 items at one auction house, 2026-12-30.
local REACHED = {
    { 43, 36, 27, 15 },
    { 69, 58, 50, 37 },
    { 85, 73, 65, 53 },
    { 94, 80, 74, 63 },
    { 93, 83, 76, 68 },
    { 97, 84, 79, 71 },
}
local HIGH, MEDIUM = 84, 64

-- How far Better Price Tracker backs a price to sell at: "high", "medium" or "low"; on how many of how many days it was
-- at that or more; and what lowered it: "vendor" (one pays more), "cheap" (it is
-- worth more, also when the price is down for the moment) or "slow" (it sells slowly). Nil when it
-- doesn't know the item well enough.
function Advice.Confidence(id, price)
    local plan = Advice.Plan(id)
    if not plan then return nil end
    local now = Data.Current(id) or plan.usual
    local days, last = Data.Days(id)
    local reached, known = 0, 0
    for day = 1, math.min(last, Advice.CONFIDENCE_DAYS) do
        if days[day] then
            known = known + 1
            if days[day] >= price then reached = reached + 1 end
        end
    end
    if known < Advice.MIN_DAYS then return nil end
    local vendor = Advice.VendorPrice(id)
    if vendor and vendor >= price * (1 - Advice.CUT) then return "low", reached, known, "vendor" end
    if price < plan.usual * (1 - Advice.SAME_PRICE) then return "low", reached, known, "cheap" end
    local over, share = price / now, reached / known
    local chance = REACHED[reached == 0 and 1 or math.min(6, math.floor(share * 5) + 2)][over <= 1 and 1 or over <= 1.15 and 2 or over <= 1.3 and 3 or 4]
    local slow = plan.sold ~= nil and not plan.sells
    if share < 0.4 then chance = math.min(chance, HIGH - 1) end -- the price now may be a short spike
    if slow then chance = chance - 20 end -- one level lower
    return chance >= HIGH and "high" or chance >= MEDIUM and "medium" or "low", reached, known, slow and "slow" or nil
end

-- A row of What to buy, or nil. budget is the most to spend on one item, in copper. The second
-- value is true when only the budget rules it out.
function Advice.Buy(id, budget)
    local price, listed, age = Data.Current(id)
    if not price or price <= 0 then return nil end
    local plan = Advice.Plan(id)
    local vendor = Advice.VendorPrice(id)
    local row = { id = id, price = price, listed = listed, age = age }
    if Resells(plan, price, vendor) then
        row.sellAt, row.buyMax, row.back = plan.sellAt, plan.buyMax, plan.sellAt * (1 - Advice.CUT)
        row.count = math.min(listed or 1, math.max(1, math.floor(plan.sold * Advice.DAY_SHARE)))
        row.plan = plan
    elseif vendor and price < vendor then
        row.vendor, row.sellAt, row.buyMax, row.back = true, vendor, vendor - 1, vendor
        row.count = 1 -- how many are this cheap isn't known, so promise the profit of one
    else
        return nil
    end
    row.count = math.min(row.count, math.floor(budget / price))
    if row.count < 1 then return nil, true end
    row.profit = math.floor((row.back - price) * row.count)
    if row.profit < 1 then return nil end
    return row
end

local ORDER = { now = 1, sell = 2, vendor = 3, wait = 4, unknown = 5 }

-- What to do with an item you have: action "now", "sell", "vendor" or "wait", the price to list it
-- for, and why. bought is your note of buying it ({ price, at }) or nil. live is the cheapest listing if it was just
-- looked up, false when there is none. Nil without price data.
function Advice.Sell(id, count, bought, live)
    local plan = Advice.Plan(id)
    local vendor = Advice.VendorPrice(id)
    local price, _, age
    if live == nil then price, _, age = Data.Current(id) elseif live then price, age = live, 0 end
    local row = { id = id, count = count, now = price, age = age, plan = plan, bought = bought }
    if not plan then
        if not price then return nil end
        if vendor and vendor >= price * (1 - Advice.CUT) then
            row.action, row.price, row.why = "vendor", vendor, "A vendor pays more than the auction house would."
        else
            row.action, row.price, row.why = "sell", price, "Too few days of prices to know its usual price. This matches the price now."
        end
    elseif vendor and vendor >= math.max(price or 0, plan.sellAt) * (1 - Advice.CUT) then
        row.action, row.price, row.why = "vendor", vendor, "A vendor pays more than the auction house would."
    elseif not price then
        row.action, row.price, row.why = "sell", math.floor(plan.usual), "None listed at the last look: ask the usual price."
    elseif price >= plan.usual * Advice.HIGH then
        row.action, row.price = "now", price
        row.why = string.format("%.0f%% over its usual price. Prices this high mostly fell within a week.", (price / plan.usual - 1) * 100)
    elseif price >= plan.sellAt then
        row.action, row.price, row.why = "sell", price, "At about its usual price: a fair time to sell."
    else
        local held = bought and math.floor((FGA.Now() - bought.at) / 86400) or 0
        row.held = held >= Advice.HOLD_DAYS or nil
        if held >= Advice.HOLD_DAYS and vendor and vendor >= price * (1 - Advice.CUT) then
            row.action, row.price = "vendor", vendor
            row.why = string.format("Held for %d days without reaching the sell price, and a vendor now pays more than the going price.", held)
        elseif held >= Advice.HOLD_DAYS then
            row.action, row.price = "sell", price
            row.why = string.format("Held for %d days without reaching the sell price: take the going price and use the gold elsewhere.", held)
        else
            row.action, row.price = "wait", plan.sellAt
            row.why = string.format("%.0f%% under its usual price. Wait until the price now is at the price shown.", (1 - price / plan.usual) * 100)
        end
    end
    row.slow = row.action ~= "vendor" and plan ~= nil and plan.sold ~= nil and not plan.sells
    row.worth = math.floor(row.price * count * (row.action == "vendor" and 1 or 1 - Advice.CUT))
    row.order = ORDER[row.action]
    return row
end

-- The row of something you noted as bought that has no price now, so that it can still be cleared.
function Advice.Unpriced(id, count, bought)
    return { id = id, count = count, bought = bought, action = "unknown", order = ORDER.unknown, worth = 0,
        why = "No price is known for it right now. Click Sold once it is gone." }
end

function Advice.SortSell(rows)
    table.sort(rows, function(a, b)
        if a.order ~= b.order then return a.order < b.order end
        if a.worth ~= b.worth then return a.worth > b.worth end
        return a.id < b.id
    end)
end

local PER_FRAME = 400
local FRAME_MS = 8 -- and no longer than this, or the game stutters
local run = 0

-- Go through the whole auction house a piece at a time; done(rows, tooDear) gets the buys, best
-- total profit first, and how many your budget left out. A newer call stops an older one.
function Advice.FindBuys(budget, done)
    run = run + 1
    local mine, ids, at, rows, tooDear = run, Data.Ids(), 1, {}, 0
    local function tick()
        if mine ~= run then return end
        local started = debugprofilestop and debugprofilestop() or 0 -- in ms
        for _ = 1, PER_FRAME do
            if at > #ids then break end
            local row, dear = Advice.Buy(ids[at], budget)
            if row then rows[#rows + 1] = row elseif dear then tooDear = tooDear + 1 end
            at = at + 1
            if at % 10 == 0 and debugprofilestop and debugprofilestop() - started > FRAME_MS then break end
        end
        if at <= #ids then
            if C_Timer and C_Timer.After then C_Timer.After(0, tick) else tick() end
            return
        end
        table.sort(rows, function(a, b)
            if a.profit ~= b.profit then return a.profit > b.profit end
            return a.id < b.id
        end)
        done(rows, tooDear)
    end
    tick()
end
