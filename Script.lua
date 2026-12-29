
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local GUI = Instance.new("ScreenGui")
GUI.Name = "VOID_cc"
GUI.ResetOnSpawn = false
GUI.Parent = Player:WaitForChild("PlayerGui")

local C = {
    Background = Color3.fromRGB(9,9,9),
    Sidebar = Color3.fromRGB(11,11,11),
    Card = Color3.fromRGB(19,19,19),
    Border = Color3.fromRGB(38,38,38),
    White = Color3.fromRGB(245,245,245),
    Gray = Color3.fromRGB(145,145,145),
    Dark = Color3.fromRGB(45,45,45)
}

local function New(class,parent,props)
    local obj = Instance.new(class)
    for k,v in pairs(props) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local function Round(obj,r)
    New("UICorner",obj,{
        CornerRadius = UDim.new(0,r)
    })
end

local function Tween(obj,time,props)
    local t = TweenService:Create(
        obj,TweenInfo.new(time,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),props
    )
    t:Play()
    return t
end

local Main = New("Frame",GUI,{
    Name = "Main",
    Size = UDim2.fromOffset(620,390),
    Position = UDim2.new(0.5,-310,0.5,-195),
    BackgroundColor3 = C.Background,
    BorderSizePixel = 0,
    ClipsDescendants = true
})
Round(Main,12)

New("UIStroke",Main,{
    Color = C.Border,
    Thickness = 1
})

local Top = New("Frame",Main,{
    Size = UDim2.new(1,0,0,58),
    BackgroundColor3 = C.Background,
    BorderSizePixel = 0
})

local Logo = New("TextLabel",Top,{
    Position = UDim2.fromOffset(22,0),
    Size = UDim2.fromOffset(180,58),
    BackgroundTransparency = 1,
    Text = "VOID.cc",
    Font = Enum.Font.GothamBold,
    TextSize = 23,
    TextColor3 = C.White,
    TextXAlignment = Enum.TextXAlignment.Left
})

local Minimize = New("TextButton",Top,{
    Position = UDim2.new(1,-100,0,13),
    Size = UDim2.fromOffset(35,32),
    BackgroundTransparency = 1,
    Text = "—",
    TextColor3 = C.Gray,
    TextSize = 23,
    Font = Enum.Font.Gotham
})

local Close = New("TextButton",Top,{
    Position = UDim2.new(1,-55,0,10),
    Size = UDim2.fromOffset(38,35),
    BackgroundTransparency = 1,
    Text = "×",
    TextColor3 = C.White,
    TextSize = 29,
    Font = Enum.Font.Gotham
})

local Line = New("Frame",Main,{
    Position = UDim2.fromOffset(0,57),
    Size = UDim2.new(1,0,0,1),
    BackgroundColor3 = C.Border,
    BorderSizePixel = 0
})

local Sidebar = New("Frame",Main,{
    Position = UDim2.fromOffset(0,58),
    Size = UDim2.new(0,190,1,-58),
    BackgroundColor3 = C.Sidebar,
    BorderSizePixel = 0
})

local SideLine = New("Frame",Main,{
    Position = UDim2.fromOffset(189,58),
    Size = UDim2.new(0,1,1,-58),
    BackgroundColor3 = C.Border,
    BorderSizePixel = 0
})

local Content = New("Frame",Main,{
    Position = UDim2.fromOffset(190,58),
    Size = UDim2.new(1,-190,1,-58),
    BackgroundTransparency = 1
})

local PageTitle = New("TextLabel",Content,{
    Position = UDim2.fromOffset(24,12),
    Size = UDim2.new(1,-45,0,42),
    BackgroundTransparency = 1,
    Text = "Home",
    TextColor3 = C.White,
    Font = Enum.Font.GothamBold,
    TextSize = 25,
    TextXAlignment = Enum.TextXAlignment.Left
})

local Holder = New("ScrollingFrame",Content,{
    Position = UDim2.fromOffset(20,65),
    Size = UDim2.new(1,-40,1,-80),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 2,
    ScrollBarImageColor3 = C.Gray,
    CanvasSize = UDim2.new(0,0,0,0)
})

local Layout = New("UIListLayout",Holder,{
    Padding = UDim.new(0,9),
    SortOrder = Enum.SortOrder.LayoutOrder
})

Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    Holder.CanvasSize = UDim2.new(0,0,0,Layout.AbsoluteContentSize.Y+12)
end)

local function Clear()
    for _,v in ipairs(Holder:GetChildren()) do
        if v:IsA("Frame") then
            v:Destroy()
        end
    end
end

local function Label(parent,text,pos,size,font,textSize,color)
    return New("TextLabel",parent,{
        Position = pos,
        Size = size,
        BackgroundTransparency = 1,
        Text = text,
        Font = font or Enum.Font.Gotham,
        TextSize = textSize or 13,
        TextColor3 = color or C.White,
        TextXAlignment = Enum.TextXAlignment.Left
    })
end

