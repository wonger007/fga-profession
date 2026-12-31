local _, AMT = ...

-- TradeSkillMaster (TSM), the second and less accurate opinion: only shown beside Better Price Tracker's prices,
-- never acted on. Its desktop app and the addons TradeSkillMaster and TradeSkillMaster_AppHelper fill it.
AMT.Second = {}
local Second = AMT.Second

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
