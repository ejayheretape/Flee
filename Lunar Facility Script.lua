local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local Lunar = Instance.new("ScreenGui")
Lunar.Name = "Lunar"
Lunar.ResetOnSpawn = false
Lunar.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Lunar.Parent = PlayerGui

local function makeDraggable(frame, handle)
    handle = handle or frame
    local dragging, dragInput, mousePos, framePos
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            mousePos = input.Position
            framePos = frame.Position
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
    RunService.RenderStepped:Connect(function()
        if dragging and dragInput then
            local delta = dragInput.Position - mousePos
            frame.Position = UDim2.new(framePos.X.Scale, framePos.X.Offset + delta.X, framePos.Y.Scale, framePos.Y.Offset + delta.Y)
        end
    end)
end

local function createWindow(name, size, title)
    local win = Instance.new("Frame")
    win.Name = name
    win.Size = size
    win.Position = UDim2.new(0.5, -size.X.Offset/2, 0.5, -size.Y.Offset/2)
    win.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
    win.BorderSizePixel = 0
    win.ClipsDescendants = true
    win.Visible = false
    win.Parent = Lunar

    local shadow = Instance.new("ImageLabel")
    shadow.Name = "Shadow"
    shadow.Size = UDim2.new(1, 20, 1, 20)
    shadow.Position = UDim2.new(0, -10, 0, -10)
    shadow.BackgroundTransparency = 1
    shadow.Image = "rbxassetid://6014261993"
    shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
    shadow.ImageTransparency = 0.6
    shadow.ScaleType = Enum.ScaleType.Slice
    shadow.SliceCenter = Rect.new(20, 20, 280, 280)
    shadow.ZIndex = 0
    shadow.Parent = win

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 14)
    corner.Parent = win

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(55, 55, 70)
    stroke.Thickness = 1.5
    stroke.Parent = win

    local top = Instance.new("Frame")
    top.Name = "TopBar"
    top.Size = UDim2.new(1, 0, 0, 50)
    top.BackgroundColor3 = Color3.fromRGB(22, 22, 32)
    top.BorderSizePixel = 0
    top.ZIndex = 10
    top.Parent = win

    local topCorner = Instance.new("UICorner")
    topCorner.CornerRadius = UDim.new(0, 14)
    topCorner.Parent = top

    local topStroke = Instance.new("UIStroke")
    topStroke.Color = Color3.fromRGB(45, 45, 60)
    topStroke.Thickness = 1
    topStroke.Parent = top

    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 40, 55)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(22, 22, 32))
    }
    gradient.Rotation = 90
    gradient.Parent = top

    makeDraggable(win, top)

    local titleLbl = Instance.new("TextLabel")
    titleLbl.Size = UDim2.new(0.7, 0, 1, 0)
    titleLbl.Position = UDim2.new(0, 18, 0, 0)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Text = title
    titleLbl.TextColor3 = Color3.fromRGB(240, 240, 250)
    titleLbl.TextScaled = true
    titleLbl.Font = Enum.Font.GothamBold
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.ZIndex = 11
    titleLbl.Parent = top

    return win, top
end

local MainMenu, MainTop = createWindow("MainMenu", UDim2.new(0, 480, 0, 380), "Lunar")
local Body = Instance.new("Frame")
Body.Size = UDim2.new(1, -24, 1, -70)
Body.Position = UDim2.new(0, 12, 0, 58)
Body.BackgroundColor3 = Color3.fromRGB(35, 35, 48)
Body.BackgroundTransparency = 0.05
Body.Parent = MainMenu

local bodyCorner = Instance.new("UICorner")
bodyCorner.CornerRadius = UDim.new(0, 12)
bodyCorner.Parent = Body

local bodyStroke = Instance.new("UIStroke")
bodyStroke.Color = Color3.fromRGB(60, 60, 80)
bodyStroke.Thickness = 1
bodyStroke.Parent = Body

local Grid = Instance.new("UIGridLayout")
Grid.CellSize = UDim2.new(0, 145, 0, 145)
Grid.CellPadding = UDim2.new(0, 16, 0, 16)
Grid.HorizontalAlignment = Enum.HorizontalAlignment.Center
Grid.VerticalAlignment = Enum.VerticalAlignment.Center
Grid.Parent = Body

