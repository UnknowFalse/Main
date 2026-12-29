
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local old = PlayerGui:FindFirstChild("VOID_cc")
if old then old:Destroy() end

local Gui = Instance.new("ScreenGui")
Gui.Name = "VOID_cc"
Gui.ResetOnSpawn = false
Gui.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(430, 430)
Main.Position = UDim2.new(0.5, -215, 0.5, -215)
Main.BackgroundColor3 = Color3.fromRGB(9, 9, 9)
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = Gui

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(75, 75, 75)
MainStroke.Thickness = 1
MainStroke.Parent = Main

local function Create(class, parent, props)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function Label(parent, text, pos, size, textSize, color)
    return Create("TextLabel", parent, {
        BackgroundTransparency = 1,
        Position = pos,
        Size = size,
        Font = Enum.Font.Gotham,
        Text = text,
        TextSize = textSize,
        TextColor3 = color or Color3.fromRGB(235, 235, 235),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center
    })
end

local Top = Create("Frame", Main, {
    Size = UDim2.new(1, 0, 0, 48),
    BackgroundColor3 = Color3.fromRGB(13, 13, 13),
    BorderSizePixel = 0
})

local DragBar = Create("TextButton", Top, {
    Size = UDim2.new(1, -90, 1, 0),
    BackgroundTransparency = 1,
    Text = "",
    AutoButtonColor = false
})

Label(Top, "𓁹  VOID.cc", UDim2.fromOffset(14, 0),
    UDim2.new(0, 180, 1, 0), 17)

local Minimize = Create("TextButton", Top, {
    Position = UDim2.new(1, -75, 0, 0),
    Size = UDim2.fromOffset(35, 48),
    BackgroundTransparency = 1,
    Text = "—",
    TextColor3 = Color3.fromRGB(220, 220, 220),
    TextSize = 17,
    Font = Enum.Font.Gotham
})

local Close = Create("TextButton", Top, {
    Position = UDim2.new(1, -40, 0, 0),
    Size = UDim2.fromOffset(40, 48),
    BackgroundTransparency = 1,
    Text = "×",
    TextColor3 = Color3.fromRGB(220, 220, 220),
    TextSize = 23,
    Font = Enum.Font.Gotham
})

local Sidebar = Create("Frame", Main, {
    Position = UDim2.fromOffset(0, 48),
    Size = UDim2.new(0, 125, 1, -48),
    BackgroundColor3 = Color3.fromRGB(12, 12, 12),
    BorderSizePixel = 0
})

local SideLine = Create("Frame", Main, {
    Position = UDim2.fromOffset(125, 48),
    Size = UDim2.new(0, 1, 1, -48),
    BackgroundColor3 = Color3.fromRGB(45, 45, 45),
    BorderSizePixel = 0
})

Label(Sidebar, "MAIN MENU", UDim2.fromOffset(12, 12),
    UDim2.new(1, -20, 0, 24), 10,
    Color3.fromRGB(110, 110, 110))

local Content = Create("Frame", Main, {
    Position = UDim2.fromOffset(126, 48),
    Size = UDim2.new(1, -126, 1, -48),
    BackgroundTransparency = 1,
    BorderSizePixel = 0
})

local Pages = {}
local TabButtons = {}

local function NewPage(name)
    local page = Create("ScrollingFrame", Content, {
        Name = name,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = Color3.fromRGB(120, 120, 120),
        CanvasSize = UDim2.fromOffset(0, 0),
        Visible = false
    })

    local layout = Create("UIListLayout", page, {
        Padding = UDim.new(0, 9),
        SortOrder = Enum.SortOrder.LayoutOrder
    })

    Create("UIPadding", page, {
        PaddingTop = UDim.new(0, 15),
        PaddingLeft = UDim.new(0, 15),
        PaddingRight = UDim.new(0, 15),
        PaddingBottom = UDim.new(0, 15)
    })

    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + 30)
    end)

    Pages[name] = page
    return page
end

local function Section(parent, text)
    return Label(parent, text, UDim2.new(), UDim2.new(1, 0, 0, 25),
        12, Color3.fromRGB(145, 145, 145))
end

local function Info(parent, title, description)
    local box = Create("Frame", parent, {
        Size = UDim2.new(1, 0, 0, 62),
        BackgroundColor3 = Color3.fromRGB(17, 17, 17),
        BorderSizePixel = 1,
        BorderColor3 = Color3.fromRGB(42, 42, 42)
    })

    Label(box, title, UDim2.fromOffset(10, 5),
        UDim2.new(1, -20, 0, 25), 13)

    Label(box, description, UDim2.fromOffset(10, 30),
        UDim2.new(1, -20, 0, 23), 10,
        Color3.fromRGB(130, 130, 130))

    return box
