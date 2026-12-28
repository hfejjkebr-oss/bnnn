local library, flags = loadstring(game:HttpGet("https://raw.githubusercontent.com/hfejjkebr-oss/bnnn/refs/heads/main/HayateUI.lua"))()

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local Action = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Action")

local connections = {}
local highlights = {}
local espColor = Color3.fromRGB(0, 255, 128)
local espFill = 0.45
local posName = "จุดที่ 1"
local configName = "default"
local saved = {}
local farmCount = 0
local killCount = 0
local movementTouched = false
local infJumpConn = nil
local noclipConn = nil
local antiAfkConn = nil
local lastAttack = 0
local lastTp = 0
local lastStatus = ""
local lockedTarget = nil

library.SetAccent(Color3.fromRGB(16, 185, 129))
library.SetTransparency(0.2, 0.3, 0.25)
library.configuration.tooltip.delay = 1.5
library.configuration.intro.duration = 2.5
library.configuration.intro.steps = { "กำลังเริ่มระบบ", "กำลังโหลดโมดูล", "กำลังสร้างหน้าต่าง", "พร้อมใช้งาน" }

local function notify(title, text, duration)
    library.Notify({ Title = title, Text = text, Duration = duration or 3 })
end

local function getCharacter(plr)
    plr = plr or LocalPlayer
    return workspace:FindFirstChild(plr.Name) or plr.Character
end

local function humanoid()
    local character = getCharacter(LocalPlayer)
    return character and character:FindFirstChildOfClass("Humanoid")
end

local function rootPart()
    local character = getCharacter(LocalPlayer)
    return character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso"))
end

local function teleportTo(cf)
    local char = getCharacter(LocalPlayer)
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = rootPart()
    if not char or not root then
        return false
    end
    if hum and hum.Sit then
        hum.Sit = false
        hum.SeatPart = nil
    end
    root.AssemblyLinearVelocity = Vector3.zero
    root.AssemblyAngularVelocity = Vector3.zero
    pcall(function()
        char:PivotTo(cf)
    end)
    root.CFrame = cf
    return true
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

local function getHitbox(model)
    if not model then return nil end
    local hitbox = model:FindFirstChild("McHitbox")
    if hitbox and hitbox:IsA("BasePart") then
        return hitbox
    end
    return model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model:FindFirstChild("UpperTorso") or model.PrimaryPart
end

local function getModelRoot(model)
    if not model then return nil end
    return model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model:FindFirstChild("UpperTorso") or getHitbox(model)
end

local function isAlive(model)
    if not model or not model.Parent then return false end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if hum then
        return hum.Health > 0
    end
    return model:FindFirstChild("McHitbox") ~= nil
end

local function getTargets(originPos, maxRange, includeBots, teamCheck, mode)
    local targets = {}
    local myChar = getCharacter(LocalPlayer)

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            if not teamCheck or plr.Team ~= LocalPlayer.Team then
                local char = getCharacter(plr)
                local hb = getHitbox(char)
                if char and hb and isAlive(char) then
                    local dist = (hb.Position - originPos).Magnitude
                    if dist <= maxRange then
                        local hum = char:FindFirstChildOfClass("Humanoid")
                        table.insert(targets, {
                            model = char,
                            hitbox = hb,
                            root = getModelRoot(char),
                            dist = dist,
                            hp = hum and hum.Health or math.huge,
                        })
                    end
                end
            end
        end
    end

    if includeBots then
        for _, inst in ipairs(workspace:GetDescendants()) do
            if inst:IsA("Model") and inst ~= myChar and not Players:GetPlayerFromCharacter(inst) then
                if inst:GetAttribute("BotName") or inst:FindFirstChild("McHitbox") then
                    local hb = getHitbox(inst)
                    if hb and isAlive(inst) then
                        local dist = (hb.Position - originPos).Magnitude
                        if dist <= maxRange then
                            local hum = inst:FindFirstChildOfClass("Humanoid")
                            table.insert(targets, {
                                model = inst,
                                hitbox = hb,
                                root = getModelRoot(inst),
                                dist = dist,
                                hp = hum and hum.Health or math.huge,
                            })
                        end
                    end
                end
            end
        end
    end

    table.sort(targets, function(a, b)
        if mode == "เลือดน้อยสุด" then
            return a.hp < b.hp
        elseif mode == "เลือดมากสุด" then
            return a.hp > b.hp
        end
        return a.dist < b.dist
    end)

    return targets
