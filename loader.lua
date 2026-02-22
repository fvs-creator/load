local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local isMobile = UserInputService.TouchEnabled
local loadingActive = true

-- ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "UniversalAdoptMeLoader"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.Parent = playerGui

-- Background
local bg = Instance.new("Frame")
bg.Size = UDim2.new(1,0,1,0)
bg.BackgroundColor3 = Color3.fromRGB(8, 5, 18)
bg.BackgroundTransparency = 0.15
bg.BorderSizePixel = 0
bg.Parent = screenGui

-- Main frame (smaller on mobile)
local frame = Instance.new("Frame")
frame.BackgroundColor3 = Color3.fromRGB(12, 9, 25)
frame.BorderSizePixel = 0
frame.AnchorPoint = Vector2.new(0.5, 0.5)
frame.Position = UDim2.new(0.5,0,0.5,0)

if isMobile then
    frame.Size = UDim2.new(0.58, 0, 0.34, 0)
else
    frame.Size = UDim2.new(0.68, 0, 0.42, 0)
end

frame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = frame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(180, 60, 255)
stroke.Thickness = 1.5
stroke.Transparency = 0.4
stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
stroke.Parent = frame

local list = Instance.new("UIListLayout")
list.FillDirection = Enum.FillDirection.Vertical
list.HorizontalAlignment = Enum.HorizontalAlignment.Center
list.VerticalAlignment = Enum.VerticalAlignment.Center
list.Padding = UDim.new(0, 18)
list.Parent = frame

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(0.92,0,0,55)
title.BackgroundTransparency = 1
title.Text = "UNIVERSAL ADOPT ME SCRIPT"
title.TextColor3 = Color3.fromRGB(220, 140, 255)
title.TextScaled = true
title.Font = Enum.Font.Code
title.TextStrokeTransparency = 0.7
title.TextStrokeColor3 = Color3.fromRGB(100, 40, 180)
title.Parent = frame

-- Status line (main fake loading text)
local status = Instance.new("TextLabel")
status.Size = UDim2.new(0.92,0,0,40)
status.BackgroundTransparency = 1
status.Text = "Initializing bypass sequence..."
status.TextColor3 = Color3.fromRGB(180, 180, 255)
status.TextScaled = true
status.Font = Enum.Font.Code
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = frame

-- Fake progress bar
local barOuter = Instance.new("Frame")
barOuter.Size = UDim2.new(0.88,0,0,28)
barOuter.BackgroundColor3 = Color3.fromRGB(20, 15, 35)
barOuter.BorderSizePixel = 0
barOuter.Parent = frame

local barCorner = Instance.new("UICorner")
barCorner.CornerRadius = UDim.new(1,0)
barCorner.Parent = barOuter

local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0,0,1,0)
barFill.BackgroundColor3 = Color3.fromRGB(160, 80, 255)
barFill.BorderSizePixel = 0
barFill.ZIndex = 2
barFill.Parent = barOuter

local fillCorner = Instance.new("UICorner")
fillCorner.CornerRadius = UDim.new(1,0)
fillCorner.Parent = barFill

local fillGradient = Instance.new("UIGradient")
fillGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(140,60,255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(220,140,255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(140,60,255))
}
fillGradient.Rotation = 0
fillGradient.Parent = barFill

local percent = Instance.new("TextLabel")
percent.Size = UDim2.new(1,0,1,0)
percent.BackgroundTransparency = 1
percent.Text = "0%"
percent.TextColor3 = Color3.new(1,1,1)
percent.Font = Enum.Font.Code
percent.TextSize = 18
percent.ZIndex = 5
percent.Parent = barOuter

-- Glitchy flashing hype line
local hype = Instance.new("TextLabel")
hype.Size = UDim2.new(0.92,0,0,50)
hype.BackgroundTransparency = 1
hype.Text = ""
hype.TextColor3 = Color3.fromRGB(255, 80, 100)
hype.TextScaled = true
hype.Font = Enum.Font.Code
hype.TextStrokeTransparency = 0.5
hype.TextStrokeColor3 = Color3.new(0,0,0)
hype.TextTransparency = 1
hype.Parent = frame

local phrases = {
    {"BYPASSING ANTI-CHEAT...", Color3.fromRGB(255, 80, 100)},
    {"INJECTING EXPLOIT CORE...", Color3.fromRGB(100, 220, 255)},
    {"DECRYPTING REMOTE...", Color3.fromRGB(255, 220, 80)},
    {"EVADING BYFRON DETECTION...", Color3.fromRGB(255, 100, 180)},
    {"HOOKING PLAYER DATA...", Color3.fromRGB(80, 255, 140)},
    {"UNIVERSAL ADOPT ME UNLOCKED", Color3.fromRGB(140, 255, 100)},
}

-- 10 minute fake load
local tweenInfo = TweenInfo.new(600, Enum.EasingStyle.Linear)
local barTween = TweenService:Create(barFill, tweenInfo, {Size = UDim2.new(1,0,1,0)})

barFill:GetPropertyChangedSignal("Size"):Connect(function()
    local p = math.floor(barFill.Size.X.Scale * 100 + 0.5)
    percent.Text = tostring(p) .. "%"
end)

-- Fake status messages over time
local statusMessages = {
    {30,   "Scanning game environment..."},
    {90,   "Bypassing FilteringEnabled..."},
    {150,  "Hooking Adopt Me remotes..."},
    {240,  "Injecting infinite money module..."},
    {330,  "Loading pet duplication exploit..."},
    {420,  "Evading anti-teleport checks..."},
    {510,  "Finalizing universal payload..."},
    {580,  "SCRIPT STATUS: ACTIVE"},
}

spawn(function()
    local lastMsgTime = 0
    while loadingActive do
        local t = barFill.Size.X.Scale * 600
        for _, data in ipairs(statusMessages) do
            local sec, msg = data[1], data[2]
            if t >= sec and t < sec + 5 and os.clock() - lastMsgTime > 6 then
                status.Text = msg
                lastMsgTime = os.clock()
                break
            end
        end
        RunService.Heartbeat:Wait()
    end
end)

-- Glitchy flashing text
spawn(function()
    local i = 1
    while loadingActive do
        local ph = phrases[i]
        hype.Text = ph[1]
        hype.TextColor3 = ph[2]

        -- glitch flicker in
        for _ = 1, 3 do
            if not loadingActive then break end
            hype.TextTransparency = math.random(30,70)/100
            wait(0.07 + math.random()*0.06)
        end
        hype.TextTransparency = 0

        wait(2.2)

        -- fade out
        TweenService:Create(hype, TweenInfo.new(0.4), {TextTransparency = 1}):Play()
        wait(0.5)

        i = i % #phrases + 1
    end
end)

-- Start everything
barTween:Play()

-- Cleanup
barTween.Completed:Connect(function()
    loadingActive = false
    task.wait(1.8)

    local fade = TweenService:Create(frame, TweenInfo.new(0.9,Enum.EasingStyle.Quint), {
        BackgroundTransparency = 1,
        Size = UDim2.new(0.3,0,0.2,0)
    })
    TweenService:Create(bg, TweenInfo.new(1.1), {BackgroundTransparency = 1}):Play()
    fade:Play()
    fade.Completed:Wait()
    screenGui:Destroy()
end)