local function Card(height)
    local frame = New("Frame",Holder,{
        Size = UDim2.new(1,-3,0,height),
        BackgroundColor3 = C.Card,
        BorderSizePixel = 0
    })
    Round(frame,9)

    New("UIStroke",frame,{
        Color = C.Border,
        Thickness = 1
    })

    return frame
end

local function Toggle(parent,name,initial,callback)
    local state = initial or false

    local button = New("TextButton",parent,{
        Position = UDim2.new(1,-65,0.5,-12),
        Size = UDim2.fromOffset(48,24),
        BackgroundColor3 = state and Color3.fromRGB(220,220,220) or C.Dark,
        Text = "",
        AutoButtonColor = false
    })
    Round(button,20)

    local dot = New("Frame",button,{
        Position = state and UDim2.fromOffset(27,3) or UDim2.fromOffset(3,3),
        Size = UDim2.fromOffset(18,18),
        BackgroundColor3 = state and C.Background or C.White,
        BorderSizePixel = 0
    })
    Round(dot,20)

    button.MouseButton1Click:Connect(function()
        state = not state

        Tween(button,0.18,{
            BackgroundColor3 = state and Color3.fromRGB(220,220,220) or C.Dark
        })

        Tween(dot,0.18,{
            Position = state and UDim2.fromOffset(27,3) or UDim2.fromOffset(3,3),
            BackgroundColor3 = state and C.Background or C.White
        })

        if callback then callback(state) end
    end)

    return function()
        return state
    end
end

local function Option(name,description,callback)
    local frame = Card(65)
    Label(frame,name,UDim2.fromOffset(15,9),UDim2.new(1,-90,0,23),Enum.Font.GothamSemibold,13)
    Label(frame,description,UDim2.fromOffset(15,34),UDim2.new(1,-90,0,19),Enum.Font.Gotham,11,C.Gray)
    return Toggle(frame,name,false,callback)
end

local function Welcome()
    local frame = Card(78)

    local icon = New("Frame",frame,{
        Position = UDim2.fromOffset(9,8),
        Size = UDim2.fromOffset(65,62),
        BackgroundColor3 = Color3.fromRGB(13,13,13)
    })
    Round(icon,8)
    New("UIStroke",icon,{Color=C.Border,Thickness=1})

    Label(icon,"✧",UDim2.new(0,0,0,0),UDim2.new(1,0,1,0),Enum.Font.Gotham,35,C.White).TextXAlignment = Enum.TextXAlignment.Center

    Label(frame,"Welcome to VOID.cc",UDim2.fromOffset(88,15),UDim2.new(1,-100,0,24),Enum.Font.GothamBold,16)
    Label(frame,"Script Hub v1.0",UDim2.fromOffset(88,43),UDim2.new(1,-100,0,20),Enum.Font.Gotham,12,C.Gray)
end

local function Status()
    local frame = Card(76)
    Label(frame,"Status",UDim2.fromOffset(15,12),UDim2.new(1,-90,0,22),Enum.Font.GothamSemibold,15)
    Label(frame,"Interface loaded.",UDim2.fromOffset(15,40),UDim2.new(1,-90,0,20),Enum.Font.Gotham,12,C.Gray)
    Toggle(frame,"Status",true)
end

local function Section(name)
    local frame = New("Frame",Holder,{
        Size = UDim2.new(1,0,0,27),
        BackgroundTransparency = 1
    })
    Label(frame,name,UDim2.fromOffset(0,0),UDim2.new(1,0,1,0),Enum.Font.GothamSemibold,16,C.White)
end

local function Dropdown(parent,name,options,callback)
    local frame = Card(58)
    Label(frame,name,UDim2.fromOffset(15,18),UDim2.new(0.5,0,0,22),Enum.Font.Gotham,13)

    local current = options[1]
    local button = New("TextButton",frame,{
        Position = UDim2.new(1,-120,0.5,-15),
        Size = UDim2.fromOffset(105,30),
        BackgroundColor3 = Color3.fromRGB(28,28,28),
        Text = current.."  ▾",
        TextColor3 = C.White,
        Font = Enum.Font.Gotham,
        TextSize = 12
    })
    Round(button,6)

    button.MouseButton1Click:Connect(function()
        local index = table.find(options,current) or 1
        index = index % #options + 1
        current = options[index]
        button.Text = current.."  ▾"
        if callback then callback(current) end
    end)
end

