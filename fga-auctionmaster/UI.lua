local ADDON_NAME, AMT = ...
local Data, Advice = AMT.Data, AMT.Advice

local VISIBLE = 14
local ROW_HEIGHT = 24
local SHARES = { 10, 25, 50, 100 } -- percent of your gold to spend on one item
local PREFIX = "|cffffd100FGA AuctionMaster:|r "

local db
local frame, rowFrames, status, footer, empty, headers, tabs, budgetButton
local tab, rows, message, tooDear, unknown, offset = "buy", {}, nil, 0, 0, 0

-- Texts ---------------------------------------------------------------------------------------

local function Money(copper)
    if not copper then return "|cff888888-|r" end
    copper = math.floor(copper)
    local g, s, c = math.floor(copper / 10000), math.floor(copper / 100) % 100, copper % 100
    if g >= 100 then return string.format("%d|cffffd700g|r", g) end
    if g > 0 then return string.format("%d|cffffd700g|r %02d|cffc7c7cfs|r", g, s) end
    if s > 0 then return string.format("%d|cffc7c7cfs|r %02d|cffeda55fc|r", s, c) end
    return string.format("%d|cffeda55fc|r", c)
end
AMT.Money = Money

local function Ago(seconds)
    if not seconds then return "?" end
    if seconds < 3600 then return string.format("%d min ago", math.floor(seconds / 60)) end
    if seconds < 172800 then return string.format("%d h ago", math.floor(seconds / 3600)) end
    return string.format("%d days ago", math.floor(seconds / 86400))
end

local function ItemInfo(id)
    local getInfo = C_Item and C_Item.GetItemInfo or GetItemInfo
    if not getInfo then return nil end
    return getInfo(id) -- also asks the server for it when the game doesn't have it yet
end

local function Icon(id)
    local getIcon = C_Item and C_Item.GetItemIconByID or GetItemIcon
    return getIcon and getIcon(id)
end

local ACTIONS = {
    now = "|cff44ff44Sell now|r",
    sell = "|cffa0ff60Sell|r",
    vendor = "|cffffff66Vendor it|r",
    wait = "|cffff9933Wait|r",
    unknown = "|cff888888No price|r",
}

-- What you bought -----------------------------------------------------------------------------

local function Bought()
    local key = Data.house or "?"
    db.bought[key] = db.bought[key] or {}
    return db.bought[key]
end

-- What is in the bags and can be sold: { [itemId] = count }.
local function BagItems()
    local counts = {}
    if not (C_Container and C_Container.GetContainerNumSlots) then return counts end
    for bag = 0, NUM_TOTAL_EQUIPPED_BAG_SLOTS or NUM_BAG_SLOTS or 4 do
        for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
            local info = C_Container.GetContainerItemInfo(bag, slot)
            if info and info.itemID and not info.isBound then
                counts[info.itemID] = (counts[info.itemID] or 0) + (info.stackCount or 1)
            end
        end
    end
    return counts
end

-- Window --------------------------------------------------------------------------------------

local BUY_COLUMNS = { { "Cheapest", 96 }, { "Pay up to", 96 }, { "Buy", 56 }, { "Sell at", 96 }, { "Profit", 96 } }
local SELL_COLUMNS = { { "Cheapest", 96 }, { "List at", 96 }, { "Have", 56 }, { "Worth", 96 }, { "Do this", 96 } }