end

local function Toggle(parent, title, default)
    local state = default or false

    local button = Create("TextButton", parent, {
        Size = UDim2.new(1, 0, 0, 42),
        BackgroundColor3 = Color3.fromRGB(17, 17, 17),
        BorderSizePixel = 1,
        BorderColor3 = Color3.fromRGB(42, 42, 42),
        Text = "",
        AutoButtonColor = false
    })

    Label(button, title, UDim2.fromOffset(10, 0),
        UDim2.new(1, -65, 1, 0), 12)

    local indicator = Create("Frame", button, {
        Position = UDim2.new(1, -39, 0.5, -7),
        Size = UDim2.fromOffset(26, 14),
        BackgroundColor3 = state and Color3.fromRGB(220, 220, 220)
            or Color3.fromRGB(55, 55, 55),
        BorderSizePixel = 0
    })

    button.MouseButton1Click:Connect(function()
        state = not state
        indicator.BackgroundColor3 = state
            and Color3.fromRGB(220, 220, 220)
            or Color3.fromRGB(55, 55, 55)
    end)

    return button
end

local Home = NewPage("Home")
Section(Home, "WELCOME")
Info(Home, "VOID.cc", "Script Hub  •  Version 1.0")
Info(Home, "Status", "Interface loaded successfully")
Section(Home, "QUICK SETTINGS")
Toggle(Home, "Interface effects", true)
Toggle(Home, "Show notifications", true)

local Combat = NewPage("Combat")
Section(Combat, "COMBAT")
Info(Combat, "Training", "Practice tools for your own experience")
Toggle(Combat, "Training indicator", false)
Toggle(Combat, "Show combat status", true)

local Visuals = NewPage("Visuals")
Section(Visuals, "VISUAL SETTINGS")
Toggle(Visuals, "Custom crosshair", false)
Toggle(Visuals, "FPS display", false)
Toggle(Visuals, "Visual effects", true)

local Settings = NewPage("Settings")
Section(Settings, "GENERAL")
Info(Settings, "Interface", "VOID.cc configuration")
Toggle(Settings, "Animations", true)
Toggle(Settings, "Dark theme", true)

local function ShowPage(name)
    for pageName, page in pairs(Pages) do
        page.Visible = pageName == name
    end

    for tabName, button in pairs(TabButtons) do
        button.BackgroundColor3 = tabName == name
            and Color3.fromRGB(38, 38, 38)
            or Color3.fromRGB(12, 12, 12)

        button.TextColor3 = tabName == name
            and Color3.fromRGB(255, 255, 255)
            or Color3.fromRGB(145, 145, 145)
    end
end

local tabNames = {"Home", "Combat", "Visuals", "Settings"}

for i, name in ipairs(tabNames) do
    local button = Create("TextButton", Sidebar, {
        Position = UDim2.fromOffset(7, 48 + (i - 1) * 43),
        Size = UDim2.new(1, -14, 0, 36),
        BackgroundColor3 = Color3.fromRGB(12, 12, 12),
        BorderSizePixel = 0,
        Text = "𓁹   " .. name,
        TextColor3 = Color3.fromRGB(145, 145, 145),
        TextSize = 12,
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false
    })

    Create("UIPadding", button, {
        PaddingLeft = UDim.new(0, 9)
    })

    TabButtons[name] = button

    button.MouseButton1Click:Connect(function()
        ShowPage(name)
    end)
end

ShowPage("Home")

local dragging = false
local dragInput
local dragStart
local startPosition

DragBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
        dragInput = input

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging then
        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then

            local delta = input.Position - dragStart

            Main.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end
end)

local minimized = false
local fullSize = UDim2.fromOffset(430, 430)
local miniSize = UDim2.fromOffset(430, 48)

Minimize.MouseButton1Click:Connect(function()
    minimized = not minimized

    Sidebar.Visible = not minimized
    SideLine.Visible = not minimized
    Content.Visible = not minimized

    TweenService:Create(Main, TweenInfo.new(0.2), {
        Size = minimized and miniSize or fullSize
    }):Play()
end)

local visible = true

local function SetVisible(value)
    visible = value
    Main.Visible = value
end

Close.MouseButton1Click:Connect(function()
    SetVisible(false)
end)

UIS.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.RightShift then
        SetVisible(not visible)
    end
end)
