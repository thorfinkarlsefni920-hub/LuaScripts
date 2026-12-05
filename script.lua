-- Emir Exe - single-file Roblox client GUI
-- Auto Hammer: repeated clicks
-- Auto Gym: basic timed clicks, without target detection

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local old = PlayerGui:FindFirstChild("EmirExe")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "EmirExe"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = PlayerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(430, 285)
main.Position = UDim2.new(0.5, -215, 0.5, -142)
main.BackgroundColor3 = Color3.fromRGB(10, 12, 18)
main.BorderSizePixel = 0
main.Parent = gui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 9)
mainCorner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(28, 110, 220)
stroke.Thickness = 2
stroke.Parent = main

local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 38)
top.BackgroundColor3 = Color3.fromRGB(15, 25, 43)
top.BorderSizePixel = 0
top.Parent = main

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 8)
topCorner.Parent = top

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(13, 0)
title.Size = UDim2.new(1, -100, 1, 0)
title.Font = Enum.Font.GothamBold
title.Text = "Emir Exe"
title.TextColor3 = Color3.fromRGB(235, 242, 255)
title.TextSize = 17
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = top

local function makeButton(parent, text, pos, size)
    local b = Instance.new("TextButton")
    b.Position = pos
    b.Size = size
    b.BackgroundColor3 = Color3.fromRGB(25, 39, 61)
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = Color3.fromRGB(230, 238, 250)
    b.TextSize = 13
    b.Font = Enum.Font.GothamSemibold
    b.AutoButtonColor = true
    b.Parent = parent
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 6)
    c.Parent = b
    return b
end

local minimize = makeButton(top, "—", UDim2.new(1, -66, 0, 6), UDim2.fromOffset(27, 26))
local close = makeButton(top, "X", UDim2.new(1, -34, 0, 6), UDim2.fromOffset(27, 26))

local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.fromOffset(10, 49)
sidebar.Size = UDim2.fromOffset(112, 190)
sidebar.BackgroundColor3 = Color3.fromRGB(15, 19, 28)
sidebar.BorderSizePixel = 0
sidebar.Parent = main
Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 7)

local home = Instance.new("TextLabel")
home.BackgroundColor3 = Color3.fromRGB(24, 52, 88)
home.BorderSizePixel = 0
home.Position = UDim2.fromOffset(8, 10)
home.Size = UDim2.new(1, -16, 0, 34)
home.Text = "⌂   Home"
home.TextColor3 = Color3.fromRGB(245, 248, 255)
home.TextSize = 14
home.Font = Enum.Font.GothamBold
home.Parent = sidebar
Instance.new("UICorner", home).CornerRadius = UDim.new(0, 6)

local userLabel = Instance.new("TextLabel")
userLabel.BackgroundTransparency = 1
userLabel.Position = UDim2.new(0, 7, 1, -42)
userLabel.Size = UDim2.new(1, -14, 0, 34)
userLabel.Text = "User: " .. LocalPlayer.Name
userLabel.TextColor3 = Color3.fromRGB(145, 160, 180)
userLabel.TextSize = 10
userLabel.Font = Enum.Font.Gotham
userLabel.TextWrapped = true
userLabel.Parent = sidebar

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(133, 49)
content.Size = UDim2.new(1, -143, 1, -91)
content.BackgroundTransparency = 1
content.Parent = main

local heading = Instance.new("TextLabel")
heading.BackgroundTransparency = 1
heading.Size = UDim2.new(1, 0, 0, 27)
heading.Text = "Automation"
heading.TextColor3 = Color3.fromRGB(220, 232, 250)
heading.TextSize = 15
heading.Font = Enum.Font.GothamBold
heading.TextXAlignment = Enum.TextXAlignment.Left
heading.Parent = content

local function sendClick()
    if typeof(mouse1click) == "function" then
        mouse1click()
        return true
    end
    if typeof(VirtualInputManager) == "Instance" then
        pcall(function()
            local pos = UserInputService:GetMouseLocation()
            VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, true, game, 0)
            VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 0)
        end)
        return true
    end
    return false
end

local running = {Hammer = false, Gym = false}
local intervals = {Hammer = 0.12, Gym = 0.20}

local function createToggle(labelText, y, key, note)
    local row = Instance.new("Frame")
    row.Position = UDim2.fromOffset(0, y)
    row.Size = UDim2.new(1, 0, 0, 69)
    row.BackgroundColor3 = Color3.fromRGB(17, 23, 34)
    row.BorderSizePixel = 0
    row.Parent = content
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 7)

    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Position = UDim2.fromOffset(12, 7)
    label.Size = UDim2.new(1, -100, 0, 24)
    label.Text = labelText
    label.TextColor3 = Color3.fromRGB(240, 244, 252)
    label.TextSize = 14
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = row

    local desc = Instance.new("TextLabel")
    desc.BackgroundTransparency = 1
    desc.Position = UDim2.fromOffset(12, 32)
    desc.Size = UDim2.new(1, -105, 0, 26)
    desc.Text = note
    desc.TextColor3 = Color3.fromRGB(140, 155, 176)
    desc.TextSize = 10
    desc.Font = Enum.Font.Gotham
    desc.TextXAlignment = Enum.TextXAlignment.Left
    desc.TextWrapped = true
    desc.Parent = row

    local toggle = makeButton(row, "OFF", UDim2.new(1, -76, 0.5, -14), UDim2.fromOffset(64, 28))
    toggle.BackgroundColor3 = Color3.fromRGB(65, 42, 48)

    toggle.MouseButton1Click:Connect(function()
        running[key] = not running[key]
        toggle.Text = running[key] and "ON" or "OFF"
        toggle.BackgroundColor3 = running[key] and Color3.fromRGB(25, 115, 75) or Color3.fromRGB(65, 42, 48)
        if running[key] then
            task.spawn(function()
                while running[key] and gui.Parent do
                    sendClick()
                    task.wait(intervals[key])
                end
            end)
        end
    end)
end

createToggle("Auto Hammer", 34, "Hammer", "Repeatedly clicks while enabled")
createToggle("Auto Gym", 113, "Gym", "Basic timed clicks; no target tracking")

local status = Instance.new("TextLabel")
status.BackgroundTransparency = 1
status.Position = UDim2.new(0, 133, 1, -34)
status.Size = UDim2.new(1, -145, 0, 22)
status.Text = "Drag the title bar to move  •  Minimize with —"
status.TextColor3 = Color3.fromRGB(105, 125, 150)
status.TextSize = 10
status.Font = Enum.Font.Gotham
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = main

-- Dragging
local dragging, dragStart, startPos

top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local minimized = false

minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    for _, child in ipairs(main:GetChildren()) do
        if child ~= top and child ~= stroke then
            child.Visible = not minimized
        end
    end
    main.Size = minimized and UDim2.fromOffset(430, 38) or UDim2.fromOffset(430, 285)
    minimize.Text = minimized and "+" or "—"
end)

close.MouseButton1Click:Connect(function()
    running.Hammer = false
    running.Gym = false
    gui:Destroy()
end)