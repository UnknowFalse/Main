local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local Stats = game:GetService("Stats")
local MarketplaceService = game:GetService("MarketplaceService")
local Lighting = game:GetService("Lighting")
local CoreGui = game:GetService("CoreGui")

local Player = Players.LocalPlayer
local GUI = Instance.new("ScreenGui")
GUI.Name = "VD_Menu"
GUI.ResetOnSpawn = false
GUI.Parent = CoreGui

local Themes = {
    Dark = {
        Background = Color3.fromRGB(9,9,9),
        Sidebar = Color3.fromRGB(11,11,11),
        Card = Color3.fromRGB(19,19,19),
        Border = Color3.fromRGB(38,38,38),
        White = Color3.fromRGB(245,245,245),
        Gray = Color3.fromRGB(145,145,145),
        Dark = Color3.fromRGB(45,45,45)
    },
    White = {
        Background = Color3.fromRGB(245,245,245),
        Sidebar = Color3.fromRGB(230,230,230),
        Card = Color3.fromRGB(255,255,255),
        Border = Color3.fromRGB(200,200,200),
        White = Color3.fromRGB(20,20,20),
        Gray = Color3.fromRGB(100,100,100),
        Dark = Color3.fromRGB(210,210,210)
    }
}

local currentTheme = "Dark"
local C = Themes[currentTheme]

local ToggleStates = {}
local menuKey = Enum.KeyCode.U
local unlockMouseEnabled = false
local currentLang = "EN"

local Lang = {
    EN = {
        title = "Violence District",
        tabs = {"Details","Visual","Settings"},
        details = "Details",
        visual = "Visual",
        settings = "Settings",
        showFPS = {"Show FPS","Display current FPS"},
        espPlayers = {"ESP Players","Green survivors / Red killer"},
        espNPC = {"ESP NPC","Highlight all NPCs"},
        nameTags = {"Name Tags + Distance","Show name and distance"},
        genESP = {"Generator ESP","Highlight generators"},
        palletESP = {"ESP Pallets","Highlight pallets"},
        tracers = {"Tracers","Lines to players"},
        boxESP = {"Box ESP","Box around players"},
        xray = {"Xray (Light)","See through walls (light)"},
        camDist = {"Camera Distance","DBD-like camera"},
        stretch = {"Screen Stretch","Stretch the screen"},
        fullbright = {"Fullbright","Brighten the scene"},
        crosshair = {"Crosshair","Show center crosshair"},
        antiAFK = {"Anti-AFK","Prevent disconnection for idling"},
        fpsBoost = {"FPS BOOST","Launch FPS booster script"},
        unlockMouse = {"Unlock Mouse","Free the cursor for UI clicks"},
        pingSquare = {"Ping Square","Floating ping indicator"},
    },
    RU = {
        title = "Район Насилия",
        tabs = {"Детали","Визуал","Настройки"},
        details = "Детали",
        visual = "Визуал",
        settings = "Настройки",
        showFPS = {"Показать FPS","Отображать текущий FPS"},
        espPlayers = {"ESP Игроки","Зелёные выжившие / Красный убийца"},
        espNPC = {"ESP NPC","Подсветить всех NPC"},
        nameTags = {"Ники + Дистанция","Показать ник и расстояние"},
        genESP = {"ESP Генераторы","Подсветить генераторы"},
        palletESP = {"ESP Паллеты","Подсветить паллеты"},
        tracers = {"Трассеры","Линии к игрокам"},
        boxESP = {"Box ESP","Рамка вокруг игроков"},
        xray = {"Xray (Лёгкий)","Видеть сквозь стены (лёгкий)"},
        camDist = {"Дистанция камеры","Камера как в DBD"},
        stretch = {"Растяг экрана","Растянуть экран"},
        fullbright = {"Fullbright","Яркое освещение"},
        crosshair = {"Прицел","Показать прицел в центре"},
        antiAFK = {"Анти-АФК","Защита от кика за простой"},
        fpsBoost = {"FPS BOOST","Запустить FPS бустер"},
        unlockMouse = {"Анлок мыши","Освободить курсор для кликов"},
        pingSquare = {"Квадрат пинга","Летающий индикатор пинга"},
    }
}

local function T(key)
    local l = Lang[currentLang]
    if l and l[key] then return l[key] end
    return key
end

local Roles = {
    ["AE86225"] = "Tester",
    ["Young"] = "Tester"
}

local function GetRole(plr)
    return Roles[plr.Name] or Roles[plr.DisplayName] or "Member"
end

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

local LoadingFrame = New("Frame", GUI, {
    Name = "LoadingFrame",
    Size = UDim2.new(0, 260, 0, 44),
    Position = UDim2.new(0.5, -130, 0, 15),
    BackgroundColor3 = C.Background,
    BorderSizePixel = 0,
    Visible = true
})
Round(LoadingFrame, 8)

New("UIStroke", LoadingFrame, {
    Color = C.Border,
    Thickness = 1
})

New("TextLabel", LoadingFrame, {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Text = "Violence District",
    TextColor3 = C.White,
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Center,
    TextYAlignment = Enum.TextYAlignment.Center
})

local Main = New("Frame",GUI,{
    Name = "Main",
    Size = UDim2.fromOffset(620,390),
    Position = UDim2.new(0.5,-310,0.5,-195),
    BackgroundColor3 = C.Background,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    Visible = false
})
Round(Main,12)

local MainStroke = New("UIStroke",Main,{
    Color = C.Border,
    Thickness = 1
})

local Top = New("Frame",Main,{
    Size = UDim2.new(1,0,0,58),
    BackgroundColor3 = C.Background,
    BorderSizePixel = 0
})
Round(Top,12)

