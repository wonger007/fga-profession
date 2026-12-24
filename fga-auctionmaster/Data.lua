local _, AMT = ...

-- Prices, from two places:
--   AuctionMaster's data addon (AuctionMasterData_US and so on): for every item of your auction
--     house the lowest price, the usual price, how many sell per day and up to 30 days of prices.
--     AuctionMaster loads it at login, keeps what it needs and clears the global, so it is read
--     here in between. Nothing in it is changed.
--   AuctionMaster.API: the cheapest listing from whichever is newer, that data or your own scan.
AMT.Data = {}
local Data = AMT.Data

local VERSION = 2 -- of the data format (VERSION in AuctionMaster's MarketData.lua); no other is read
local DAY = 86400
Data.MAX_AGE_NOW = 2 * DAY -- a cheapest listing older than this says nothing about now
Data.MAX_AGE = 14 * DAY    -- nor do the usual prices after this

-- The auction house by rule set and faction, as AuctionMaster's MarketData.lua has it.
local HOUSES = {
    [14] = { Alliance = 110, Horde = 113 }, -- PvP
    [15] = { Alliance = 111, Horde = 114 }, -- Normal
    [16] = { Alliance = 119, Horde = 120 }, -- Roleplay
    [18] = { Alliance = 123, Horde = 124 }, -- Roleplay PvP
}

local DIGITS = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/"
local VALUE = {}
for i = 1, #DIGITS do VALUE[DIGITS:byte(i)] = i - 1 end

-- A whole number in base 64; nil when the field is empty.
local function ToInteger(field)
    if not field or field == "" then return nil end
    local negative = field:byte(1) == 45 -- "-"
    local value = 0
    for i = negative and 2 or 1, #field do value = value * 64 + VALUE[field:byte(i)] end
    return negative and -value or value
end

-- A price or amount: below 10000 as it is, above that 4 digits and a power of ten.
local function ToAmount(field)
    local code = ToInteger(field)
    if not code or code < 10000 then return code end
    return ((code - 10000) % 9000 + 1000) * 10 ^ (math.floor((code - 10000) / 9000) + 1)
end
Data.ToInteger, Data.ToAmount = ToInteger, ToAmount

-- The fields of a line, empty ones as "".
local function Split(line)
    local fields = {}
    for field in (line .. ","):gmatch("([^,]*),") do fields[#fields + 1] = field end
    return fields
end

local source   -- { time, data, history } of your auction house: texts
local items    -- [itemId] = { price, count, median, sold, rate }, once read
local lines    -- [itemId] = its line of daily prices
local reading = false

function Data.HouseId()
    local ruleSet = C_GameRules and C_GameRules.GetCurrentGameModeRecordID and C_GameRules.GetCurrentGameModeRecordID()
    local houses = HOUSES[ruleSet or 0]
    return houses and houses[UnitFactionGroup("player") or ""] or nil
end

-- Keep this auction house's texts while the data addon's global is still there.
function Data.Grab()
    local data = AuctionMasterData
    if source or type(data) ~= "table" then return end
    if data.version ~= VERSION then
        Data.problem = "AuctionMaster's data has a new format. FGA AuctionMaster needs an update to read it."
        return
    end
    local id = Data.HouseId()
    local house = id and type(data.houses) == "table" and data.houses[id]
    if not house then
        Data.problem = "AuctionMaster has no data for this realm's auction house."
        return
    end
    source = { time = house.time, data = house.data, history = house.history or "" }
    Data.house = tostring(data.region) .. id
    Data.problem = nil
end

local function Now()
    return AMT.clock and AMT.clock() or time()
end
AMT.Now = Now

-- Seconds since the data was gathered, nil without data.
function Data.Age()
    return source and math.max(0, Now() - source.time) or nil
end

-- Whether there are prices to work with; else why not.
function Data.Ready()
    if not source then
        return false, Data.problem or "No market data yet. Install and enable the addon AuctionMaster: Data for your region, then /reload."
    end
    if Data.Age() > Data.MAX_AGE then
        return false, "AuctionMaster's data is over two weeks old. Update the addon AuctionMaster: Data, then /reload."
    end
    if not items then return false, "Reading prices..." end
    return true
end

-- Whether there are texts to read that are still of use.
function Data.NeedsRead()
    return source ~= nil and not items and Data.Age() <= Data.MAX_AGE
end

local PER_FRAME = 1500 -- lines, so that login doesn't stutter

local function Later(fn)
    if C_Timer and C_Timer.After then C_Timer.After(0, fn) else fn() end
end

-- Read the texts a piece at a time, then call done.
function Data.Read(done)
    if items then done() return end
    if reading or not Data.NeedsRead() then return end
    reading = true
    local newItems, newLines = {}, {}
    local function pass(text, each, after)
        local start, id = 1, 0
        local function tick()
            for _ = 1, PER_FRAME do
                if start > #text then after() return end
                local stop = text:find("\n", start, true) or (#text + 1)
                local line = text:sub(start, stop - 1)
                id = id + (ToInteger(line:match("^[^,]*")) or 0)
                each(id, line)
                start = stop + 1
            end
            Later(tick)
        end
        tick()
    end
    pass(source.data, function(id, line)
        local f = Split(line)
        local sold = ToAmount(f[5])
        newItems[id] = { price = ToAmount(f[2]), count = ToAmount(f[3]), median = ToAmount(f[4]),
            sold = sold and sold / 100 or 0, rate = ToInteger(f[6]) or 0 }
    end, function()
        pass(source.history, function(id, line) newLines[id] = line end, function()
            items, lines, reading = newItems, newLines, false
            source.data, source.history = nil, nil
            done()
        end)
    end)
end

function Data.Get(id)
    return items and items[id] or nil
end

function Data.Ids()
    local ids = {}
    for id in pairs(items or {}) do ids[#ids + 1] = id end
    table.sort(ids)
    return ids
end

-- The cheapest listing of each day, latest first, as { [day] = copper }; days without one are nil.
-- The second value is the number of days the line covers.
function Data.Days(id)
    local item, line = Data.Get(id), lines and lines[id]
    if not (item and item.median and line) then return {}, 0 end
    local days, fields = {}, Split(line)
    for i = 2, #fields do
        local percent = ToInteger(fields[i])
        if percent and percent > -100 then days[i - 1] = item.median * (100 + percent) / 100 end
    end
    return days, #fields - 1
end

-- Whether the game has the item's data. Gear without it can't be asked for by id, and asking for
-- thousands of items at once would flood the server, so then only the data's own price is used.
local function CanAsk(id)
    if not (C_Item and C_Item.GetItemInfoInstant and C_Item.IsItemDataCachedByID) then return true end
    local class = select(6, C_Item.GetItemInfoInstant(id))
    return (class ~= 2 and class ~= 4) or C_Item.IsItemDataCachedByID(id)
end

-- The cheapest listing now: price, how many are listed at any price, and its age in seconds. Nil
-- when unknown or older than two days.
function Data.Current(id)
    local api = AuctionMaster and AuctionMaster.API
    if api and api.GetLowestPrice and api.GetDataAge and CanAsk(id) then
        local key = "item:" .. id
        local price = api.GetLowestPrice(key)
        local age = price and api.GetDataAge(key)
        if price and age then
            if age > Data.MAX_AGE_NOW then return nil end
            return price, api.GetAvailableQuantity(key), age
        end
    end
    local item, age = Data.Get(id), Data.Age()
    if item and item.price and age <= Data.MAX_AGE_NOW then return item.price, item.count, age end
    return nil
end

-- AuctionMaster loads the data at login. The addon's own event comes while the global is set; the
-- hook runs right after the load, in case a client sends the event later.
local frame = CreateFrame("Frame")
frame:RegisterEvent("ADDON_LOADED")
frame:SetScript("OnEvent", function(_, _, name)
    if type(name) == "string" and name:match("^AuctionMasterData_") then Data.Grab() end
end)
if hooksecurefunc and C_AddOns and C_AddOns.LoadAddOn then
    hooksecurefunc(C_AddOns, "LoadAddOn", function(name)
        if type(name) == "string" and name:match("^AuctionMasterData_") then Data.Grab() end
    end)
end
