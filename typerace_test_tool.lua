-- // TYPERACE ANTI-CHEAT TESTING TOOL v2.1
-- // Clean Professional Build

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local LP = Players.LocalPlayer
local PG = LP:WaitForChild("PlayerGui")

-- // CLEANUP OLD INSTANCES
if PG:FindFirstChild("TR_TestTool") then
    PG:FindFirstChild("TR_TestTool"):Destroy()
end

-- // COLORS
local C = {
    bg = Color3.fromRGB(18, 18, 22),
    sidebar = Color3.fromRGB(14, 14, 18),
    card = Color3.fromRGB(28, 28, 34),
    cardHover = Color3.fromRGB(35, 35, 42),
    accent = Color3.fromRGB(0, 200, 120),
    accentDim = Color3.fromRGB(0, 140, 85),
    red = Color3.fromRGB(220, 50, 50),
    redDim = Color3.fromRGB(160, 30, 30),
    orange = Color3.fromRGB(255, 160, 40),
    blue = Color3.fromRGB(60, 130, 255),
    text = Color3.fromRGB(220, 220, 230),
    textDim = Color3.fromRGB(130, 130, 145),
    divider = Color3.fromRGB(40, 40, 50),
    toggleOn = Color3.fromRGB(0, 200, 120),
    toggleOff = Color3.fromRGB(60, 60, 70),
    toggleKnob = Color3.fromRGB(255, 255, 255),
}

-- // SCREEN GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "TR_TestTool"
Gui.ResetOnSpawn = false
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Gui.Parent = PG

-- // MAIN FRAME
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 700, 0, 440)
Main.Position = UDim2.new(0.5, -350, 0.5, -220)
Main.BackgroundColor3 = C.bg
Main.BorderSizePixel = 0
Main.Visible = false
Main.ClipsDescendants = true
Main.Parent = Gui

local mainCorner = Instance.new("UICorner", Main)
mainCorner.CornerRadius = UDim.new(0, 10)

local mainStroke = Instance.new("UIStroke", Main)
mainStroke.Color = Color3.fromRGB(45, 45, 55)
mainStroke.Thickness = 1.5

-- // SHADOW
local Shadow = Instance.new("ImageLabel")
Shadow.Name = "Shadow"
Shadow.Size = UDim2.new(1, 40, 1, 40)
Shadow.Position = UDim2.new(0, -20, 0, -20)
Shadow.BackgroundTransparency = 1
Shadow.Image = "rbxassetid://6014261993"
Shadow.ImageColor3 = Color3.new(0, 0, 0)
Shadow.ImageTransparency = 0.5
Shadow.ScaleType = Enum.ScaleType.Slice
Shadow.SliceCenter = Rect.new(49, 49, 450, 450)
Shadow.ZIndex = -1
Shadow.Parent = Main

-- // SIDEBAR
local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0, 170, 1, 0)
Sidebar.BackgroundColor3 = C.sidebar
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main

local sideCorner = Instance.new("UICorner", Sidebar)
sideCorner.CornerRadius = UDim.new(0, 10)

local SidebarFix = Instance.new("Frame")
SidebarFix.Size = UDim2.new(0, 15, 1, 0)
SidebarFix.Position = UDim2.new(1, -15, 0, 0)
SidebarFix.BackgroundColor3 = C.sidebar
SidebarFix.BorderSizePixel = 0
SidebarFix.Parent = Sidebar

local SideDivider = Instance.new("Frame")
SideDivider.Size = UDim2.new(0, 1, 1, -20)
SideDivider.Position = UDim2.new(1, 0, 0, 10)
SideDivider.BackgroundColor3 = C.divider
SideDivider.BorderSizePixel = 0
SideDivider.Parent = Sidebar

-- // SIDEBAR TITLE
local LogoFrame = Instance.new("Frame")
LogoFrame.Size = UDim2.new(1, 0, 0, 60)
LogoFrame.BackgroundTransparency = 1
LogoFrame.Parent = Sidebar

