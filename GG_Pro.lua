local library, flags = loadstring(game:HttpGet("https://raw.githubusercontent.com/hfejjkebr-oss/bnnn/refs/heads/main/HayateUI.lua"))()

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local Remote = ReplicatedStorage:WaitForChild("Remote")

local connections = {}
local highlights = {}
local farmCount = 0
local movementTouched = false
local infJumpConn = nil
local espColor = Color3.fromRGB(255, 255, 255)
local espFill = 0.5
local posName = "Spot 1"
local configName = "default"
local saved = {}
local lang = "TH"

local ICON_ID = "rbxassetid://99118312841228"
local SWORD_ID = "rbxassetid://132029940467197"

local Text = {
    TH = {
        Title = "QuickX | Sakon Town Boxing",
        Subtitle = "HayateUI Hub",
        Idle = "<b>สถานะ:</b> ว่าง",
        Farming = "<b>สถานะ:</b> กำลังฟาร์ม (",
        GodAxe = "รัวสกิล Axe_God",
        GodBat = "รัวสกิล Bat_God",
        AntiAxeSlow = "กันสโลตอนใช้สกิลขวาน",
        AutoEmo = "กันดาเมจอัตโนมัติ (EmoDefC)",
        AutoHeal = "ฮีลอัตโนมัติ",
        AutoDodge = "แดชหลบอัตโนมัติ",
        AutoLock = "ล็อกเป้าหมายผู้เล่นใกล้สุด",
        AutoKill = "Auto Kill ผู้เล่นที่เลือก",
        KillTarget = "เลือกผู้เล่นเป้าหมาย",
        RefreshKillList = "รีเฟรชรายชื่อผู้เล่น",
        NorthFarm = "โหมดฟาร์มโซน North Pole",
        EquipAxe = "หยิบขวาน (Axe)",
        EquipBat = "หยิบไม้เบสบอล (Bat)",
        SafeMain = "วาร์ป Safe Zone หลัก",
        SafeNorth = "วาร์ป Safe Zone ขั้วโลกเหนือ",
        SafeRace = "วาร์ป Safe Zone สนามแข่ง",
        ShopBuild = "วาร์ปโซนร้านค้า / Build",
        AirportGate = "วาร์ปประตูสนามบิน",
        ReturnGate = "วาร์ปประตูกลับ",
        Aurora = "วาร์ป Aurora Igloo",
        Glacier = "วาร์ป Glacier Igloo",
        Lantern = "วาร์ป Lantern Igloo",
        LangToggle = "เปลี่ยนภาษา (TH / EN)"
    },
    EN = {
        Title = "QuickX | Sakon Town Boxing",
        Subtitle = "HayateUI Hub",
        Idle = "<b>Status:</b> Idle",
        Farming = "<b>Status:</b> Farming (",
        GodAxe = "Spam Axe_God",
        GodBat = "Spam Bat_God",
        AntiAxeSlow = "No Axe Skill Slow",
        AutoEmo = "Auto EmoDefC",
        AutoHeal = "Auto Heal",
        AutoDodge = "Auto Dodge",
        AutoLock = "Lock Nearest Target",
        AutoKill = "Auto Kill Selected Player",
        KillTarget = "Select Target Player",
        RefreshKillList = "Refresh Target List",
        NorthFarm = "North Pole Farm Mode",
        EquipAxe = "Equip Axe",
        EquipBat = "Equip Baseball Bat",
        SafeMain = "TP Main Safe Zone",
        SafeNorth = "TP North Pole Safe Zone",
        SafeRace = "TP Race Safe Zone",
        ShopBuild = "TP Shop / Build",
        AirportGate = "TP Airport Gate",
        ReturnGate = "TP Return Gate",
        Aurora = "TP Aurora Igloo",
        Glacier = "TP Glacier Igloo",
        Lantern = "TP Lantern Igloo",
        LangToggle = "Switch Language (TH / EN)"
    }
}