end

local function buildMeta(rootPartObj)
    local vy = rootPartObj and rootPartObj.AssemblyLinearVelocity.Y or 0
    local grounded = math.abs(vy) < 1.5
    local fall = not grounded and math.clamp(math.abs(vy) / 60, 0, 1) or 0
    return {
        fall = fall,
        ground = grounded,
        hs = 0.14,
        vy = vy,
    }
end

local function sendAttack(target, originPos)
    local hb = target and target.hitbox
    if not hb or not hb.Parent then return false end
    local dir = hb.Position - originPos
    if dir.Magnitude < 1e-4 then
        dir = Vector3.new(0, 0, -1)
    else
        dir = dir.Unit
    end
    Action:FireServer("Attack", hb, originPos, dir, buildMeta(rootPart()))
    return true
end

local function getTpCFrame(target, offsetDist, heightOffset, style)
    local anchor = target.root or target.hitbox
    if not anchor then return nil end
    local pos = anchor.Position
    if style == "ด้านบน" then
        return CFrame.lookAt(pos + Vector3.new(0, math.max(offsetDist, 3.5), 0), pos)
    elseif style == "สุ่มรอบตัว" then
        local angle = math.rad(math.random(0, 359))
        local offset = Vector3.new(math.cos(angle) * offsetDist, heightOffset, math.sin(angle) * offsetDist)
        return CFrame.lookAt(pos + offset, pos)
    end
    return CFrame.lookAt(pos - anchor.CFrame.LookVector * offsetDist + Vector3.new(0, heightOffset, 0), pos)
end

local ICON_ID = "rbxassetid://99118312841228"

local function applyMovement()
    local hum = humanoid()
    if not hum then return end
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
    if plr == LocalPlayer then return end
    local char = getCharacter(plr)
    if not char then return end
    local h = Instance.new("Highlight")
    h.FillColor = espColor
    h.OutlineColor = Color3.fromRGB(255, 255, 255)
    h.FillTransparency = espFill
    h.Parent = char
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
    if flags.ESP then
        task.wait(0.4)
        refreshESP()
    end
end))

local window = library:CreateWindow({
    Name = "QuickX HubV2",
    Subtitle = "โหมดต่อสู้ภาษาไทย",
    TabLayout = "top",
    Intro = true,
})

local mainTab = window:CreateTab({ Name = "หลัก", Icon = "home" })
local combatTab = window:CreateTab({ Name = "ต่อสู้", Icon = "sword" })
local playerTab = window:CreateTab({ Name = "ผู้เล่น", Icon = "user" })
local visualTab = window:CreateTab({ Name = "มองเห็น", Icon = "eye" })
local teleportTab = window:CreateTab({ Name = "วาร์ป", Icon = "teleport" })
local settingsTab = window:CreateTab({ Name = "ตั้งค่า", Icon = "settings" })

local tabs = {
    ["หลัก"] = mainTab,
    ["ต่อสู้"] = combatTab,
    ["ผู้เล่น"] = playerTab,
    ["มองเห็น"] = visualTab,
    ["วาร์ป"] = teleportTab,
    ["ตั้งค่า"] = settingsTab,
}

local farmSection = mainTab:CreateSection({ Name = "ฟาร์มอัตโนมัติ", Side = "left", Icon = "bolt" })
local statusLabel = farmSection:AddLabel({ Text = "<b>สถานะ:</b> รอคำสั่ง", Rich = true })