local LogoText = Instance.new("TextLabel")
LogoText.Size = UDim2.new(1, -20, 0, 22)
LogoText.Position = UDim2.new(0, 15, 0, 12)
LogoText.BackgroundTransparency = 1
LogoText.Text = "TYPERACE"
LogoText.TextColor3 = C.accent
LogoText.Font = Enum.Font.GothamBlack
LogoText.TextSize = 18
LogoText.TextXAlignment = Enum.TextXAlignment.Left
LogoText.Parent = LogoFrame

local LogoSub = Instance.new("TextLabel")
LogoSub.Size = UDim2.new(1, -20, 0, 14)
LogoSub.Position = UDim2.new(0, 15, 0, 36)
LogoSub.BackgroundTransparency = 1
LogoSub.Text = "AC Test Tool v2.1"
LogoSub.TextColor3 = C.textDim
LogoSub.Font = Enum.Font.Gotham
LogoSub.TextSize = 11
LogoSub.TextXAlignment = Enum.TextXAlignment.Left
LogoSub.Parent = LogoFrame

-- // TAB BUTTONS CONTAINER
local TabContainer = Instance.new("Frame")
TabContainer.Size = UDim2.new(1, -16, 1, -110)
TabContainer.Position = UDim2.new(0, 8, 0, 65)
TabContainer.BackgroundTransparency = 1
TabContainer.Parent = Sidebar

local tabLayout = Instance.new("UIListLayout", TabContainer)
tabLayout.Padding = UDim.new(0, 4)
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder

-- // CONTENT AREA
local ContentArea = Instance.new("Frame")
ContentArea.Name = "ContentArea"
ContentArea.Size = UDim2.new(1, -171, 1, 0)
ContentArea.Position = UDim2.new(0, 171, 0, 0)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = Main

-- // PAGE MANAGEMENT
local pages = {}
local tabButtons = {}
local activeTab = nil

local function CreatePage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.new(1, -16, 1, -16)
    page.Position = UDim2.new(0, 8, 0, 8)
    page.BackgroundTransparency = 1
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = C.accent
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = false
    page.BorderSizePixel = 0
    page.Parent = ContentArea

    local layout = Instance.new("UIListLayout", page)
    layout.Padding = UDim.new(0, 8)
    layout.SortOrder = Enum.SortOrder.LayoutOrder

    local padding = Instance.new("UIPadding", page)
    padding.PaddingRight = UDim.new(0, 6)

    pages[name] = page
    return page
end

local function SelectTab(name)
    if activeTab == name then return end

    for _, p in pairs(pages) do p.Visible = false end
    for _, t in pairs(tabButtons) do
        t.btn.BackgroundTransparency = 1
        t.indicator.Visible = false
        t.label.TextColor3 = C.textDim
    end

    pages[name].Visible = true
    tabButtons[name].btn.BackgroundTransparency = 0.9
    tabButtons[name].btn.BackgroundColor3 = C.accent
    tabButtons[name].indicator.Visible = true
    tabButtons[name].label.TextColor3 = C.text
    activeTab = name
end

local function CreateTab(name, icon, order)
    local btn = Instance.new("TextButton")
    btn.Name = name
    btn.Size = UDim2.new(1, 0, 0, 38)
    btn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.LayoutOrder = order or 0
    btn.Parent = TabContainer

    local btnCorner = Instance.new("UICorner", btn)
    btnCorner.CornerRadius = UDim.new(0, 8)

    local indicator = Instance.new("Frame")
    indicator.Name = "Indicator"
    indicator.Size = UDim2.new(0, 3, 0, 20)
    indicator.Position = UDim2.new(0, 0, 0.5, -10)
    indicator.BackgroundColor3 = C.accent
    indicator.BorderSizePixel = 0
    indicator.Visible = false
    indicator.Parent = btn
    Instance.new("UICorner", indicator).CornerRadius = UDim.new(0, 2)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -20, 1, 0)
    label.Position = UDim2.new(0, 16, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = (icon or "") .. "  " .. name
    label.TextColor3 = C.textDim
    label.Font = Enum.Font.GothamSemibold
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = btn

    tabButtons[name] = {btn = btn, indicator = indicator, label = label}

    btn.MouseButton1Click:Connect(function()
        SelectTab(name)
    end)

    return btn
end

-- // UI COMPONENT BUILDERS
local function Section(page, title, order)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 30)
    frame.BackgroundTransparency = 1
    frame.LayoutOrder = order or 0
    frame.Parent = page

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = string.upper(title)
    label.TextColor3 = C.textDim
    label.Font = Enum.Font.GothamBold
    label.TextSize = 11
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame

    return frame