-- ESP Menu (reverted from "Visual")
local ESPMenu, ESPTop = createWindow("ESPMenu", UDim2.new(0, 540, 0, 240), "ESP")
local ESPBody = Instance.new("ScrollingFrame")
ESPBody.Size = UDim2.new(1, -24, 1, -70)
ESPBody.Position = UDim2.new(0, 12, 0, 58)
ESPBody.BackgroundColor3 = Color3.fromRGB(35, 35, 48)
ESPBody.BackgroundTransparency = 0.05
ESPBody.BorderSizePixel = 0
ESPBody.ScrollBarThickness = 4
ESPBody.ScrollBarImageColor3 = Color3.fromRGB(100, 100, 120)
ESPBody.AutomaticCanvasSize = Enum.AutomaticSize.Y
ESPBody.CanvasSize = UDim2.new(0, 0, 0, 0)
ESPBody.ScrollingDirection = Enum.ScrollingDirection.Y
ESPBody.ElasticBehavior = Enum.ElasticBehavior.Never
ESPBody.Parent = ESPMenu

local espCorner = Instance.new("UICorner")
espCorner.CornerRadius = UDim.new(0, 12)
espCorner.Parent = ESPBody

local espStroke = Instance.new("UIStroke")
espStroke.Color = Color3.fromRGB(60, 60, 80)
espStroke.Thickness = 1
espStroke.Parent = ESPBody

local ESPList = Instance.new("UIListLayout")
ESPList.Padding = UDim.new(0, 12)
ESPList.HorizontalAlignment = Enum.HorizontalAlignment.Center
ESPList.SortOrder = Enum.SortOrder.LayoutOrder
ESPList.Parent = ESPBody

-- Tools Menu (reverted from "Remotes")
local ToolsMenu, ToolsTop = createWindow("ToolsMenu", UDim2.new(0, 540, 0, 360), "Tools")
local ToolsBody = ESPBody:Clone()
ToolsBody.Size = UDim2.new(1, -24, 1, -70)
ToolsBody.AutomaticCanvasSize = Enum.AutomaticSize.Y
ToolsBody.CanvasSize = UDim2.new(0, 0, 0, 0)
ToolsBody.ElasticBehavior = Enum.ElasticBehavior.Never
ToolsBody.Parent = ToolsMenu

local ToolsList = ESPList:Clone()
ToolsList.Parent = ToolsBody

local LocalPlayerMenu, LocalPlayerTop = createWindow("LocalPlayerMenu", UDim2.new(0, 540, 0, 300), "LocalPlayer")
local LocalPlayerBody = ESPBody:Clone()
LocalPlayerBody.Size = UDim2.new(1, -24, 1, -70)
LocalPlayerBody.AutomaticCanvasSize = Enum.AutomaticSize.Y
LocalPlayerBody.CanvasSize = UDim2.new(0, 0, 0, 0)
LocalPlayerBody.ElasticBehavior = Enum.ElasticBehavior.Never
LocalPlayerBody.Parent = LocalPlayerMenu

local LocalPlayerList = ESPList:Clone()
LocalPlayerList.Parent = LocalPlayerBody

local function createBackButton(parent)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 44, 0, 44)
    btn.Position = UDim2.new(1, -90, 0.5, -22)
    btn.BackgroundColor3 = Color3.fromRGB(70, 70, 85)
    btn.Text = "<"
    btn.TextColor3 = Color3.fromRGB(240, 240, 250)
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamBold
    btn.ZIndex = 11
    btn.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = btn

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(90, 90, 110)
    stroke.Thickness = 1.5
    stroke.Parent = btn

    btn.MouseButton1Click:Connect(function()
        LocalPlayerMenu.Visible = false
        ToolsMenu.Visible = false
        ESPMenu.Visible = false
        MainMenu.Visible = true
    end)

    return btn
end

createBackButton(ESPTop)
createBackButton(ToolsTop)
createBackButton(LocalPlayerTop)

local Viewport = Instance.new("ViewportFrame")
Viewport.Size = UDim2.new(0.38, 0, 0.38, 0)
Viewport.Position = UDim2.new(0, 12, 0.62, -12)
Viewport.BackgroundColor3 = Color3.fromRGB(22, 22, 32)
Viewport.BackgroundTransparency = 0.1
Viewport.Visible = false
Viewport.Parent = Lunar

local viewCorner = Instance.new("UICorner")
viewCorner.CornerRadius = UDim.new(0, 12)
viewCorner.Parent = Viewport

