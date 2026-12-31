local ADDON_NAME, AMT = ...
local Data, Advice, Flip = AMT.Data, AMT.Advice, AMT.Flip

local VISIBLE = 14
local ROW_HEIGHT = 24
local SHARES = { 10, 25, 50, 100 } -- percent of your gold to spend on one item
local PREFIX = "|cffffd100FGA Market:|r "

local db
local frame, rowFrames, status, footer, empty, headers, tsmHeader, tabs, budgetButton, panel, limitBox, limitParts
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

-- Every copper of it, for what is about to be paid or asked; Money leaves the small coins of big sums out.
function AMT.ExactMoney(copper)
    copper = math.floor(copper or 0)
    local g, s, c = math.floor(copper / 10000), math.floor(copper / 100) % 100, copper % 100
    local parts = {}
    if g > 0 then parts[1] = string.format("%d|cffffd700g|r", g) end
    if s > 0 then parts[#parts + 1] = string.format("%d|cffc7c7cfs|r", s) end
    if c > 0 or #parts == 0 then parts[#parts + 1] = string.format("%d|cffeda55fc|r", c) end
    return table.concat(parts, " ")
end

-- 21530 as 21,530
local function Thousands(number)
    local text = tostring(math.floor((number or 0) + 0.5))
    return (text:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
end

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

-- The most Flip may spend, in copper, nil for no limit. It counts what was spent since you last clicked Reset.
local function Spent() return db.flipSpent[Data.house or "?"] or 0 end
function Flip.Left() return db.flipLimit and db.flipLimit - Spent() end

-- "5" and "1.5" are gold, "2g 50s" is what it says. Copper, nil for no limit; false when it can't be read.
local function ParseMoney(text)
    text = text:lower():gsub("%s+", "")
    if text == "" or text == "none" or text == "nolimit" then return nil end
    local number = text:match("^%d+%.?%d*$")
    if number then return math.floor(tonumber(number) * 10000 + 0.5) end
    local rest, copper = text, 0
    for _, unit in ipairs({ { "g", 10000 }, { "s", 100 }, { "c", 1 } }) do
        local amount, after = rest:match("^(%d+)" .. unit[1] .. "(.*)$")
        if amount then copper, rest = copper + tonumber(amount) * unit[2], after end
    end
    return rest == "" and copper or false
end

local function LimitText()
    local limit = db.flipLimit
    if not limit then return "none" end
    local parts = {}
    for _, unit in ipairs({ { "g", 10000 }, { "s", 100 }, { "c", 1 } }) do
        local amount = math.floor(limit / unit[2])
        if amount > 0 then parts[#parts + 1] = string.format("%d%s", amount, unit[1]) end
        limit = limit - amount * unit[2]
    end
    return #parts > 0 and table.concat(parts, " ") or "0"
end

-- Add a purchase of Flip to the note, at the average price of all of them.
function Flip.OnBought(id, count, total)
    db.flipSpent[Data.house or "?"] = Spent() + total
    local note = Bought()[id]
    if note then total, count = total + note.price * note.count, count + note.count end
    Bought()[id] = { price = math.ceil(total / count), count = count, at = AMT.Now() }
end

function Flip.OnListed(id, count, price)
    local note = Bought()[id]
    local before = note and note.listed
    if before and before.price == price then count = count + before.count end
    if note then note.listed = { count = count, price = price, at = AMT.Now() } end
end

-- How many more of a row to buy, after those you noted lately, and what is left to spend on it.
local function StillToBuy(row)
    local note, budget = Bought()[row.id], (GetMoney() or 0) * db.share / 100
    local want = row.vendor and math.floor(budget / row.price) or row.count -- a vendor takes any number
    if note and not row.vendor and AMT.Now() - note.at < Advice.HOLD_DAYS * 86400 then
        want, budget = want - note.count, budget - note.price * note.count
    end
    return want, budget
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

local BUY_COLUMNS = { { "Price now", 96 }, { "Pay up to", 96 }, { "Buy", 56 }, { "Sell at", 96 }, { "Profit", 96 } }
local SELL_COLUMNS = { { "Price now", 96 }, { "List at", 96 }, { "Have", 56 }, { "Worth", 96 }, { "Do this", 96 } }

local TSM_WIDTH = 116 -- its column on When to sell; on What to buy the names get that room

local CONFIDENCE = { high = "|cff44ff44high|r", medium = "|cffffff66medium|r", low = "|cffff5555low|r" }

-- What TSM would list an item at, with how far Better Price Tracker backs that, for the column.
local function TSMPrice(id)
    local price, how = AMT.Second.ListPrice(id)
    if not price then return how == "minimum" and "|cff888888won't list|r" or "|cff888888-|r" end
    return Money(price) .. " " .. (CONFIDENCE[Advice.Confidence(id, price)] or "|cff888888?|r")
end

local function RenderFlip()
    if not frame then return end
    local text, label, usable, stoppable = Flip.State()
    panel.text:SetText(text)
    if label then
        panel.button:SetText(label)
        panel.button:SetEnabled(usable)
        panel.button:Show()
    else
        panel.button:Hide()
    end
    if stoppable then panel.stop:Show() else panel.stop:Hide() end
end

local function StatusText()
    local age = Data.Age()
    if not age then return "|cffff5555No market data|r" end
    local text = "Better Price Tracker: " .. Ago(age)
    return age > Data.LATE and "|cffff5555" .. text .. "|r" or text
end

local function Render()
    if not frame then return end
    offset = math.max(0, math.min(offset, #rows - VISIBLE))
    for i, column in ipairs(tab == "buy" and BUY_COLUMNS or SELL_COLUMNS) do headers[i]:SetText(column[1]) end
    if tab == "sell" then tsmHeader:Show() else tsmHeader:Hide() end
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
            f.name:SetWidth(tab == "buy" and 200 + TSM_WIDTH or 200)
            f.tsm:SetText(tab == "sell" and TSMPrice(row.id) or "")
            if tab == "buy" then
                cells = { Money(row.price), Money(row.buyMax), tostring(row.count),
                    Money(row.sellAt) .. (row.vendor and " |cffffff66vendor|r" or ""), "|cff44ff44+|r" .. Money(row.profit) }
                f.button:SetText(bought[row.id] and "Noted" or "Bought")
                f.button:SetEnabled(not bought[row.id])
                f.button:Show()
                f.flip:SetText("Flip")
                f.flip:SetEnabled(StillToBuy(row) > 0)
                f.flip:Show()
            else
                cells = { Money(row.now), Money(row.price), tostring(row.count),
                    Money(row.action ~= "unknown" and row.worth or nil), ACTIONS[row.action] }
                f.button:SetText("Sold")
                f.button:SetEnabled(true)
                if row.bought then f.button:Show() else f.button:Hide() end
                f.flip:SetText("List")
                f.flip:SetEnabled(true)
                if row.away or row.action == "vendor" or row.action == "unknown" then f.flip:Hide() else f.flip:Show() end
            end
            for c, text in ipairs(cells) do f.cells[c]:SetText(text) end
            f:Show()
        else
            f:Hide()
        end
    end
    if #rows == 0 then empty:SetText(message or "") empty:Show() else empty:Hide() end

    status:SetText(StatusText())
    local parts = {}
    if #rows > 0 then
        parts[1] = string.format("%d-%d of %d", offset + 1, math.min(#rows, offset + VISIBLE), #rows)
            .. (#rows > VISIBLE and ", scroll for more" or "")
    end
    if tab == "buy" and tooDear > 0 then parts[#parts + 1] = string.format("%d cost more than your limit per item", tooDear) end
    if tab == "buy" and (db.flipLimit or Spent() > 0) then
        parts[#parts + 1] = "Flip spent " .. AMT.ExactMoney(Spent()) .. (db.flipLimit and " of " .. AMT.ExactMoney(db.flipLimit) or "")
    end
    if tab == "sell" and unknown > 0 then parts[#parts + 1] = string.format("%d items without price data left out", unknown) end
    footer:SetText(table.concat(parts, ".  "))
    budgetButton:SetText(string.format("Spend up to %d%% per item", db.share))
    if tab == "buy" then budgetButton:Show() else budgetButton:Hide() end
    for _, part in ipairs(limitParts) do
        if tab == "buy" then part:Show() else part:Hide() end
    end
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
        elseif Data.SalesHours() < Data.MIN_SALES_HOURS then
            message = string.format("Better Price Tracker's recorder has %d of the %d hours of sales needed to say what sells well.\nLeave it running, then /reload.",
                Data.SalesHours(), Data.MIN_SALES_HOURS)
        else
            message = "Nothing is cheap enough to resell safely right now.\nPrices are new every hour while Better Price Tracker's recorder runs: /reload to read them."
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

-- A limit typed but not entered yet counts too.
local function TakeLimit()
    if limitBox and limitBox:HasFocus() then limitBox:ClearFocus() end
end

local VERDICTS = { buy = "buy", vendor = "sell it to a vendor", now = "sell now", sell = "sell", wait = "wait" }
local GREEN, RED, GREY, WHITE, YELLOW = { 0.1, 1, 0.1 }, { 1, 0.13, 0.13 }, { 0.6, 0.6, 0.6 }, { 1, 1, 1 }, { 1, 0.82, 0 }

local function Line(tooltip, left, right, color, leftColor)
    local l, r = leftColor or WHITE, color or WHITE
    tooltip:AddDoubleLine(left, right, l[1], l[2], l[3], r[1], r[2], r[3])
end

-- For an item you have: what TSM would list it at, and how far Better Price Tracker backs that.
local function AddConfidence(tooltip, id)
    local price, how = AMT.Second.ListPrice(id)
    if not price then
        if how == "minimum" then Line(tooltip, "TSM would list at:", "nothing, it's under your TSM minimum", GREY) end
        return
    end
    Line(tooltip, how == "market" and "TSM market value:" or "TSM would list at:", Money(price))
    local level, reached, known, why = Advice.Confidence(id, price)
    if not level then
        Line(tooltip, "Confidence:", "not known, too few days of prices", GREY)
        return
    end
    local reason = why == "cheap" and "Better Price Tracker says it's worth more" or why == "vendor" and "a vendor pays more"
        or string.format("that price or more on %d of %d days%s", reached, known, why == "slow" and ", but it sells slowly" or "")
    Line(tooltip, "Confidence:", CONFIDENCE[level]:gsub("|r", "") .. ": " .. reason .. "|r")
end

-- Whether TSM agrees with the advice and with the price, on one line.
local function AddOpinion(tooltip, id, row)
    local other = Advice.Opinion(id, row)
    if not other then
        Line(tooltip, "TSM:", "no opinion", GREY)
        return
    end
    local parts, differs = {}, other.sameVerdict == false or other.samePrice == false
    if other.sameVerdict ~= nil then
        parts[1] = other.sameVerdict and "agrees on the advice" or "disagrees, says " .. VERDICTS[other.verdict]
    end
    if other.samePrice ~= nil then
        parts[#parts + 1] = (other.samePrice and "agrees on the price" or "disagrees on the price") .. " (" .. Money(other.price) .. ")"
    else
        parts[#parts + 1] = "price " .. Money(other.price)
    end
    if other.sameVerdict and other.samePrice then parts = { "agrees on advice and price (" .. Money(other.price) .. ")" } end
    Line(tooltip, "TSM:", table.concat(parts, ", "),
        differs and RED or (other.sameVerdict or other.samePrice) and GREEN or GREY)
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
            GameTooltip:AddLine(string.format("2. List them at about %s each, or more if the price now is higher.", Money(row.sellAt)), 1, 0.82, 0, true)
            GameTooltip:AddLine(string.format("3. Not sold after %d days? Take the going price.", Advice.HOLD_DAYS), 1, 0.82, 0, true)
        end
        GameTooltip:AddLine(string.format("The cheapest 15%% cost %s each on average, seen %s; %s listed in all.", Money(row.price), Ago(row.age), row.listed or "?"), 1, 1, 1, true)
        GameTooltip:AddLine("At the auction house, Flip looks up the live price, then buys with one more click. Bought it yourself? Click Bought, and When to sell keeps track of it.", 0.6, 0.6, 0.6, true)
    else
        GameTooltip:AddLine(row.why, 1, 0.82, 0, true)
        if row.bought then
            GameTooltip:AddLine(string.format("Bought %s for about %s each; you break even at %s.", Ago(AMT.Now() - row.bought.at),
                Money(row.bought.price), Money(math.ceil(row.bought.price / (row.action == "vendor" and 1 or 1 - Advice.CUT)))), 1, 1, 1, true)
        end
        local listed = row.bought and row.bought.listed
        if listed then GameTooltip:AddLine(string.format("You listed %d at %s each, %s.", listed.count, Money(listed.price), Ago(AMT.Now() - listed.at)), 1, 1, 1, true) end
        if row.away then GameTooltip:AddLine("Not in your bags: check your mail, bank and auctions.", 1, 1, 1, true) end
        if row.slow then GameTooltip:AddLine("It sells slowly, so list only a few at a time.", 1, 0.6, 0.2, true) end
    end
    if plan then
        GameTooltip:AddLine(string.format("Its price was at %s or more on %d of the %d days known. %s", Money(plan.sellAt), plan.reached, plan.known,
            Data.SoldPerDay(row.id) and string.format("About %.0f sell per day.", plan.sold) or "How many sell isn't known yet."), 1, 1, 1, true)
    end
    if tab == "sell" then AddConfidence(GameTooltip, row.id) end
    AddOpinion(GameTooltip, row.id, tab == "sell" and row or nil)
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
    f:SetSize(826 + TSM_WIDTH, ROW_HEIGHT)
    f:SetPoint("TOPLEFT", frame, "TOPLEFT", 12, -84 - (i - 1) * ROW_HEIGHT)
    f:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
    f.icon = f:CreateTexture(nil, "ARTWORK")
    f.icon:SetSize(18, 18)
    f.icon:SetPoint("LEFT", f, "LEFT", 4, 0)
    f.name = Cell(f, 200, 28)
    f.name:SetJustifyH("LEFT")
    f.tsm = Cell(f, TSM_WIDTH - 6, 228)
    f.cells = {}
    local x = 228 + TSM_WIDTH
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
    f.flip = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    f.flip:SetSize(66, 20)
    f.flip:SetPoint("RIGHT", f.button, "LEFT", -4, 0)
    f.flip:SetScript("OnClick", function()
        TakeLimit()
        local row = f.row
        if not row then return end
        if tab == "sell" then
            Flip.Sell({ id = row.id, count = row.count, bought = row.bought })
            return
        end
        local want, budget = StillToBuy(row)
        if want < 1 then return end
        Flip.Buy({ id = row.id, buyMax = row.buyMax, want = want, budget = budget, sellAt = row.sellAt, vendor = row.vendor })
    end)
    f:SetScript("OnEnter", Tooltip)
    f:SetScript("OnLeave", function() GameTooltip:Hide() end)
    f:SetScript("OnClick", function(self)
        if self.link and HandleModifiedItemClick then HandleModifiedItemClick(self.link) end
    end)
    return f
end

local function CreateWindow()
    frame = CreateFrame("Frame", "FGAMarketFrame", UIParent, "BasicFrameTemplateWithInset")
    frame:SetSize(850 + TSM_WIDTH, 496)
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
    table.insert(UISpecialFrames, "FGAMarketFrame") -- Escape closes it
    if frame.TitleText then frame.TitleText:SetText("FGA Market") end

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

    local limitLabel = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    limitLabel:SetPoint("LEFT", budgetButton, "RIGHT", 12, 0)
    limitLabel:SetText("Flip limit:")
    limitBox = CreateFrame("EditBox", nil, frame, "InputBoxTemplate")
    limitBox:SetSize(76, 20)
    limitBox:SetPoint("LEFT", limitLabel, "RIGHT", 10, 0)
    limitBox:SetAutoFocus(false)
    limitBox:SetText(LimitText())
    local function save(self)
        local limit = ParseMoney(self:GetText() or "")
        if limit ~= false then db.flipLimit = limit end
        self:SetText(LimitText()) -- back to the old one if it can't be read
        Render()
    end
    limitBox:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
    limitBox:SetScript("OnEditFocusLost", save)
    limitBox:SetScript("OnEscapePressed", function(self)
        self:SetText(LimitText())
        self:ClearFocus()
    end)
    limitBox:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
        GameTooltip:SetText("The most Flip may spend in all")
        GameTooltip:AddLine("Type 5 for 5 gold, or 2g 50s, and press Enter. Leave it empty for no limit. It counts what Flip bought, not deposits, until you click Reset. Sales don't raise it.", 1, 1, 1, true)
        GameTooltip:Show()
    end)
    limitBox:SetScript("OnLeave", function() GameTooltip:Hide() end)
    local reset = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
    reset:SetSize(56, 22)
    reset:SetPoint("LEFT", limitBox, "RIGHT", 6, 0)
    reset:SetText("Reset")
    reset:SetScript("OnClick", function()
        db.flipSpent[Data.house or "?"] = nil
        Render()
    end)
    reset:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
        GameTooltip:SetText("Count what Flip spends from zero again")
        GameTooltip:Show()
    end)
    reset:SetScript("OnLeave", function() GameTooltip:Hide() end)
    limitParts = { limitLabel, limitBox, reset }

    status = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    status:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -16, -32)
    status:SetJustifyH("RIGHT")

    headers = {}
    local itemHeader = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    itemHeader:SetPoint("TOPLEFT", frame, "TOPLEFT", 40, -66)
    itemHeader:SetText("Item")
    tsmHeader = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    tsmHeader:SetPoint("TOPLEFT", frame, "TOPLEFT", 240, -66)
    tsmHeader:SetWidth(TSM_WIDTH - 6)
    tsmHeader:SetJustifyH("RIGHT")
    tsmHeader:SetText("TSM price")
    local x = 240 + TSM_WIDTH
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

    -- What Flip is doing, with the one button that buys or lists.
    panel = {}
    panel.text = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    panel.text:SetPoint("TOPLEFT", frame, "TOPLEFT", 16, -426)
    panel.text:SetSize(530, 36)
    panel.text:SetJustifyH("LEFT")
    panel.stop = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
    panel.stop:SetSize(60, 26)
    panel.stop:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -16, -430)
    panel.stop:SetText("Close")
    panel.stop:SetScript("OnClick", function() Flip.Stop() end)
    panel.button = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
    panel.button:SetSize(200, 26)
    panel.button:SetPoint("RIGHT", panel.stop, "LEFT", -6, 0)
    panel.button:SetScript("OnClick", function()
        TakeLimit()
        Flip.Click()
    end)
    Flip.OnChange = function()
        RenderFlip()
        Render()
    end
    RenderFlip()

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
function FGAMarket_Toggle()
    if frame and frame:IsShown() then frame:Hide() else AMT.Open() end
end

-- Item tooltips -------------------------------------------------------------------------------

local shown = {}
local function AddItemLines(tooltip, id)
    if shown[tooltip] or AMT.quiet or not id or not Data.Ready() then return end
    local plan, price, listed = Advice.Plan(id), Data.Current(id)
    if not (plan or price) then return end
    shown[tooltip] = true
    local verdict, vendor = Advice.Verdict(id), Advice.VendorPrice(id)
    Line(tooltip, "FGA Market",
        price and string.format("%s in AH", Thousands(listed)) or "None in AH", WHITE, YELLOW)
    if plan then Line(tooltip, "Usual price, each:", Money(plan.usual)) end
    if price then Line(tooltip, "Price now, each:", Money(price)) end
    if plan then
        local slow = not plan.sells
        if Data.SoldPerDay(id) then
            Line(tooltip, "Sells:", string.format("about %s a day%s", Thousands(plan.sold), slow and ", slowly" or ""), slow and RED or GREEN)
        else
            Line(tooltip, "Sells:", "not known yet", GREY)
        end
        if price then
            local percent = math.floor((price / plan.usual - 1) * 100 + 0.5)
            Line(tooltip, "Vs. usual price:", percent == 0 and "the same" or string.format("%d%% %s", math.abs(percent), percent > 0 and "higher" or "lower"))
        end
        if vendor and vendor >= plan.sellAt * (1 - Advice.CUT) then
            Line(tooltip, "A vendor pays more:", Money(vendor), YELLOW)
        elseif plan.safe then
            Line(tooltip, "Pay up to, sell at:", Money(plan.buyMax) .. ", " .. Money(plan.sellAt), YELLOW)
        else
            Line(tooltip, Data.SoldPerDay(id) and "Sell at (risky to resell):" or "Sell at:", Money(plan.sellAt), YELLOW)
        end
    end
    if verdict then
        Line(tooltip, "Advice:", (VERDICTS[verdict]:gsub("^%l", string.upper)), verdict == "wait" and YELLOW or GREEN)
    end
    if BagItems()[id] then AddConfidence(tooltip, id) end
    AddOpinion(tooltip, id)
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
        FGAMarketDB = type(FGAMarketDB) == "table" and FGAMarketDB or {}
        db = FGAMarketDB
        db.share = tonumber(db.share) or 25
        if db.auto == nil then db.auto = true end
        db.bought = type(db.bought) == "table" and db.bought or {}
        db.flipLimit = tonumber(db.flipLimit)
        db.flipSpent = type(db.flipSpent) == "table" and db.flipSpent or {}
        HookTooltips()
    elseif event == "PLAYER_ENTERING_WORLD" then
        -- After the loading screen, so the first look and the tooltips don't have to wait.
        C_Timer.After(5, AMT.Refresh)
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

SLASH_FGAMARKET1 = "/fga"
SlashCmdList["FGAMARKET"] = function(text)
    local command = (text or ""):lower():match("^%s*(%S*)")
    if command == "" then
        FGAMarket_Toggle()
    elseif command == "buy" or command == "sell" then
        AMT.Open(command)
    else
        print(PREFIX .. "/fga opens the window; /fga buy: what to buy; /fga sell: when to sell what you have.")
    end
end