end

local function InfoCard(page, title, value, color, order)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, 0, 0, 52)
    card.BackgroundColor3 = C.card
    card.BorderSizePixel = 0
    card.LayoutOrder = order or 0
    card.Parent = page
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)

    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1, -20, 0, 18)
    t.Position = UDim2.new(0, 14, 0, 8)
    t.BackgroundTransparency = 1
    t.Text = title
    t.TextColor3 = C.textDim
    t.Font = Enum.Font.Gotham
    t.TextSize = 11
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.Parent = card

    local v = Instance.new("TextLabel")
    v.Name = "Value"
    v.Size = UDim2.new(1, -20, 0, 20)
    v.Position = UDim2.new(0, 14, 0, 26)
    v.BackgroundTransparency = 1
    v.Text = value or "—"
    v.TextColor3 = color or C.accent
    v.Font = Enum.Font.GothamBold
    v.TextSize = 14
    v.TextXAlignment = Enum.TextXAlignment.Left
    v.Parent = card

    return card
end

local function ActionButton(page, text, color, risky, order, callback)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 0, 52)
    holder.BackgroundColor3 = C.card
    holder.BorderSizePixel = 0
    holder.LayoutOrder = order or 0
    holder.Parent = page
    Instance.new("UICorner", holder).CornerRadius = UDim.new(0, 8)

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -24, 0, 34)
    btn.Position = UDim2.new(0, 12, 0, 9)
    btn.BackgroundColor3 = color or C.accent
    btn.Text = text .. (risky and "  ⚠ RISKY" or "")
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.BorderSizePixel = 0
    btn.Parent = holder
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = color and Color3.new(
            math.min(color.R * 1.2, 1), math.min(color.G * 1.2, 1), math.min(color.B * 1.2, 1)
        ) or C.accentDim}):Play()
    end)

    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = color or C.accent}):Play()
    end)

    btn.MouseButton1Click:Connect(callback or function() end)
    return holder
end

local function ToggleSwitch(page, text, default, order, callback)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 0, 46)
    holder.BackgroundColor3 = C.card
    holder.BorderSizePixel = 0
    holder.LayoutOrder = order or 0
    holder.Parent = page
    Instance.new("UICorner", holder).CornerRadius = UDim.new(0, 8)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -80, 1, 0)
    label.Position = UDim2.new(0, 14, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = C.text
    label.Font = Enum.Font.GothamSemibold
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = holder

    local toggleBg = Instance.new("Frame")
    toggleBg.Size = UDim2.new(0, 44, 0, 22)
    toggleBg.Position = UDim2.new(1, -58, 0.5, -11)
    toggleBg.BackgroundColor3 = default and C.toggleOn or C.toggleOff
    toggleBg.BorderSizePixel = 0
    toggleBg.Parent = holder
    Instance.new("UICorner", toggleBg).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = default and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
    knob.BackgroundColor3 = C.toggleKnob
    knob.BorderSizePixel = 0
    knob.Parent = toggleBg
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local state = default or false

    local clickArea = Instance.new("TextButton")
    clickArea.Size = UDim2.new(1, 0, 1, 0)
    clickArea.BackgroundTransparency = 1
    clickArea.Text = ""
    clickArea.Parent = holder

    clickArea.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(toggleBg, TweenInfo.new(0.2), {
            BackgroundColor3 = state and C.toggleOn or C.toggleOff
        }):Play()
        TweenService:Create(knob, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
            Position = state and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
        }):Play()
        if callback then callback(state) end
    end)

    return holder, function() return state end
end

local function StatusLabel(page, text, color, order)
    local lbl = Instance.new("TextLabel")
    lbl.Name = "Status"
    lbl.Size = UDim2.new(1, 0, 0, 22)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = color or C.textDim
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.LayoutOrder = order or 0
    lbl.Parent = page
    return lbl
end

-- =====================================================
-- // PAGE 1: ANSWERS
-- =====================================================
local answerPage = CreatePage("Answers")
CreateTab("Answers", "📝", 1)

