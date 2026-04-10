local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local onenabledshotho = false

local currentKeybind = Enum.KeyCode.RightShift  -- Default key

-- GUI
local screenGui = Instance.new("ScreenGui")
screenGui.ResetOnSpawn = false
screenGui.Parent = game.CoreGui

local buttonFrame = Instance.new("Frame")
buttonFrame.Size = UDim2.new(0, 140, 0, 55)
buttonFrame.Position = UDim2.new(0.1, 0, 0.7, 0)
buttonFrame.BackgroundTransparency = 0
buttonFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
buttonFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = buttonFrame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(0, 0, 0)
stroke.Thickness = 2
stroke.Parent = buttonFrame

local glow = Instance.new("UIStroke")
glow.Color = Color3.fromRGB(255, 255, 255)
glow.Thickness = 6
glow.Transparency = 0.7
glow.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
glow.Parent = buttonFrame

local imgFrame = Instance.new("Frame")
imgFrame.Size = UDim2.new(1, -8, 1, -8)
imgFrame.Position = UDim2.new(0, 4, 0, 4)
imgFrame.BackgroundTransparency = 1
imgFrame.Parent = buttonFrame

local bg = Instance.new("ImageLabel")
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundTransparency = 1
bg.Image = "rbxassetid://97814938166007"
bg.Parent = imgFrame

local greenOverlay = Instance.new("Frame")
greenOverlay.Size = UDim2.new(1, -8, 1, -8)
greenOverlay.Position = UDim2.new(0, 4, 0, 4)
greenOverlay.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
greenOverlay.BackgroundTransparency = 0.88
greenOverlay.Visible = false
greenOverlay.ZIndex = 2
greenOverlay.Parent = buttonFrame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0.55, 0)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Rivals"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.TextScaled = true
title.ZIndex = 3
title.Parent = buttonFrame

local titleOutline = Instance.new("UIStroke")
titleOutline.Color = Color3.new(0, 0, 0)
titleOutline.Thickness = 2
titleOutline.Parent = title

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, 0, 0.3, 0)
subtitle.Position = UDim2.new(0, 0, 0.55, 0)
subtitle.BackgroundTransparency = 1
subtitle.Text = "one shot"
subtitle.TextColor3 = Color3.fromRGB(200, 200, 200)
subtitle.Font = Enum.Font.Gotham
subtitle.TextScaled = true
subtitle.ZIndex = 3
subtitle.Parent = buttonFrame

local subtitleOutline = Instance.new("UIStroke")
subtitleOutline.Color = Color3.new(0, 0, 0)
subtitleOutline.Thickness = 1.5
subtitleOutline.Parent = subtitle

-- Keybind Display Label
local keybindLabel = Instance.new("TextLabel")
keybindLabel.Size = UDim2.new(1, 0, 0.15, 0)
keybindLabel.Position = UDim2.new(0, 0, 0.85, 0)
keybindLabel.BackgroundTransparency = 1
keybindLabel.Text = "[ RightShift ]"
keybindLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
keybindLabel.Font = Enum.Font.Gotham
keybindLabel.TextScaled = true
keybindLabel.ZIndex = 3
keybindLabel.Parent = buttonFrame

local keybindOutline = Instance.new("UIStroke")
keybindOutline.Color = Color3.new(0, 0, 0)
keybindOutline.Thickness = 1
keybindOutline.Parent = keybindLabel

-- Function to update keybind label
local function updateKeybindLabel()
    keybindLabel.Text = "[ " .. currentKeybind.Name .. " ]"
end
updateKeybindLabel()

-- ==================== KEYBIND SELECTOR ====================
local selectingKeybind = false

buttonFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        if not selectingKeybind then
            selectingKeybind = true
            keybindLabel.Text = "[ Press any key... ]"
            keybindLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
        end
    end
end)

-- Listen for key press when selecting
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end

    if selectingKeybind then
        if input.KeyCode ~= Enum.KeyCode.Unknown then
            currentKeybind = input.KeyCode
            selectingKeybind = false
            updateKeybindLabel()
            keybindLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
        end
        return
    end

    -- Normal toggle with current keybind
    if input.KeyCode == currentKeybind then
        local char = LocalPlayer.Character
        if not char then return end

        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end

        onenabledshotho = not onenabledshotho
        greenOverlay.Visible = onenabledshotho

        if onenabledshotho then
            task.spawn(function()
                while onenabledshotho do
                    local humanoid = char:FindFirstChildOfClass("Humanoid")
                    if humanoid and humanoid.MaxHealth > 0 and (humanoid.Health / humanoid.MaxHealth) <= 0.2 then
                        onenabledshotho = false
                        greenOverlay.Visible = false
                        break
                    end

                    local pos = hrp.Position
                    hrp.CFrame = CFrame.new(pos.X, pos.Y - 795679695796326795679695796326, pos.Z)
                    task.wait(0.01)
                end
            end)
        end
    end
end)

-- ==================== DRAG SYSTEM ====================
local dragging = false
local dragStart
local startPos

buttonFrame.InputBegan:Connect(function(input)
    if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) and not selectingKeybind then
        dragging = true
        dragStart = input.Position
        startPos = buttonFrame.Position
    end
end)

buttonFrame.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        buttonFrame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)
