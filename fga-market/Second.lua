local _, FGA = ...

-- TradeSkillMaster (TSM), the second and less accurate opinion: only shown beside Better Price Tracker's prices,
-- never acted on. Its desktop app and the addons TradeSkillMaster and TradeSkillMaster_AppHelper fill it.
FGA.Second = {}
local Second = FGA.Second

local function Value(source, id)
    local api = type(TSM_API) == "table" and TSM_API.GetCustomPriceValue
    if type(api) ~= "function" then return nil end
    local ok, value = pcall(api, source, "i:" .. id) -- raises an error for what it doesn't know
    return ok and type(value) == "number" and value > 0 and value or nil
end

-- The cheapest listing and the market value of an item, nil for what it doesn't have.
function Second.Prices(id)
    return Value("DBMinBuyout", id), Value("DBMarket", id)
end

-- What TSM would list an item at, and how it gets there: "operation" by the Auctioning operation of the item's TSM
-- group, "market" the market value for an item without one. Nil and "minimum" when the cheapest listing is under the
-- operation's minimum, where TSM doesn't list by default; nil alone when it knows no price. The undercut, and other
-- choices for under the minimum or over the maximum, can't be asked for, so it is about that price.
function Second.ListPrice(id)
    local lowest, market = Second.Prices(id)
    local min, normal, max = Value("AuctioningOpMin", id), Value("AuctioningOpNormal", id), Value("AuctioningOpMax", id)
    if not (min and normal and max) then return market, market and "market" or nil end
    if not lowest then return math.max(normal, min), "operation" end
    if lowest < min then return nil, "minimum" end
    return math.max(math.min(lowest, max), min), "operation"
end
