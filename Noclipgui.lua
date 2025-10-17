local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

wait(3)

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "NoclipGUI"
screenGui.Parent = player.PlayerGui
screenGui.ResetOnSpawn = false

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 250, 0, 180)
mainFrame.Position = UDim2.new(0.1, 0, 0.2, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
mainFrame.BackgroundTransparency = 0
mainFrame.BorderSizePixel = 0
mainFrame.Visible = false
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = mainFrame

local shadow = Instance.new("UIStroke")
shadow.Color = Color3.fromRGB(0, 0, 0)
shadow.Thickness = 3
shadow.Transparency = 0.7
shadow.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
title.BackgroundTransparency = 0
title.BorderSizePixel = 0
title.Text = "NOCLIP"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 12)
titleCorner.Parent = title

local minimizeButton = Instance.new("TextButton")
minimizeButton.Name = "MinimizeButton"
minimizeButton.Size = UDim2.new(0, 30, 0, 30)
minimizeButton.Position = UDim2.new(0.85, 0, 0.05, 0)
minimizeButton.BackgroundColor3 = Color3.fromRGB(65, 105, 225)
minimizeButton.BorderSizePixel = 0
minimizeButton.Text = "-"
minimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeButton.TextSize = 18
minimizeButton.Font = Enum.Font.GothamBold
minimizeButton.Parent = mainFrame

local minimizeCorner = Instance.new("UICorner")
minimizeCorner.CornerRadius = UDim.new(0, 6)
minimizeCorner.Parent = minimizeButton

local contentFrame = Instance.new("Frame")
contentFrame.Name = "ContentFrame"
contentFrame.Size = UDim2.new(1, 0, 1, -40)
contentFrame.Position = UDim2.new(0, 0, 0, 40)
contentFrame.BackgroundTransparency = 1
contentFrame.BorderSizePixel = 0
contentFrame.Parent = mainFrame

local toggleButton = Instance.new("TextButton")
toggleButton.Name = "ToggleButton"
toggleButton.Size = UDim2.new(0.8, 0, 0, 50)
toggleButton.Position = UDim2.new(0.1, 0, 0.1, 0)
toggleButton.BackgroundColor3 = Color3.fromRGB(65, 105, 225)
toggleButton.BorderSizePixel = 0
toggleButton.Text = "START NOCLIP"
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.TextSize = 16
toggleButton.Font = Enum.Font.GothamSemibold
toggleButton.Parent = contentFrame

local buttonCorner = Instance.new("UICorner")
buttonCorner.CornerRadius = UDim.new(0, 8)
buttonCorner.Parent = toggleButton

local buttonShadow = Instance.new("UIStroke")
buttonShadow.Color = Color3.fromRGB(255, 255, 255)
buttonShadow.Thickness = 1
buttonShadow.Transparency = 0.5
buttonShadow.Parent = toggleButton

local statusText = Instance.new("TextLabel")
statusText.Name = "StatusText"
statusText.Size = UDim2.new(0.8, 0, 0, 30)
statusText.Position = UDim2.new(0.1, 0, 0.6, 0)
statusText.BackgroundTransparency = 1
statusText.Text = "Status: OFF"
statusText.TextColor3 = Color3.fromRGB(200, 200, 200)
statusText.TextSize = 14
statusText.Font = Enum.Font.Gotham
statusText.Parent = contentFrame

local madeByText = Instance.new("TextLabel")
madeByText.Name = "MadeByText"
madeByText.Size = UDim2.new(1, 0, 0, 20)
madeByText.Position = UDim2.new(0, 0, 0.9, 0)
madeByText.BackgroundTransparency = 1
madeByText.Text = "made by duller"
madeByText.TextColor3 = Color3.fromRGB(150, 150, 150)
madeByText.TextSize = 11
madeByText.Font = Enum.Font.Gotham
madeByText.TextTransparency = 0.3
madeByText.Parent = contentFrame

local isNoclipping = false
local isMinimized = false
local isDragging = false
local dragStart, frameStart
local noclipConnection

local function noclip()
    if not player.Character then return end
    
    for _, part in pairs(player.Character:GetDescendants()) do
        if part:IsA("BasePart") and part.CanCollide then
            part.CanCollide = false
        end
    end
end

local function clip()
    if not player.Character then return end
    
    for _, part in pairs(player.Character:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide = true
        end
    end
end

local function startNoclip()
    isNoclipping = true
    toggleButton.Text = "STOP NOCLIP"
    toggleButton.BackgroundColor3 = Color3.fromRGB(220, 20, 60)
    statusText.Text = "Status: ON"
    statusText.TextColor3 = Color3.fromRGB(50, 168, 82)
    
    noclip()
    
    noclipConnection = RunService.Stepped:Connect(noclip)
end

local function stopNoclip()
    isNoclipping = false
    toggleButton.Text = "START NOCLIP"
    toggleButton.BackgroundColor3 = Color3.fromRGB(65, 105, 225)
    statusText.Text = "Status: OFF"
    statusText.TextColor3 = Color3.fromRGB(200, 200, 200)
    
    if noclipConnection then
        noclipConnection:Disconnect()
        noclipConnection = nil
    end
    
    clip()
end

local function toggleNoclip()
    if isNoclipping then
        stopNoclip()
    else
        startNoclip()
    end
end

local function minimizeGUI()
    isMinimized = true
    contentFrame.Visible = false
    mainFrame.Size = UDim2.new(0, 250, 0, 40)
    minimizeButton.Text = "+"
    madeByText.Visible = false
end

local function maximizeGUI()
    isMinimized = false
    contentFrame.Visible = true
    mainFrame.Size = UDim2.new(0, 250, 0, 180)
    minimizeButton.Text = "-"
    madeByText.Visible = true
end

local function toggleMinimize()
    if isMinimized then
        maximizeGUI()
    else
        minimizeGUI()
    end
end

toggleButton.MouseButton1Click:Connect(toggleNoclip)

minimizeButton.MouseButton1Click:Connect(toggleMinimize)

toggleButton.MouseEnter:Connect(function()
    local tween = TweenService:Create(toggleButton, TweenInfo.new(0.2), {
        BackgroundTransparency = 0.2
    })
    tween:Play()
end)

toggleButton.MouseLeave:Connect(function()
    local tween = TweenService:Create(toggleButton, TweenInfo.new(0.2), {
        BackgroundTransparency = 0
    })
    tween:Play()
end)

minimizeButton.MouseEnter:Connect(function()
    local tween = TweenService:Create(minimizeButton, TweenInfo.new(0.2), {
        BackgroundTransparency = 0.2
    })
    tween:Play()
end)

minimizeButton.MouseLeave:Connect(function()
    local tween = TweenService:Create(minimizeButton, TweenInfo.new(0.2), {
        BackgroundTransparency = 0
    })
    tween:Play()
end)

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        isDragging = true
        dragStart = input.Position
        frameStart = mainFrame.Position
    end
end)

title.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch and isDragging then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(
            frameStart.X.Scale, 
            frameStart.X.Offset + delta.X,
            frameStart.Y.Scale, 
            frameStart.Y.Offset + delta.Y
        )
    end
end)

title.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        isDragging = false
    end
end)

local function onCharacterAdded(character)
    mainFrame.Visible = true
    if isNoclipping then
        stopNoclip()
    end
    
    character.Humanoid.Died:Connect(function()
        if isNoclipping then
            stopNoclip()
        end
    end)
end

player.CharacterAdded:Connect(onCharacterAdded)

if player.Character then
    onCharacterAdded(player.Character)
end

print("Noclip GUI loaded! Made by duller")