local Logo = New("TextLabel",Top,{
    Position = UDim2.fromOffset(22,0),
    Size = UDim2.fromOffset(220,58),
    BackgroundTransparency = 1,
    Text = "Violence District",
    Font = Enum.Font.GothamBold,
    TextSize = 18,
    TextColor3 = C.White,
    TextXAlignment = Enum.TextXAlignment.Left,
    Active = false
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
Round(Sidebar,10)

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
    Text = "Details",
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

local function Toggle(parent, name, initial, callback)
    local state = initial
    if ToggleStates[name] ~= nil then
        state = ToggleStates[name]
    end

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
        ToggleStates[name] = state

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
    return Toggle(frame, name, false, callback)
end

local function Section(name)
    local frame = New("Frame",Holder,{
        Size = UDim2.new(1,0,0,27),
        BackgroundTransparency = 1
    })
    Label(frame,name,UDim2.fromOffset(0,0),UDim2.new(1,0,1,0),Enum.Font.GothamSemibold,16,C.White)
end

local function AsciiArt()
    local frame = Card(140)

    local art = [[
   ▄▄▄▄▄▄▄▄▄
  █         █
  █  ∞   ∞  █
  █    ▀    █
   ▀▀▀▀▀▀▀▀▀
]]

    New("TextLabel", frame, {
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = art,
        Font = Enum.Font.Code,
        TextSize = 18,
        TextColor3 = C.White,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center
    })

    return frame
end

local antiAfkEnabled = false
local antiAfkConn = nil

local function StartAntiAfk()
    if antiAfkConn then antiAfkConn:Disconnect() end
    antiAfkConn = Player.Idled:Connect(function()
        if not antiAfkEnabled then return end
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end)
end

local function StopAntiAfk()
    if antiAfkConn then
        antiAfkConn:Disconnect()
        antiAfkConn = nil
    end
end

local function isKiller(plr)
    if plr.Team then
        local tn = plr.Team.Name:lower()
        if tn:find("killer") or tn:find("убийц") then
            return true
        end
    end
    for _, attr in ipairs({"Role", "IsKiller", "Type", "Team"}) do
        local v = plr:GetAttribute(attr)
        if v ~= nil then
            local s = tostring(v):lower()
            if s:find("killer") or s:find("убийц") or v == true then
                return true
            end
        end
    end
    return false
end

local espEnabled = false
local espHighlights = {}

local function createESP(plr)
    if plr == Player or not plr.Character then return end
    if espHighlights[plr] then espHighlights[plr]:Destroy() end

    local color = isKiller(plr) and Color3.fromRGB(255, 50, 50) or Color3.fromRGB(0, 255, 100)

    local hl = Instance.new("Highlight")
    hl.Adornee = plr.Character
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.FillColor = color
    hl.FillTransparency = 0.65
    hl.OutlineColor = color
    hl.OutlineTransparency = 0
    hl.Parent = plr.Character
    espHighlights[plr] = hl
end

local function removeESP(plr)
    if espHighlights[plr] then
        espHighlights[plr]:Destroy()
        espHighlights[plr] = nil
    end
end

local function refreshESP()
    if not espEnabled then return end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= Player and p.Character then
            createESP(p)
        end
    end
end

local function clearESP()
    for _, hl in pairs(espHighlights) do
        if hl then hl:Destroy() end
    end
    espHighlights = {}
end

Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function()
        task.wait(0.5)
        if espEnabled then createESP(plr) end
    end)
end)

Players.PlayerRemoving:Connect(function(plr)
    removeESP(plr)
end)

task.spawn(function()
    while task.wait(1.5) do
        if espEnabled then refreshESP() end
    end
end)

local function toggleESP(state)
    espEnabled = state
    if state then
        refreshESP()
    else
        clearESP()
    end
end

local npcEspEnabled = false
local npcEspHighlights = {}

local function createNpcESP(model)
    if not model:IsA("Model") then return end
    if npcEspHighlights[model] then return end
    if Players:GetPlayerFromCharacter(model) then return end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum then return end

    local hl = Instance.new("Highlight")
    hl.Adornee = model
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.FillColor = Color3.fromRGB(255, 140, 0)
    hl.FillTransparency = 0.65
    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
    hl.OutlineTransparency = 0
    hl.Parent = model
    npcEspHighlights[model] = hl
end

local function removeNpcESP(model)
    if npcEspHighlights[model] then
        npcEspHighlights[model]:Destroy()
        npcEspHighlights[model] = nil
    end
end

local function scanNpcs()
    if not npcEspEnabled then return end
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") then
            if not Players:GetPlayerFromCharacter(obj) then
                createNpcESP(obj)
            end
        end
    end
end

local function clearNpcESP()
    for _, hl in pairs(npcEspHighlights) do
        if hl then hl:Destroy() end
    end
    npcEspHighlights = {}
end

workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("Model") then
        task.wait(0.3)
        if obj.Parent and obj:FindFirstChildOfClass("Humanoid") and not Players:GetPlayerFromCharacter(obj) then
            if npcEspEnabled then createNpcESP(obj) end
        end
    end
end)

workspace.DescendantRemoving:Connect(function(obj)
    if npcEspHighlights[obj] then
        removeNpcESP(obj)
    end
end)

task.spawn(function()
    while task.wait(1.5) do
        if npcEspEnabled then scanNpcs() end
    end
end)

local function toggleNpcESP(state)
    npcEspEnabled = state
    if state then
        scanNpcs()
    else
        clearNpcESP()
    end
end

local nameTagsEnabled = false
local nameTags = {}

local function createNameTag(plr)
    if plr == Player or not plr.Character then return end
    local head = plr.Character:FindFirstChild("Head")
    if not head then return end
    if nameTags[plr] then nameTags[plr]:Destroy() end

    local billboard = Instance.new("BillboardGui")
    billboard.Adornee = head
    billboard.Size = UDim2.new(0, 150, 0, 36)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = head

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, 0, 0, 18)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = plr.Name
    nameLabel.TextColor3 = C.White
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextSize = 13
    nameLabel.TextStrokeTransparency = 0.4
    nameLabel.Parent = billboard

    local distLabel = Instance.new("TextLabel")
    distLabel.Size = UDim2.new(1, 0, 0, 14)
    distLabel.Position = UDim2.new(0, 0, 0, 18)
    distLabel.BackgroundTransparency = 1
    distLabel.Text = "0 studs"
    distLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    distLabel.Font = Enum.Font.Gotham
    distLabel.TextSize = 11
    distLabel.TextStrokeTransparency = 0.4
    distLabel.Parent = billboard

    nameTags[plr] = billboard