Section(answerPage, "Multi-Choice Answers", 1)

local answerCards = {}
for i = 1, 4 do
    answerCards[i] = InfoCard(answerPage, "Answer " .. i, "Waiting for round...", C.text, i + 1)
end

Section(answerPage, "Typing Mode", 10)
local topicCard = InfoCard(answerPage, "Topic Name", "Waiting...", C.accent, 11)
local hintCard = InfoCard(answerPage, "Topic Hint", "Waiting...", C.orange, 12)
local starCard = InfoCard(answerPage, "StarCount Offset", "—", C.blue, 13)
local wordLenCard = InfoCard(answerPage, "Word Length", "—", C.blue, 14)

Section(answerPage, "Controls", 20)

ActionButton(answerPage, "Refresh All Answer Data", C.accent, false, 21, function()
    local folder = RS:FindFirstChild("RoundControlFolder")
    if not folder then
        for i = 1, 4 do answerCards[i]:FindFirstChild("Value").Text = "RoundControlFolder not found" end
        return
    end

    local ac = folder:FindFirstChild("AnswerControl")
    if ac then
        for i = 1, 4 do
            local ans = ac:FindFirstChild("Answer" .. i)
            answerCards[i]:FindFirstChild("Value").Text = ans and (ans.Value ~= "" and ans.Value or "(empty)") or "N/A"
            answerCards[i]:FindFirstChild("Value").TextColor3 = (ans and ans.Value ~= "") and C.accent or C.textDim
        end
    end

    local tc = folder:FindFirstChild("TopicControl")
    if tc then
        local tn = tc:FindFirstChild("TopicName")
        topicCard:FindFirstChild("Value").Text = tn and (tn.Value ~= "" and tn.Value or "(empty)") or "N/A"

        local th = tc:FindFirstChild("TopicHint")
        hintCard:FindFirstChild("Value").Text = th and (th.Value ~= "" and th.Value or "(empty)") or "N/A"

        local wl = tc:FindFirstChild("WordLen")
        wordLenCard:FindFirstChild("Value").Text = wl and tostring(wl.Value) or "N/A"
    end

    pcall(function()
        local sc = game.Lighting.Bloom.Sky.StarCount
        starCard:FindFirstChild("Value").Text = tostring(sc) .. "  (decode: string.char(val - " .. sc .. "))"
    end)
end)

local autoRefreshAnswer = false
ToggleSwitch(answerPage, "Auto-Refresh Answers (Live)", false, 22, function(state)
    autoRefreshAnswer = state
end)

-- =====================================================
-- // PAGE 2: FARM TOOLS
-- =====================================================
local farmPage = CreatePage("Farm")
CreateTab("Farm", "💎", 2)

Section(farmPage, "Gem Collection Test", 1)
StatusLabel(farmPage, "Tests whether CollectGemRemote validates player proximity", C.textDim, 2)

ActionButton(farmPage, "Execute Gem Farm Loop", C.redDim, true, 3, function()
    local remotes = RS:FindFirstChild("Remotes")
    local remote = remotes and remotes:FindFirstChild("CollectGemRemote")
    local gems = workspace:FindFirstChild("GEMS")

    if remote and gems then
        local count = 0
        for _, gem in ipairs(gems:GetChildren()) do
            pcall(function()
                remote:FireServer(gem.Name)
                count = count + 1
            end)
            task.wait(0.05)
        end
        warn("[TEST] Gem farm executed: " .. count .. " gems attempted")
    else
        warn("[TEST] CollectGemRemote or GEMS folder not found")
    end
end)

Section(farmPage, "Hint Collection Test", 10)
StatusLabel(farmPage, "Tests whether CollectHintRemote validates proximity", C.textDim, 11)

ActionButton(farmPage, "Execute Hint Farm Loop", C.redDim, true, 12, function()
    local remotes = RS:FindFirstChild("Remotes")
    local remote = remotes and remotes:FindFirstChild("CollectHintRemote")
    local hints = workspace:FindFirstChild("HINTS")

    if remote and hints then
        local count = 0
        for _, h in ipairs(hints:GetChildren()) do
            pcall(function()
                remote:FireServer(h.Name)
                count = count + 1
            end)
            task.wait(0.05)
        end
        warn("[TEST] Hint farm executed: " .. count .. " hints attempted")
    else
        warn("[TEST] CollectHintRemote or HINTS folder not found")
    end
end)

