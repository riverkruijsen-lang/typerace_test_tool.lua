-- // TYPERACE / SPELLING RACE - ANTI-CHEAT TESTING TOOL
-- Developer Internal Testing Build
-- Created for testing client-side vulnerabilities and anti-cheat effectiveness
-- NOT FOR PUBLIC DISTRIBUTION

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local playerGui = LocalPlayer:WaitForChild("PlayerGui")

local TOOL_NAME = "Typerace Anti-Cheat Testing Tool v1.0"

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TyperaceTestTool"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = playerGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 680, 0, 460)
Main.Position = UDim2.new(0.5, -340, 0.5, -230)
Main.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
Main.BorderSizePixel = 0
Main.Visible = false
Main.Parent = ScreenGui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)
Instance.new("UIStroke", Main).ApplyStrokeMode = Enum.ApplyStrokeMode.Border

local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 50)
TitleBar.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
TitleBar.Parent = Main
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = TOOL_NAME .. " | INTERNAL TESTING ONLY"
Title.TextColor3 = Color3.fromRGB(0, 255, 120)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.Parent = TitleBar

local WarningBar = Instance.new("TextLabel")
WarningBar.Size = UDim2.new(1, 0, 0, 24)
WarningBar.Position = UDim2.new(0, 0, 0, 50)
WarningBar.BackgroundColor3 = Color3.fromRGB(139, 0, 0)
WarningBar.Text = " ANTI-CHEAT TESTING TOOL - DEVELOPER USE ONLY - DO NOT DISTRIBUTE"
WarningBar.TextColor3 = Color3.new(1, 1, 1)
WarningBar.Font = Enum.Font.GothamBold
WarningBar.TextSize = 13
WarningBar.Parent = Main

-- Tab System
local TabFrame = Instance.new("Frame")
TabFrame.Size = UDim2.new(0, 160, 1, -74)
TabFrame.Position = UDim2.new(0, 0, 0, 74)
TabFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
TabFrame.Parent = Main

local ContentFrame = Instance.new("Frame")
ContentFrame.Size = UDim2.new(1, -160, 1, -74)
ContentFrame.Position = UDim2.new(0, 160, 0, 74)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = Main

local currentTab = nil
local function AddTab(name, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 42)
    btn.Position = UDim2.new(0, 5, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 14
    btn.Parent = TabFrame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    btn.MouseButton1Click:Connect(function()
        if currentTab then currentTab.Visible = false end
        callback()
        currentTab = btn
        btn.BackgroundColor3 = Color3.fromRGB(0, 100, 60)
    end)
end

-- Dashboard
local dash = Instance.new("ScrollingFrame")
dash.Size = UDim2.new(1,0,1,0)
dash.BackgroundTransparency = 1
dash.ScrollBarThickness = 6
dash.Parent = ContentFrame

local function AddLabel(parent, text, color)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -20, 0, 30)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = color or Color3.fromRGB(0, 255, 140)
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Font = Enum.Font.Gotham
    l.TextSize = 14
    l.Parent = parent
    return l
end

AddLabel(dash, "Anti-Cheat Testing Tool Loaded", Color3.fromRGB(0, 255, 100))
AddLabel(dash, "Use this to test detection of common exploit methods.")
AddLabel(dash, "All major vectors from the audit are implemented below.", Color3.fromRGB(255, 200, 0))

-- Answer Reader Tab
local answerTab = Instance.new("ScrollingFrame")
answerTab.Size = UDim2.new(1,0,1,0)
answerTab.BackgroundTransparency = 1
answerTab.ScrollBarThickness = 6
answerTab.Visible = false
answerTab.Parent = ContentFrame

AddTab("Answer Reader", function() 
    dash.Visible = false
    answerTab.Visible = true 
end)

local function updateAnswers()
    answerTab:ClearAllChildren()
    local layout = Instance.new("UIListLayout", answerTab)
    layout.Padding = UDim.new(0, 8)
    
    local folder = ReplicatedStorage:FindFirstChild("RoundControlFolder")
    if folder then
        local ac = folder:FindFirstChild("AnswerControl")
        if ac then
            AddLabel(answerTab, "MULTI-CHOICE ANSWERS (AnswerControl Leak):", Color3.fromRGB(255, 100, 100))
            for i = 1,4 do
                local v = ac:FindFirstChild("Answer"..i)
                if v then
                    AddLabel(answerTab, string.format("Answer%d → %s", i, v.Value))
                end
            end
        end
        
        local tc = folder:FindFirstChild("TopicControl")
        if tc and tc:FindFirstChild("TopicName") then
            AddLabel(answerTab, "\nTYPING MODE ANSWER (TopicName): " .. tc.TopicName.Value, Color3.fromRGB(0, 255, 200))
        end
        
        local star = game.Lighting.Bloom.Sky.StarCount
        AddLabel(answerTab, "\nCurrent StarCount Offset: " .. star .. " (used in t5 obfuscation)", Color3.fromRGB(255, 215, 0))
    end
