-- Tests of the fga-auctionmaster addon outside the game: loads it with stand-ins for WoW's frames and item
-- functions and small made-up price data, then checks the advice and the window.
-- Run from the repository's top folder: lua tests/test_fga_auctionmaster.lua
local root = arg[1] or "fga-auctionmaster"
unpack = unpack or table.unpack

local now = 1000000000
time = function() return now end

-- Timers run when a test calls pump.
local timers = {}
C_Timer = { After = function(_, fn) timers[#timers + 1] = fn end }
local function pump()
    for _ = 1, 200 do
        if #timers == 0 then return end
        local due = timers
        timers = {}
        for _, fn in ipairs(due) do fn() end
    end
    error("timers never stop")
end

-- Frames. An unknown method is an error, so a mistyped one is noticed.
local frames, Methods = {}, {}
function Methods:SetScript(event, fn) self.scripts[event] = fn end
function Methods:HookScript(event, fn) self.scripts[event] = fn end
function Methods:RegisterEvent(event) self.events[event] = true end
function Methods:SetText(text) self.text = text end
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
        "SetChecked", "LockHighlight", "UnlockHighlight", "SetOwner", "SetHyperlink", "StartMoving" }) do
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
    for _, name in ipairs({ "Data", "Advice", "UI" }) do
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

if failed > 0 then
    print(failed .. " test(s) failed")
    os.exit(1)
end
print("All tests passed")