Section(farmPage, "Vote Stuffing Test", 20)
StatusLabel(farmPage, "Tests whether CastVote deduplicates per player", C.textDim, 21)

ActionButton(farmPage, "Spam Vote Easy (x20)", C.orange, true, 22, function()
    local castVote = RS:FindFirstChild("CastVote")
    if castVote then
        for i = 1, 20 do
            pcall(function() castVote:FireServer(1) end)
            task.wait(0.02)
        end
        warn("[TEST] 20 Easy votes sent")
    end
end)

-- =====================================================
-- // PAGE 3: TIMING TEST
-- =====================================================
local timingPage = CreatePage("Timing")
CreateTab("Timing", "⏱️", 3)

Section(timingPage, "Submit Timing Spoof Test", 1)
StatusLabel(timingPage, "Tests if server trusts client-supplied elapsed time (4th arg)", C.textDim, 2)
StatusLabel(timingPage, "SubmitAnswerRemote:InvokeServer(answer, type, nil, fakeTime)", C.red, 3)

local fakeTimeCard = InfoCard(timingPage, "Spoofed Time Value", "0.001 seconds", C.orange, 4)

ActionButton(timingPage, "Submit Current Answer with 0.001s Time", C.redDim, true, 5, function()
    local remotes = RS:FindFirstChild("Remotes")
    local remote = remotes and remotes:FindFirstChild("SubmitAnswerRemote")
    local folder = RS:FindFirstChild("RoundControlFolder")

    if remote and folder then
        local ac = folder:FindFirstChild("AnswerControl")
        if ac then
            local answer = ""
            for i = 1, 4 do
                local a = ac:FindFirstChild("Answer" .. i)
                if a and a.Value ~= "" then
                    answer = a.Value
                    break
                end
            end
            if answer ~= "" then
                local ok, result = pcall(function()
                    return remote:InvokeServer(answer .. "  ", "keyboard", nil, 0.001)
                end)
                if ok then
                    warn("[TEST] Timing spoof result:", result)
                else
                    warn("[TEST] Error:", result)
                end
            end
        end
    end
end)

Section(timingPage, "Correct Answer Probe Test", 10)
StatusLabel(timingPage, "Tests if server returns .correctAnswer on wrong submit", C.textDim, 11)

ActionButton(timingPage, "Submit Wrong Answer to Probe Correct One", C.blue, true, 12, function()
    local remotes = RS:FindFirstChild("Remotes")
    local remote = remotes and remotes:FindFirstChild("SubmitAnswerRemote")

    if remote then
        local ok, result = pcall(function()
            return remote:InvokeServer("zzzzz  ", "keyboard", nil, 5.0)
        end)
        if ok and type(result) == "table" then
            if result.correctAnswer then
                warn("[TEST] Server leaked correct answer: " .. tostring(result.correctAnswer))
            else
                warn("[TEST] Server response (no correctAnswer field):", result)
            end
        elseif ok then
            warn("[TEST] Server response:", result)
        else
            warn("[TEST] Error:", result)
        end
    end
end)

-- =====================================================
-- // PAGE 4: ESP
-- =====================================================
local espPage = CreatePage("ESP")
CreateTab("ESP", "👁️", 4)

Section(espPage, "Player ESP", 1)

local espEnabled = false
local espObjects = {}
local answerESPEnabled = false

local function clearESP()
    for _, obj in pairs(espObjects) do
        pcall(function() obj:Destroy() end)
    end
    espObjects = {}
end