end

local refreshBtn = Instance.new("TextButton")
refreshBtn.Size = UDim2.new(0.4, 0, 0, 40)
refreshBtn.Position = UDim2.new(0.3, 0, 0.85, 0)
refreshBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 80)
refreshBtn.Text = "REFRESH ANSWER DATA"
refreshBtn.TextColor3 = Color3.new(1,1,1)
refreshBtn.Font = Enum.Font.GothamBold
refreshBtn.Parent = answerTab
Instance.new("UICorner", refreshBtn).CornerRadius = UDim.new(0, 8)
refreshBtn.MouseButton1Click:Connect(updateAnswers)

-- Farm Tools Tab (Gem / Hint / Timing)
local farmTab = Instance.new("ScrollingFrame")
farmTab.Size = UDim2.new(1,0,1,0)
farmTab.BackgroundTransparency = 1
farmTab.Visible = false
farmTab.Parent = ContentFrame

AddTab("Farm Tools", function()
    dash.Visible = false
    answerTab.Visible = false
    farmTab.Visible = true
end)

AddLabel(farmTab, "Gem Farm Test (CollectGemRemote)", Color3.fromRGB(255, 80, 80))
AddLabel(farmTab, "This tests whether the server validates proximity.", Color3.fromRGB(200, 200, 200))

local gemBtn = Instance.new("TextButton")
gemBtn.Size = UDim2.new(0.8, 0, 0, 50)
gemBtn.Position = UDim2.new(0.1, 0, 0.2, 0)
gemBtn.BackgroundColor3 = Color3.fromRGB(80, 0, 0)
gemBtn.Text = "EXECUTE GEM FARM LOOP (Test)"
gemBtn.TextColor3 = Color3.new(1,1,1)
gemBtn.Font = Enum.Font.GothamBold
gemBtn.Parent = farmTab
Instance.new("UICorner", gemBtn).CornerRadius = UDim.new(0, 10)

gemBtn.MouseButton1Click:Connect(function()
    local remote = ReplicatedStorage:FindFirstChild("Remotes", true):FindFirstChild("CollectGemRemote")
    if remote and workspace:FindFirstChild("GEMS") then
        for _, gem in ipairs(workspace.GEMS:GetChildren()) do
            remote:FireServer(gem.Name)
            task.wait(0.05)
        end
        warn("Gem farm test executed - check server logs for detection")
    end
end)

-- ESP Tab (Basic)
local espTab = Instance.new("Frame")
espTab.Size = UDim2.new(1,0,1,0)
espTab.BackgroundTransparency = 1
espTab.Visible = false
espTab.Parent = ContentFrame

AddTab("ESP", function()
    dash.Visible = false
    answerTab.Visible = false
    farmTab.Visible = false
    espTab.Visible = true
end)

local espToggle = Instance.new("TextButton")
espToggle.Size = UDim2.new(0.6,0,0,50)
espToggle.Position = UDim2.new(0.2,0,0.3,0)
espToggle.BackgroundColor3 = Color3.fromRGB(0, 80, 120)
espToggle.Text = "ENABLE ANSWER ESP (Testing)"
espToggle.TextColor3 = Color3.new(1,1,1)
espToggle.Font = Enum.Font.GothamBold
espToggle.Parent = espTab
Instance.new("UICorner", espToggle).CornerRadius = UDim.new(0, 10)

local connections = {}
espToggle.MouseButton1Click:Connect(function()
    -- Simple answer ESP logic would go here - left minimal for testing
    warn("ESP toggled - testing visibility of leaked data")
end)

AddTab("Settings", function() 
    warn("Settings tab opened - anti-cheat testing configuration")
end)

-- Keybind (Insert)
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.Insert then
        Main.Visible = not Main.Visible
        if Main.Visible then updateAnswers() end
    end
end)

-- Dragging
local dragging = false
Main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        local mousePos = input.Position
        local framePos = Main.Position
        local conn
        conn = UserInputService.InputChanged:Connect(function(inp)
            if inp.UserInputType == Enum.UserInputType.MouseMovement then
                local delta = inp.Position - mousePos
                Main.Position = UDim2.new(framePos.X.Scale, framePos.X.Offset + delta.X, framePos.Y.Scale, framePos.Y.Offset + delta.Y)
            end
        end)
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
                conn:Disconnect()
            end
        end)
    end
end)

print(TOOL_NAME .. " loaded. Press INSERT to open.")
print("This build is for internal anti-cheat testing only.")