local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

if LocalPlayer.PlayerGui:FindFirstChild("MainMenuGui") then
    LocalPlayer.PlayerGui.MainMenuGui:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "MainMenuGui"
gui.ResetOnSpawn = false
gui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 400, 0, 250)
main.Position = UDim2.new(0.5, -200, 0.5, -125)
main.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
main.Active = true
main.ClipsDescendants = true
main.Parent = gui
local MAIN_INIT_POS = main.Position

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = main

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 35)
header.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
header.BorderSizePixel = 2
header.BorderColor3 = Color3.fromRGB(170, 0, 255)
header.Parent = main
local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 12)
headerCorner.Parent = header

-- ❌ крестик
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0.5, -15)
closeBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
closeBtn.Text = "X"
closeBtn.Font = Enum.Font.FredokaOne
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 16
closeBtn.Parent = header
local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeBtn

-- _ сворачивание
local miniBtn = Instance.new("TextButton")
miniBtn.Size = UDim2.new(0, 30, 0, 30)
miniBtn.Position = UDim2.new(1, -70, 0.5, -15)
miniBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
miniBtn.Text = "_"
miniBtn.Font = Enum.Font.FredokaOne
miniBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
miniBtn.TextSize = 16
miniBtn.Parent = header
local miniCornerBtn = Instance.new("UICorner")
miniCornerBtn.CornerRadius = UDim.new(0, 8)
miniCornerBtn.Parent = miniBtn

-- левая панель (вкладки) со скроллом
local sideTabs = Instance.new("ScrollingFrame")
sideTabs.Size = UDim2.new(0, 100, 1, -35)
sideTabs.Position = UDim2.new(0, 0, 0, 35)
sideTabs.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
sideTabs.BorderSizePixel = 2
sideTabs.BorderColor3 = Color3.fromRGB(170, 0, 255)
sideTabs.ScrollBarThickness = 4
sideTabs.CanvasSize = UDim2.new(0, 0, 0, 0)
sideTabs.AutomaticCanvasSize = Enum.AutomaticSize.Y
sideTabs.Parent = main
local sideCorner = Instance.new("UICorner")
sideCorner.CornerRadius = UDim.new(0, 12)
sideCorner.Parent = sideTabs

-- контент со скроллом
local content = Instance.new("ScrollingFrame")
content.Size = UDim2.new(1, -100, 1, -35)
content.Position = UDim2.new(0, 100, 0, 35)
content.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
content.BorderSizePixel = 0
content.ScrollBarThickness = 6
content.CanvasSize = UDim2.new(0, 0, 0, 0)
content.AutomaticCanvasSize = Enum.AutomaticSize.Y
content.Parent = main
local contentCorner = Instance.new("UICorner")
contentCorner.CornerRadius = UDim.new(0, 12)
contentCorner.Parent = content

-- кружок
local miniCircle = Instance.new("TextButton")
miniCircle.Size = UDim2.new(0, 40, 0, 40)
miniCircle.Position = UDim2.new(0.5, -20, 0.5, -20)
miniCircle.BackgroundColor3 = Color3.fromRGB(170, 0, 255)
miniCircle.Text = ""
miniCircle.TextTransparency = 1
miniCircle.Visible = false
miniCircle.Active = true
miniCircle.ZIndex = 10
miniCircle.Parent = gui
local miniCircleCorner = Instance.new("UICorner")
miniCircleCorner.CornerRadius = UDim.new(1, 0)
miniCircleCorner.Parent = miniCircle
local ring = Instance.new("UIStroke")
ring.Thickness = 1.5
ring.Color = Color3.fromRGB(230, 200, 255)
ring.Parent = miniCircle

-- 🔠 текст "N" в кружке
local miniLabel = Instance.new("TextLabel")
miniLabel.Size = UDim2.new(1, 0, 1, 0)
miniLabel.BackgroundTransparency = 1
miniLabel.Text = "N"
miniLabel.Font = Enum.Font.FredokaOne
miniLabel.TextSize = 20
miniLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
miniLabel.Parent = miniCircle

-- drag
local function enableDrag(handle, frame)
    local dragging, dragInput, dragStart, startPos
    local function updateDrag(input)
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    handle.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            updateDrag(input)
        end
    end)
end
enableDrag(header, main)
enableDrag(miniCircle, miniCircle)

-- закрытие
closeBtn.MouseButton1Click:Connect(function()
    TweenService:Create(main, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.new(main.Position.X.Scale, main.Position.X.Offset, -1, 0)
    }):Play()
    task.wait(0.35)
    gui:Destroy()
end)

-- сворачивание
miniBtn.MouseButton1Click:Connect(function()
    miniCircle.Position = UDim2.new(0, main.AbsolutePosition.X + main.AbsoluteSize.X - 50, 0, main.AbsolutePosition.Y)
    miniCircle.Visible = true
    main.Visible = false
end)

-- разворачивание
miniCircle.MouseButton1Click:Connect(function()
    main.Visible = true
    miniCircle.Visible = false
end)

-- toggle по бинду (N)
UIS.InputBegan:Connect(function(input, gpe)
    if not gpe and input.KeyCode == Enum.KeyCode.N then
        main.Visible = not main.Visible
        miniCircle.Visible = not main.Visible
    end
end)
