local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local Stats = game:GetService("Stats")
local MarketplaceService = game:GetService("MarketplaceService")
local Lighting = game:GetService("Lighting")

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

local ToggleStates = {}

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
    Text = "Loading script...",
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

New("UIStroke",Main,{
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
    Size = UDim2.fromOffset(180,58),
    BackgroundTransparency = 1,
    Text = "∞",
    Font = Enum.Font.GothamBold,
    TextSize = 23,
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

local espEnabled = false
local espHighlights = {}

local function createESP(plr)
    if plr == Player or not plr.Character then return end
    if espHighlights[plr] then espHighlights[plr]:Destroy() end

    local hl = Instance.new("Highlight")
    hl.Adornee = plr.Character
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.FillColor = Color3.fromRGB(255, 0, 0)
    hl.FillTransparency = 0.65
    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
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
    while task.wait(2) do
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
    while task.wait(2) do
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

local stretchEnabled = false
local stretchConn = nil
local stretchResolution = 0.80

local function startStretch()
    if stretchConn then stretchConn:Disconnect() end
    local camera = workspace.CurrentCamera
    if not camera then return end
    stretchConn = RunService.RenderStepped:Connect(function()
        if not stretchEnabled then return end
        camera.CFrame = camera.CFrame * CFrame.new(0, 0, 0, 1, 0, 0, 0, stretchResolution, 0, 0, 0, 1)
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
    Section("Details")
    AsciiArt()
    createPlayerInfoCard()
    createServerInfoCard()
    Option("Show FPS","Display current FPS",function(enabled)
        toggleFPS(enabled)
    end)
end

local function VisualPage()
    Section("Visual")
    Option("ESP Players","Highlight all players",function(enabled)
        toggleESP(enabled)
    end)
    Option("ESP NPC","Highlight all NPCs",function(enabled)
        toggleNpcESP(enabled)
    end)
    Option("Screen Stretch","Stretch the screen",function(enabled)
        toggleStretch(enabled)
    end)
    Option("Fullbright","Brighten the scene",function(enabled)
        toggleFullbright(enabled)
    end)
    Option("Crosshair","Show center crosshair",function(enabled)
        toggleCrosshair(enabled)
    end)
end

local function SettingsPage()
    Section("Settings")
    Option("Anti-AFK","Prevent disconnection for idling",function(enabled)
        antiAfkEnabled = enabled
        if enabled then
            StartAntiAfk()
        else
            StopAntiAfk()
        end
    end)
    Option("FPS BOOST","Launch FPS booster script",function(enabled)
        if enabled then
            pcall(function()
                loadstring(game:HttpGet("https://raw.githubusercontent.com/GoofyBlox/GoofyzRBX/refs/heads/main/best/fpsbooster.lua"))()
            end)
        end
    end)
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
    if input.KeyCode == Enum.KeyCode.RightShift then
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

print("VOID.cc loaded")