local viewStroke = Instance.new("UIStroke")
viewStroke.Color = Color3.fromRGB(60, 60, 80)
viewStroke.Thickness = 1
viewStroke.Parent = Viewport

local TabFrame = Instance.new("Frame")
TabFrame.Size = UDim2.new(0.08, 0, 0.2, 0)
TabFrame.Position = UDim2.new(1, -12, 0.5, 0)
TabFrame.AnchorPoint = Vector2.new(1, 0.5)
TabFrame.BackgroundTransparency = 1
TabFrame.Parent = Lunar

local TabButton = Instance.new("ImageButton")
TabButton.Size = UDim2.new(1, 0, 1, 0)
TabButton.BackgroundColor3 = Color3.fromRGB(22, 22, 32)
TabButton.Image = "rbxassetid://11570895459"
TabButton.ImageColor3 = Color3.fromRGB(160, 160, 180)
TabButton.Parent = TabFrame

local tabCorner = Instance.new("UICorner")
tabCorner.CornerRadius = UDim.new(0, 14)
tabCorner.Parent = TabButton

local tabStroke = Instance.new("UIStroke")
tabStroke.Color = Color3.fromRGB(55, 55, 75)
tabStroke.Thickness = 1.5
tabStroke.Parent = TabButton

TabButton.MouseEnter:Connect(function()
    TweenService:Create(TabButton, TweenInfo.new(0.2), {
        BackgroundTransparency = 0.15,
        ImageColor3 = Color3.fromRGB(220, 220, 240)
    }):Play()
end)

TabButton.MouseLeave:Connect(function()
    TweenService:Create(TabButton, TweenInfo.new(0.2), {
        BackgroundTransparency = 0,
        ImageColor3 = Color3.fromRGB(160, 160, 180)
    }):Play()
end)

local TabLabel = Instance.new("TextLabel")
TabLabel.Size = UDim2.new(1, 0, 0.28, 0)
TabLabel.Position = UDim2.new(0, 0, 0.72, 0)
TabLabel.AnchorPoint = Vector2.new(0.5, 1)
TabLabel.BackgroundTransparency = 1
TabLabel.Text = ""
TabLabel.TextColor3 = Color3.fromRGB(240, 240, 250)
TabLabel.TextScaled = true
TabLabel.Font = Enum.Font.GothamBold
TabLabel.Parent = TabButton

local function createMenuButton(parent, text, icon, order)
    local btn = Instance.new("ImageButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
    btn.LayoutOrder = order
    btn.Parent = parent

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 14)
    btnCorner.Parent = btn

    local btnStroke = Instance.new("UIStroke")
    btnStroke.Color = Color3.fromRGB(70, 70, 90)
    btnStroke.Thickness = 1.2
    btnStroke.Parent = btn

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0.32, 0)
    label.Position = UDim2.new(0, 0, 0.68, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(240, 240, 250)
    label.TextScaled = true
    label.Font = Enum.Font.GothamSemibold
    label.Parent = btn

    local img = Instance.new("ImageLabel")
    img.Size = UDim2.new(0.58, 0, 0.58, 0)
    img.Position = UDim2.new(0.5, 0, 0.16, 0)
    img.AnchorPoint = Vector2.new(0.5, 0)
    img.BackgroundTransparency = 1
    img.Image = icon
    img.ImageColor3 = Color3.fromRGB(190, 190, 210)
    img.Parent = btn

    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(65, 65, 85)}):Play()
    end)

    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(45, 45, 60)}):Play()
    end)

    return btn
end

local function createToggle(parent, name, text, layout)
    local btn = Instance.new("TextButton")
    btn.Name = name
    btn.Size = UDim2.new(0, 460, 0, 52)
    btn.BackgroundColor3 = Color3.fromRGB(220, 45, 45)
    btn.Text = "  " .. text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamSemibold
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.LayoutOrder = layout
    btn.Parent = parent

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 12)
    btnCorner.Parent = btn

    local btnStroke = Instance.new("UIStroke")
    btnStroke.Color = Color3.fromRGB(200, 30, 30)
    btnStroke.Thickness = 1.5
    btnStroke.Parent = btn

    local icon = Instance.new("ImageLabel")
    icon.Size = UDim2.new(0, 32, 0, 32)
    icon.Position = UDim2.new(0, 12, 0.5, -16)
    icon.BackgroundTransparency = 1
    icon.Image = "rbxassetid://3926307971"
    icon.ImageRectOffset = Vector2.new(884, 284)
    icon.ImageRectSize = Vector2.new(36, 36)
    icon.Parent = btn

    return btn, icon