local function Render()
    if not frame then return end
    offset = math.max(0, math.min(offset, #rows - VISIBLE))
    for i, column in ipairs(tab == "buy" and BUY_COLUMNS or SELL_COLUMNS) do headers[i]:SetText(column[1]) end
    local bought = Bought()
    for i, f in ipairs(rowFrames) do
        local row = rows[i + offset]
        f.row = row
        if row then
            local name, link = ItemInfo(row.id)
            f.link = link
            f.icon:SetTexture(Icon(row.id))
            f.name:SetText(link and link:gsub("[%[%]]", "") or name or ("item " .. row.id .. " (loading)"))
            local cells
            if tab == "buy" then
                cells = { Money(row.price), Money(row.buyMax), tostring(row.count),
                    Money(row.sellAt) .. (row.vendor and " |cffffff66vendor|r" or ""), "|cff44ff44+|r" .. Money(row.profit) }
                f.button:SetText(bought[row.id] and "Noted" or "Bought")
                f.button:SetEnabled(not bought[row.id])
                f.button:Show()
            else
                cells = { Money(row.now), Money(row.price), tostring(row.count),
                    Money(row.action ~= "unknown" and row.worth or nil), ACTIONS[row.action] }
                f.button:SetText("Sold")
                f.button:SetEnabled(true)
                if row.bought then f.button:Show() else f.button:Hide() end
            end
            for c, text in ipairs(cells) do f.cells[c]:SetText(text) end
            f:Show()
        else
            f:Hide()
        end
    end
    if #rows == 0 then empty:SetText(message or "") empty:Show() else empty:Hide() end

    local age = Data.Age()
    status:SetText(age and ("Market data: " .. Ago(age)) or "|cffff5555No market data|r")
    local parts = {}
    if #rows > 0 then
        parts[1] = string.format("%d-%d of %d", offset + 1, math.min(#rows, offset + VISIBLE), #rows)
            .. (#rows > VISIBLE and ", scroll for more" or "")
    end
    if tab == "buy" and tooDear > 0 then parts[#parts + 1] = string.format("%d cost more than your limit per item", tooDear) end
    if tab == "sell" and unknown > 0 then parts[#parts + 1] = string.format("%d items without price data left out", unknown) end
    footer:SetText(table.concat(parts, ".  "))
    budgetButton:SetText(string.format("Spend up to %d%% per item", db.share))
    if tab == "buy" then budgetButton:Show() else budgetButton:Hide() end
    for key, button in pairs(tabs) do
        if key == tab then button:LockHighlight() else button:UnlockHighlight() end
    end
end

local function RefreshSell()
    local bought = Bought()
    local counts, noted = BagItems(), {}
    rows, unknown = {}, 0
    for id, note in pairs(bought) do noted[id] = note end
    for id, count in pairs(counts) do
        local row = Advice.Sell(id, count, noted[id]) or (noted[id] and Advice.Unpriced(id, count, noted[id]))
        if row then rows[#rows + 1] = row else unknown = unknown + 1 end
        noted[id] = nil
    end
    -- Bought but not in the bags: still in the mail, the bank or listed.
    for id, note in pairs(noted) do
        local row = Advice.Sell(id, note.count, note) or Advice.Unpriced(id, note.count, note)
        row.away = true
        rows[#rows + 1] = row
    end
    Advice.SortSell(rows)
    message = "Nothing in your bags can be sold on the auction house."
    Render()
end

function AMT.Refresh()
    if not (frame and frame:IsShown()) then return end
    local ready, why = Data.Ready()
    if not ready then
        rows, message, tooDear, unknown = {}, why, 0, 0
        Render()
        if Data.NeedsRead() then Data.Read(AMT.Refresh) end
        return
    end
    if tab == "sell" then
        RefreshSell()
        return
    end
    if #rows == 0 then message = "Looking for bargains..." end
    Render()
    Advice.FindBuys((GetMoney() or 0) * db.share / 100, function(found, dear)
        if tab ~= "buy" then return end
        rows, tooDear = found, dear
        if dear > 0 and db.share >= SHARES[#SHARES] then
            message = "Nothing worth buying costs less than the gold you have."
        elseif dear > 0 then
            message = "Nothing worth buying costs less than your limit per item.\nRaise the limit with the Spend up to button."
        else
            message = "Nothing is cheap enough to resell safely right now.\nScan the auction house with AuctionMaster and this list updates."
        end
        Render()
    end)
end

-- One refresh for a burst of events (item names arriving, bags changing, a scan).
local waiting = false
local function RefreshSoon()
    if waiting or not (frame and frame:IsShown()) then return end
    waiting = true
    C_Timer.After(0.5, function()
        waiting = false
        AMT.Refresh()
    end)
end

-- Item names and links arriving on What to buy: only the texts change, so don't search again.
local rendering = false
local function RenderSoon()
    if rendering or not (frame and frame:IsShown()) then return end
    rendering = true
    C_Timer.After(0.2, function()
        rendering = false
        Render()
    end)
end

local function Tooltip(self)
    local row = self.row
    if not row then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    AMT.quiet = true -- the lines below say more than the ones for every item tooltip
    if self.link then GameTooltip:SetHyperlink(self.link) else GameTooltip:SetText("item " .. row.id) end
    AMT.quiet = false
    GameTooltip:AddLine(" ")
    local plan = row.plan
    if tab == "buy" then
        if row.vendor then
            GameTooltip:AddLine(string.format("1. Buy every one listed at %s or less.", Money(row.buyMax)), 1, 0.82, 0, true)
            GameTooltip:AddLine(string.format("2. Sell them to any vendor for %s each.", Money(row.sellAt)), 1, 0.82, 0, true)
        else
            GameTooltip:AddLine(string.format("1. Buy up to %d, paying at most %s each.", row.count, Money(row.buyMax)), 1, 0.82, 0, true)
            GameTooltip:AddLine(string.format("2. List them at about %s each, or more if the cheapest listing is higher.", Money(row.sellAt)), 1, 0.82, 0, true)
            GameTooltip:AddLine(string.format("3. Not sold after %d days? Take the going price.", Advice.HOLD_DAYS), 1, 0.82, 0, true)
        end
        GameTooltip:AddLine(string.format("The cheapest was %s, seen %s; %s listed in all. Not every one is at that price.", Money(row.price), Ago(row.age), row.listed or "?"), 1, 1, 1, true)
        GameTooltip:AddLine("Click Bought and When to sell keeps track of it.", 0.6, 0.6, 0.6, true)
    else
        GameTooltip:AddLine(row.why, 1, 0.82, 0, true)
        if row.bought then
            GameTooltip:AddLine(string.format("Bought %s for about %s each; you break even at %s.", Ago(AMT.Now() - row.bought.at),
                Money(row.bought.price), Money(math.ceil(row.bought.price / (row.action == "vendor" and 1 or 1 - Advice.CUT)))), 1, 1, 1, true)
        end
        if row.away then GameTooltip:AddLine("Not in your bags: check your mail, bank and auctions.", 1, 1, 1, true) end
        if row.slow then GameTooltip:AddLine("It sells slowly, so list only a few at a time.", 1, 0.6, 0.2, true) end
    end
    if plan then
        GameTooltip:AddLine(string.format("The cheapest listing was at %s or more on %d of the last %d days. About %.0f sell per day.",
            Money(plan.sellAt), plan.reached, plan.known, plan.sold), 1, 1, 1, true)
    end
    GameTooltip:AddLine("Shift-click links the item.", 0.6, 0.6, 0.6)
    GameTooltip:Show()
end

local function Cell(parent, width, x)
    local text = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    text:SetPoint("LEFT", parent, "LEFT", x, 0)
    text:SetSize(width, ROW_HEIGHT)
    text:SetJustifyH("RIGHT")
    return text
end

local function CreateRow(i)
    local f = CreateFrame("Button", nil, frame)
    f:SetSize(756, ROW_HEIGHT)
    f:SetPoint("TOPLEFT", frame, "TOPLEFT", 12, -84 - (i - 1) * ROW_HEIGHT)
    f:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
    f.icon = f:CreateTexture(nil, "ARTWORK")
    f.icon:SetSize(18, 18)
    f.icon:SetPoint("LEFT", f, "LEFT", 4, 0)
    f.name = Cell(f, 200, 28)
    f.name:SetJustifyH("LEFT")
    f.cells = {}
    local x = 228
    for c, column in ipairs(BUY_COLUMNS) do
        f.cells[c] = Cell(f, column[2] - 6, x)
        x = x + column[2]
    end
    f.button = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    f.button:SetSize(70, 20)
    f.button:SetPoint("RIGHT", f, "RIGHT", -6, 0)
    f.button:SetScript("OnClick", function()
        local row = f.row
        if not row then return end
        if tab == "buy" then
            Bought()[row.id] = { price = row.price, count = row.count, at = AMT.Now() }
            Render()
        else
            Bought()[row.id] = nil
            AMT.Refresh()
        end
    end)
    f:SetScript("OnEnter", Tooltip)
    f:SetScript("OnLeave", function() GameTooltip:Hide() end)
    f:SetScript("OnClick", function(self)
        if self.link and HandleModifiedItemClick then HandleModifiedItemClick(self.link) end
    end)
    return f
end

local function CreateWindow()
    frame = CreateFrame("Frame", "FGAAuctionMasterFrame", UIParent, "BasicFrameTemplateWithInset")
    frame:SetSize(780, 450)
    if db.point then
        frame:SetPoint(db.point, UIParent, db.relPoint, db.x, db.y)
    else
        frame:SetPoint("CENTER")
    end
    frame:SetFrameStrata("HIGH")
    frame:SetClampedToScreen(true)
    frame:SetMovable(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", frame.StartMoving)
    frame:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local point, _, relPoint, x, y = self:GetPoint()
        db.point, db.relPoint, db.x, db.y = point, relPoint, x, y
    end)
    frame:EnableMouseWheel(true)
    frame:SetScript("OnMouseWheel", function(_, delta)
        offset = offset - delta * 3
        Render()
    end)
    frame:Hide()
    frame:SetScript("OnShow", AMT.Refresh)
    table.insert(UISpecialFrames, "FGAAuctionMasterFrame") -- Escape closes it
    if frame.TitleText then frame.TitleText:SetText("FGA AuctionMaster") end

    tabs = {}
    for i, info in ipairs({ { "buy", "What to buy" }, { "sell", "When to sell" } }) do
        local button = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
        button:SetSize(120, 24)
        button:SetPoint("TOPLEFT", frame, "TOPLEFT", 14 + (i - 1) * 124, -32)
        button:SetText(info[2])
        button:SetScript("OnClick", function()
            tab, rows, offset = info[1], {}, 0
            AMT.Refresh()
        end)
        tabs[info[1]] = button
    end

    budgetButton = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
    budgetButton:SetSize(170, 24)
    budgetButton:SetPoint("TOPLEFT", frame, "TOPLEFT", 270, -32)
    budgetButton:SetScript("OnClick", function()
        local at = 1
        for i, share in ipairs(SHARES) do if share == db.share then at = i end end
        db.share = SHARES[at % #SHARES + 1]
        AMT.Refresh()
    end)
    budgetButton:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
        GameTooltip:SetText("How much of your gold to put into one item")
        GameTooltip:AddLine("Some buys lose money, so spread it out. Click to change.", 1, 1, 1, true)
        GameTooltip:Show()
    end)
    budgetButton:SetScript("OnLeave", function() GameTooltip:Hide() end)

    status = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    status:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -16, -38)

    headers = {}
    local itemHeader = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    itemHeader:SetPoint("TOPLEFT", frame, "TOPLEFT", 40, -66)
    itemHeader:SetText("Item")
    local x = 240
    for c, column in ipairs(BUY_COLUMNS) do
        local header = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        header:SetPoint("TOPLEFT", frame, "TOPLEFT", x, -66)
        header:SetWidth(column[2] - 6)
        header:SetJustifyH("RIGHT")
        headers[c] = header
        x = x + column[2]
    end

    rowFrames = {}
    for i = 1, VISIBLE do rowFrames[i] = CreateRow(i) end

    empty = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    empty:SetPoint("CENTER", frame, "CENTER", 0, 0)
    empty:SetWidth(640)

    footer = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    footer:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 16, 10)

    local auto = CreateFrame("CheckButton", nil, frame, "UICheckButtonTemplate")
    auto:SetSize(22, 22)
    auto:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -170, 4)
    auto:SetChecked(db.auto)
    auto:SetScript("OnClick", function(self) db.auto = self:GetChecked() and true or false end)
    local label = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    label:SetPoint("LEFT", auto, "RIGHT", 2, 0)
    label:SetText("Open at the auction house")
end

function AMT.Open(which)
    if not db then return end
    if not frame then CreateWindow() end
    if which and which ~= tab then tab, rows, offset = which, {}, 0 end
    if frame:IsShown() then AMT.Refresh() else frame:Show() end
end

-- Global for the game's addon menu (AddonCompartmentFunc in the .toc).
function FGAAuctionMaster_Toggle()
    if frame and frame:IsShown() then frame:Hide() else AMT.Open() end
end

-- Item tooltips -------------------------------------------------------------------------------

local shown = {}
local function AddItemLines(tooltip, id)
    if shown[tooltip] or AMT.quiet or not id or not Data.Ready() then return end
    local plan = Advice.Plan(id)
    if not plan then return end
    shown[tooltip] = true
    local vendor = Advice.VendorPrice(id)
    if vendor and vendor >= plan.sellAt * (1 - Advice.CUT) then
        tooltip:AddLine(string.format("FGA: a vendor pays %s, more than reselling would", Money(vendor)), 1, 0.82, 0)
    elseif plan.safe then
        tooltip:AddLine(string.format("FGA: pay up to %s, sell at %s", Money(plan.buyMax), Money(plan.sellAt)), 1, 0.82, 0)
    else
        tooltip:AddLine(string.format("FGA: sell at %s. Risky to resell: %s", Money(plan.sellAt),
            plan.sells and "its price jumps around" or "it sells slowly"), 1, 0.82, 0)
    end
    tooltip:Show()
end

local function HookTooltips()
    for _, tooltip in ipairs({ GameTooltip, ItemRefTooltip }) do
        pcall(tooltip.HookScript, tooltip, "OnTooltipCleared", function(self) shown[self] = nil end)
        -- Clients have one of these two ways to follow item tooltips; the unknown one raises an error.
        pcall(tooltip.HookScript, tooltip, "OnTooltipSetItem", function(self)
            local _, link = self:GetItem()
            AddItemLines(self, link and tonumber(link:match("item:(%d+)")))
        end)
    end
    if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
        TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tooltip, data)
            if tooltip == GameTooltip or tooltip == ItemRefTooltip then AddItemLines(tooltip, data and data.id) end
        end)
    end
end

-- Events --------------------------------------------------------------------------------------

local events = CreateFrame("Frame")
for _, event in ipairs({ "ADDON_LOADED", "PLAYER_ENTERING_WORLD", "AUCTION_HOUSE_SHOW", "AUCTION_HOUSE_CLOSED",
        "BAG_UPDATE_DELAYED", "GET_ITEM_INFO_RECEIVED" }) do
    pcall(events.RegisterEvent, events, event)
end
local openedHere = false
events:SetScript("OnEvent", function(_, event, name, success)
    if event == "ADDON_LOADED" and name == ADDON_NAME then
        FGAAuctionMasterDB = type(FGAAuctionMasterDB) == "table" and FGAAuctionMasterDB or {}
        db = FGAAuctionMasterDB
        db.share = tonumber(db.share) or 25
        if db.auto == nil then db.auto = true end
        db.bought = type(db.bought) == "table" and db.bought or {}
        HookTooltips()
        local api = AuctionMaster and AuctionMaster.API
        if api and api.AddDataChangeListener then api.AddDataChangeListener(RefreshSoon) end
    elseif event == "PLAYER_ENTERING_WORLD" then
        -- After the loading screen, so the first look and the tooltips don't have to wait.
        C_Timer.After(5, function() Data.Read(AMT.Refresh) end)
    elseif event == "AUCTION_HOUSE_SHOW" then
        if db and db.auto and not (frame and frame:IsShown()) then
            openedHere = true
            AMT.Open()
        end
    elseif event == "AUCTION_HOUSE_CLOSED" then
        if openedHere and frame then frame:Hide() end
        openedHere = false
    -- Not after a failure: the refresh would ask for the same unknown item again, for ever.
    elseif event == "GET_ITEM_INFO_RECEIVED" and success then
        if tab == "buy" then RenderSoon() else RefreshSoon() end
    elseif event == "BAG_UPDATE_DELAYED" and tab == "sell" then
        RefreshSoon()
    end
end)

SLASH_FGAAUCTIONMASTER1 = "/fgam"
SlashCmdList["FGAAUCTIONMASTER"] = function(text)
    local command = (text or ""):lower():match("^%s*(%S*)")
    if command == "" then
        FGAAuctionMaster_Toggle()
    elseif command == "buy" or command == "sell" then
        AMT.Open(command)
    else
        print(PREFIX .. "/fgam opens the window; /fgam buy: what to buy; /fgam sell: when to sell what you have.")
    end
end