local function createPlayerESP()
    clearESP()
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            local root = plr.Character:FindFirstChild("HumanoidRootPart")
            local humanoid = plr.Character:FindFirstChild("Humanoid")
            if root and humanoid then
                local bill = Instance.new("BillboardGui")
                bill.Name = "ESP_" .. plr.Name
                bill.Adornee = root
                bill.Size = UDim2.new(0, 180, 0, 50)
                bill.StudsOffset = Vector3.new(0, 3.5, 0)
                bill.AlwaysOnTop = true
                bill.Parent = root

                local nameLabel = Instance.new("TextLabel")
                nameLabel.Size = UDim2.new(1, 0, 0.5, 0)
                nameLabel.BackgroundTransparency = 1
                nameLabel.Text = plr.Name
                nameLabel.TextColor3 = C.accent
                nameLabel.Font = Enum.Font.GothamBold
                nameLabel.TextSize = 14
                nameLabel.TextStrokeTransparency = 0.5
                nameLabel.Parent = bill

                local distLabel = Instance.new("TextLabel")
                distLabel.Name = "Dist"
                distLabel.Size = UDim2.new(1, 0, 0.5, 0)
                distLabel.Position = UDim2.new(0, 0, 0.5, 0)
                distLabel.BackgroundTransparency = 1
                distLabel.Text = "0m"
                distLabel.TextColor3 = C.textDim
                distLabel.Font = Enum.Font.Gotham
                distLabel.TextSize = 11
                distLabel.TextStrokeTransparency = 0.5
                distLabel.Parent = bill

                local highlight = Instance.new("Highlight")
                highlight.Name = "ESP_HL"
                highlight.FillTransparency = 0.8
                highlight.FillColor = C.accent
                highlight.OutlineColor = C.accent
                highlight.OutlineTransparency = 0.3
                highlight.Parent = plr.Character

                table.insert(espObjects, bill)
                table.insert(espObjects, highlight)
            end
        end
    end
end

ToggleSwitch(espPage, "Player ESP (Names + Distance + Box)", false, 2, function(state)
    espEnabled = state
    if state then
        createPlayerESP()
    else
        clearESP()
    end
end)

Section(espPage, "Answer ESP Overlay", 10)
StatusLabel(espPage, "Shows decoded answer on screen at all times", C.textDim, 11)

local answerOverlay = Instance.new("TextLabel")
answerOverlay.Name = "AnswerOverlay"
answerOverlay.Size = UDim2.new(0, 400, 0, 50)
answerOverlay.Position = UDim2.new(0.5, -200, 0, 10)
answerOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
answerOverlay.BackgroundTransparency = 0.4
answerOverlay.Text = ""
answerOverlay.TextColor3 = C.accent
answerOverlay.Font = Enum.Font.GothamBlack
answerOverlay.TextSize = 22
answerOverlay.Visible = false
answerOverlay.Parent = Gui
Instance.new("UICorner", answerOverlay).CornerRadius = UDim.new(0, 8)

ToggleSwitch(espPage, "Answer Overlay (Top of Screen)", false, 12, function(state)
    answerESPEnabled = state
    answerOverlay.Visible = state
end)

-- =====================================================
-- // PAGE 5: REMOTES
-- =====================================================
local remotePage = CreatePage("Remotes")
CreateTab("Remotes", "📡", 5)

Section(remotePage, "Remote Scanner", 1)
StatusLabel(remotePage, "Lists all RemoteEvents and RemoteFunctions accessible to client", C.textDim, 2)

ActionButton(remotePage, "Scan All Remotes", C.blue, false, 3, function()
    for _, child in pairs(remotePage:GetChildren()) do
        if child:GetAttribute("ScanResult") then child:Destroy() end
    end

    local order = 100
    local function scanFolder(folder, prefix)
        for _, item in ipairs(folder:GetChildren()) do
            if item:IsA("RemoteEvent") or item:IsA("RemoteFunction") then
                local card = InfoCard(remotePage,
                    item.ClassName,
                    prefix .. item.Name,
                    item:IsA("RemoteFunction") and C.orange or C.blue,
                    order
                )
                card:SetAttribute("ScanResult", true)
                order = order + 1
            end
            if item:IsA("Folder") then
                scanFolder(item, prefix .. item.Name .. "/")
            end
        end
    end

    scanFolder(RS, "RS/")
    pcall(function() scanFolder(workspace, "WS/") end)
    warn("[TEST] Remote scan complete: " .. (order - 100) .. " remotes found")
end)

local settingsPage = CreatePage("Settings")
CreateTab("Settings", "⚙️", 6)

Section(settingsPage, "Keybind", 1)
InfoCard(settingsPage, "Toggle Menu", "END key", C.accent, 2)