end

local function createButton(parent, name, text, layout)
    local btn = Instance.new("TextButton")
    btn.Name = name
    btn.Size = UDim2.new(0, 460, 0, 52)
    btn.BackgroundColor3 = Color3.fromRGB(60, 120, 220)
    btn.Text = "  " .. text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamSemibold
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.LayoutOrder = layout
    btn.Parent = parent

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 12)
    btnCorner.Parent = btn

    local btnStroke = Instance.new("UIStroke")
    btnStroke.Color = Color3.fromRGB(40, 100, 200)
    btnStroke.Thickness = 1.5
    btnStroke.Parent = btn

    local icon = Instance.new("ImageLabel")
    icon.Size = UDim2.new(0, 32, 0, 32)
    icon.Position = UDim2.new(0, 12, 0.5, -16)
    icon.BackgroundTransparency = 1
    icon.Image = "rbxassetid://3926307971"
    icon.ImageRectOffset = Vector2.new(764, 244)
    icon.ImageRectSize = Vector2.new(36, 36)
    icon.Parent = btn

    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(80, 140, 240)}):Play()
    end)

    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60, 120, 220)}):Play()
    end)

    return btn
end

local function createSlider(parent, name, min, max, default, layout)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 460, 0, 70)
    frame.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
    frame.LayoutOrder = layout
    frame.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = frame

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(70, 70, 90)
    stroke.Thickness = 1.2
    stroke.Parent = frame

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -20, 0.4, 0)
    title.Position = UDim2.new(0, 10, 0, 5)
    title.BackgroundTransparency = 1
    title.Text = name
    title.TextColor3 = Color3.fromRGB(240, 240, 250)
    title.TextScaled = true
    title.Font = Enum.Font.GothamSemibold
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = frame

    local valueLabel = Instance.new("TextLabel")
    valueLabel.Size = UDim2.new(0.3, 0, 0.4, 0)
    valueLabel.Position = UDim2.new(0.7, -10, 0, 5)
    valueLabel.BackgroundTransparency = 1
    valueLabel.Text = tostring(default)
    valueLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
    valueLabel.TextScaled = true
    valueLabel.Font = Enum.Font.GothamBold
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right
    valueLabel.Parent = frame

    local track = Instance.new("Frame")
    track.Size = UDim2.new(1, -20, 0.15, 0)
    track.Position = UDim2.new(0, 10, 0.7, 0)
    track.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    track.BorderSizePixel = 0
    track.Parent = frame

    local trackCorner = Instance.new("UICorner")
    trackCorner.CornerRadius = UDim.new(0, 6)
    trackCorner.Parent = track

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(60, 160, 255)
    fill.BorderSizePixel = 0
    fill.Parent = track

    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(0, 6)
    fillCorner.Parent = fill

    local knob = Instance.new("ImageButton")
    knob.Size = UDim2.new(0, 24, 0, 24)
    knob.Position = UDim2.new((default - min) / (max - min), -12, 0.5, -12)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.Image = "rbxassetid://3570695787"
    knob.ScaleType = Enum.ScaleType.Slice
    knob.SliceCenter = Rect.new(100, 100, 100, 100)
    knob.Parent = track

    local knobCorner = Instance.new("UICorner")
    knobCorner.CornerRadius = UDim.new(1, 0)
    knobCorner.Parent = knob

    local dragging = false
    local inputConn

    local function updateKnob(input)
        local relativeX = math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
        local value = min + (max - min) * relativeX
        value = math.floor(value + 0.5)

        fill.Size = UDim2.new(relativeX, 0, 1, 0)
        knob.Position = UDim2.new(relativeX, -12, 0.5, -12)
        valueLabel.Text = tostring(value)

        return value
    end

    knob.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            if inputConn then inputConn:Disconnect() end
            inputConn = UserInputService.InputChanged:Connect(function(inp)
                if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
                    updateKnob(inp)
                end
            end)
        end
    end)

    knob.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
            if inputConn then inputConn:Disconnect() end
        end
    end)

    return {
        Frame = frame,
        ValueLabel = valueLabel,
        Update = function(newValue)
            newValue = math.clamp(newValue, min, max)
            local ratio = (newValue - min) / (max - min)
            fill.Size = UDim2.new(ratio, 0, 1, 0)
            knob.Position = UDim2.new(ratio, -12, 0.5, -12)
            valueLabel.Text = tostring(newValue)
            return newValue
        end,
        GetValue = function()
            return tonumber(valueLabel.Text) or default
        end
    }