end

local function removeNameTag(plr)
    if nameTags[plr] then
        nameTags[plr]:Destroy()
        nameTags[plr] = nil
    end
end

local function refreshNameTags()
    if not nameTagsEnabled then return end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= Player and p.Character then
            createNameTag(p)
        end
    end
end

local function clearNameTags()
    for _, b in pairs(nameTags) do
        if b then b:Destroy() end
    end
    nameTags = {}
end

Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function()
        task.wait(0.5)
        if nameTagsEnabled then createNameTag(plr) end
    end)
end)

Players.PlayerRemoving:Connect(function(plr)
    removeNameTag(plr)
end)

task.spawn(function()
    while task.wait(1) do
        if nameTagsEnabled then
            local char = Player.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                for plr, billboard in pairs(nameTags) do
                    if billboard and billboard.Parent then
                        local pChar = plr.Character
                        local pHead = pChar and pChar:FindFirstChild("Head")
                        if pHead then
                            local dist = math.floor((hrp.Position - pHead.Position).Magnitude)
                            local distLabel = billboard:FindFirstChild("TextLabel", true)
                            if distLabel then
                                distLabel.Text = dist .. " studs"
                            end
                        end
                    end
                end
            end
        end
    end
end)

task.spawn(function()
    while task.wait(1.5) do
        if nameTagsEnabled then refreshNameTags() end
    end
end)

local function toggleNameTags(state)
    nameTagsEnabled = state
    if state then
        refreshNameTags()
    else
        clearNameTags()
    end
end

local genEspEnabled = false
local genHighlights = {}
local genLabels = {}

local function isGenerator(obj)
    local name = obj.Name:lower()
    if name:find("generator") or name:find("gen") then
        return true
    end
    local prompt = obj:FindFirstChildOfClass("ProximityPrompt")
    if prompt then
        local action = prompt.ActionText:lower()
        if action:find("repair") or action:find("fix") or action:find("generator") then
            return true
        end
    end
    return false
end

local function scanGenerators()
    if not genEspEnabled then return end
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") and isGenerator(obj) then
            if not genHighlights[obj] then
                local hl = Instance.new("Highlight")
                hl.Adornee = obj
                hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                hl.FillColor = Color3.fromRGB(0, 200, 255)
                hl.FillTransparency = 0.65
                hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                hl.OutlineTransparency = 0
                hl.Parent = obj
                genHighlights[obj] = hl
            end

            if not genLabels[obj] then
                local billboard = Instance.new("BillboardGui")
                billboard.Adornee = obj
                billboard.Size = UDim2.new(0, 100, 0, 20)
                billboard.StudsOffset = Vector3.new(0, 3, 0)
                billboard.AlwaysOnTop = true
                billboard.Parent = obj

                local label = Instance.new("TextLabel")
                label.Size = UDim2.new(1, 0, 1, 0)
                label.BackgroundTransparency = 1
                label.Text = "0 studs"
                label.TextColor3 = Color3.fromRGB(0, 200, 255)
                label.Font = Enum.Font.GothamBold
                label.TextSize = 11
                label.TextStrokeTransparency = 0.4
                label.Parent = billboard

                genLabels[obj] = billboard
            end
        end
    end
end

local function clearGenerators()
    for _, hl in pairs(genHighlights) do
        if hl then hl:Destroy() end
    end
    for _, b in pairs(genLabels) do
        if b then b:Destroy() end
    end
    genHighlights = {}
    genLabels = {}
end

task.spawn(function()
    while task.wait(1) do
        if genEspEnabled then
            local char = Player.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                for obj, billboard in pairs(genLabels) do
                    if billboard and billboard.Parent then
                        local dist = math.floor((hrp.Position - obj.Position).Magnitude)
                        local label = billboard:FindFirstChildOfClass("TextLabel")
                        if label then
                            label.Text = dist .. " studs"
                        end
                    end
                end
            end
        end
    end
end)

task.spawn(function()
    while task.wait(1.5) do
        if genEspEnabled then scanGenerators() end
    end
end)

local function toggleGenESP(state)
    genEspEnabled = state
    if state then
        scanGenerators()
    else
        clearGenerators()
    end
end

local tracersEnabled = false
local tracerLines = {}

local function createTracer(plr)
    if plr == Player then return end
    if tracerLines[plr] then
        pcall(function() tracerLines[plr]:Remove() end)
        tracerLines[plr] = nil
    end
    if not Drawing then return end
    local ok, line = pcall(function()
        local l = Drawing.new("Line")
        l.Thickness = 1.5
        l.Color = Color3.fromRGB(255, 255, 255)
        l.Transparency = 1
        l.Visible = false
        return l
    end)
    if ok and line then
        tracerLines[plr] = line
    end
end

local function clearTracers()
    for _, line in pairs(tracerLines) do
        pcall(function() line:Remove() end)
    end
    tracerLines = {}
end

local function updateTracers()
    if not tracersEnabled then return end
    local cam = workspace.CurrentCamera
    if not cam then return end
    local vp = cam.ViewportSize
    local centerX = vp.X / 2
    local bottomY = vp.Y

    for plr, line in pairs(tracerLines) do
        local char = plr.Character
        local head = char and char:FindFirstChild("Head")
        if head then
            local pos, onScreen = cam:WorldToViewportPoint(head.Position)
            if onScreen then
                line.From = Vector2.new(centerX, bottomY)
                line.To = Vector2.new(pos.X, pos.Y)
                line.Visible = true
            else
                line.Visible = false
            end
        else
            line.Visible = false
        end
    end
end

Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function()
        task.wait(0.5)
        if tracersEnabled then createTracer(plr) end
    end)
end)

Players.PlayerRemoving:Connect(function(plr)
    if tracerLines[plr] then
        pcall(function() tracerLines[plr]:Remove() end)
        tracerLines[plr] = nil
    end
end)