local Locations = {
    SafeMain = CFrame.new(302.16, 30.11, 464.72),
    SafeNorth = CFrame.new(1246.18, 54.11, -5849.96),
    SafeRace = CFrame.new(-4134.15, 72.86, -764.58),
    ShopBuild = CFrame.new(83.3, 31.65, 164.68),
    AirportGate = CFrame.new(377.52, 22.5, 463),
    ReturnGate = CFrame.new(1260, 45.5, -5752.08),
    Aurora = CFrame.new(1200.5, 46.5, -5895),
    Glacier = CFrame.new(1322, 46.5, -5905),
    Lantern = CFrame.new(1306, 46.5, -5808)
}

local FarmSpots = {
    Locations.Aurora,
    Locations.Glacier,
    Locations.Lantern,
    Locations.SafeNorth
}

library.SetAccent(Color3.fromRGB(39, 174, 96))
library.SetTransparency(0.2, 0.3, 0.25)
library.configuration.tooltip.delay = 1.5
library.configuration.intro.duration = 2.5
library.configuration.intro.steps = { "Starting", "Loading modules", "Building interface", "Ready" }

local function notify(title, text, duration)
    library.Notify({ Title = title, Text = text, Duration = duration or 3 })
end

local function humanoid()
    local character = LocalPlayer.Character
    return character and character:FindFirstChildOfClass("Humanoid")
end

local function rootPart()
    local character = LocalPlayer.Character
    return character and character:FindFirstChild("HumanoidRootPart")
end

local function teleportTo(cf)
    local root = rootPart()
    if root then
        TweenService:Create(root, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { CFrame = cf }):Play()
        return true
    end
    return false
end

local function equipTool(name)
    local bp = LocalPlayer:FindFirstChild("Backpack")
    local char = LocalPlayer.Character
    local hum = humanoid()
    local tool = (char and char:FindFirstChild(name)) or (bp and bp:FindFirstChild(name))
    if tool and hum then
        hum:EquipTool(tool)
    end
end

local function getNearestPlayer()
    local root = rootPart()
    if not root then
        return nil
    end
    local bestRoot, bestDist = nil, math.huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local tRoot = plr.Character:FindFirstChild("HumanoidRootPart")
            local tHum = plr.Character:FindFirstChildOfClass("Humanoid")
            if tRoot and tHum and tHum.Health > 0 then
                local dist = (tRoot.Position - root.Position).Magnitude
                if dist < bestDist then
                    bestDist = dist
                    bestRoot = tRoot
                end
            end
        end
    end
    return bestRoot
end

local function otherPlayers()
    local names = {}
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            table.insert(names, plr.Name)
        end
    end
    table.sort(names)
    return names
end

local function fireAttackRemotes()
    pcall(function() Remote.Axe_God:FireServer() end)
    pcall(function() Remote.Bat_God:FireServer() end)
    pcall(function() Remote.Axe:FireServer() end)
end

local function mapModels(limit)
    local out, seen = {}, {}
    for _, inst in ipairs(workspace:GetChildren()) do
        if inst:IsA("Model")
            and not Players:GetPlayerFromCharacter(inst)
            and not seen[inst.Name]
            and inst:FindFirstChildWhichIsA("BasePart", true) then
            seen[inst.Name] = true
            table.insert(out, { Name = inst.Name, Icon = inst })
            if #out >= limit then
                break
            end
        end
    end
    return out
end

local mapModelList = mapModels(8)
local firstMapModel = mapModelList[1] and mapModelList[1].Icon or "globe"

local function applyMovement()
    local hum = humanoid()
    if not hum then
        return
    end
    hum.WalkSpeed = flags.WalkSpeed or 16
    hum.UseJumpPower = true
    hum.JumpPower = flags.JumpPower or 50
end

local function removeHighlight(plr)
    local h = highlights[plr]
    if h then
        h:Destroy()
        highlights[plr] = nil
    end
end

local function addHighlight(plr)
    removeHighlight(plr)
    if plr == LocalPlayer or not plr.Character then
        return
    end
    local h = Instance.new("Highlight")
    h.FillColor = espColor
    h.OutlineColor = Color3.fromRGB(255, 255, 255)
    h.FillTransparency = espFill
    h.Parent = plr.Character
    highlights[plr] = h
end

