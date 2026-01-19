_G = _G or {}
if _G.VoidHoneyLoaded then return end
_G.VoidHoneyLoaded = true

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")
local LocalPlayer = Players.LocalPlayer

local THEME = {
    Main = Color3.fromRGB(130, 90, 220),
    Dark = Color3.fromRGB(18, 14, 26),
    Stroke = Color3.fromRGB(190, 150, 255),
    On = Color3.fromRGB(90, 210, 140),
    Off = Color3.fromRGB(200, 80, 80),
}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.IgnoreGuiInset = true
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.CoreGui

local FloatBtn = Instance.new("TextButton", ScreenGui)
FloatBtn.Size = UDim2.new(0, 54, 0, 54)
FloatBtn.Position = UDim2.new(0.03, 0, 0.5, -27)
FloatBtn.Text = "👾"
FloatBtn.TextSize = 26
FloatBtn.Font = Enum.Font.GothamBold
FloatBtn.BackgroundColor3 = THEME.Main
FloatBtn.BackgroundTransparency = 0.15
FloatBtn.TextColor3 = Color3.new(1,1,1)
FloatBtn.BorderSizePixel = 0
Instance.new("UICorner", FloatBtn).CornerRadius = UDim.new(1,0)

local FloatStroke = Instance.new("UIStroke", FloatBtn)
FloatStroke.Color = THEME.Stroke
FloatStroke.Thickness = 2
FloatStroke.Transparency = 0.25

local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 235, 0, 300)
Main.Position = UDim2.new(0.5, -117, 0.5, -150)
Main.BackgroundColor3 = THEME.Dark
Main.BackgroundTransparency = 0.12
Main.BorderSizePixel = 0
Main.Visible = false
Main.Active = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0,18)

local Stroke = Instance.new("UIStroke", Main)
Stroke.Color = THEME.Stroke
Stroke.Thickness = 2
Stroke.Transparency = 0.2

local function Button(y, text)
    local b = Instance.new("TextButton", Main)
    b.Size = UDim2.new(1, -24, 0, 38)
    b.Position = UDim2.new(0, 12, 0, y)
    b.Text = text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.TextColor3 = Color3.new(1,1,1)
    b.BackgroundColor3 = THEME.Main
    b.BackgroundTransparency = 0.28
    b.BorderSizePixel = 0
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,12)
    return b
end

local TPBtn    = Button(20,  "TP : ON")
local DesyncBtn= Button(65,  "DESYNC")
local SpeedBtn = Button(110, "SPEED : OFF")
local RedBtn   = Button(155, "RED ORB")
local FriendBtn= Button(200, "FRIENDS")
local BlockBtn = Button(245, "BLOCK ALL")

local SpeedOn = false
local TPOn = true
local OrigSpeed = 16
local DesyncLoaded = false

TPBtn.MouseButton1Click:Connect(function()
    TPOn = not TPOn
    TPBtn.Text = TPOn and "TP : ON" or "TP : OFF"
    TPBtn.BackgroundColor3 = TPOn and THEME.On or THEME.Off
end)

SpeedBtn.MouseButton1Click:Connect(function()
    SpeedOn = not SpeedOn
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        if SpeedOn then
            OrigSpeed = hum.WalkSpeed
            hum.WalkSpeed = math.random(25,28)
        else
            hum.WalkSpeed = OrigSpeed
        end
    end
    SpeedBtn.Text = SpeedOn and "SPEED : ON" or "SPEED : OFF"
    SpeedBtn.BackgroundColor3 = SpeedOn and THEME.On or THEME.Main
end)

DesyncBtn.MouseButton1Click:Connect(function()
    if DesyncLoaded then return end
    DesyncLoaded = true
    DesyncBtn.BackgroundColor3 = THEME.On
    pcall(function()
        loadstring(game:HttpGet("https://api.luarmor.net/files/v4/loaders/d5f5f93ed92458a33fc48a37ee2aa7a2.lua"))()
    end)
end)

BlockBtn.MouseButton1Click:Connect(function()
    for _,p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            pcall(function()
                StarterGui:SetCore("PromptBlockPlayer", p)
            end)
        end
    end
end)

FloatBtn.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

local dragging, startPos, startInput
Main.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        startInput = i.Position
        startPos = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(i)
    if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        local delta = i.Position - startInput
        Main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function()
    dragging = false
end)