task.spawn(function()
    while task.wait(1.5) do
        if tracersEnabled then
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= Player and not tracerLines[p] then
                    createTracer(p)
                end
            end
        end
    end
end)

RunService.RenderStepped:Connect(function()
    if tracersEnabled then
        updateTracers()
    end
end)

local function toggleTracers(state)
    tracersEnabled = state
    if state then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= Player then
                createTracer(p)
            end
        end
    else
        clearTracers()
    end
end

local boxEspEnabled = false
local boxEspFrames = {}

local function createBoxESP(plr)
    if plr == Player then return end
    if boxEspFrames[plr] then boxEspFrames[plr]:Destroy() end

    local frame = New("Frame", GUI, {
        Name = "BoxESP_" .. plr.Name,
        Size = UDim2.fromOffset(1, 1),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Visible = false
    })

    New("UIStroke", frame, {
        Color = Color3.fromRGB(255, 255, 255),
        Thickness = 1.5
    })

    boxEspFrames[plr] = frame
end

local function removeBoxESP(plr)
    if boxEspFrames[plr] then
        boxEspFrames[plr]:Destroy()
        boxEspFrames[plr] = nil
    end
end

local function clearBoxESP()
    for _, f in pairs(boxEspFrames) do
        if f then f:Destroy() end
    end
    boxEspFrames = {}
end

Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function()
        task.wait(0.5)
        if boxEspEnabled then createBoxESP(plr) end
    end)
end)

Players.PlayerRemoving:Connect(function(plr)
    removeBoxESP(plr)
end)

RunService.RenderStepped:Connect(function()
    if not boxEspEnabled then return end
    local cam = workspace.CurrentCamera
    if not cam then return end

    for plr, frame in pairs(boxEspFrames) do
        local char = plr.Character
        if char then
            local hrp = char:FindFirstChild("HumanoidRootPart")
            local head = char:FindFirstChild("Head")
            if hrp and head then
                local hrpPos, hrpOnScreen = cam:WorldToViewportPoint(hrp.Position)
                local headPos, headOnScreen = cam:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))

                if hrpOnScreen and headOnScreen then
                    local height = math.abs(headPos.Y - hrpPos.Y) * 2.5
                    local width = height * 0.6
                    frame.Size = UDim2.new(0, width, 0, height)
                    frame.Position = UDim2.new(0, hrpPos.X - width / 2, 0, headPos.Y - height * 0.1)
                    frame.Visible = true
                else
                    frame.Visible = false
                end
            else
                frame.Visible = false
            end
        else
            frame.Visible = false
        end
    end
end)

task.spawn(function()
    while task.wait(1.5) do
        if boxEspEnabled then
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= Player and not boxEspFrames[p] then
                    createBoxESP(p)
                end
            end
        end
    end
end)

local function toggleBoxESP(state)
    boxEspEnabled = state
    if state then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= Player then
                createBoxESP(p)
            end
        end
    else
        clearBoxESP()
    end
end

local xrayEnabled = false
local xrayConn = nil
local xrayOriginalTransparency = {}

local function ApplyXrayLight()
    if not xrayEnabled then return end
    local char = Player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local origin = hrp.Position

    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") and obj.Transparency < 1 then
            local size = obj.Size
            if size.X > 0.5 and size.Y > 0.5 and size.Z > 0.5 then
                if (obj.Position - origin).Magnitude <= 200 then
                    if not xrayOriginalTransparency[obj] then
                        xrayOriginalTransparency[obj] = obj.Transparency
                    end
                    obj.Transparency = 0.7
                end
            end
        end
    end
end

local function ClearXrayLight()
    for part, trans in pairs(xrayOriginalTransparency) do
        if part and part.Parent then
            part.Transparency = trans
        end
    end
    xrayOriginalTransparency = {}
end

local function toggleXray(state)
    xrayEnabled = state
    if state then
        if xrayConn then xrayConn:Disconnect() end
        xrayConn = RunService.Heartbeat:Connect(function()
            ApplyXrayLight()
        end)
    else
        if xrayConn then
            xrayConn:Disconnect()
            xrayConn = nil
        end
        ClearXrayLight()
    end
end

local palletEspEnabled = false
local palletHighlights = {}
local palletLabels = {}

local function isPallet(obj)
    local name = obj.Name:lower()
    if name:find("pallet") or name:find("palette") or name:find("board") then
        return true
    end
    local prompt = obj:FindFirstChildOfClass("ProximityPrompt")
    if prompt then
        local action = prompt.ActionText:lower()
        if action:find("drop") or action:find("pallet") or action:find("throw") then
            return true
        end
    end
    return false
end

local function scanPallets()
    if not palletEspEnabled then return end
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") and isPallet(obj) then
            if not palletHighlights[obj] then
                local hl = Instance.new("Highlight")
                hl.Adornee = obj
                hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                hl.FillColor = Color3.fromRGB(0, 255, 200)
                hl.FillTransparency = 0.65
                hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                hl.OutlineTransparency = 0
                hl.Parent = obj
                palletHighlights[obj] = hl
            end

            if not palletLabels[obj] then
                local billboard = Instance.new("BillboardGui")
                billboard.Adornee = obj
                billboard.Size = UDim2.new(0, 100, 0, 20)
                billboard.StudsOffset = Vector3.new(0, 2, 0)
                billboard.AlwaysOnTop = true
                billboard.Parent = obj

                local label = Instance.new("TextLabel")
                label.Size = UDim2.new(1, 0, 1, 0)
                label.BackgroundTransparency = 1
                label.Text = "0 studs"
                label.TextColor3 = Color3.fromRGB(0, 255, 200)
                label.Font = Enum.Font.GothamBold
                label.TextSize = 11
                label.TextStrokeTransparency = 0.4
                label.Parent = billboard

                palletLabels[obj] = billboard
            end
        end
    end
end

local function clearPallets()
    for _, hl in pairs(palletHighlights) do
        if hl then hl:Destroy() end
    end
    for _, b in pairs(palletLabels) do
        if b then b:Destroy() end
    end
    palletHighlights = {}
    palletLabels = {}
