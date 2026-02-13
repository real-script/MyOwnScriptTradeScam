local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- UI
local Gui = Instance.new("ScreenGui")
Gui.Name = "TradeSystemUI"
Gui.ResetOnSpawn = false
Gui.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 290, 0, 185)
Main.Position = UDim2.new(0.5, -145, 0.5, -92.5)
Main.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Active = true

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 16)
UICorner.Parent = Main

-- Subtle gradient
local Gradient = Instance.new("UIGradient")
Gradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 35, 35)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 15))
}
Gradient.Rotation = 45
Gradient.Parent = Main

-- Flash Overlay (white blink effect)
local FlashOverlay = Instance.new("Frame")
FlashOverlay.Size = UDim2.new(1, 0, 1, 0)
FlashOverlay.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
FlashOverlay.BackgroundTransparency = 1
FlashOverlay.BorderSizePixel = 0
FlashOverlay.ZIndex = 10
FlashOverlay.Parent = Main

-- Title
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -40, 0, 42)
Title.Position = UDim2.new(0, 20, 0, 12)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBlack
Title.Text = "🤖 TRADE SYSTEM"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 21
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Main

-- Freeze Button (GREEN THEME)
local FreezeBtn = Instance.new("TextButton")
FreezeBtn.Size = UDim2.new(1, -50, 0, 50)
FreezeBtn.Position = UDim2.new(0, 25, 0, 62)
FreezeBtn.BackgroundColor3 = Color3.fromRGB(30, 120, 30)
FreezeBtn.BorderSizePixel = 0
FreezeBtn.Font = Enum.Font.GothamBold
FreezeBtn.Text = "❄️ Freeze Trade"
FreezeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FreezeBtn.TextSize = 16
FreezeBtn.AutoButtonColor = false
FreezeBtn.Parent = Main

local BtnCorner = Instance.new("UICorner")
BtnCorner.CornerRadius = UDim.new(0, 12)
BtnCorner.Parent = FreezeBtn

local BtnStroke = Instance.new("UIStroke")
BtnStroke.Color = Color3.fromRGB(80, 220, 80)
BtnStroke.Thickness = 1.5
BtnStroke.Transparency = 0.4
BtnStroke.Parent = FreezeBtn

-- Loading Container
local LoadContainer = Instance.new("Frame")
LoadContainer.Size = UDim2.new(1, -50, 0, 8)
LoadContainer.Position = UDim2.new(0, 25, 0, 122)
LoadContainer.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
LoadContainer.BorderSizePixel = 0
LoadContainer.Parent = Main

local LoadCorner = Instance.new("UICorner")
LoadCorner.CornerRadius = UDim.new(1, 0)
LoadCorner.Parent = LoadContainer

local LoadBar = Instance.new("Frame")
LoadBar.Size = UDim2.new(0, 0, 1, 0)
LoadBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
LoadBar.BorderSizePixel = 0
LoadBar.Parent = LoadContainer

local LoadBarCorner = Instance.new("UICorner")
LoadBarCorner.CornerRadius = UDim.new(1, 0)
LoadBarCorner.Parent = LoadBar

-- Status
local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -50, 0, 26)
Status.Position = UDim2.new(0, 25, 0, 138)
Status.BackgroundTransparency = 1
Status.Font = Enum.Font.GothamSemibold
Status.Text = "Ready"
Status.TextColor3 = Color3.fromRGB(255, 255, 255)
Status.TextSize = 14
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.Parent = Main

Main.Parent = Gui

-- Tween helper
local function tween(obj, props, time, easing)
    TweenService:Create(obj, TweenInfo.new(time or 0.3, easing or Enum.EasingStyle.Quint), props):Play()
end

-- Hover effects
FreezeBtn.MouseEnter:Connect(function()
    tween(FreezeBtn, {BackgroundColor3 = Color3.fromRGB(50, 170, 50)}, 0.2)
    tween(BtnStroke, {Transparency = 0.1}, 0.2)
end)

FreezeBtn.MouseLeave:Connect(function()
    tween(FreezeBtn, {BackgroundColor3 = Color3.fromRGB(30, 120, 30)}, 0.25)
    tween(BtnStroke, {Transparency = 0.4}, 0.25)
end)

-- Flash function
local function doSuccessFlash()
    FlashOverlay.BackgroundTransparency = 0.3   -- semi-transparent white
    tween(FlashOverlay, {BackgroundTransparency = 1}, 0.5, Enum.EasingStyle.Quad)
end

-- Click + Loading logic
FreezeBtn.MouseButton1Click:Connect(function()
    if LoadBar.Size.X.Scale >= 0.98 then return end

    Status.Text = "Freezing trade..."
    Status.TextColor3 = Color3.fromRGB(100, 255, 100)

    tween(FreezeBtn, {BackgroundColor3 = Color3.fromRGB(40, 160, 40)}, 0.15)

    tween(LoadBar, {Size = UDim2.new(1, 0, 1, 0)}, 3.5, Enum.EasingStyle.Linear)

    task.delay(3.5, function()
        Status.Text = "Done bypass trade..."
        Status.TextColor3 = Color3.fromRGB(140, 255, 140)

        tween(FreezeBtn, {BackgroundColor3 = Color3.fromRGB(30, 120, 30)}, 0.5)
        
        -- Trigger the white blink/flash
        doSuccessFlash()
    end)
end)

-- Dragging
local dragging, dragStart, startPos

Main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

Main.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

print("GREEN 🤖 TRADE SYSTEM UI + WHITE FLASH on success loaded")
