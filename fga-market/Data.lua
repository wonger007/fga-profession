local _, FGA = ...

-- Prices from Better Price Tracker's recorder, which writes them into the addon
-- Darnast_BPTData, whose global is only read here, never changed:
--   prices       hour -> 64 texts of ",item:price:units,"; the price is the average of the cheapest 15% of units
--   daily        item -> its price of each day up to the day "last", with a comma after each, empty if unknown
--   salesMarket  hour -> 64 texts of ",item:sold," (estimated)
--                (0 when none sold; an item missing in an hour wasn't followed, so its sales are unknown)
--   salesItem    item -> { "hour:sold:surely sold:listed,", ... }, more exact, for a few items; the first text holds
--                the last 30 days, the others what is older
-- An item is in text number item % 64 + 1. Hours and days count from 1970, in UTC.
FGA.Data = {}
local Data = FGA.Data

local SCHEMA = 1
local HOUR, DAY = 3600, 86400
Data.MAX_AGE = 2 * DAY     -- older prices say nothing about now
Data.LATE = 3 * HOUR       -- the recorder has new ones every hour, so by now it isn't running
Data.MIN_SALES_HOURS = 6   -- hours of sales to say how many sell in a day
local REGIONS = { "us", nil, "eu" }

local data, newest       -- the recorder's table for your auction house, and its newest full hour
local prices = {}        -- [itemId] = { price, units } at that hour
local days = {}          -- [itemId] = { its days, how many of them are known }
local soldPerDay = {}    -- [itemId] = how many sell in a day, false if unknown
local looked = false

-- The auction house by rule set and faction, as the recorder numbers them.
local HOUSES = {
    [14] = { Alliance = 110, Horde = 113 }, -- PvP
    [15] = { Alliance = 111, Horde = 114 }, -- Normal
    [16] = { Alliance = 119, Horde = 120 }, -- Roleplay
    [18] = { Alliance = 123, Horde = 124 }, -- Roleplay PvP
}

local function Now()
    return FGA.clock and FGA.clock() or time()
end
FGA.Now = Now

function Data.HouseId()
    local ruleSet = C_GameRules and C_GameRules.GetCurrentGameModeRecordID and C_GameRules.GetCurrentGameModeRecordID()
    local houses = HOUSES[ruleSet or 0]
    return houses and houses[UnitFactionGroup("player") or ""] or nil
end

local function IsCount(value) return type(value) == "number" and value >= 0 and value % 1 == 0 end

-- Look at the recorder's table once. The game can't read a newer file before the next /reload.
local function Look()
    if looked then return end
    local id = Data.HouseId()
    if not id then return end -- too early at login
    looked = true
    local found = Darnast_BPTData
    if found == nil then return end
    if type(found) ~= "table" or found.schema ~= SCHEMA or type(found.region) ~= "string" or type(found.prices) ~= "table" then
        Data.problem = "Better Price Tracker's data has a new format. FGA Market needs an update to read it."
        return
    end
    local region = REGIONS[GetCurrentRegion and GetCurrentRegion() or 0]
    if found.house ~= id or (region and found.region ~= region) then
        Data.problem = "The Better Price Tracker recorder follows another auction house. Choose yours with Change market in its tray menu, then /reload."
        return
    end
    for hour, entry in pairs(found.prices) do
        if IsCount(hour) and type(entry) == "table" and entry.full == 1 and type(entry.rows) == "table"
                and hour * HOUR <= Now() + HOUR and hour > (newest or 0) then
            newest = hour
        end
    end
    if not newest then
        Data.problem = "Better Price Tracker has no prices yet. Leave its recorder running, then /reload."
        return
    end
    for _, text in pairs(found.prices[newest].rows) do
        for item, price, units in tostring(text):gmatch("(%d+):(%d+):?(%d*)") do
            price = tonumber(price)
            if price > 0 then prices[tonumber(item)] = { price = price, units = tonumber(units) } end
        end
    end
    data = found
    Data.house = found.region .. id
end

-- Seconds since the newest prices, nil without any.
function Data.Age()
    Look()
    return data and math.max(0, Now() - newest * HOUR) or nil
end

-- Whether there are prices to work with; else why not.
function Data.Ready()
    local age = Data.Age()
    if not age then
        return false, Data.problem or "No market data yet. Start Better Price Tracker's recorder, enable the addon Better Price Tracker - Local Data, then restart WoW."
    end
    if age > Data.MAX_AGE then
        return false, "Better Price Tracker's prices are over two days old. Start its recorder, wait for its next prices, then /reload."
    end
    return true
end

function Data.Ids()
    local ids = {}
    for id in pairs(Data.Ready() and prices or {}) do ids[#ids + 1] = id end
    table.sort(ids)
    return ids
end

-- The price now, how many are listed, and its age in seconds. Nil when it isn't listed.
function Data.Current(id)
    local item = Data.Ready() and prices[id]
    if item then return item.price, item.units, Data.Age() end
    return nil
end

-- The price of each day, latest first, as { [day] = copper } with day 1 for yesterday, and the days covered.
function Data.Days(id)
    if not Data.Ready() then return {}, 0 end
    if days[id] then return days[id][1], days[id][2] end
    local result, covered, daily = {}, 0, data.daily
    local text = type(daily) == "table" and IsCount(daily.last) and type(daily.items) == "table" and daily.items[id]
    if type(text) == "string" then
        local _, count = text:gsub(",", "")
        local today, at = math.floor(Now() / DAY), 0
        for field in text:gmatch("([^,]*),") do
            at = at + 1
            local day = today - (daily.last - count + at)
            local price = tonumber(field)
            if price and price > 0 and day >= 1 then
                result[day] = price
                covered = math.max(covered, day)
            end
        end
    end
    days[id] = { result, covered }
    return result, covered
end

-- How many hours of sales the recorder has of the last week, up to what is enough.
function Data.SalesHours()
    if not Data.Ready() then return 0 end
    local hours = 0
    for hour in pairs(type(data.salesMarket) == "table" and data.salesMarket or {}) do
        if IsCount(hour) and hour > newest - 7 * 24 then hours = hours + 1 end
    end
    return math.min(hours, Data.MIN_SALES_HOURS)
end

local function CountSales(id)
    local from, sold = newest - 7 * 24, {}
    for hour, texts in pairs(type(data.salesMarket) == "table" and data.salesMarket or {}) do
        local text = IsCount(hour) and hour > from and type(texts) == "table" and texts[id % 64 + 1]
        sold[hour] = type(text) == "string" and tonumber(text:match("," .. id .. ":(%d+),")) or nil
    end
    local item = type(data.salesItem) == "table" and data.salesItem[id]
    if type(item) == "table" and type(item[1]) == "string" then
        for hour, count in item[1]:gmatch("(%d+):(%d*):%d*:%d*,") do
            hour = tonumber(hour)
            if hour > from then sold[hour] = tonumber(count) end -- a gap there is a gap
        end
    end
    local total, hours = 0, 0
    for _, count in pairs(sold) do total, hours = total + count, hours + 1 end
    return hours >= Data.MIN_SALES_HOURS and total / hours * 24 or nil
end

-- How many sell in a day, from the last week's hours; nil while too few are known.
function Data.SoldPerDay(id)
    if not Data.Ready() then return nil end
    if soldPerDay[id] == nil then soldPerDay[id] = CountSales(id) or false end
    return soldPerDay[id] or nil
end