farmSection:AddToggle({
    Name = "โจมตีฟาร์มอัตโนมัติ",
    Icon = "bolt",
    Sub = "โจมตีเป้าหมายในระยะผ่าน Action remote",
    Tooltip = "กด G เพื่อเปิดหรือปิด",
    Value = false,
    Flag = "AutoFarm",
    Keybind = { Value = Enum.KeyCode.G, Flag = "AutoFarmKey" },
    Callback = function(state)
        if not state then
            statusLabel:Set("<b>สถานะ:</b> รอคำสั่ง")
        end
    end,
})

farmSection:AddSlider({
    Name = "ดีเลย์ฟาร์ม",
    Icon = "clock",
    Sub = "ระยะห่างขั้นต่ำต่อการโจมตี",
    Min = 0.16,
    Max = 2,
    Value = 0.25,
    Decimals = 2,
    Format = "%s วิ",
    Flag = "FarmDelay",
})

farmSection:AddDropdown({
    Name = "โหมดเลือกเป้า",
    Icon = "target",
    Icons = { ["ใกล้สุด"] = "pin", ["เลือดน้อยสุด"] = "heart", ["เลือดมากสุด"] = "crown" },
    List = { "ใกล้สุด", "เลือดน้อยสุด", "เลือดมากสุด" },
    Value = "ใกล้สุด",
    Flag = "TargetMode",
})

farmSection:AddToggle({
    Name = "รวมบอทในแมพ",
    Icon = "users",
    Value = true,
    Flag = "IncludeBots",
})

farmSection:AddToggle({
    Name = "เช็กทีม",
    Icon = "shield",
    Value = false,
    Flag = "TeamCheck",
})

farmSection:AddButton({
    Name = "ตีตัวใกล้สุด 1 ครั้ง",
    Icon = "play",
    Callback = function()
        local root = rootPart()
        if not root then return end
        local targets = getTargets(root.Position, flags.AuraRange or 9.5, flags.IncludeBots ~= false, flags.TeamCheck == true, flags.TargetMode or "ใกล้สุด")
        if targets[1] and sendAttack(targets[1], root.Position) then
            farmCount = farmCount + 1
            notify("โจมตี", "โดน " .. targets[1].model.Name, 2)
        end
    end,
})

local infoSection = mainTab:CreateSection({ Name = "ข้อมูล", Side = "right", Icon = "info" })
infoSection:AddLabel("ผู้เล่น: " .. LocalPlayer.Name)
infoSection:AddLabel("แมพ ID: " .. game.PlaceId)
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
    Name = "เปิดช่องค้นหา",
    Icon = "search",
    Callback = function()
        window:OpenSearch()
    end,
})

local extrasSection = mainTab:CreateSection({ Name = "เพิ่มเติม", Side = "right", Icon = "star" })
extrasSection:AddToggle({
    Name = "กันหลุด AFK",
    Icon = ICON_ID,
    IconColor = false,
    Value = true,
    Flag = "AntiAfk",
    Callback = function(state)
        if antiAfkConn then
            antiAfkConn:Disconnect()
            antiAfkConn = nil
        end
        if state then
            antiAfkConn = LocalPlayer.Idled:Connect(function()
                local vu = game:GetService("VirtualUser")
                vu:CaptureController()
                vu:ClickButton2(Vector2.new())
            end)
        end
    end,
})

local aimSection = combatTab:CreateSection({ Name = "คิลออร่า", Side = "left", Icon = "target" })

aimSection:AddToggle({
    Name = "เปิดคิลออร่า",
    Icon = "sword",
    Sub = "ยิงผ่าน RS.Remotes.Action",
    Flag = "KillAura",
    Callback = function(state)
        notify("คิลออร่า", state and "เปิดใช้งานแล้ว" or "ปิดใช้งานแล้ว", 2)
    end,
})

aimSection:AddSlider({
    Name = "ระยะออร่า",
    Icon = "target",
    Min = 3,
    Max = 15,
    Value = 9.5,
    Decimals = 1,
    Format = "%s สตั๊ด",
    Flag = "AuraRange",
})

aimSection:AddSlider({
    Name = "ดีเลย์โจมตี",
    Icon = "clock",
    Min = 0.16,
    Max = 1.5,
    Value = 0.2,
    Decimals = 2,
    Format = "%s วิ",
    Flag = "HitDelay",
})