local function refreshESP()
    for _, plr in ipairs(Players:GetPlayers()) do
        if flags.ESP then
            addHighlight(plr)
        else
            removeHighlight(plr)
        end
    end
end

local function hookPlayer(plr)
    table.insert(connections, plr.CharacterAdded:Connect(function()
        task.wait(0.3)
        if flags.ESP then
            addHighlight(plr)
        end
    end))
end

for _, plr in ipairs(Players:GetPlayers()) do
    hookPlayer(plr)
end
table.insert(connections, Players.PlayerAdded:Connect(hookPlayer))
table.insert(connections, Players.PlayerRemoving:Connect(removeHighlight))
table.insert(connections, LocalPlayer.CharacterAdded:Connect(function()
    if movementTouched then
        task.wait(0.5)
        applyMovement()
    end
end))

table.insert(connections, RunService.Stepped:Connect(function()
    if not flags.AntiAxeSlow and not flags.GodAxe and not flags.AutoKill then
        return
    end
    local hum = humanoid()
    if not hum then
        return
    end
    local targetSpeed = movementTouched and (flags.WalkSpeed or 16) or 16
    if hum.WalkSpeed < targetSpeed then
        hum.WalkSpeed = targetSpeed
    end
    local char = LocalPlayer.Character
    if char then
        for _, obj in ipairs(char:GetDescendants()) do
            if obj:IsA("BodyVelocity") or obj:IsA("LinearVelocity") or obj:IsA("VectorForce") then
                if obj.Name:lower():find("slow") or obj.Name:lower():find("axe") then
                    obj:Destroy()
                end
            end
        end
    end
end))

local window = library:CreateWindow({
    Name = Text[lang].Title,
    Subtitle = Text[lang].Subtitle,
    TabLayout = "top",
    Intro = true,
})

local ToggleGui = Instance.new("ScreenGui")
ToggleGui.Name = "QuickXHayateToggle"
ToggleGui.ResetOnSpawn = false
ToggleGui.Parent = (gethui and gethui()) or LocalPlayer:WaitForChild("PlayerGui")

local ToggleBtn = Instance.new("ImageButton")
ToggleBtn.Size = UDim2.fromOffset(52, 52)
ToggleBtn.Position = UDim2.new(0, 16, 0.5, -26)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(16, 32, 22)
ToggleBtn.Image = ICON_ID
ToggleBtn.Active = true
ToggleBtn.Draggable = true
ToggleBtn.Parent = ToggleGui
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 12)
local toggleStroke = Instance.new("UIStroke", ToggleBtn)
toggleStroke.Color = Color3.fromRGB(39, 174, 96)
toggleStroke.Thickness = 2

local isMin = false
ToggleBtn.MouseButton1Click:Connect(function()
    isMin = not isMin
    window:Minimize(isMin)
end)

local mainTab = window:CreateTab({ Name = "Main", Icon = "home" })
local combatTab = window:CreateTab({ Name = "Combat", Icon = "sword" })
local playerTab = window:CreateTab({ Name = "Player", Icon = "user" })
local visualTab = window:CreateTab({ Name = "Visuals", Icon = "eye" })
local teleportTab = window:CreateTab({ Name = "Teleport", Icon = "teleport" })
local settingsTab = window:CreateTab({ Name = "Settings", Icon = "settings" })

local tabs = {
    Main = mainTab,
    Combat = combatTab,
    Player = playerTab,
    Visuals = visualTab,
    Teleport = teleportTab,
    Settings = settingsTab,
}

local farmSection = mainTab:CreateSection({ Name = "Auto Farm", Side = "left", Icon = "bolt" })
local statusLabel = farmSection:AddLabel({ Text = Text[lang].Idle, Rich = true })