Section(settingsPage, "Information", 10)
InfoCard(settingsPage, "Tool Version", "2.1 — Anti-Cheat Testing Build", C.text, 11)
InfoCard(settingsPage, "Target Game", "Typerace / Spelling Race", C.text, 12)
InfoCard(settingsPage, "Purpose", "Internal anti-cheat effectiveness testing", C.orange, 13)

Section(settingsPage, "Actions", 20)

ActionButton(settingsPage, "Destroy Tool (Cleanup)", C.red, false, 21, function()
    clearESP()
    answerOverlay:Destroy()
    Gui:Destroy()
end)

task.defer(function()
    SelectTab("Answers")
end)

UIS.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.End then
        Main.Visible = not Main.Visible
    end
end)

do
    local dragging, dragStart, startPos

    Main.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = Main.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            Main.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
end

task.spawn(function()
    while task.wait(1) do
        if autoRefreshAnswer and Main.Visible and activeTab == "Answers" then
            pcall(function()
                local folder = RS:FindFirstChild("RoundControlFolder")
                if folder then
                    local ac = folder:FindFirstChild("AnswerControl")
                    if ac then
                        for i = 1, 4 do
                            local ans = ac:FindFirstChild("Answer" .. i)
                            if ans then
                                answerCards[i]:FindFirstChild("Value").Text = ans.Value ~= "" and ans.Value or "(empty)"
                                answerCards[i]:FindFirstChild("Value").TextColor3 = ans.Value ~= "" and C.accent or C.textDim
                            end
                        end
                    end
                    local tc = folder:FindFirstChild("TopicControl")
                    if tc then
                        local tn = tc:FindFirstChild("TopicName")
                        if tn then topicCard:FindFirstChild("Value").Text = tn.Value ~= "" and tn.Value or "(empty)" end
                        local th = tc:FindFirstChild("TopicHint")
                        if th then hintCard:FindFirstChild("Value").Text = th.Value ~= "" and th.Value or "(empty)" end
                        local wl = tc:FindFirstChild("WordLen")
                        if wl then wordLenCard:FindFirstChild("Value").Text = tostring(wl.Value) end
                    end
                end
                local sc = game.Lighting.Bloom.Sky.StarCount
                starCard:FindFirstChild("Value").Text = tostring(sc)
            end)
        end

        if answerESPEnabled then
            pcall(function()
                local folder = RS:FindFirstChild("RoundControlFolder")
                if folder then
                    local ac = folder:FindFirstChild("AnswerControl")
                    local tc = folder:FindFirstChild("TopicControl")
                    local display = ""

                    if tc and tc:FindFirstChild("TopicName") and tc.TopicName.Value ~= "" then
                        display = "ANSWER: " .. tc.TopicName.Value
                    end

                    if ac then
                        local answers = {}
                        for i = 1, 4 do
                            local a = ac:FindFirstChild("Answer" .. i)
                            if a and a.Value ~= "" then
                                table.insert(answers, a.Value)
                            end
                        end
                        if #answers > 0 then
                            display = display .. (display ~= "" and " | " or "") .. "CHOICES: " .. table.concat(answers, ", ")
                        end
                    end

                    answerOverlay.Text = display ~= "" and display or "Waiting for round..."
                end
            end)
        end

        if espEnabled then
            pcall(function()
                local myRoot = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
                if myRoot then
                    for _, plr in pairs(Players:GetPlayers()) do
                        if plr ~= LP and plr.Character then
                            local root = plr.Character:FindFirstChild("HumanoidRootPart")
                            if root then
                                local bill = root:FindFirstChild("ESP_" .. plr.Name)
                                if bill then
                                    local dist = math.floor((myRoot.Position - root.Position).Magnitude)
                                    local distLabel = bill:FindFirstChild("Dist")
                                    if distLabel then
                                        distLabel.Text = dist .. "m away"
                                    end
                                end
                            end
                        end
                    end
                end
            end)
        end
    end
end)

Players.PlayerAdded:Connect(function()
    if espEnabled then task.wait(2); createPlayerESP() end
end)

Players.PlayerRemoving:Connect(function()
    if espEnabled then task.wait(0.5); createPlayerESP() end
end)
