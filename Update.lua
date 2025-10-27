--// Freeze Trade GUI by KentScripts

-- Destroy existing GUI if re-executed
if game.CoreGui:FindFirstChild("FreezeTradeGUI") then
    game.CoreGui.FreezeTradeGUI:Destroy()
end

-- Create main screen
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FreezeTradeGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.CoreGui

-- Create draggable main frame
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Parent = ScreenGui
Main.Active = true
Main.Draggable = true
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
Main.BackgroundTransparency = 0.1
Main.BorderSizePixel = 0
Main.Position = UDim2.new(0.3, 0, 0.3, 0)
Main.Size = UDim2.new(0, 280, 0, 180)
Main.ClipsDescendants = true
Main.ZIndex = 2

-- Cool rounded corners
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 15)

-- Drop shadow
local Shadow = Instance.new("ImageLabel", Main)
Shadow.Name = "Shadow"
Shadow.BackgroundTransparency = 1
Shadow.Position = UDim2.new(0, -15, 0, -15)
Shadow.Size = UDim2.new(1, 30, 1, 30)
Shadow.ZIndex = 1
Shadow.Image = "rbxassetid://1316045217"
Shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
Shadow.ImageTransparency = 0.4
Shadow.ScaleType = Enum.ScaleType.Slice
Shadow.SliceCenter = Rect.new(10, 10, 118, 118)

-- Title Bar
local Title = Instance.new("TextLabel", Main)
Title.Text = "Freeze Trade"
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.TextSize = 22
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextStrokeTransparency = 0.8
Title.ZIndex = 3

-- Button Template function
local function createButton(name, text, color)
	local btn = Instance.new("TextButton")
	btn.Name = name
	btn.Parent = Main
	btn.Size = UDim2.new(0, 220, 0, 40)
	btn.BackgroundColor3 = color
	btn.Text = text
	btn.Font = Enum.Font.GothamBold
	btn.TextColor3 = Color3.fromRGB(255,255,255)
	btn.TextSize = 18
	btn.AutoButtonColor = true
	btn.ZIndex = 3
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
	return btn
end

-- Create buttons
local FreezeBtn = createButton("FreezeButton", "Freeze", Color3.fromRGB(70, 90, 255))
FreezeBtn.Position = UDim2.new(0.11, 0, 0.35, 0)

local AcceptBtn = createButton("AcceptButton", "Force Accept", Color3.fromRGB(255, 90, 90))
AcceptBtn.Position = UDim2.new(0.11, 0, 0.62, 0)

-- Credits
local Credit = Instance.new("TextLabel", Main)
Credit.Text = "Made By KentScripts"
Credit.Size = UDim2.new(1, 0, 0, 25)
Credit.Position = UDim2.new(0, 0, 0.86, 0)
Credit.BackgroundTransparency = 1
Credit.Font = Enum.Font.Gotham
Credit.TextSize = 14
Credit.TextColor3 = Color3.fromRGB(170, 170, 170)
Credit.TextStrokeTransparency = 0.9
Credit.ZIndex = 3

-- Simple button animations
local TweenService = game:GetService("TweenService")

local function buttonEffect(button)
	button.MouseButton1Click:Connect(function()
		local tween = TweenService:Create(button, TweenInfo.new(0.15), {Size = UDim2.new(0, 210, 0, 35)})
		tween:Play()
		tween.Completed:Connect(function()
			TweenService:Create(button, TweenInfo.new(0.15), {Size = UDim2.new(0, 220, 0, 40)}):Play()
		end)
	end)
end

buttonEffect(FreezeBtn)
buttonEffect(AcceptBtn)

-- You can later connect your actual functions here
FreezeBtn.MouseButton1Click:Connect(function()
	print("Freeze button clicked!")
end)

AcceptBtn.MouseButton1Click:Connect(function()
	print("Force Accept button clicked!")
end)