local function Slider(name,min,max,default,callback)
    local frame = Card(72)
    Label(frame,name,UDim2.fromOffset(15,8),UDim2.new(1,-30,0,20),Enum.Font.GothamSemibold,13)

    local value = default
    local valueLabel = Label(frame,tostring(value),UDim2.new(1,-55,0,8),UDim2.fromOffset(40,20),Enum.Font.Gotham,12,C.Gray)
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right

    local bar = New("Frame",frame,{
        Position = UDim2.fromOffset(15,43),
        Size = UDim2.new(1,-30,0,5),
        BackgroundColor3 = C.Dark
    })
    Round(bar,5)

    local fill = New("Frame",bar,{
        Size = UDim2.new((value-min)/(max-min),0,1,0),
        BackgroundColor3 = C.White
    })
    Round(fill,5)

    local knob = New("TextButton",bar,{
        Position = UDim2.new((value-min)/(max-min),-7,0.5,-7),
        Size = UDim2.fromOffset(14,14),
        BackgroundColor3 = C.White,
        Text = ""
    })
    Round(knob,20)

    local dragging = false

    local function update(x)
        local percent = math.clamp((x-bar.AbsolutePosition.X)/bar.AbsoluteSize.X,0,1)
        value = math.floor(min+(max-min)*percent)
        fill.Size = UDim2.new(percent,0,1,0)
        knob.Position = UDim2.new(percent,-7,0.5,-7)
        valueLabel.Text = tostring(value)
        if callback then callback(value) end
    end

    knob.MouseButton1Down:Connect(function() dragging = true end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            update(input.Position.X)
        end
    end)
end

local function HomePage()
    Welcome()
    Status()
    Section("Quick Settings")
    Option("Faster Performance","Performance display example")
    Option("Show FPS","Display current FPS",function(enabled)
        print("Show FPS:",enabled)
    end)
    Dropdown(Holder,"Dark Mode",{"On","Off"})
end

local function CombatPage()
    Option("Aim Trainer","Practice in your own training game")
    Option("Crosshair","Display a custom center marker")
    Option("Camera Sensitivity","Camera settings")
    Slider("Sensitivity",1,100,50,function(v)
        print("Sensitivity:",v)
    end)
end

local function VisualsPage()
    Option("FPS Counter","Display frames per second")
    Option("Ping Display","Display network latency")
    Option("Player Information","Show player information")
end

local function PlayerPage()
    Option("Camera Indicator","Display camera state")
    Option("Movement Information","Display movement stats")
end

local function SettingsPage()
    Section("Interface Settings")
    Slider("Transparency",0,100,0,function(v)
        local transparency = v/100
        Main.BackgroundTransparency = transparency
        Sidebar.BackgroundTransparency = transparency
        Content.BackgroundTransparency = transparency
    end)
    Dropdown(Holder,"Menu Key",{"RightShift","LeftControl","Insert"})
    Option("Animations","Enable interface animations")
end

local Pages = {
    Home = HomePage,
    Combat = CombatPage,
    Visuals = VisualsPage,
    Player = PlayerPage,
    Settings = SettingsPage
}

local Tabs = {
    {"⌂","Home"},
    {"⚔","Combat"},
    {"◉","Visuals"},
    {"♙","Player"},
    {"⚙","Settings"}
}

local function ShowPage(name)
    Clear()
    PageTitle.Text = name

    for _,v in ipairs(Tabs) do
        local button = Sidebar:FindFirstChild("Tab_"..v[2])
        if button then
            button.BackgroundColor3 = v[2] == name and Color3.fromRGB(25,25,25) or C.Sidebar
        end
    end

    Pages[name]()
end

for _,tab in ipairs(Tabs) do
    local button = New("TextButton",Sidebar,{
        Name = "Tab_"..tab[2],
        Position = UDim2.fromOffset(7,80+(#Sidebar:GetChildren()-1)*0),
        Size = UDim2.new(1,-14,0,43),
        BackgroundColor3 = C.Sidebar,
        Text = "   "..tab[1].."     "..tab[2],
        TextColor3 = C.Gray,
        Font = Enum.Font.GothamSemibold,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false
    })
    Round(button,7)

    button.MouseButton1Click:Connect(function()
        ShowPage(tab[2])
    end)
end

local version = Label(Sidebar,"VERSION 1.0",UDim2.fromOffset(17,330),UDim2.new(1,-25,0,25),Enum.Font.Gotham,10,C.Gray)

-- DRAG

local dragging = false
local dragStart
local startPosition

Top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position-dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale,startPosition.X.Offset+delta.X,
            startPosition.Y.Scale,startPosition.Y.Offset+delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- WINDOW

local opened = true
local minimized = false

local function SetOpen(state)
    opened = state

    if state then
        Main.Visible = true
        Main.Size = UDim2.fromOffset(580,350)
        Tween(Main,0.2,{
            Size = UDim2.fromOffset(620,390)
        })
    else
        Tween(Main,0.2,{
            Size = UDim2.fromOffset(580,350)
        }).Completed:Connect(function()
            if not opened then Main.Visible = false end
        end)
    end
end

Close.MouseButton1Click:Connect(function()
    SetOpen(false)
end)

Minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    Sidebar.Visible = not minimized
    Content.Visible = not minimized
    SideLine.Visible = not minimized
    Main.Size = minimized and UDim2.fromOffset(620,58) or UDim2.fromOffset(620,390)
end)

UIS.InputBegan:Connect(function(input,processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        SetOpen(not opened)
    end
end)

ShowPage("Home")

print("VOID.cc loaded")