end

task.spawn(function()
    while task.wait(1) do
        if palletEspEnabled then
            local char = Player.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                for obj, billboard in pairs(palletLabels) do
                    if billboard and billboard.Parent then
                        local dist = math.floor((hrp.Position - obj.Position).Magnitude)
                        local label = billboard:FindFirstChildOfClass("TextLabel")
                        if label then
                            label.Text = dist .. " studs"
                        end
                    end
                end
            end
        end
    end
end)

task.spawn(function()
    while task.wait(1.5) do
        if palletEspEnabled then scanPallets() end
    end
end)

local function togglePalletESP(state)
    palletEspEnabled = state
    if state then
        scanPallets()
    else
        clearPallets()
    end
end

local camDistEnabled = false
local camDistConn = nil
local camDistOffset = 4

local function startCamDist()
    if camDistConn then camDistConn:Disconnect() end
    camDistConn = RunService.RenderStepped:Connect(function()
        if not camDistEnabled then return end
        local cam = workspace.CurrentCamera
        if not cam then return end
        cam.CFrame = cam.CFrame * CFrame.new(0, 0, camDistOffset)
    end)
end

local function stopCamDist()
    if camDistConn then
        camDistConn:Disconnect()
        camDistConn = nil
    end
end

local function toggleCamDist(state)
    camDistEnabled = state
    if state then
        startCamDist()
    else
        stopCamDist()
    end
end

local stretchEnabled = false
local stretchConn = nil
local stretchResolution = 0.80

local function startStretch()
    if stretchConn then stretchConn:Disconnect() end
    local Camera = workspace.CurrentCamera
    if not Camera then return end
    stretchConn = RunService.RenderStepped:Connect(function()
        if not stretchEnabled then return end
        Camera = workspace.CurrentCamera
        if not Camera then return end
        Camera.CFrame = Camera.CFrame * CFrame.new(0, 0, 0, 1, 0, 0, 0, stretchResolution, 0, 0, 0, 1)
    end)
end

local function stopStretch()
    if stretchConn then
        stretchConn:Disconnect()
        stretchConn = nil
    end
end

local function toggleStretch(state)
    stretchEnabled = state
    if state then
        startStretch()
    else
        stopStretch()
    end
end

local pingSquareEnabled = false
local pingPart = nil
local pingHistory = {}
local pingHistoryMax = 60
local pingLabel = nil

local function createPingSquare()
    if pingPart then return end
    pingPart = Instance.new("Part")
    pingPart.Name = "PingSquare"
    pingPart.Size = Vector3.new(1, 1, 1)
    pingPart.Anchored = true
    pingPart.CanCollide = false
    pingPart.CanQuery = false
    pingPart.CanTouch = false
    pingPart.Material = Enum.Material.SmoothPlastic
    pingPart.Color = Color3.fromRGB(255, 255, 255)
    pingPart.Transparency = 0.85
    pingPart.Parent = workspace

    local billboard = Instance.new("BillboardGui")
    billboard.Size = UDim2.new(0, 60, 0, 30)
    billboard.AlwaysOnTop = true
    billboard.Parent = pingPart

    pingLabel = Instance.new("TextLabel")
    pingLabel.Size = UDim2.new(1, 0, 1, 0)
    pingLabel.BackgroundTransparency = 1
    pingLabel.Text = "0 ms"
    pingLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    pingLabel.Font = Enum.Font.GothamBold
    pingLabel.TextSize = 12
    pingLabel.TextStrokeTransparency = 0.4
    pingLabel.Parent = billboard

    pingHistory = {}
end

local function destroyPingSquare()
    if pingPart then
        pingPart:Destroy()
        pingPart = nil
        pingLabel = nil
    end
    pingHistory = {}
end