aimSection:AddToggle({
    Name = "ตีหลายเป้าพร้อมกัน",
    Icon = "bolt",
    Sub = "ส่งดาเมจให้หลายเป้าในระยะ",
    Value = false,
    Flag = "MultiHit",
})

aimSection:AddKeybind({
    Name = "ปุ่มยิงรัว",
    Icon = "key",
    Value = Enum.KeyCode.E,
    Flag = "AttackKey",
    Pressed = function()
        local root = rootPart()
        if not root then return end
        local targets = getTargets(root.Position, flags.AuraRange or 9.5, flags.IncludeBots ~= false, flags.TeamCheck == true, flags.TargetMode or "ใกล้สุด")
        for i = 1, math.min(#targets, 3) do
            sendAttack(targets[i], root.Position)
        end
    end,
})

local autoKillSection = combatTab:CreateSection({ Name = "Auto Kill (วาปตีรัวๆ)", Side = "right", Icon = "bolt" })
local killTargetLabel = autoKillSection:AddLabel({ Text = "<b>เป้า:</b> ไม่มี", Rich = true })
local killStatusLabel = autoKillSection:AddLabel({ Text = "<b>ฆ่าไปแล้ว:</b> 0", Rich = true })

autoKillSection:AddToggle({
    Name = "Auto Kill",
    Icon = "bolt",
    Sub = "ล็อกเป้า วาปเข้าหา และตีรัวจนตาย",
    Value = false,
    Flag = "AutoKill",
    Callback = function(state)
        if not state then
            lockedTarget = nil
            lastStatus = ""
            killTargetLabel:Set("<b>เป้า:</b> ไม่มี")
        end
        notify("Auto Kill", state and "เปิดใช้งานแล้ว" or "ปิดใช้งานแล้ว", 2)
    end,
})

autoKillSection:AddButton({
    Name = "วาปไปหาเป้าเดี๋ยวนี้",
    Icon = "teleport",
    Callback = function()
        local root = rootPart()
        if not root then return end
        local targets = getTargets(root.Position, flags.KillRange or 1000, flags.IncludeBots ~= false, flags.TeamCheck == true, flags.TargetMode or "ใกล้สุด")
        if targets[1] then
            local cf = getTpCFrame(targets[1], flags.KillOffset or 3.2, flags.KillHeight or 0, flags.KillTpStyle or "ด้านหลัง")
            if cf and teleportTo(cf) then
                lockedTarget = targets[1]
                killTargetLabel:Set("<b>เป้า:</b> " .. targets[1].model.Name)
                notify("วาป", "ไปหา " .. targets[1].model.Name, 2)
            end
        else
            notify("วาป", "ไม่พบเป้าในระยะ", 2)
        end
    end,
})

autoKillSection:AddDropdown({
    Name = "มุมวาปเข้าหา",
    Icon = "teleport",
    List = { "ด้านหลัง", "ด้านบน", "สุ่มรอบตัว" },
    Value = "ด้านหลัง",
    Flag = "KillTpStyle",
})

autoKillSection:AddSlider({
    Name = "ระยะห่างตอนวาป",
    Icon = "maximize",
    Min = 1.5,
    Max = 8,
    Value = 3.2,
    Decimals = 1,
    Format = "%s สตั๊ด",
    Flag = "KillOffset",
})

autoKillSection:AddSlider({
    Name = "ความสูงเสริม",
    Icon = "up",
    Min = -2,
    Max = 5,
    Value = 0,
    Decimals = 1,
    Format = "%s สตั๊ด",
    Flag = "KillHeight",
})

autoKillSection:AddSlider({
    Name = "ดีเลย์วาปซ้ำ",
    Icon = "clock",
    Min = 0.05,
    Max = 0.8,
    Value = 0.14,
    Decimals = 2,
    Format = "%s วิ",
    Flag = "KillTpDelay",
})

autoKillSection:AddSlider({
    Name = "ระยะค้นหาเป้า Auto Kill",
    Icon = "target",
    Min = 50,
    Max = 5000,
    Value = 1500,
    Decimals = 0,
    Format = "%s สตั๊ด",
    Flag = "KillRange",
})

autoKillSection:AddToggle({
    Name = "ยิงตีรัวซ้ำต่อรอบ",
    Icon = "sword",
    Sub = "ส่งฮิตซ้ำหลายครั้งต่อรอบวาป",
    Value = true,
    Flag = "KillSpamHit",
})

local hitboxSection = combatTab:CreateSection({ Name = "ตั้งค่าเป้า", Side = "right", Icon = "shield" })

hitboxSection:AddSlider({
    Name = "จำนวนเป้าสูงสุด",
    Icon = "users",
    Min = 1,
    Max = 8,
    Value = 3,
    Decimals = 0,
    Flag = "MaxTargets",
})

hitboxSection:AddColorpicker({
    Name = "สี ESP",
    Icon = "sparkle",
    Value = espColor,
    Flag = "HitboxColor",
    Callback = function(color)
        espColor = color
        for _, h in pairs(highlights) do
            h.FillColor = color
        end
    end,
})

local moveSection = playerTab:CreateSection({ Name = "การเคลื่อนที่", Side = "left", Icon = "walk" })

local speedSlider = moveSection:AddSlider({
    Name = "ความเร็วเดิน",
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
    Name = "แรงกระโดด",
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
    Name = "กระโดดไม่จำกัด",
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

moveSection:AddToggle({
    Name = "เดินทะลุกำแพง",
    Icon = "shield",
    Flag = "Noclip",
    Callback = function(state)
        if noclipConn then
            noclipConn:Disconnect()
            noclipConn = nil
        end
        if state then
            noclipConn = RunService.Stepped:Connect(function()
                local char = getCharacter(LocalPlayer)
                if not char then return end
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end)
        end
    end,
})

moveSection:AddButton({
    Name = "รีเซ็ตการเคลื่อนที่",
    Icon = "repeat",
    Callback = function()
        speedSlider:Reset()
        jumpSlider:Reset()
    end,
})

local charSection = playerTab:CreateSection({ Name = "ตัวละคร", Side = "right", Icon = "user" })

charSection:AddButton({
    Name = "เกิดใหม่",
    Icon = "power",
    Callback = function()
        local hum = humanoid()
        if hum then
            hum.Health = 0
        end
    end,
})

charSection:AddButton({
    Name = "นั่งลง",
    Icon = "user",
    Callback = function()
        local hum = humanoid()
        if hum then
            hum.Sit = true
        end
    end,
})

local espSection = visualTab:CreateSection({ Name = "ESP ผู้เล่น", Side = "left", Icon = "eye" })

espSection:AddToggle({
    Name = "เปิด ESP ผู้เล่น",
    Icon = "eye",
    Sub = "ไฮไลต์ผู้เล่นคนอื่น",
    Flag = "ESP",
    Callback = refreshESP,
})

espSection:AddSlider({
    Name = "ความโปร่งใส",
    Icon = "grid",
    Min = 0,
    Max = 1,
    Value = 0.45,
    Decimals = 2,
    Flag = "ESPFill",
    Callback = function(value)
        espFill = value
        for _, h in pairs(highlights) do
            h.FillTransparency = value
        end
    end,
})

local worldSection = visualTab:CreateSection({ Name = "สภาพแวดล้อม", Side = "right", Icon = "sun" })

worldSection:AddToggle({
    Name = "แมพสว่างทั้งฉาก",
    Icon = "sun",
    Flag = "FullBright",
    Callback = function(state)
        Lighting.Brightness = state and 3 or 1
        Lighting.ClockTime = state and 14 or Lighting.ClockTime
    end,
})

worldSection:AddSlider({
    Name = "มุมมองกล้อง (FOV)",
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

local playersSection = teleportTab:CreateSection({ Name = "ผู้เล่น", Side = "left", Icon = "globe" })

local targetDropdown = playersSection:AddDropdown({
    Name = "เลือกผู้เล่น",
    Icon = "users",
    List = otherPlayers(),
    Flag = "TpTarget",
})

playersSection:AddButton({
    Name = "วาร์ปไปหาผู้เล่น",
    Icon = "teleport",
    Callback = function()
        local target = Players:FindFirstChild(flags.TpTarget or "")
        local root = target and getCharacter(target) and getCharacter(target):FindFirstChild("HumanoidRootPart")
        if root then
            teleportTo(root.CFrame * CFrame.new(0, 0, 3))
        else
            notify("วาร์ป", "ไม่พบผู้เล่น", 2)
        end
    end,
})

playersSection:AddButton({
    Name = "รีเฟรชรายชื่อ",
    Icon = "repeat",
    Callback = function()
        targetDropdown:UpdateList(otherPlayers())
    end,
})

local posSection = teleportTab:CreateSection({ Name = "จุดที่บันทึกไว้", Side = "right", Icon = "pin" })

posSection:AddTextbox({
    Name = "ชื่อจุด",
    Icon = "pin",
    Value = "จุดที่ 1",
    Placeholder = "ตั้งชื่อจุด",
    Callback = function(value)
        posName = tostring(value)
    end,
})

local savedDropdown = posSection:AddDropdown({
    Name = "รายการจุด",
    Icon = "pin",
    List = {},
    Flag = "SavedPos",
})

posSection:AddButton({
    Name = "บันทึกตำแหน่งปัจจุบัน",
    Icon = "pin",
    Callback = function()
        local root = rootPart()
        if not root then return end
        if not saved[posName] then
            savedDropdown:Add(posName, "pin")
        end
        saved[posName] = root.CFrame
        notify("บันทึกแล้ว", posName, 2)
    end,
})

posSection:AddButton({
    Name = "วาร์ปไปจุดที่บันทึก",
    Icon = "teleport",
    Callback = function()
        local cf = saved[flags.SavedPos or ""]
        if cf then
            teleportTo(cf)
        else
            notify("วาร์ป", "เลือกจุดก่อน", 2)
        end
    end,
})

posSection:AddButton({
    Name = "ล้างจุดที่บันทึก",
    Icon = "trash",
    Callback = function()
        saved = {}
        savedDropdown:Clear()
    end,
})

local interfaceSection = settingsTab:CreateSection({ Name = "หน้าตา UI", Side = "left", Icon = "settings" })

interfaceSection:AddSlider({
    Name = "ขนาด UI",
    Icon = "maximize",
    Min = 0.8,
    Max = 1.8,
    Value = 1.25,
    Decimals = 2,
    Callback = function(value)
        library.SetUISize(value)
    end,
})

interfaceSection:AddDropdown({
    Name = "ไปที่แท็บ",
    Icon = "menu",
    Icons = { ["หลัก"] = "home", ["ต่อสู้"] = "sword", ["ผู้เล่น"] = "user", ["มองเห็น"] = "eye", ["วาร์ป"] = "teleport", ["ตั้งค่า"] = "settings" },
    List = { "หลัก", "ต่อสู้", "ผู้เล่น", "มองเห็น", "วาร์ป", "ตั้งค่า" },
    Callback = function(value)
        local tab = tabs[value]
        if tab then
            window:SelectTab(tab)
        end
    end,
})

interfaceSection:AddButton({
    Name = "ย่อเป็น Island",
    Icon = "minus",
    Callback = function()
        window:Minimize(true)
    end,
})

local configSection = settingsTab:CreateSection({ Name = "ตั้งค่าไฟล์", Side = "right", Icon = "folder" })

configSection:AddTextbox({
    Name = "ชื่อไฟล์ตั้งค่า",
    Icon = "file",
    Value = "default",
    Placeholder = "ชื่อคอนฟิก",
    Callback = function(value)
        configName = tostring(value)
    end,
})

configSection:AddButton({
    Name = "บันทึกคอนฟิก",
    Icon = "download",
    Callback = function()
        local ok, err = library.SaveConfig(configName)
        notify("คอนฟิก", ok and ("บันทึก " .. configName .. " แล้ว") or tostring(err), 3)
    end,
})

configSection:AddButton({
    Name = "โหลดคอนฟิก",
    Icon = "upload",
    Callback = function()
        local ok, err = library.LoadConfig(configName)
        notify("คอนฟิก", ok and ("โหลด " .. configName .. " แล้ว") or tostring(err), 3)
    end,
})

local dangerSection = settingsTab:CreateSection({ Name = "อันตราย", Side = "right", Icon = "warn" })

dangerSection:AddButton({
    Name = "ปิดและล้าง UI",
    Icon = "power",
    Callback = function()
        library.Unload()
    end,
})

table.insert(connections, RunService.Heartbeat:Connect(function()
    local root = rootPart()
    if not root then return end
    local now = os.clock()

    if flags.AutoKill == true then
        local targets = getTargets(
            root.Position,
            flags.KillRange or 1500,
            flags.IncludeBots ~= false,
            flags.TeamCheck == true,
            flags.TargetMode or "ใกล้สุด"
        )

        local current = nil
        if lockedTarget and lockedTarget.model and isAlive(lockedTarget.model) then
            for _, t in ipairs(targets) do
                if t.model == lockedTarget.model then
                    current = t
                    break
                end
            end
        end

        if not current then
            if lockedTarget and lockedTarget.model and not isAlive(lockedTarget.model) then
                killCount = killCount + 1
                killStatusLabel:Set("<b>ฆ่าไปแล้ว:</b> " .. killCount)
            end
            current = targets[1]
            lockedTarget = current
        end

        if current then
            local statusText = "<b>เป้า:</b> " .. current.model.Name
            if statusText ~= lastStatus then
                lastStatus = statusText
                killTargetLabel:Set(statusText)
            end

            local tpDelay = flags.KillTpDelay or 0.14
            local cf = getTpCFrame(
                current,
                flags.KillOffset or 3.2,
                flags.KillHeight or 0,
                flags.KillTpStyle or "ด้านหลัง"
            )
            if cf and now - lastTp >= tpDelay then
                teleportTo(cf)
                lastTp = now
            end

            local hitDelay = math.max(flags.HitDelay or 0.2, 0.16)
            if now - lastAttack >= hitDelay then
                lastAttack = now
                local origin = (cf and cf.Position) or root.Position
                sendAttack(current, origin)
                if flags.KillSpamHit then
                    sendAttack(current, origin)
                end
            end
            return
        else
            if lastStatus ~= "none" then
                lastStatus = "none"
                killTargetLabel:Set("<b>เป้า:</b> ไม่พบในระยะ")
            end
        end
    end

    local auraOn = flags.KillAura == true
    local farmOn = flags.AutoFarm == true
    if not auraOn and not farmOn then return end

    local delay = auraOn and (flags.HitDelay or 0.2) or (flags.FarmDelay or 0.25)
    if now - lastAttack < delay then return end

    local targets = getTargets(
        root.Position,
        flags.AuraRange or 9.5,
        flags.IncludeBots ~= false,
        flags.TeamCheck == true,
        flags.TargetMode or "ใกล้สุด"
    )
    if #targets == 0 then return end

    lastAttack = now
    local count = flags.MultiHit and math.min(#targets, flags.MaxTargets or 3) or 1
    for i = 1, count do
        sendAttack(targets[i], root.Position)
    end

    if farmOn then
        farmCount = farmCount + 1
        statusLabel:Set("<b>สถานะ:</b> กำลังฟาร์ม (" .. farmCount .. ")")
    end
end))

library.UnloadCallback = function()
    for _, c in ipairs(connections) do
        c:Disconnect()
    end
    if infJumpConn then infJumpConn:Disconnect() end
    if noclipConn then noclipConn:Disconnect() end
    if antiAfkConn then antiAfkConn:Disconnect() end
    for plr in pairs(highlights) do
        removeHighlight(plr)
    end
end

notify("QuickX HubV2", "โหลดเสร็จแล้ว", 4)