end

-- Main Menu Buttons (reverted names)
local ESPBtn = createMenuButton(Body, "ESP", "rbxassetid://2594274683", 1)
local ToolsBtn = createMenuButton(Body, "Tools", "rbxassetid://12403104094", 2)
local LocalPlayerBtn = createMenuButton(Body, "LocalPlayer", "rbxassetid://7734053495", 3)

-- ESP Menu Toggles
local PlayerESP, PlayerIcon = createToggle(ESPBody, "PlayerESP", "Player ESP", 1)
local PodsESP, PodsIcon = createToggle(ESPBody, "PodsESP", "Pods ESP", 2)
local ExitsESP, ExitsIcon = createToggle(ESPBody, "ExitsESP", "Exits ESP", 3)
local PCESP, PCIcon = createToggle(ESPBody, "PCESP", "PC ESP", 4)

-- Tools Menu Toggles & Buttons
local NeverFail, NFIcon = createToggle(ToolsBody, "NeverFail", "Never Fail", 0)
local AutoInteract, AIIcon = createToggle(ToolsBody, "AutoInteract", "Auto Interact", 1)
local TpNearestPC = createButton(ToolsBody, "TpNearestPC", "Tp to Safe PC", 2)
local TpNearestExit = createButton(ToolsBody, "TpNearestExit", "Tp to Nearest Exit", 3)
local BeastCam, BCIcon = createToggle(ToolsBody, "BeastCam", "Beast Cam", 4)

-- LocalPlayer Menu
local SpeedToggle, SpeedIcon = createToggle(LocalPlayerBody, "SpeedToggle", "Speed Hack", 0)
local JumpToggle, JumpIcon = createToggle(LocalPlayerBody, "JumpToggle", "Jump Hack", 1)
local PhaseToggle, PhaseIcon = createToggle(LocalPlayerBody, "PhaseToggle", "Phase Walls", 2)

local SpeedSlider = createSlider(LocalPlayerBody, "WalkSpeed", 16, 200, 40, 3)
local JumpSlider = createSlider(LocalPlayerBody, "JumpPower", 50, 300, 100, 4)

local toggles = {
    pods = false, player = false, exits = false, pc = false,
    neverfail = false, autointeract = false, beastcam = false,
    speed = false, jump = false, phase = false
}

local speedConnection, jumpConnection, phaseConnection
local characterParts = {}
local MIN_DISTANCE_FROM_BEAST = 40
local DEFAULT_WALKSPEED = 16
local DEFAULT_JUMPPOWER = 50

local function setToggle(btn, icon, state)
    if state then
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(45, 180, 45)}):Play()
        TweenService:Create(btn.UIStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(60, 220, 60)}):Play()
        icon.ImageRectOffset = Vector2.new(804, 284)
    else
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(220, 45, 45)}):Play()
        TweenService:Create(btn.UIStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(200, 30, 30)}):Play()
        icon.ImageRectOffset = Vector2.new(884, 284)
    end
end

TabButton.MouseButton1Click:Connect(function()
    ESPMenu.Visible = false
    ToolsMenu.Visible = false
    LocalPlayerMenu.Visible = false
    MainMenu.Visible = not MainMenu.Visible
end)

ESPBtn.MouseButton1Click:Connect(function()
    MainMenu.Visible = false
    ESPMenu.Visible = true
end)

ToolsBtn.MouseButton1Click:Connect(function()
    MainMenu.Visible = false
    ToolsMenu.Visible = true
end)

LocalPlayerBtn.MouseButton1Click:Connect(function()
    MainMenu.Visible = false
    LocalPlayerMenu.Visible = true
end)

local function connectESP(btn, icon, key)
    btn.MouseButton1Click:Connect(function()
        toggles[key] = not toggles[key]
        setToggle(btn, icon, toggles[key])
        reloadESP()
    end)
end

connectESP(PlayerESP, PlayerIcon, "player")
connectESP(PodsESP, PodsIcon, "pods")
connectESP(ExitsESP, ExitsIcon, "exits")
connectESP(PCESP, PCIcon, "pc")