local function updatePingSquare()
    if not pingSquareEnabled then return end
    local char = Player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local ping = 0
    pcall(function()
        ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
    end)

    local cframe = hrp.CFrame * CFrame.new(0, 0, 4)
    table.insert(pingHistory, cframe)
    if #pingHistory > pingHistoryMax then
        table.remove(pingHistory, 1)
    end

    local delayFrames = math.clamp(math.floor(ping / 16.6), 1, pingHistoryMax)
    local targetCF = pingHistory[math.max(1, #pingHistory - delayFrames + 1)]

    if pingPart and targetCF then
        pingPart.CFrame = targetCF
        if pingLabel then
            pingLabel.Text = ping .. " ms"
        end
    end
end

RunService.RenderStepped:Connect(function()
    if pingSquareEnabled then
        updatePingSquare()
    end
end)

local function togglePingSquare(state)
    pingSquareEnabled = state
    if state then
        createPingSquare()
    else
        destroyPingSquare()
    end
end

local fpsEnabled = false
local fpsFrame = nil
local fpsLabel = nil
local frameCount = 0
local lastTime = tick()
local currentFPS = 0

local function createFPSWidget()
    if fpsFrame then return end

    fpsFrame = New("Frame", GUI, {
        Name = "FPSWidget",
        Size = UDim2.fromOffset(70, 45),
        Position = UDim2.new(0, 15, 0, 15),
        BackgroundColor3 = C.Background,
        BorderSizePixel = 0,
        Visible = true
    })
    Round(fpsFrame, 8)

    New("UIStroke", fpsFrame, {
        Color = C.Border,
        Thickness = 1
    })

    fpsLabel = New("TextLabel", fpsFrame, {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "FPS: 0",
        TextColor3 = C.White,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center
    })

    local dragging = false
    local dragStart
    local startPos

    fpsFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = fpsFrame.Position
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            fpsFrame.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

local function destroyFPSWidget()
    if fpsFrame then
        fpsFrame:Destroy()
        fpsFrame = nil
        fpsLabel = nil
    end
end

local function toggleFPS(state)
    fpsEnabled = state
    if state then
        createFPSWidget()
    else
        destroyFPSWidget()
    end
end

RunService.RenderStepped:Connect(function()
    frameCount = frameCount + 1
    local now = tick()
    if now - lastTime >= 1 then
        currentFPS = frameCount
        frameCount = 0
        lastTime = now
        if fpsLabel then
            fpsLabel.Text = "FPS: " .. currentFPS
        end
    end
end)

local fullbrightEnabled = false
local origLighting = {
    Ambient = Lighting.Ambient,
    OutdoorAmbient = Lighting.OutdoorAmbient,
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    GlobalShadows = Lighting.GlobalShadows,
    FogEnd = Lighting.FogEnd,
    FogStart = Lighting.FogStart,
    FogColor = Lighting.FogColor
}

local function toggleFullbright(state)
    fullbrightEnabled = state
    if state then
        Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
        Lighting.Brightness = 2
        Lighting.ClockTime = 12
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 100000
        Lighting.FogStart = 0
    else
        Lighting.Ambient = origLighting.Ambient
        Lighting.OutdoorAmbient = origLighting.OutdoorAmbient
        Lighting.Brightness = origLighting.Brightness
        Lighting.ClockTime = origLighting.ClockTime
        Lighting.GlobalShadows = origLighting.GlobalShadows
        Lighting.FogEnd = origLighting.FogEnd
        Lighting.FogStart = origLighting.FogStart
        Lighting.FogColor = origLighting.FogColor
    end
end

local scriptStartTime = tick()
local playerInfoFrame = nil
local playerInfoLabels = {}

local function getDevice()
    local platform = UIS:GetPlatform()
    if platform == Enum.Platform.Windows then
        return "Windows PC"
    elseif platform == Enum.Platform.OSX then
        return "macOS"
    elseif platform == Enum.Platform.Android then
        return "Android"
    elseif platform == Enum.Platform.IOS then
        return "iOS"
    elseif platform == Enum.Platform.PS4 then
        return "PlayStation"
    elseif platform == Enum.Platform.XBoxOne then
        return "Xbox One"
    else
        return tostring(platform)
    end
end

local function getExecutor()
    local ok, name = pcall(function()
        return identifyexecutor()
    end)
    if ok and name then
        return tostring(name)
    end
    return "Unknown"
end

local function createPlayerInfoCard()
    local frame = Card(335)
    frame.Name = "PlayerInfoCard"

    local title = Label(frame, "PLAYER INFO", UDim2.fromOffset(15, 8), UDim2.new(1, -30, 0, 20), Enum.Font.GothamBold, 12, C.White)
    title.TextColor3 = C.White

    local function line(y, key, value)
        local k = Label(frame, key, UDim2.fromOffset(15, y), UDim2.fromOffset(110, 15), Enum.Font.Gotham, 10, C.Gray)
        local v = Label(frame, value, UDim2.fromOffset(130, y), UDim2.new(1, -145, 0, 15), Enum.Font.GothamSemibold, 10, C.White)
        return v
    end

    playerInfoLabels = {
        Name = line(30, "Name", Player.Name),
        Display = line(46, "DisplayName", Player.DisplayName),
        UserId = line(62, "UserId", tostring(Player.UserId)),
        PlaceId = line(78, "PlaceId", tostring(game.PlaceId)),
        JobId = line(94, "JobId", game.JobId ~= "" and game.JobId:sub(1, 8) .. "..." or "N/A"),
        Game = line(110, "Game", "Loading..."),
        FPS = line(126, "FPS", tostring(currentFPS)),
        Ping = line(142, "Ping", "0 ms"),
        Uptime = line(158, "Uptime", "00:00:00"),
        Position = line(174, "Position", "0, 0, 0"),
        ServerSize = line(190, "Server Size", tostring(#Players:GetPlayers())),
        AccountAge = line(206, "Account Age", tostring(Player.AccountAge) .. " days"),
        Created = line(222, "Created", ""),
        ServerTime = line(238, "Server Time", ""),
        Executor = line(254, "Executor", getExecutor()),
        Device = line(270, "Device", getDevice()),
        Role = line(286, "Role Script", GetRole(Player)),
    }

    local createdTime = tick() - (Player.AccountAge * 86400)
    if playerInfoLabels.Created then
        playerInfoLabels.Created.Text = os.date("%Y-%m-%d", math.floor(createdTime))
    end

    playerInfoFrame = frame
    return frame
end

task.spawn(function()
    local ok, name = pcall(function()
        return MarketplaceService:GetProductInfo(game.PlaceId).Name
    end)
    if ok and playerInfoLabels.Game then
        playerInfoLabels.Game.Text = name
    end
end)

task.spawn(function()
    while true do
        task.wait(1)
        if playerInfoLabels.Uptime then
            local elapsed = math.floor(tick() - scriptStartTime)
            local h = math.floor(elapsed / 3600)
            local m = math.floor((elapsed % 3600) / 60)
            local s = elapsed % 60
            playerInfoLabels.Uptime.Text = string.format("%02d:%02d:%02d", h, m, s)
        end
        if playerInfoLabels.FPS then
            playerInfoLabels.FPS.Text = tostring(currentFPS)
        end
        if playerInfoLabels.Ping then
            local ping = 0
            pcall(function()
                ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
            end)
            playerInfoLabels.Ping.Text = ping .. " ms"
        end
        if playerInfoLabels.Position then
            local char = Player.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                local p = hrp.Position
                playerInfoLabels.Position.Text = string.format("%.0f, %.0f, %.0f", p.X, p.Y, p.Z)
            end
        end
        if playerInfoLabels.ServerSize then
            playerInfoLabels.ServerSize.Text = tostring(#Players:GetPlayers())
        end
        if playerInfoLabels.ServerTime then
            playerInfoLabels.ServerTime.Text = os.date("%H:%M:%S")
        end
    end
end)

local serverInfoFrame = nil

local function createServerInfoCard()
    local players = Players:GetPlayers()
    local frame = Card(65 + #players * 18)
    frame.Name = "ServerInfoCard"

    local title = Label(frame, "PLAYERS INFO SERVER", UDim2.fromOffset(15, 8), UDim2.new(1, -30, 0, 20), Enum.Font.GothamBold, 12, C.White)
    title.Name = "Title"
    title.TextColor3 = C.White

    Label(frame, "Name", UDim2.fromOffset(15, 26), UDim2.fromOffset(140, 16), Enum.Font.Gotham, 9, C.Gray).Name = "Header"
    Label(frame, "Account Age", UDim2.fromOffset(160, 26), UDim2.fromOffset(60, 16), Enum.Font.Gotham, 9, C.Gray).Name = "Header"
    Label(frame, "UserId", UDim2.fromOffset(220, 26), UDim2.fromOffset(80, 16), Enum.Font.Gotham, 9, C.Gray).Name = "Header"

    serverInfoFrame = frame
    return frame
end

task.spawn(function()
    while true do
        task.wait(2)
        if serverInfoFrame then
            local players = Players:GetPlayers()
            serverInfoFrame.Size = UDim2.new(1, -3, 0, 44 + #players * 18)
            for _, child in ipairs(serverInfoFrame:GetChildren()) do
                if child:IsA("TextLabel") and child.Name ~= "Title" and child.Name ~= "Header" then
                    child:Destroy()
                end
            end
            for i, plr in ipairs(players) do
                local y = 40 + (i - 1) * 18
                Label(serverInfoFrame, "  " .. plr.Name, UDim2.fromOffset(15, y), UDim2.fromOffset(140, 16), Enum.Font.Gotham, 9, C.White)
                Label(serverInfoFrame, tostring(plr.AccountAge) .. "d", UDim2.fromOffset(160, y), UDim2.fromOffset(60, 16), Enum.Font.Gotham, 9, C.Gray)
                Label(serverInfoFrame, tostring(plr.UserId), UDim2.fromOffset(220, y), UDim2.fromOffset(80, 16), Enum.Font.Gotham, 9, C.Gray)
            end
        end
    end
end)

local crosshairEnabled = false
local crosshairFrame = nil

local function createCrosshair()
    if crosshairFrame then return end
    crosshairFrame = New("Frame", GUI, {
        Name = "Crosshair",
        Size = UDim2.fromOffset(14, 14),
        Position = UDim2.new(0.5, -7, 0.5, -7),
        BackgroundTransparency = 1,
        Visible = true
    })
    New("Frame", crosshairFrame, {
        Size = UDim2.new(1, 0, 0, 2),
        Position = UDim2.new(0, 0, 0.5, -1),
        BackgroundColor3 = C.White,
        BorderSizePixel = 0
    })
    New("Frame", crosshairFrame, {
        Size = UDim2.new(0, 2, 1, 0),
        Position = UDim2.new(0.5, -1, 0, 0),
        BackgroundColor3 = C.White,
        BorderSizePixel = 0
    })
end

local function destroyCrosshair()
    if crosshairFrame then
        crosshairFrame:Destroy()
        crosshairFrame = nil
    end
end

local function toggleCrosshair(state)
    crosshairEnabled = state
    if state then
        createCrosshair()
    else
        destroyCrosshair()
    end
end

local function DetailsPage()
    Section(T("details"))
    AsciiArt()
    createPlayerInfoCard()
    createServerInfoCard()
    Option(T("showFPS")[1], T("showFPS")[2], function(enabled)
        toggleFPS(enabled)
    end)
end

local function VisualPage()
    Section(T("visual"))
    Option(T("espPlayers")[1], T("espPlayers")[2], function(enabled)
        toggleESP(enabled)
    end)
    Option(T("espNPC")[1], T("espNPC")[2], function(enabled)
        toggleNpcESP(enabled)
    end)
    Option(T("nameTags")[1], T("nameTags")[2], function(enabled)
        toggleNameTags(enabled)
    end)
    Option(T("genESP")[1], T("genESP")[2], function(enabled)
        toggleGenESP(enabled)
    end)
    Option(T("palletESP")[1], T("palletESP")[2], function(enabled)
        togglePalletESP(enabled)
    end)
    Option(T("tracers")[1], T("tracers")[2], function(enabled)
        toggleTracers(enabled)
    end)
    Option(T("boxESP")[1], T("boxESP")[2], function(enabled)
        toggleBoxESP(enabled)
    end)
    Option(T("xray")[1], T("xray")[2], function(enabled)
        toggleXray(enabled)
    end)
    Option(T("camDist")[1], T("camDist")[2], function(enabled)
        toggleCamDist(enabled)
    end)
    Option(T("stretch")[1], T("stretch")[2], function(enabled)
        toggleStretch(enabled)
    end)
    Option(T("fullbright")[1], T("fullbright")[2], function(enabled)
        toggleFullbright(enabled)
    end)
    Option(T("crosshair")[1], T("crosshair")[2], function(enabled)
        toggleCrosshair(enabled)
    end)
    Option(T("pingSquare")[1], T("pingSquare")[2], function(enabled)
        togglePingSquare(enabled)
    end)
end

local function applyTheme(themeName)
    currentTheme = themeName
    C = Themes[themeName]

    Main.BackgroundColor3 = C.Background
    MainStroke.Color = C.Border
    Top.BackgroundColor3 = C.Background
    Logo.TextColor3 = C.White
    Close.TextColor3 = C.White
    Line.BackgroundColor3 = C.Border
    Sidebar.BackgroundColor3 = C.Sidebar
    SideLine.BackgroundColor3 = C.Border
    PageTitle.TextColor3 = C.White
    Holder.ScrollBarImageColor3 = C.Gray
end

local function SettingsPage()
    Section(T("settings"))
    Option(T("antiAFK")[1], T("antiAFK")[2], function(enabled)
        antiAfkEnabled = enabled
        if enabled then
            StartAntiAfk()
        else
            StopAntiAfk()
        end
    end)
    Option(T("fpsBoost")[1], T("fpsBoost")[2], function(enabled)
        if enabled then
            pcall(function()
                loadstring(game:HttpGet("https://raw.githubusercontent.com/GoofyBlox/GoofyzRBX/refs/heads/main/best/fpsbooster.lua"))()
            end)
        end
    end)
    Option(T("unlockMouse")[1], T("unlockMouse")[2], function(enabled)
        unlockMouseEnabled = enabled
        if enabled then
            UIS.MouseBehavior = Enum.MouseBehavior.Default
            UIS.MouseIconEnabled = true
        else
            UIS.MouseBehavior = Enum.MouseBehavior.Default
        end
    end)

    Section("Language / Язык")
    local langFrame = Card(60)
    local enBtn = New("TextButton", langFrame, {
        Size = UDim2.new(0.5, -10, 0, 30),
        Position = UDim2.fromOffset(5, 15),
        BackgroundColor3 = C.Dark,
        Text = "English",
        TextColor3 = C.White,
        Font = Enum.Font.GothamBold,
        TextSize = 12
    })
    Round(enBtn, 6)
    local ruBtn = New("TextButton", langFrame, {
        Size = UDim2.new(0.5, -10, 0, 30),
        Position = UDim2.new(0.5, 5, 0, 15),
        BackgroundColor3 = C.Dark,
        Text = "Русский",
        TextColor3 = C.White,
        Font = Enum.Font.GothamBold,
        TextSize = 12
    })
    Round(ruBtn, 6)

    enBtn.MouseButton1Click:Connect(function()
        currentLang = "EN"
        enBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 0)
        ruBtn.BackgroundColor3 = C.Dark
        ShowPage("Settings")
    end)
    ruBtn.MouseButton1Click:Connect(function()
        currentLang = "RU"
        ruBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 0)
        enBtn.BackgroundColor3 = C.Dark
        ShowPage("Settings")
    end)
    if currentLang == "EN" then enBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 0) end
    if currentLang == "RU" then ruBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 0) end

    Section("Theme / Тема")
    local themeFrame = Card(60)
    local darkBtn = New("TextButton", themeFrame, {
        Size = UDim2.new(0.5, -10, 0, 30),
        Position = UDim2.fromOffset(5, 15),
        BackgroundColor3 = C.Dark,
        Text = "Dark",
        TextColor3 = C.White,
        Font = Enum.Font.GothamBold,
        TextSize = 12
    })
    Round(darkBtn, 6)
    local whiteBtn = New("TextButton", themeFrame, {
        Size = UDim2.new(0.5, -10, 0, 30),
        Position = UDim2.new(0.5, 5, 0, 15),
        BackgroundColor3 = C.Dark,
        Text = "White",
        TextColor3 = C.White,
        Font = Enum.Font.GothamBold,
        TextSize = 12
    })
    Round(whiteBtn, 6)

    darkBtn.MouseButton1Click:Connect(function()
        applyTheme("Dark")
        ShowPage("Settings")
    end)
    whiteBtn.MouseButton1Click:Connect(function()
        applyTheme("White")
        ShowPage("Settings")
    end)
    if currentTheme == "Dark" then darkBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 0) end
    if currentTheme == "White" then whiteBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 0) end
end

local Pages = {
    Details = DetailsPage,
    Visual = VisualPage,
    Settings = SettingsPage
}

local Tabs = {
    {"⌂","Details"},
    {"◉","Visual"},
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

for i,tab in ipairs(Tabs) do
    local button = New("TextButton",Sidebar,{
        Name = "Tab_"..tab[2],
        Position = UDim2.fromOffset(7, 80 + (i - 1) * 45),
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

local dragging = false
local dragStart
local startPosition

Top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale, startPosition.X.Offset + delta.X,
            startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

local floatBtn = New("TextButton", GUI, {
    Name = "FloatBtn",
    Size = UDim2.fromOffset(48, 48),
    Position = UDim2.new(0, 15, 0, 15),
    BackgroundColor3 = C.Background,
    BorderSizePixel = 0,
    Text = "∞",
    TextColor3 = C.White,
    Font = Enum.Font.GothamBold,
    TextSize = 24,
    Visible = false,
    AutoButtonColor = false
})
Round(floatBtn, 24)

New("UIStroke", floatBtn, {
    Color = C.Border,
    Thickness = 1
})

local opened = true

local function SetOpen(state)
    opened = state

    if state then
        floatBtn.Visible = false
        Main.Visible = true
        Main.Size = UDim2.fromOffset(580, 350)
        Tween(Main, 0.2, {
            Size = UDim2.fromOffset(620, 390)
        })
    else
        Tween(Main, 0.2, {
            Size = UDim2.fromOffset(580, 350)
        }).Completed:Connect(function()
            if not opened then
                Main.Visible = false
                floatBtn.Visible = true
            end
        end)
    end
end

Close.MouseButton1Click:Connect(function()
    SetOpen(false)
end)

floatBtn.MouseButton1Click:Connect(function()
    SetOpen(true)
end)

UIS.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == menuKey then
        SetOpen(not opened)
    end
end)

local fDragging = false
local fDragStart
local fStartPos

floatBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        fDragging = true
        fDragStart = input.Position
        fStartPos = floatBtn.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if fDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - fDragStart
        floatBtn.Position = UDim2.new(
            fStartPos.X.Scale, fStartPos.X.Offset + delta.X,
            fStartPos.Y.Scale, fStartPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        fDragging = false
    end
end)

ShowPage("Details")

task.spawn(function()
    task.wait(5)
    LoadingFrame.Visible = false
    Main.Visible = true
end)

local function ReattachGUI()
    if GUI.Parent ~= CoreGui then
        pcall(function()
            GUI.Parent = CoreGui
        end)
    end
    GUI.Enabled = true
end

Player.CharacterAdded:Connect(function()
    task.wait(0.3)
    ReattachGUI()
    if espEnabled then refreshESP() end
    if npcEspEnabled then scanNpcs() end
    if nameTagsEnabled then refreshNameTags() end
    if genEspEnabled then scanGenerators() end
    if palletEspEnabled then scanPallets() end
    if boxEspEnabled then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= Player then
                createBoxESP(p)
            end
        end
    end
    if tracersEnabled then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= Player then
                createTracer(p)
            end
        end
    end
end)

print("VOID.cc loaded")