farmSection:AddToggle({
    Name = Text[lang].NorthFarm,
    Icon = "bolt",
    Value = false,
    Flag = "NorthFarm",
    Keybind = { Value = Enum.KeyCode.G, Flag = "NorthFarmKey" },
    Callback = function(state)
        if not state then
            statusLabel:Set(Text[lang].Idle)
            return
        end
        task.spawn(function()
            local idx = 1
            while flags.NorthFarm do
                farmCount = farmCount + 1
                statusLabel:Set(Text[lang].Farming .. farmCount .. ")")
                teleportTo(FarmSpots[idx])
                idx = (idx % #FarmSpots) + 1
                pcall(function() Remote.Axe_God:FireServer() end)
                pcall(function() Remote.Bat_God:FireServer() end)
                task.wait(flags.FarmDelay or 2.2)
            end
        end)
    end,
})

farmSection:AddSlider({
    Name = "Farm Delay",
    Icon = "clock",
    Min = 0.2,
    Max = 5,
    Value = 2.2,
    Decimals = 1,
    Format = "%s sec",
    Flag = "FarmDelay",
})

farmSection:AddButton({
    Name = Text[lang].EquipAxe,
    Icon = "sword",
    Callback = function() equipTool("Axe") end,
})

farmSection:AddButton({
    Name = Text[lang].EquipBat,
    Icon = "bolt",
    Callback = function() equipTool("Baseball Bat") end,
})

local craftSection = mainTab:CreateSection({ Name = "Lang & Info", Side = "left", Icon = "tool" })

craftSection:AddBanner({
    Image = SWORD_ID,
    Height = 110,
    Title = "QuickX HubV2",
    Sub = "Sakon Town Boxing",
    Callback = function()
        notify(Text[lang].Title, Text[lang].Subtitle, 2)
    end,
})

craftSection:AddButton({
    Name = Text[lang].LangToggle,
    Icon = "globe",
    Callback = function()
        lang = (lang == "TH") and "EN" or "TH"
        window:SetTitle(Text[lang].Title)
        statusLabel:Set(flags.NorthFarm and (Text[lang].Farming .. farmCount .. ")") or Text[lang].Idle)
        notify(Text[lang].Title, lang, 2)
    end,
})

local infoSection = mainTab:CreateSection({ Name = "Info", Side = "right", Icon = "info" })

infoSection:AddLabel("Player: " .. LocalPlayer.Name)
infoSection:AddLabel("Place: " .. game.PlaceId)
local fpsLabel = infoSection:AddLabel("FPS: 0")

local frames, lastTick = 0, os.clock()
table.insert(connections, RunService.Heartbeat:Connect(function()
    frames = frames + 1
    local now = os.clock()
    if now - lastTick >= 1 then
        fpsLabel:Set("FPS: " .. frames)
        frames, lastTick = 0, now
    end
end))

infoSection:AddButton({
    Name = "Open Search",
    Icon = "search",
    Callback = function() window:OpenSearch() end,
})

local aimSection = combatTab:CreateSection({ Name = "Skills & Defense", Side = "left", Icon = "target" })

aimSection:AddToggle({
    Name = Text[lang].AntiAxeSlow,
    Icon = "rocket",
    Value = true,
    Flag = "AntiAxeSlow",
})

aimSection:AddToggle({
    Name = Text[lang].GodAxe,
    Icon = "sword",
    Flag = "GodAxe",
    Callback = function(state)
        if not state then return end
        task.spawn(function()
            while flags.GodAxe do
                pcall(function() Remote.Axe_God:FireServer() end)
                task.wait(0.18)
            end
        end)
    end,
})

aimSection:AddToggle({
    Name = Text[lang].GodBat,
    Icon = "bolt",
    Flag = "GodBat",
    Callback = function(state)
        if not state then return end
        task.spawn(function()
            while flags.GodBat do
                pcall(function() Remote.Bat_God:FireServer() end)
                task.wait(0.18)
            end
        end)
    end,
})

aimSection:AddToggle({
    Name = Text[lang].AutoEmo,
    Icon = "shield",
    Flag = "AutoEmo",
    Callback = function(state)
        if not state then return end
        task.spawn(function()
            while flags.AutoEmo do
                pcall(function() Remote.EmoDefC:FireServer("On") end)
                task.wait(1.2)
            end
        end)
    end,
})

aimSection:AddToggle({
    Name = Text[lang].AutoHeal,
    Icon = "heart",
    Flag = "AutoHeal",
    Callback = function(state)
        if not state then return end
        task.spawn(function()
            while flags.AutoHeal do
                pcall(function() Remote.Heal:FireServer("Heal") end)
                task.wait(1.2)
            end
        end)
    end,
})

aimSection:AddToggle({
    Name = Text[lang].AutoDodge,
    Icon = "rocket",
    Flag = "AutoDodge",
    Callback = function(state)
        if not state then return end
        task.spawn(function()
            while flags.AutoDodge do
                pcall(function() Remote.Dodge:FireServer("Dodge") end)
                task.wait(1.2)
            end
        end)
    end,
})

local lockSection = combatTab:CreateSection({ Name = "Auto Kill & Lock", Side = "right", Icon = "shield" })

local killDropdown = lockSection:AddDropdown({
    Name = Text[lang].KillTarget,
    Icon = "users",
    List = otherPlayers(),
    Flag = "KillTarget",
})

lockSection:AddButton({
    Name = Text[lang].RefreshKillList,
    Icon = "repeat",
    Callback = function()
        killDropdown:UpdateList(otherPlayers())
    end,
})

lockSection:AddToggle({
    Name = Text[lang].AutoKill,
    Icon = "sword",
    Flag = "AutoKill",
    Callback = function(state)
        if not state then return end
        task.spawn(function()
            while flags.AutoKill do
                local targetName = flags.KillTarget
                local target = targetName and Players:FindFirstChild(targetName)
                local tChar = target and target.Character
                local tRoot = tChar and tChar:FindFirstChild("HumanoidRootPart")
                local tHum = tChar and tChar:FindFirstChildOfClass("Humanoid")
                local root = rootPart()
                if root and tRoot and tHum and tHum.Health > 0 then
                    root.CFrame = tRoot.CFrame * CFrame.new(0, 0, 3)
                    root.CFrame = CFrame.lookAt(root.Position, Vector3.new(tRoot.Position.X, root.Position.Y, tRoot.Position.Z))
                    fireAttackRemotes()
                end
                task.wait(0.08)
            end
        end)
    end,
})

lockSection:AddToggle({
    Name = Text[lang].AutoLock,
    Icon = "target",
    Flag = "AutoLock",
    Callback = function(state)
        if not state then return end
        task.spawn(function()
            while flags.AutoLock do
                local root = rootPart()
                local target = getNearestPlayer()
                if root and target then
                    root.CFrame = CFrame.lookAt(root.Position, Vector3.new(target.Position.X, root.Position.Y, target.Position.Z))
                end
                task.wait(0.1)
            end
        end)
    end,
})

local moveSection = playerTab:CreateSection({ Name = "Movement", Side = "left", Icon = "walk" })

local speedSlider = moveSection:AddSlider({
    Name = "Walk Speed",
    Icon = "walk",
    Min = 16,
    Max = 200,
    Value = 16,
    Decimals = 0,
    Flag = "WalkSpeed",
    Callback = function()
        movementTouched = true
        applyMovement()
    end,
})

local jumpSlider = moveSection:AddSlider({
    Name = "Jump Power",
    Icon = "up",
    Min = 50,
    Max = 300,
    Value = 50,
    Decimals = 0,
    Flag = "JumpPower",
    Callback = function()
        movementTouched = true
        applyMovement()
    end,
})

moveSection:AddToggle({
    Name = "Infinite Jump",
    Icon = "rocket",
    Flag = "InfJump",
    Callback = function(state)
        if infJumpConn then
            infJumpConn:Disconnect()
            infJumpConn = nil
        end
        if state then
            infJumpConn = UserInputService.JumpRequest:Connect(function()
                local hum = humanoid()
                if hum then
                    hum:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end)
        end
    end,
})

moveSection:AddButton({
    Name = "Reset Movement",
    Icon = "repeat",
    Callback = function()
        speedSlider:Reset()
        jumpSlider:Reset()
    end,
})

local charSection = playerTab:CreateSection({ Name = "Character", Side = "right", Icon = "user" })

charSection:AddButton({
    Name = "Respawn",
    Icon = "power",
    Callback = function()
        local hum = humanoid()
        if hum then hum.Health = 0 end
    end,
})

charSection:AddButton({
    Name = "Sit",
    Icon = "user",
    Callback = function()
        local hum = humanoid()
        if hum then hum.Sit = true end
    end,
})

local espSection = visualTab:CreateSection({ Name = "Player ESP", Side = "left", Icon = "eye" })

espSection:AddToggle({
    Name = "Player ESP",
    Icon = "eye",
    Flag = "ESP",
    Callback = refreshESP,
})

espSection:AddColorpicker({
    Name = "ESP Color",
    Icon = "sparkle",
    Value = espColor,
    Flag = "ESPColorValue",
    Callback = function(color)
        espColor = color
        for _, h in pairs(highlights) do
            h.FillColor = color
        end
    end,
})

espSection:AddSlider({
    Name = "Fill Transparency",
    Icon = "grid",
    Min = 0,
    Max = 1,
    Value = 0.5,
    Decimals = 2,
    Flag = "ESPFill",
    Callback = function(value)
        espFill = value
        for _, h in pairs(highlights) do
            h.FillTransparency = value
        end
    end,
})

local worldSection = visualTab:CreateSection({ Name = "World", Side = "right", Icon = "sun" })

worldSection:AddToggle({
    Name = "Full Bright",
    Icon = "sun",
    Flag = "FullBright",
    Callback = function(state)
        Lighting.Brightness = state and 3 or 1
        Lighting.ClockTime = state and 14 or Lighting.ClockTime
    end,
})

worldSection:AddSlider({
    Name = "Field Of View",
    Icon = "camera",
    Min = 40,
    Max = 120,
    Value = 70,
    Decimals = 0,
    Flag = "FieldOfView",
    Callback = function(value)
        workspace.CurrentCamera.FieldOfView = value
    end,
})

local modelSection = visualTab:CreateSection({ Name = "Map Models", Side = "right", Icon = "globe" })

local mapDropdown = modelSection:AddDropdown({
    Name = "Map Models",
    Icon = firstMapModel,
    List = mapModelList,
    Value = mapModelList[1] and mapModelList[1].Name or nil,
    Flag = "MapModels",
})

modelSection:AddButton({
    Name = "Refresh Map Models",
    Icon = "repeat",
    Callback = function()
        mapModelList = mapModels(8)
        mapDropdown:UpdateList(mapModelList)
    end,
})

local zoneSection = teleportTab:CreateSection({ Name = "Zones & Portals", Side = "left", Icon = "map-pin" })

zoneSection:AddButton({ Name = Text[lang].SafeMain, Icon = "pin", Callback = function() teleportTo(Locations.SafeMain) end })
zoneSection:AddButton({ Name = Text[lang].SafeNorth, Icon = "pin", Callback = function() teleportTo(Locations.SafeNorth) end })
zoneSection:AddButton({ Name = Text[lang].SafeRace, Icon = "pin", Callback = function() teleportTo(Locations.SafeRace) end })
zoneSection:AddButton({ Name = Text[lang].ShopBuild, Icon = "pin", Callback = function() teleportTo(Locations.ShopBuild) end })
zoneSection:AddButton({ Name = Text[lang].AirportGate, Icon = "teleport", Callback = function() teleportTo(Locations.AirportGate) end })
zoneSection:AddButton({ Name = Text[lang].ReturnGate, Icon = "teleport", Callback = function() teleportTo(Locations.ReturnGate) end })
zoneSection:AddButton({ Name = Text[lang].Aurora, Icon = "pin", Callback = function() teleportTo(Locations.Aurora) end })
zoneSection:AddButton({ Name = Text[lang].Glacier, Icon = "pin", Callback = function() teleportTo(Locations.Glacier) end })
zoneSection:AddButton({ Name = Text[lang].Lantern, Icon = "pin", Callback = function() teleportTo(Locations.Lantern) end })

local playersSection = teleportTab:CreateSection({ Name = "Players & Saved", Side = "right", Icon = "users" })

local targetDropdown = playersSection:AddDropdown({
    Name = "Player",
    Icon = "users",
    List = otherPlayers(),
    Flag = "TpTarget",
})

playersSection:AddButton({
    Name = "Teleport To Player",
    Icon = "teleport",
    Callback = function()
        local target = Players:FindFirstChild(flags.TpTarget or "")
        local root = target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")
        if root then
            teleportTo(root.CFrame * CFrame.new(0, 0, 3))
        end
    end,
})

playersSection:AddButton({
    Name = "Refresh Players",
    Icon = "repeat",
    Callback = function()
        targetDropdown:UpdateList(otherPlayers())
        killDropdown:UpdateList(otherPlayers())
    end,
})

table.insert(connections, Players.PlayerAdded:Connect(function()
    local list = otherPlayers()
    targetDropdown:UpdateList(list)
    killDropdown:UpdateList(list)
end))
table.insert(connections, Players.PlayerRemoving:Connect(function()
    task.defer(function()
        local list = otherPlayers()
        targetDropdown:UpdateList(list)
        killDropdown:UpdateList(list)
    end)
end))

playersSection:AddTextbox({
    Name = "Position Name",
    Icon = "pin",
    Value = "Spot 1",
    Callback = function(value) posName = tostring(value) end,
})

local savedDropdown = playersSection:AddDropdown({
    Name = "Saved Positions",
    Icon = "pin",
    List = {},
    Flag = "SavedPos",
})

playersSection:AddButton({
    Name = "Save Current Position",
    Icon = "pin",
    Callback = function()
        local root = rootPart()
        if not root then return end
        if not saved[posName] then
            savedDropdown:Add(posName, "pin")
        end
        saved[posName] = root.CFrame
    end,
})

playersSection:AddButton({
    Name = "Go To Saved",
    Icon = "teleport",
    Callback = function()
        local cf = saved[flags.SavedPos or ""]
        if cf then teleportTo(cf) end
    end,
})

local interfaceSection = settingsTab:CreateSection({ Name = "Interface", Side = "left", Icon = "settings" })

interfaceSection:AddSlider({
    Name = "UI Size",
    Icon = "maximize",
    Min = 0.8,
    Max = 1.8,
    Value = 1.25,
    Decimals = 2,
    Callback = function(value) library.SetUISize(value) end,
})

interfaceSection:AddSlider({
    Name = "Transparency",
    Icon = "eye",
    Min = 0,
    Max = 0.8,
    Value = 0.2,
    Decimals = 2,
    Callback = function(value) library.SetTransparency(value, value + 0.08, value + 0.02) end,
})

interfaceSection:AddColorpicker({
    Name = "Accent Color",
    Icon = "sparkle",
    Value = Color3.fromRGB(39, 174, 96),
    Callback = function(color) library.SetAccent(color) end,
})

interfaceSection:AddDropdown({
    Name = "Go To Tab",
    Icon = "menu",
    List = { "Main", "Combat", "Player", "Visuals", "Teleport", "Settings" },
    Callback = function(value)
        local tab = tabs[value]
        if tab then window:SelectTab(tab) end
    end,
})

interfaceSection:AddButton({
    Name = "Minimize To Island",
    Icon = "minus",
    Callback = function() window:Minimize(true) end,
})

local configSection = settingsTab:CreateSection({ Name = "Config", Side = "right", Icon = "folder" })

configSection:AddTextbox({
    Name = "Config Name",
    Icon = "file",
    Value = "default",
    Callback = function(value) configName = tostring(value) end,
})

configSection:AddButton({
    Name = "Save Config",
    Icon = "download",
    Callback = function()
        local ok, err = library.SaveConfig(configName)
        notify("Config", ok and ("Saved " .. configName) or tostring(err), 3)
    end,
})

configSection:AddButton({
    Name = "Load Config",
    Icon = "upload",
    Callback = function()
        local ok, err = library.LoadConfig(configName)
        notify("Config", ok and ("Loaded " .. configName) or tostring(err), 3)
    end,
})

configSection:AddButton({
    Name = "Unload UI",
    Icon = "power",
    Callback = function() library.Unload() end,
})

library.UnloadCallback = function()
    for _, c in ipairs(connections) do
        c:Disconnect()
    end
    if infJumpConn then
        infJumpConn:Disconnect()
        infJumpConn = nil
    end
    for plr in pairs(highlights) do
        removeHighlight(plr)
    end
    ToggleGui:Destroy()
end

notify(Text[lang].Title, "Loaded", 4)
