-- SpritizCatGUI (LocalScript for Xeno/Delta)
-- Draggable GUI with toggle button and cat image

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Remove old GUI if exists
local existing = player:FindFirstChild("PlayerGui") and player.PlayerGui:FindFirstChild("SpritizCatGUI")
if existing then existing:Destroy() end

-- ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SpritizCatGUI"
screenGui.Parent = player:WaitForChild("PlayerGui")
screenGui.ResetOnSpawn = false

-- Toggle Button (always visible)
local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0,120,0,40)
toggleButton.Position = UDim2.new(0,20,0,20)
toggleButton.BackgroundColor3 = Color3.fromRGB(14,88,155)
toggleButton.TextColor3 = Color3.fromRGB(255,255,255)
toggleButton.Text = "Open GUI"
toggleButton.Font = Enum.Font.SourceSansBold
toggleButton.TextSize = 18
toggleButton.Parent = screenGui
local uic = Instance.new("UICorner", toggleButton)
uic.CornerRadius = UDim.new(0,8)

-- Main draggable frame (hidden initially)
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0,350,0,400)
mainFrame.Position = UDim2.new(0.5,-175,0.5,-200)
mainFrame.BackgroundColor3 = Color3.fromRGB(14,88,155)
mainFrame.Visible = false
mainFrame.Parent = screenGui
local corner = Instance.new("UICorner", mainFrame)
corner.CornerRadius = UDim.new(0,14)

-- Cat Image
local image = Instance.new("ImageLabel")
image.Size = UDim2.new(1,0,1,0)
image.Position = UDim2.new(0,0,0,0)
image.Image = "rbxassetid://13381027430" -- placeholder for your uploaded image
image.ScaleType = Enum.ScaleType.Fit
image.BackgroundTransparency = 1
image.Parent = mainFrame

-- Draggable logic
local dragging, dragInput, dragStart, startPos

local function update(input)
    local delta = input.Position - dragStart
    mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
                                   startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

mainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

mainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        update(input)
    end
end)

-- Toggle button logic
toggleButton.MouseButton1Click:Connect(function()
    mainFrame.Visible = not mainFrame.Visible
end)