NeverFail.MouseButton1Click:Connect(function()
    toggles.neverfail = not toggles.neverfail
    setToggle(NeverFail, NFIcon, toggles.neverfail)
end)

AutoInteract.MouseButton1Click:Connect(function()
    toggles.autointeract = not toggles.autointeract
    setToggle(AutoInteract, AIIcon, toggles.autointeract)
end)

BeastCam.MouseButton1Click:Connect(function()
    toggles.beastcam = not toggles.beastcam
    setToggle(BeastCam, BCIcon, toggles.beastcam)
    Viewport.Visible = toggles.beastcam
    if toggles.beastcam then reloadBeastCam() else Viewport:ClearAllChildren() end
end)

SpeedToggle.MouseButton1Click:Connect(function()
    toggles.speed = not toggles.speed
    setToggle(SpeedToggle, SpeedIcon, toggles.speed)

    if speedConnection then
        speedConnection:Disconnect()
        speedConnection = nil
    end

    if toggles.speed then
        local value = SpeedSlider.GetValue()
        speedConnection = RunService.Heartbeat:Connect(function()
            local char = LocalPlayer.Character
            if char and char:FindFirstChild("Humanoid") then
                char.Humanoid.WalkSpeed = value
            end
        end)
    else
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.WalkSpeed = DEFAULT_WALKSPEED
        end
    end
end)

JumpToggle.MouseButton1Click:Connect(function()
    toggles.jump = not toggles.jump
    setToggle(JumpToggle, JumpIcon, toggles.jump)

    if jumpConnection then
        jumpConnection:Disconnect()
        jumpConnection = nil
    end

    if toggles.jump then
        local value = JumpSlider.GetValue()
        jumpConnection = RunService.Heartbeat:Connect(function()
            local char = LocalPlayer.Character
            if char and char:FindFirstChild("Humanoid") then
                char.Humanoid.JumpPower = value
            end
        end)
    else
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.JumpPower = DEFAULT_JUMPPOWER
        end
    end
end)

local function applyPhase()
    local char = LocalPlayer.Character
    if not char then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") and part.CanCollide and part.Name ~= "HumanoidRootPart" then
            characterParts[part] = true
            part.CanCollide = false
        end
    end
end

local function restorePhase()
    for part, _ in pairs(characterParts) do
        if part and part.Parent then
            part.CanCollide = true
        end
    end
    characterParts = {}
end

PhaseToggle.MouseButton1Click:Connect(function()
    toggles.phase = not toggles.phase
    setToggle(PhaseToggle, PhaseIcon, toggles.phase)
    if phaseConnection then 
        phaseConnection:Disconnect() 
        phaseConnection = nil
        restorePhase()
    end
    if toggles.phase then
        phaseConnection = RunService.Stepped:Connect(applyPhase)
    end
end)

RunService.Heartbeat:Connect(function()
    if toggles.speed then
        local value = SpeedSlider.GetValue()
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.WalkSpeed = value
        end
    end
    if toggles.jump then
        local value = JumpSlider.GetValue()
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.JumpPower = value
        end
    end
end)

function getBeast()
    for _, plr in ipairs(Players:GetPlayers()) do
        local stats = plr:FindFirstChild("TempPlayerStatsModule")
        if stats and stats:FindFirstChild("IsBeast") and stats.IsBeast.Value then
            return plr
        end
        if plr.Character and plr.Character:FindFirstChild("BeastPowers") then
            return plr
        end
    end
    return nil
end

function getSafePC()
    local beast = getBeast()
    local beastPos = beast and beast.Character and beast.Character:FindFirstChild("HumanoidRootPart")
    if not beastPos then return nil end

    local map = ReplicatedStorage:FindFirstChild("CurrentMap")
    if not map or not map.Value then return nil end

    local pcs = {}
    for _, obj in ipairs(map.Value:GetChildren()) do
        if obj.Name == "ComputerTable" and obj:FindFirstChild("Screen") and obj.Screen.BrickColor ~= BrickColor.new("Dark green") then
            local trigger = obj:FindFirstChild("ComputerTrigger1")
            if trigger then
                local distToBeast = (trigger.Position - beastPos.Position).Magnitude
                if distToBeast >= MIN_DISTANCE_FROM_BEAST then
                    table.insert(pcs, {pc = obj, trigger = trigger, dist = distToBeast})
                end
            end
        end
    end

    if #pcs == 0 then return nil end
    table.sort(pcs, function(a, b) return a.dist < b.dist end)
    return pcs[1]
end

TpNearestPC.MouseButton1Click:Connect(function()
    local safePC = getSafePC()
    if not safePC then return end

    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end

    char.HumanoidRootPart.CFrame = CFrame.new(safePC.trigger.Position + Vector3.new(0, 3, 0))
end)

function getNearestExit()
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return nil end
    local rootPos = char.HumanoidRootPart.Position

    local map = ReplicatedStorage:FindFirstChild("CurrentMap")
    if not map or not map.Value then return nil end

    local exits = {}
    for _, obj in ipairs(map.Value:GetChildren()) do
        if obj.Name == "ExitDoor" then
            local trigger = obj:FindFirstChild("Trigger") or obj:FindFirstChild("ExitTrigger")
            if trigger then
                local dist = (trigger.Position - rootPos).Magnitude
                table.insert(exits, {door = obj, trigger = trigger, dist = dist})
            end
        end
    end

    if #exits == 0 then return nil end
    table.sort(exits, function(a, b) return a.dist < b.dist end)
    return exits[1]
end

TpNearestExit.MouseButton1Click:Connect(function()
    local exit = getNearestExit()
    if not exit then return end

    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end

    char.HumanoidRootPart.CFrame = CFrame.new(exit.trigger.Position + Vector3.new(0, 3, 0))
end)

local espConnections = {}
local distanceLabels = {}
local espObjects = {}

local function createDistanceLabel()
    local label = Instance.new("BillboardGui")
    label.Size = UDim2.new(0, 100, 0, 30)
    label.StudsOffset = Vector3.new(0, 3, 0)
    label.AlwaysOnTop = true
    label.LightInfluence = 0
    label.MaxDistance = 500

    local frame = Instance.new("Frame", label)
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    frame.BackgroundTransparency = 0.5
    frame.BorderSizePixel = 0

    local corner = Instance.new("UICorner", frame)
    corner.CornerRadius = UDim.new(0, 6)

    local text = Instance.new("TextLabel", frame)
    text.Size = UDim2.new(1, 0, 1, 0)
    text.BackgroundTransparency = 1
    text.TextColor3 = Color3.fromRGB(255, 255, 255)
    text.TextScaled = true
    text.Font = Enum.Font.GothamBold
    text.TextStrokeTransparency = 0.7

    return label, text
end

local function updateDistanceLabels()
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local rootPos = char.HumanoidRootPart.Position

    for obj, textLabel in pairs(distanceLabels) do
        if obj and obj.Parent and textLabel and textLabel.Parent then
            local trigger = obj:FindFirstChild("ComputerTrigger1") or obj:FindFirstChild("Trigger") or obj:FindFirstChild("ExitTrigger")
            if trigger then
                local dist = (trigger.Position - rootPos).Magnitude
                textLabel.Text = string.format("%.0f", dist) .. " studs"
            end
        else
            if textLabel and textLabel.Parent then textLabel.Parent:Destroy() end
            distanceLabels[obj] = nil
        end
    end
end

local function clearESP()
    for _, obj in pairs(espObjects) do
        if obj and obj.Parent then
            if obj:FindFirstChild("Highlight") then obj.Highlight:Destroy() end
            if distanceLabels[obj] and distanceLabels[obj].Parent then
                distanceLabels[obj].Parent:Destroy()
            end
        end
    end
    espObjects = {}
    distanceLabels = {}
end

local function applyESP()
    clearESP()
    local map = ReplicatedStorage.CurrentMap.Value
    if not map then return end

    for _, obj in ipairs(map:GetChildren()) do
        if obj.Name == "ComputerTable" and toggles.pc and obj:FindFirstChild("Screen") then
            local h = Instance.new("Highlight", obj)
            h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            h.FillColor = obj.Screen.Color
            h.OutlineColor = Color3.fromRGB(obj.Screen.Color.R*400, obj.Screen.Color.G*400, obj.Screen.Color.B*400)
            table.insert(espObjects, obj)

            local trigger = obj:FindFirstChild("ComputerTrigger1")
            if trigger then
                local label, text = createDistanceLabel()
                label.Adornee = trigger
                label.Parent = Lunar
                distanceLabels[obj] = text
            end

        elseif obj.Name == "FreezePod" and toggles.pods then
            local h = Instance.new("Highlight", obj)
            h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            h.FillColor = Color3.fromRGB(120, 200, 255)
            h.OutlineColor = Color3.fromRGB(160, 255, 255)
            table.insert(espObjects, obj)

        elseif obj.Name == "ExitDoor" and toggles.exits then
            local h = Instance.new("Highlight", obj)
            h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            h.FillColor = Color3.fromRGB(252, 255, 100)
            h.OutlineColor = Color3.fromRGB(255, 255, 160)
            table.insert(espObjects, obj)

            local trigger = obj:FindFirstChild("Trigger") or obj:FindFirstChild("ExitTrigger")
            if trigger then
                local label, text = createDistanceLabel()
                label.Adornee = trigger
                label.Parent = Lunar
                distanceLabels[obj] = text
            end
        end
    end

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character and toggles.player then
            local h = Instance.new("Highlight", plr.Character)
            h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            h.FillColor = plr == getBeast() and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(0, 255, 0)
            h.OutlineColor = plr == getBeast() and Color3.fromRGB(255, 127, 127) or Color3.fromRGB(127, 255, 127)
            table.insert(espObjects, plr.Character)
        end
    end
end

function reloadESP()
    if toggles.player or toggles.pods or toggles.exits or toggles.pc then
        applyESP()
    end
end

RunService.Heartbeat:Connect(updateDistanceLabels)

local beastCamConnection
function reloadBeastCam()
    if beastCamConnection then
        beastCamConnection:Disconnect()
        beastCamConnection = nil
    end

    Viewport:ClearAllChildren()
    if not toggles.beastcam then return end

    local beast = getBeast()
    if not beast or not beast.Character or not beast.Character:FindFirstChild("Head") then return end

    local cam = Instance.new("Camera")
    cam.FieldOfView = 70
    Viewport.CurrentCamera = cam

    local map = ReplicatedStorage.CurrentMap.Value
    if not map then return end

    local clone = map:Clone()
    clone.Parent = Viewport
    for _, v in ipairs(clone:GetDescendants()) do
        if v:IsA("Script") or v:IsA("LocalScript") or v:IsA("Sound") or v.Name:match("Door") then
            v:Destroy()
        end
    end

    beastCamConnection = RunService.RenderStepped:Connect(function()
        if toggles.beastcam and beast.Character and beast.Character:FindFirstChild("Head") then
            cam.CFrame = beast.Character.Head.CFrame
        else
            if beastCamConnection then
                beastCamConnection:Disconnect()
                beastCamConnection = nil
            end
        end
    end)
end

task.spawn(function()
    local mt = getrawmetatable(game)
    local old = mt.__namecall
    setreadonly(mt, false)
    mt.__namecall = newcclosure(function(self, ...)
        local method = getnamecallmethod()
        local args = {...}
        if method == "FireServer" and args[1] == "SetPlayerMinigameResult" and toggles.neverfail then
            args[2] = true
        end
        return old(self, unpack(args))
    end)
    setreadonly(mt, true)
end)

LocalPlayer.PlayerGui.ScreenGui.ActionBox:GetPropertyChangedSignal("Visible"):Connect(function()
    if toggles.autointeract and LocalPlayer.PlayerGui.ScreenGui.ActionBox.Visible then
        ReplicatedStorage.RemoteEvent:FireServer("Input", "Action", true)
    end
end)

ReplicatedStorage.CurrentMap.Changed:Connect(function()
    task.wait(3)
    reloadESP()
    if toggles.beastcam then reloadBeastCam() end
end)

LocalPlayer.CharacterAdded:Connect(function()
    task.wait(2)
    if toggles.speed then
        local hum = LocalPlayer.Character:FindFirstChild("Humanoid")
        if hum then hum.WalkSpeed = SpeedSlider.GetValue() end
    end
    if toggles.jump then
        local hum = LocalPlayer.Character:FindFirstChild("Humanoid")
        if hum then hum.JumpPower = JumpSlider.GetValue() end
    end
    if toggles.phase then
        task.wait(1)
        characterParts = {}
        applyPhase()
    end
    reloadESP()
end)

UserInputService.InputBegan:Connect(function(inp)
    if inp.KeyCode == Enum.KeyCode.Insert then
        ESPMenu.Visible = false
        ToolsMenu.Visible = false
        LocalPlayerMenu.Visible = false
        MainMenu.Visible = not MainMenu.Visible
    end
end)

reloadESP()