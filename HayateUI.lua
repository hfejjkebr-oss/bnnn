--[[


                                       =#
                                    =*##
                                 =#####
                              #######+=
                          =########*==
                       =###########+=                                    =***
                    =#######******+=                               --++***+-
                 =#######*****++==-                             -=+**#**+-
              =#######****++==-              =*=              -=***#*+++
              #####****+===         ==######  =***##**+=-    -+****==+-
             ######*===-      ==##############  -++*****+=  =###*+==-
            ######*==-  ==############*#########  -++++******#*+=++
           =######*==   ########***=   ##########*  -=+++****===+-
           #######==    #**+====-      =####*##*+=-   ++++++++++
          #######+=      --          =#####****==   *****++==+****
         =######*=-       =====##########****+=-  =****+++====++****
         #######==         *############****==   #***+++==   ++++****=
        #######=    =######=  ###****######--  =#**+++==       =*+++***=
       =#####**=##############= =###***#####  ***=====            ==++***=
       ###################*+==      #########  -+==        =*=         =-**
      #########**********+-           =#######=  -    =***++
       =**###***++===-           =###*+====+++##   =#**+++
          =++===-             =*###*++=+====-   =***++++=-
                             ****+=======-   =*++===++==
                           =**+=======-- =++++======+=-
                         =**+=====--    =-- ---------
                       =**+===-
                      *+==-
                    ==-


                            QUICKX HUB  USER-INTERFACE

                         This was made by QuickX Hub Team
                Modification of the script, including attempting to
             bypass or crack the script for any reason is not allowed.

                Copyright (c) 2026 QuickX Hub. All rights reserved.

]]--
--!nolint
local Players          = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService     = game:GetService("TweenService")
local HttpService      = game:GetService("HttpService")
local TextService      = game:GetService("TextService")
local CoreGui          = game:GetService("CoreGui")
local Workspace        = game:GetService("Workspace")
local ContentProvider  = game:GetService("ContentProvider")
local Debris           = game:GetService("Debris")
local RunService       = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer

local library = {
    Version = "1.0",
    startClock = os.clock(),   -- จุดเริ่มนับ RUNTIME บนแถบ Dynamic Island
    WorkspaceName = "QuickX Hub",
    flags = {},
    elements = {},
    signals = {},
    subs = {},
    configuration = {
        -- ชื่อและโลโก้ของ UI (เปลี่ยนที่นี่ที่เดียว หรือส่ง Name / Image มาตอน CreateWindow ก็ได้)
        name = "QuickX Hub",
        -- โลโก้: ใส่ rbxassetid ของรูปโลโก้ตัวเอง (ตอนนี้ใช้โลโก้ QuickX เดิม)
        --        หรือใส่ "triangle" = สามเหลี่ยมน้ำเงินเรืองแสงที่วาดด้วยโค้ด (ไม่ต้องใช้รูป)
        logo = "rbxassetid://132029940467197",   -- QuickX Hub
        -- ชื่อเกม/คำอธิบายตัวเล็กสีเทาที่อยู่ข้างชื่อ (เช่น "Anime Adventures") : "" = ไม่แสดง
        --   หรือส่งตอนสร้าง: library:CreateWindow({ Name = "Maru Hub", Subtitle = "Anime Adventures" })
        --   เปลี่ยนตอนใช้งาน: window:SetSubtitle("...")
        --   {date} = วันที่วันนี้ เช่น "Fisch Script, {date} By me"
        subtitle = "{date}",
        -- ป้ายแบรนด์ใหญ่บนสุดของแถบข้าง (แบบ "NETA EDITION" ในรูปตัวอย่าง)
        --   brandImage = รูปโลโก้แนวนอนของคุณเอง (rbxassetid://...) ถ้าใส่จะใช้รูปนี้เต็มช่องแทนโลโก้+ตัวหนังสือ
        --   brand / brandTag = ตัวหนังสือใหญ่ / ตัวเล็กสีธีม ("" = แยกจากชื่อ UI ให้เอง เช่น "QuickX Hub" → QUICKX + HUB)
        brandImage = "",
        brand = "",
        brandTag = "",
        -- ปุ่มมุมขวาบน : เปิดปุ่มขยาย / ปิด เพิ่มได้
        headerButtons = { search = true, settings = true, maximize = false, close = false },
        logoText = "V2",   -- ใช้เฉพาะตอน logo = "triangle" : ตัวหนังสือเล็ก ๆ ใต้โลโก้ (ใส่ "" ถ้าไม่เอา)
        hideKeybind = Enum.KeyCode.RightShift,
        language = "en",   -- "th" หรือ "en" (เปลี่ยนในเฟือง → PcTool ได้)
        -- Ctrl + ปุ่มนี้ = เปิดช่องค้นหา (ป้ายบนปุ่ม Search จะโชว์ชื่อปุ่มนี้เอง เช่น "Ctrl K") — Ctrl+F ใช้ได้อีกปุ่มด้วย
        searchKeybind = Enum.KeyCode.K,
        -- หัวเรื่องใหญ่ + คำอธิบายบนสุดของแต่ละหน้า (ชื่อแท็บ + Sub ของแท็บ) แบบในรูปตัวอย่าง : false = ไม่เอา
        --   ปิดเฉพาะแท็บ: window:CreateTab({ Name = "Shops", PageHeader = false })
        pageHeader = false,
        -- ขนาดหน้าต่างเป็น "สัดส่วนของหน้าจอ" (จอใหญ่ = เหมือนรูปตัวอย่าง กว้าง ~54% สูง ~60%)
        windowFraction = Vector2.new(0.54, 0.60),
        -- จอเล็ก (มือถือที่สูง ~400px) จะค่อย ๆ เพิ่มสัดส่วนนี้ เพื่อไม่ให้ตัวหนังสือเล็กเกินไป
        windowFractionSmall = Vector2.new(0.78, 0.88),
        minScale = 0.55,
        maxScale = 4,
        -- ตัวคูณขนาด UI ทั้งหมด (ตัวหนังสือ + ปุ่ม + แถว + หน้าต่าง) : 1 = ขนาดเดิม, 1.25 = ใหญ่ขึ้น 25%
        -- ยังเล็กไป → เพิ่มเป็น 1.4 / 1.6   ใหญ่ไป → ลดเป็น 1.1 / 1
        -- เปลี่ยนตอนใช้งานได้: library.SetUISize(1.5)
        sizeMultiplier = 1.25,
        -- ลูกศรเล็ก ๆ ที่หัว Section (ในรูปไม่มี จึงปิดไว้ แตะที่ชื่อ Section ยังพับ/ขยายได้)
        showSectionArrow = false,
        -- ตำแหน่งแท็บตอนเปิดหน้าต่าง: "top" = แท็บอยู่ด้านบน, "side" = แท็บอยู่ด้านข้าง (เหมือนรูปตัวอย่าง)
        -- สลับตอนใช้งานได้ที่เมนูเฟือง > Tab layout / เรียก window:SetTabLayout("side") / window:ToggleTabLayout()
        -- หรือส่งตอนสร้าง: library:CreateWindow({ Name = "...", TabLayout = "side" })
        -- แบ่งกลุ่มแท็บในแถบด้านข้าง (หัวข้อ BOSSES / WORLD / SYSTEM กดพับได้): window:CreateTab({ Name = "Shops", Icon = "bag", Group = "WORLD" })
        tabLayout = "side",
        -- แถบ Dynamic Island ด้านบนกลางจอ : ขึ้นตั้งแต่รันสคริปต์ และอยู่บนจอตลอด (ทั้งตอนเปิด / ย่อ / ซ่อน UI)
        --   โชว์เวลาที่รันสคริปต์ + เส้นแสงสีธีม : แตะเพื่อเปิด/ปิดหน้าต่าง / ลากย้ายได้
        --   true = ใช้แถบนี้ (ไม่มีปุ่มสี่เหลี่ยมลอย)   false = แบบเดิม (ย่อเหลือแถบหัว + ปุ่มลอยบนมือถือ)
        dynamicIsland = true,
        -- คำนำหน้าเวลาบนแถบ ("" = โชว์แต่เวลา)
        islandLabel = "RUNTIME",
        -- การ์ดรายละเอียดของแต่ละฟังก์ชัน: เมาส์ชี้ค้าง / นิ้วกดค้างครบ delay วินาที แล้วการ์ดจะเลื่อนออกมา
        --   ข้อความในการ์ด = Tooltip ของฟังก์ชันนั้น (ถ้าไม่ใส่จะใช้ Sub / Description ที่ใส่ไว้)
        --   enabled = false จะปิดการ์ดทั้งหมด
        tooltip = { enabled = true, delay = 3 },
        -- ความโปร่งของพื้นหลัง (0 = ทึบ, 1 = ใสหมด) : มองทะลุเห็นฉากเกมด้านหลังนิดหน่อย
        --   window = พื้นหลังหน้าต่าง, panel = กรอบ Section, row = แถวปุ่ม / แถบแท็บ
        --   ปรับตอนใช้งานได้: library.SetTransparency(window, panel, row)  เช่น library.SetTransparency(0.3, 0.35, 0.3)
        --   อยากให้ทึบเหมือนเดิม: library.SetTransparency(0, 0, 0)
        transparency = { window = 0.03, panel = 0, row = 0 },
        -- เอฟเฟคตอนเอาเมาส์ / นิ้วไปชี้ + อนิเมชันตอนกด (ใช้ได้ทั้ง PC และมือถือ)
        --   ปิดทั้งหมด : library.configuration.effects.enabled = false   หรือ library.SetEffects(false)
        --   ปิดเฉพาะอย่าง : ตั้งค่าตัวนั้นเป็น false
        effects = {
            enabled = true,
            hover = true,       -- ขอบเรืองแสง + แถบสีด้านซ้าย + แสงตามเมาส์/นิ้ว + ปุ่ม/โลโก้เด้งตอนชี้
            press = true,       -- ขอบสว่างขึ้น แถบสียืดเต็มตอนกดค้าง
            ripple = true,      -- คลื่นกระจายตอนกด + วงแหวนเด้งตอนติ๊ก Toggle
            sheen = true,       -- แสงเงาแวบผ่านตอนชี้ครั้งแรก
            borderFlow = false, -- แสงสีวิ่งรอบขอบหน้าต่าง + ปุ่มมือถือกระพริบนุ่ม ๆ (true = เปิด)
            tabTransition = true, -- อนิเมชันสลับแท็บ (ปุ่ม ‹ › ที่หัวหน้าต่าง + กดแท็บ): สไลด์ + แสงกวาด + วาบ
            bounce = false,     -- เด้งแรง (หน้าต่างเด้งเกินตอนเปิด + หน้าต่าง/Section กระแทกตอนสลับแท็บ) : false = ลื่นกว่า
            zoom = false,       -- ซูมหน้าต่างตอนเปิด/ปิด (true = แบบเดิม แต่ต้องวาดหน้าต่างใหม่ทุกเฟรม FPS ตกได้)
        },
        -- อนิเมชันเปิดตอนรันครั้งแรก: โลโก้เด้งขึ้นกลางจอ + วงแหวนหมุน/ปล่อยคลื่น + ชื่อไล่ขึ้นทีละตัวอักษร
        --   + แถบโหลดพร้อมข้อความสถานะ  จบแล้วฉากจางออกพร้อมให้หน้าต่างหลักเด้งขึ้นมา (แตะที่จอเพื่อข้ามได้)
        --   ปิดทั้งหมด (ไม่มีทั้งฉากเปิดและอนิเมชันหน้าต่าง) : library:CreateWindow({ Intro = false })
        --   ปิดเฉพาะฉากเปิด (เหลือแค่หน้าต่างเด้งขึ้นแบบเดิม) : library.configuration.intro.enabled = false
        --   duration = ความยาวรวม (วินาที)   dim = ความมืดของฉากหลัง (0 = ไม่มืด, 1 = ดำสนิท)
        --   particles = ฝุ่นแสงลอยขึ้น   skippable = แตะข้ามได้   steps = ข้อความสถานะใต้แถบโหลด (ไล่ตามเปอร์เซ็นต์)
        intro = {
            enabled = true,
            duration = 2.6,
            dim = 0.6,
            particles = true,
            skippable = true,
            steps = { "Initializing", "Loading modules", "Building interface", "Ready" },
        },
        -- เสียงของ UI (เปิด/ปิดหน้าต่าง, Toggle, ปุ่ม, แท็บ, แจ้งเตือน)
        --   ปิดทั้งหมด : library.configuration.sounds.enabled = false
        --   ปรับความดัง: library.configuration.sounds.volume = 0.5   (1 = ปกติ)
        sounds = {
            enabled = true,
            volume = 1,
            -- เสียงพื้นฐาน: ไล่ลองตามลำดับ ตัวไหนโหลดได้ก็ใช้ตัวนั้น
            -- ถ้าไม่มีเสียง ให้ใส่ rbxassetid:// ของเสียงที่ใช้งานได้ไว้เป็นตัวแรก
            -- อยากใช้เสียงของตัวเอง: ใส่ id ไว้เป็นตัวแรก หรือเรียก library.SetSound("rbxassetid://...")
            base = {
                -- เสียงเดียวกับไฟล์ตัวอย่าง (เสียงตอนกดปุ่มเปิด/ปิด UI)
                "rbxassetid://3398620867",
                -- ตัวสำรอง ถ้าตัวแรกโหลดไม่ได้: เสียง "ติ๊ง/ตึ๋ง" สั้น ๆ ที่มากับ Roblox เอง
                "rbxasset://sounds/electronicpingshort.wav",
                "rbxasset://sounds/switch3.wav",
                "rbxassetid://6895079853",
                "rbxassetid://6026984224",
                "rbxassetid://421058925",
                "rbxasset://sounds/button.wav",
            },
            -- มีเสียงเฉพาะ "ปุ่มเปิด/ปิด UI" เท่านั้น (เสียงอื่น เช่น Toggle / ปุ่ม / แท็บ / แจ้งเตือน ถูกเอาออกแล้ว)
            -- อยากใช้เสียงเฉพาะ ให้ใส่ id = "rbxassetid://..." ในเหตุการณ์นั้น
            events = {
                open   = { speed = 1.0,  volume = 1 },     -- เปิดหน้าต่าง
                close  = { speed = 1.0,  volume = 1 },     -- ปิดหน้าต่าง
            },
        },
    },
}
library.Flags = library.flags
library.Subs = library.subs

if shared.MapoUILibrary then
    pcall(function() shared.MapoUILibrary.Unload() end)
end
shared.MapoUILibrary = library

-- สีดูดจากรูปตัวอย่าง: พื้นเทาเข้ม การ์ดเทา สีธีมเขียวนีออน
local colors = {
    accent     = Color3.fromRGB(16, 235, 128),
    accentDark = Color3.fromRGB(7, 106, 58),
    window     = Color3.fromRGB(33, 34, 38),
    panel      = Color3.fromRGB(33, 34, 38),
    tab        = Color3.fromRGB(45, 46, 51),     -- การ์ดแท็บ
    row        = Color3.fromRGB(53, 55, 61),     -- การ์ดฟังก์ชัน
    rowHover   = Color3.fromRGB(62, 64, 71),
    rowSoft    = Color3.fromRGB(53, 55, 61),
    check      = Color3.fromRGB(41, 42, 46),     -- ช่องติ๊กตอนปิด
    field      = Color3.fromRGB(39, 42, 47),     -- ช่องค่าใน Dropdown / Textbox
    box        = Color3.fromRGB(39, 42, 47),
    track      = Color3.fromRGB(76, 78, 86),
    line       = Color3.fromRGB(58, 60, 68),
    scroll     = Color3.fromRGB(102, 103, 108),
    text       = Color3.fromRGB(233, 234, 237),
    subtext    = Color3.fromRGB(154, 156, 164),
    sub        = Color3.fromRGB(176, 178, 185),
    tabFill    = Color3.fromRGB(33, 34, 38),
    tabActive  = Color3.fromRGB(45, 46, 51),
    tabLine    = Color3.fromRGB(58, 60, 68),
    search     = Color3.fromRGB(39, 42, 47),
    stripFill  = Color3.fromRGB(33, 34, 38),
    stripLine  = Color3.fromRGB(52, 54, 60),
    tabOn      = Color3.fromRGB(46, 47, 52),
    tabOnLine  = Color3.fromRGB(74, 77, 86),
    tabText    = Color3.fromRGB(142, 144, 151),
    tabSub     = Color3.fromRGB(100, 102, 109),
    groupText  = Color3.fromRGB(116, 118, 126),
    popup      = Color3.fromRGB(38, 40, 45),
    popupField = Color3.fromRGB(50, 52, 58),
    popupLine  = Color3.fromRGB(68, 71, 80),
}
library.colors = colors

-- ===== ความโปร่งของพื้นหลัง =====
local transTargets = { window = {}, panel = {}, row = {} }
local function trans(kind)
    local t = library.configuration.transparency
    return math.clamp(tonumber(t and t[kind]) or 0, 0, 1)
end
local function applyTrans(kind, inst)
    table.insert(transTargets[kind], inst)
    inst.BackgroundTransparency = trans(kind)
    return inst
end
function library.SetTransparency(a, b, c, d)
    if a == library then a, b, c = b, c, d end
    local t = library.configuration.transparency
    if type(t) ~= "table" then t = {}; library.configuration.transparency = t end
    if tonumber(a) then t.window = math.clamp(a, 0, 1) end
    if tonumber(b) then t.panel = math.clamp(b, 0, 1) end
    if tonumber(c) then t.row = math.clamp(c, 0, 1) end
    for kind, list in pairs(transTargets) do
        for i = #list, 1, -1 do
            local inst = list[i]
            if inst and inst.Parent then
                -- แถบแท็บด้านข้างเป็นพื้นโปร่ง (ไม่มีกรอบ) จึงไม่ให้ความโปร่งของ panel ไปทับ
                inst.BackgroundTransparency = inst:GetAttribute("SideFlat") and 1 or trans(kind)
            else
                table.remove(list, i)
            end
        end
    end
end

-- ขนาดทั้งหมดในไฟล์นี้เป็น "หน่วยตอนออกแบบ" (ก่อนซูม) วัดสัดส่วนมาจากรูปตัวอย่าง (หน้าต่าง 1029x648 ÷ 1.8)
-- จากนั้น UIScale จะขยายให้พอดีกับจอ PC / มือถือ (ดู fitScale ใน createWindow)
local UI = {
    winW = 600, winH = 402,         -- อัตราส่วน ~1.49 : 1 เท่ารูปตัวอย่าง
    minW = 380, minH = 250,
    header = 54,
    pad = 8,
    tabH = 31, tabMinW = 77, tabGap = 4, tabPad = 3, tabOnAlpha = 0,
    sideX = 5, sideW = 180, sideGap = 8,   -- แถบแท็บด้านข้าง
    colGap = 7, secGap = 5,
    contentGap = 3,
    secHeadH = 28,
    winRadius = 4, winStroke = 1,
    rowH = 26, rowHSub = 37,
    btnH = 27, btnHSub = 36,
    ddH = 38, ddHSub = 49,
    textName = 12, rowText = 11, textSub = 10, textSection = 12,
    sideTabH = 35, sideItemGap = 3, groupH = 20, groupGap = 8,
}
-- แถบแท็บ = กรอบมนที่มีปุ่มแท็บอยู่ข้างใน (barY = ตำแหน่งบนสุด, barH = ความสูงกรอบ)
UI.barY = UI.header - 2
UI.barH = UI.tabH + UI.tabPad * 2
-- ขอบขวาของคอลัมน์ด้านซ้าย (โลโก้/ชื่อ + แถบแท็บข้าง) = ตำแหน่งเส้นแบ่งแนวตั้ง
UI.sideR = UI.sideX + UI.sideW + 5
-- ตำแหน่ง Y ของแถบแท็บในโหมดข้าง (ใต้บล็อกโลโก้/ชื่อ)
UI.sideBarY = 78             -- แท็บเริ่มใต้ป้ายแบรนด์
library.ui = UI

-- Enum.Font.GothamSemibold ไม่มีในบางเวอร์ชัน → ลองใช้ ถ้าไม่มีก็ถอยไป GothamMedium
local FONT_SEMI = Enum.Font.GothamMedium
pcall(function() FONT_SEMI = Enum.Font.GothamSemibold end)

local accented, darkAccented, refreshers = {}, {}, {}

local function accent(inst, prop, dark)
    table.insert(dark and darkAccented or accented, { inst, prop })
    inst[prop] = dark and colors.accentDark or colors.accent
    return inst
end

local function onAccent(fn)
    table.insert(refreshers, fn)
end

-- สีเครื่องหมาย/ตัวหนังสือที่ตัดกับพื้นสีธีม: พื้นสว่าง (เช่นธีมขาว) → ดำ, พื้นเข้ม → ขาว
local function contrastOn(c)
    local lum = 0.299 * c.R + 0.587 * c.G + 0.114 * c.B
    return (lum > 0.55) and Color3.new(0, 0, 0) or Color3.new(1, 1, 1)
end

function library.SetAccent(a, b)
    local c = (a == library) and b or a
    if typeof(c) ~= "Color3" then return end
    colors.accent = c
    colors.accentDark = Color3.new(c.R * 0.45, c.G * 0.45, c.B * 0.45)
    for _, list in ipairs({ accented, darkAccented }) do
        local dark = (list == darkAccented)
        for i = #list, 1, -1 do
            local e = list[i]
            if e[1] and e[1].Parent then
                e[1][e[2]] = dark and colors.accentDark or colors.accent
            else
                table.remove(list, i)
            end
        end
    end
    for _, fn in ipairs(refreshers) do pcall(fn) end
end

local function connect(signal, fn)
    local c = signal:Connect(fn)
    table.insert(library.signals, c)
    return c
end

local function new(class, props, kids)
    local inst = Instance.new(class)
    local parent
    for k, v in pairs(props or {}) do
        if k == "Parent" then parent = v else inst[k] = v end
    end
    for _, kid in ipairs(kids or {}) do kid.Parent = inst end
    inst.Parent = parent
    return inst
end

local function round(parent, r)
    return new("UICorner", { CornerRadius = UDim.new(0, r), Parent = parent })
end

local function outline(parent, color, thickness, transparency)
    return new("UIStroke", {
        Color = color,
        Thickness = thickness or 1,
        Transparency = transparency or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = parent,
    })
end

local function padding(parent, l, t, r, b)
    t = t or l
    return new("UIPadding", {
        PaddingLeft = UDim.new(0, l), PaddingTop = UDim.new(0, t),
        PaddingRight = UDim.new(0, r or l), PaddingBottom = UDim.new(0, b or t),
        Parent = parent,
    })
end

local function listLayout(parent, gap, dir, ha, va)
    return new("UIListLayout", {
        Padding = UDim.new(0, gap or 0),
        FillDirection = dir or Enum.FillDirection.Vertical,
        HorizontalAlignment = ha or Enum.HorizontalAlignment.Left,
        VerticalAlignment = va or Enum.VerticalAlignment.Top,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = parent,
    })
end

local function textOf(parent, props)
    local t = Instance.new("TextLabel")
    t.BackgroundTransparency = 1
    t.BorderSizePixel = 0
    t.Font = Enum.Font.GothamMedium
    t.TextSize = UI.textName
    t.TextColor3 = colors.text
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.TextTruncate = Enum.TextTruncate.AtEnd
    for k, v in pairs(props or {}) do t[k] = v end
    t.Parent = parent
    return t
end

-- วัดความกว้างข้อความ (ใช้คำนวณความกว้างแท็บ)
local function measure(text, size, font)
    local ok, v = pcall(function()
        return TextService:GetTextSize(text, size, font, Vector2.new(10000, 10000))
    end)
    if ok and v then return v.X end
    return #text * size * 0.6
end

local function tween(inst, props, dur, style, dir)
    local t = TweenService:Create(inst, TweenInfo.new(dur or 0.16, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
    t:Play()
    return t
end

local function isPress(i)
    return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
end

local function isMove(i)
    return i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch
end

-- ===================== การเคลื่อนไหวแบบลื่น (ใช้กับการลาก / ปรับขนาด) =====================
-- ค่าจริงค่อย ๆ ไล่ตามเป้า (นิ้ว / เมาส์) ทุกเฟรม ความเร็วเท่ากันทุก FPS และทำงานเฉพาะตอนมีของต้องขยับ
--   owner = ของที่กำลังถูกขยับ : เริ่มลากครั้งใหม่บนของเดิม ตัวเก่าจะเลิกทำงานเอง
--   apply(x, y) คืน false = มีโค้ดอื่นย้าย/เปลี่ยนค่าไปแล้ว ให้เลิกไล่
--   คืนฟังก์ชัน goTo(x, y) สำหรับเปลี่ยนเป้า
local DRAG_SPEED = 28                     -- มาก = ติดมือ, น้อย = นุ่มแต่หน่วง
local glideOwner = setmetatable({}, { __mode = "k" })
local function glide(owner, x, y, apply)
    local id = {}
    glideOwner[owner] = id
    local tx, ty, conn = x, y, nil
    local function stop()
        if conn then
            conn:Disconnect()
            conn = nil
        end
    end
    local function step(dt)
        if glideOwner[owner] ~= id then return stop() end
        local a = 1 - math.exp(-DRAG_SPEED * dt)
        x, y = x + (tx - x) * a, y + (ty - y) * a
        local done = math.abs(tx - x) < 0.5 and math.abs(ty - y) < 0.5
        if done then x, y = tx, ty end
        if apply(x, y) == false or done then stop() end
    end
    return function(nx, ny)
        if glideOwner[owner] ~= id then return end
        tx, ty = nx, ny
        if not conn then conn = RunService.RenderStepped:Connect(step) end
    end
end

-- ===================== เอฟเฟคตอนเอาเมาส์ / นิ้วไปชี้ + คลื่นตอนกด =====================
-- เมาส์  : MouseEnter / MouseLeave / MouseMoved
-- นิ้ว   : Touch InputBegan + Changed(End/Cancel)  → แตะแล้วเห็นเอฟเฟคเหมือนเอาเมาส์ไปชี้
local function fxOn(key)
    local e = library.configuration.effects
    if type(e) ~= "table" or e.enabled == false then return false end
    return e[key] ~= false
end

function library.SetEffects(a, b)
    local v = (a == library) and b or a
    local e = library.configuration.effects
    if type(e) == "table" then e.enabled = (v ~= false) end
end

-- ตัวคูณซูมของหน้าต่าง (ใช้แปลงพิกเซลจริงเป็นหน่วยตอนออกแบบ)
local function fxK()
    local w = library.window
    local sc = w and w.scale and w.scale.Scale
    return math.max(tonumber(sc) or 1, 0.05)
end

-- ตรวจ "ชี้อยู่/ไม่ชี้" รวมเมาส์กับนิ้วไว้ที่เดียว  fn(on, pointerX)
local function bindHover(inst, fn)
    local on, latest = false, 0
    local function set(v, x)
        if v == on then return end
        on = v
        fn(v, x)
    end
    connect(inst.MouseEnter, function(x) set(true, x) end)
    connect(inst.MouseLeave, function() set(false) end)
    connect(inst.InputBegan, function(input)
        if input.UserInputType ~= Enum.UserInputType.Touch then return end
        latest = latest + 1
        local mine = latest
        set(true, input.Position.X)
        local c
        c = input.Changed:Connect(function()
            local st = input.UserInputState
            if st == Enum.UserInputState.End or st == Enum.UserInputState.Cancel then
                if c then c:Disconnect() c = nil end
                task.delay(0.12, function()
                    if latest == mine then set(false) end
                end)
            end
        end)
        -- ตัวสำรอง: ถ้าไม่มีสัญญาณปล่อยนิ้วมา ก็ดับเองหลังผ่านไปสักพัก
        task.delay(1.6, function()
            if c then c:Disconnect() c = nil end
            if latest == mine then set(false) end
        end)
    end)
    return set
end

-- ชั้นโปร่งใสวางใต้ตัวหนังสือ ไว้ใส่แสง/คลื่น (ตัดส่วนที่ล้นขอบทิ้ง)
local function fxLayer(host, radius)
    local layer = new("Frame", {
        Name = "FxLayer",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Size = UDim2.fromScale(1, 1),
        ZIndex = 0,
        Parent = host,
    })
    round(layer, radius or 3)
    return layer
end

-- คลื่นวงกลมกระจายจากจุดที่กด
local function fxRipple(layer, host, pos)
    if not fxOn("ripple") then return end
    local size = host.AbsoluteSize
    if size.X < 2 or size.Y < 2 then return end
    local k = fxK()
    local w, h = size.X / k, size.Y / k
    local x = math.clamp((pos.X - host.AbsolutePosition.X) / k, 0, w)
    local d = math.sqrt(w * w + h * h) * 2
    local dot = new("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(x, h / 2),
        Size = UDim2.fromOffset(0, 0),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.82,
        BorderSizePixel = 0,
        Parent = layer,
    })
    new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = dot })
    tween(dot, { Size = UDim2.fromOffset(d, d) }, 0.55, Enum.EasingStyle.Quint)
    tween(dot, { BackgroundTransparency = 1 }, 0.55, Enum.EasingStyle.Quad)
    task.delay(0.6, function() dot:Destroy() end)
end

-- วงแหวนขยายออกรอบกล่อง (ใช้ตอนติ๊ก Toggle เปิด)
local function fxPulse(host)
    if not fxOn("ripple") then return end
    local ring = new("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Parent = host,
    })
    round(ring, 8)
    local st = accent(outline(ring, colors.accent, 2, 0.15), "Color")
    tween(ring, { Size = UDim2.fromScale(1.9, 1.9) }, 0.5, Enum.EasingStyle.Quint)
    tween(st, { Transparency = 1 }, 0.5, Enum.EasingStyle.Quad)
    task.delay(0.55, function() ring:Destroy() end)
end

-- ชิ้นที่ไม่อยู่ใน layout (โลโก้ / มุมปรับขนาด / ช่องปุ่มลัด) ขยายตอนชี้ ยุบตอนกด
local function fxPop(inst, hoverS, pressS, host)
    host = host or inst
    local sc = new("UIScale", { Scale = 1, Parent = inst })
    local hov, pr = false, false
    local function apply()
        if not fxOn("hover") then hov, pr = false, false end
        local target = pr and pressS or (hov and hoverS or 1)
        tween(sc, { Scale = target }, 0.2, (target > sc.Scale) and Enum.EasingStyle.Back or Enum.EasingStyle.Quint)
    end
    bindHover(host, function(on)
        hov = on
        if not on then pr = false end
        apply()
    end)
    connect(host.InputBegan, function(i)
        if isPress(i) then pr = true apply() end
    end)
    connect(host.InputEnded, function(i)
        if isPress(i) then pr = false apply() end
    end)
end

-- แถวของ Section: ขอบเรืองแสง + แถบสีซ้าย + แสงตามตำแหน่งเมาส์/นิ้ว + แสงเงาแวบผ่าน + คลื่นตอนกด
local fxHandles = setmetatable({}, { __mode = "k" })

local function fxAttach(row, clickable)
    if fxHandles[row] then return fxHandles[row] end
    local h = { hover = false, pressed = false, active = false, listeners = {}, raw = {} }
    fxHandles[row] = h

    local layer = fxLayer(row, 3)
    local spot = new("Frame", {
        Name = "Spot", BackgroundTransparency = 1, BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1), Parent = layer,
    })
    accent(spot, "BackgroundColor3")
    local spotGrad = new("UIGradient", {
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.5, 0),
            NumberSequenceKeypoint.new(1, 1),
        }),
        Parent = spot,
    })
    local sheen = new("Frame", {
        Name = "Sheen", BackgroundTransparency = 1, BorderSizePixel = 0,
        BackgroundColor3 = Color3.new(1, 1, 1), Size = UDim2.fromScale(1, 1), Parent = layer,
    })
    local sheenGrad = new("UIGradient", {
        Rotation = 18,
        Offset = Vector2.new(-1, 0),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.42, 1),
            NumberSequenceKeypoint.new(0.5, 0),
            NumberSequenceKeypoint.new(0.58, 1),
            NumberSequenceKeypoint.new(1, 1),
        }),
        Parent = sheen,
    })
    local bar = new("Frame", {
        Name = "Bar", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.new(0, 2, 0, 0), BorderSizePixel = 0, Parent = layer,
    })
    accent(bar, "BackgroundColor3")
    round(bar, 2)
    local stroke = accent(outline(row, colors.accent, 1, 1), "Color")

    local function apply()
        local lit = h.hover or h.active
        local pr = h.pressed
        tween(stroke, { Transparency = pr and 0.2 or (lit and 0.55 or 1) }, 0.14)
        tween(bar, { Size = UDim2.new(0, 2, (pr and 0.82) or (lit and 0.58) or 0, 0) }, 0.24,
            lit and Enum.EasingStyle.Back or Enum.EasingStyle.Quint)
        tween(spot, { BackgroundTransparency = lit and 0.82 or 1 }, 0.22)
    end
    h.apply = apply

    local function frac(x)
        return math.clamp((x - row.AbsolutePosition.X) / math.max(row.AbsoluteSize.X, 1), 0, 1)
    end

    local sheenToken, lastSheen = 0, 0
    local function setHover(on, x)
        -- ผู้ฟังแบบ "ดิบ": ได้ค่าจริงของการชี้ แม้ปิดเอฟเฟคอยู่ (การ์ดรายละเอียดใช้ตัวนี้)
        for _, fn in ipairs(h.raw) do pcall(fn, on) end
        if not fxOn("hover") then on = false end
        if on and x then spotGrad.Offset = Vector2.new(frac(x) - 0.5, 0) end
        if on == h.hover then return end
        h.hover = on
        if on then
            if fxOn("sheen") and os.clock() - lastSheen > 0.8 then
                lastSheen = os.clock()
                sheenToken = sheenToken + 1
                local t = sheenToken
                sheen.BackgroundTransparency = 0.9
                sheenGrad.Offset = Vector2.new(-1, 0)
                tween(sheenGrad, { Offset = Vector2.new(1, 0) }, 0.6, Enum.EasingStyle.Quad)
                task.delay(0.65, function()
                    if sheenToken == t then sheen.BackgroundTransparency = 1 end
                end)
            end
        else
            h.pressed = false
        end
        apply()
        for _, fn in ipairs(h.listeners) do pcall(fn, on) end
    end
    h.setHover = setHover
    bindHover(row, setHover)

    -- แสงเลื่อนตามเมาส์ในแถว
    connect(row.MouseMoved, function(x)
        if not h.hover then return end
        spotGrad.Offset = spotGrad.Offset:Lerp(Vector2.new(frac(x) - 0.5, 0), 0.35)
    end)

    if clickable then
        local function release()
            if h.pressed then
                h.pressed = false
                apply()
            end
        end
        connect(row.InputBegan, function(input)
            if not isPress(input) then return end
            fxRipple(layer, row, input.Position)
            if not fxOn("press") then return end
            h.pressed = true
            apply()
            local c
            c = input.Changed:Connect(function()
                local st = input.UserInputState
                if st == Enum.UserInputState.End or st == Enum.UserInputState.Cancel then
                    if c then c:Disconnect() c = nil end
                    release()
                end
            end)
        end)
        connect(row.InputEnded, function(input)
            if isPress(input) then release() end
        end)
    end
    return h
end

-- ให้ลูกที่รับอินพุตเอง (ช่องพิมพ์ / ปุ่มสไลเดอร์ / ช่องปุ่มลัด) ยังนับว่าเมาส์ชี้แถวอยู่
local function fxFollow(row, child)
    local h = fxHandles[row]
    if h and child then bindHover(child, h.setHover) end
end

local function fxListen(row, fn)
    local h = fxHandles[row]
    if h then table.insert(h.listeners, fn) end
end

-- ฟังการชี้แบบดิบ (ไม่ขึ้นกับการเปิด/ปิดเอฟเฟค)
local function fxRaw(row, fn)
    local h = fxHandles[row]
    if h then table.insert(h.raw, fn) end
end

-- ค้างไฟสว่างไว้ (เช่นตอน Dropdown เปิด / ช่องพิมพ์โฟกัสอยู่)
local function fxActive(row, on)
    local h = fxHandles[row]
    if not h then return end
    h.active = (on and fxOn("hover")) and true or false
    h.apply()
end

-- ===================== ไอคอนในตัว (วาดเองจากกรอบ/วงกลม/เส้น ไม่ต้องใช้รูปจากภายนอก) =====================
-- ใช้ตามชื่อได้เลย:
--   window:CreateTab({ Name = "General", Sub = "หน้าหลัก", Icon = "home" })     -- ไอคอนหน้าชื่อแท็บ
--   window:CreateTab("General", "home")                                         -- เขียนสั้นก็ได้ (อาร์กิวเมนต์ที่ 2 = ไอคอน)
--   tab:CreateSection({ Name = "Main", Icon = "star" })                         -- ไอคอนหน้าชื่อ Section
--   section:AddButton({ Name = "Copy", Icon = "copy", Callback = function() end })
--   library.CreateIcon(parent, "sword", 18, Color3.new(1, 1, 1))                -- วางไอคอนตรงไหนก็ได้ (คืนค่า obj.SetColor / obj.Instance)
-- Icon ใส่ได้ 5 แบบ (ใช้ได้ทั้ง Tab / Section / Toggle / Button / Slider / Dropdown / Textbox / Keybind / Colorpicker):
--   1) ชื่อไอคอน            Icon = "home"
--   2) id รูป               Icon = 123456789  /  "123456789"  /  "rbxassetid://123456789"   (ใส่ id ของ Decal ก็ได้ ถ้ารูปไม่ขึ้นจะลองดึงรูปจริงของ Decal ให้เอง)
--   3) รูปในแมพ             Icon = workspace.Map.Sign.Decal  (ImageLabel / ImageButton / Decal / Texture / Tool.TextureId)
--   4) โมเดลในแมพ           Icon = workspace.Map.Sword  (Model / Part / MeshPart / Tool / Accessory → วาดเป็นภาพ 3 มิติจาก ViewportFrame ไม่ไปแตะของจริง)
--                           เขียนเป็น path ข้อความก็ได้  Icon = "workspace.Map.Sword"
--   5) ฟังก์ชันวาดเอง       Icon = function(b) ... end
-- ตัวเลือกเสริมของฟังก์ชัน (Toggle / Button / ...):  IconColor = false (ใช้สีเดิมของรูป ไม่ย้อมสี) | Color3 (ย้อมสีคงที่)
--                                                   IconBox = false (ไม่มีกรอบสี่เหลี่ยมหลังไอคอน)
--   เปลี่ยนไอคอนทีหลัง: element:SetIcon(icon)    ใน Dropdown: dropdown:SetIcon("ชื่อตัวเลือก", icon)
--
-- ===== แบนเนอร์รูปใหญ่ =====
--   ใส่ Banner = id ในฟังก์ชันไหนก็ได้ (Toggle / Button / Slider / Dropdown / Textbox / Keybind / Colorpicker)
--   รูปจะขึ้นเป็นแบนเนอร์ใหญ่เหนือบล็อคของฟังก์ชันนั้น  (ใส่ได้ทั้ง id / "rbxassetid://..." / รูปหรือโมเดลในแมพ เหมือน Icon)
--     section:AddToggle({ Name = "Auto Craft Sword", Banner = "rbxassetid://123456789", BannerHeight = 96, Callback = ... })
--   BannerHeight = ความสูง (ค่าเริ่มต้น 84)   BannerScale = "Crop" (เต็มกรอบตัดส่วนเกิน, ค่าเริ่มต้น) / "Fit" (เห็นครบทั้งรูป) / "Stretch"
--   อยากได้แบนเนอร์เดี่ยว ๆ ไม่ผูกกับฟังก์ชัน (มีชื่อ/คำอธิบายทับบนรูป กดได้): section:AddBanner({ Image = id, Height = 100, Title = "...", Sub = "...", Callback = ... })
--     เปลี่ยนรูปทีหลัง: banner:SetImage(id)   banner:SetTitle("...")   banner:SetSub("...")
-- ดูรายชื่อทั้งหมด: library.ListIcons()     เพิ่มไอคอนเอง: library.RegisterIcon("ชื่อ", rbxassetid หรือ function(b) ... end, "ชื่อเรียกอื่น", ...)
-- เครื่องมือวาด b (พิกัด 0..1 ของกรอบไอคอน): rect, crect, dot, line, ring, box, tri, text
local ICONS, ICON_ALIAS = {}, {}
library.Icons = ICONS

local function iconKey(name)
    return (string.gsub(string.lower(tostring(name)), "[%s_%-]+", ""))
end

local function regIcon(name, entry, ...)
    local k = iconKey(name)
    ICONS[k] = entry
    for _, alias in ipairs({ ... }) do ICON_ALIAS[iconKey(alias)] = k end
end

local function isAsset(spec)
    local t = type(spec)
    if t == "number" then return true end
    return t == "string" and (string.find(spec, "^rbxassetid://") ~= nil
        or string.find(spec, "^rbxasset://") ~= nil or string.find(spec, "^https?://") ~= nil)
end

-- เลข id → "rbxassetid://..." (ใช้ %.0f กัน id ยาว ๆ ถูกแปลงเป็นเลขยกกำลัง)
local function assetUrl(v)
    if type(v) == "number" then return "rbxassetid://" .. string.format("%.0f", v) end
    return tostring(v)
end

-- path ข้อความ เช่น "workspace.Map.Sword" / "game.ReplicatedStorage.Icons.Star" → Instance (ไม่เจอ = nil)
local function instanceByPath(path)
    local low = string.lower(path)
    local cur
    if string.sub(low, 1, 10) == "workspace." then
        cur, path = Workspace, string.sub(path, 11)
    elseif string.sub(low, 1, 5) == "game." then
        cur, path = game, string.sub(path, 6)
    else
        return nil
    end
    for part in string.gmatch(path, "[^%.]+") do
        cur = cur and cur:FindFirstChild(part)
        if not cur then return nil end
    end
    return cur
end

local function findIcon(spec)
    -- Instance จากแมพ (รูป / โมเดล)
    if typeof(spec) == "Instance" then return spec end
    if type(spec) == "function" or isAsset(spec) then return spec end
    if type(spec) ~= "string" then return nil end
    local k = iconKey(spec)
    local hit = ICONS[k] or ICONS[ICON_ALIAS[k] or ""]
    if hit ~= nil then return hit end
    -- id เป็นข้อความล้วน เช่น "123456789"
    local digits = string.match(spec, "^%s*(%d+)%s*$")
    if digits then return "rbxassetid://" .. digits end
    -- path ในแมพ
    return instanceByPath(spec)
end

local function hasIcon(spec)
    return spec ~= nil and findIcon(spec) ~= nil
end

local function iconCanvas(parent, size, color)
    local root = new("Frame", {
        Name = "Icon", BackgroundTransparency = 1, BorderSizePixel = 0,
        Size = UDim2.fromOffset(size, size), Parent = parent,
    })
    local fills, strokes, texts = {}, {}, {}
    local b = {}

    local function frame(cx, cy, w, h, rot, r)
        local f = new("Frame", {
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(cx * size, cy * size),
            Size = UDim2.fromOffset(math.max(w * size, 0.5), math.max(h * size, 0.5)),
            Rotation = rot or 0,
            Parent = root,
        })
        if r and r > 0 then new("UICorner", { CornerRadius = UDim.new(r, 0), Parent = f }) end
        return f
    end
    local function solid(f)
        f.BackgroundColor3 = color
        table.insert(fills, f)
        return f
    end
    local function outlined(cx, cy, w, h, t, r)
        local f = frame(cx, cy, math.max(w - 2 * t, 0.01), math.max(h - 2 * t, 0.01), 0, r)
        f.BackgroundTransparency = 1
        table.insert(strokes, new("UIStroke", {
            Color = color, Thickness = t * size,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = f,
        }))
        return f
    end

    -- สี่เหลี่ยม (มุมซ้ายบน x,y / กว้าง w สูง h / มุมมน r = 0..0.5 / หมุน rot องศา)
    function b.rect(x, y, w, h, r, rot) return solid(frame(x + w / 2, y + h / 2, w, h, rot, r)) end
    -- สี่เหลี่ยมแบบกำหนดจุดกึ่งกลาง
    function b.crect(cx, cy, w, h, rot, r) return solid(frame(cx, cy, w, h, rot, r)) end
    -- วงกลมทึบ (จุดกึ่งกลาง cx,cy / เส้นผ่านศูนย์กลาง d)
    function b.dot(cx, cy, d) return solid(frame(cx, cy, d, d, 0, 0.5)) end
    -- เส้นตรงปลายมน (หนา t)
    function b.line(x1, y1, x2, y2, t)
        t = t or 0.12
        local dx, dy = x2 - x1, y2 - y1
        local len = math.sqrt(dx * dx + dy * dy)
        return solid(frame((x1 + x2) / 2, (y1 + y2) / 2, len + t, t, math.deg(math.atan2(dy, dx)), 0.5))
    end
    -- วงแหวน / กรอบสี่เหลี่ยมมนแบบมีแต่เส้นขอบ (หนา t)
    function b.ring(cx, cy, d, t) return outlined(cx, cy, d, d, t or 0.1, 0.5) end
    function b.box(x, y, w, h, t, r) return outlined(x + w / 2, y + h / 2, w, h, t or 0.1, r or 0.12) end
    -- สามเหลี่ยมทึบ (กึ่งกลาง cx,cy / กว้าง w สูง h / dir = up, down, left, right คือด้านที่แหลมชี้ไป)
    function b.tri(cx, cy, w, h, dir)
        -- วาดด้วยสี่เหลี่ยมซ้อนกันหลายชั้น: ชั้นกว้างขึ้นเรื่อย ๆ จากปลายแหลม และทุกชั้นยาวไปถึงฐานเสมอ
        -- (แบบเดิมหั่นเป็นแถบบาง ๆ สูงไม่ถึง 1px ซึ่ง Roblox ไม่วาด → สามเหลี่ยม / หลังคา / ลูกศร / ดาว หายหมด)
        local n = 12
        local vertical = (dir == "up" or dir == "down")
        local len = vertical and h or w
        local wid = vertical and w or h
        local step = len / n
        for i = 0, n - 1 do
            local L = math.max(len - i * step, 0.07)
            local across = math.max(wid * (i + 1) / n, 0.06)
            if dir == "up" then
                b.crect(cx, cy + h / 2 - L / 2, across, L)
            elseif dir == "down" then
                b.crect(cx, cy - h / 2 + L / 2, across, L)
            elseif dir == "left" then
                b.crect(cx + w / 2 - L / 2, cy, L, across)
            else
                b.crect(cx - w / 2 + L / 2, cy, L, across)
            end
        end
    end
    -- ตัดส่วนที่ล้นกรอบไอคอนทิ้ง (ใช้วาดรูปครึ่งวงกลม เช่น ไหล่ของไอคอนคน)
    function b.clip() root.ClipsDescendants = true end
    -- ตัวอักษรกลางไอคอน (s = ขนาดเทียบกับกรอบ)
    function b.text(cx, cy, s, str)
        table.insert(texts, new("TextLabel", {
            BackgroundTransparency = 1, BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(cx * size, cy * size),
            Size = UDim2.fromOffset(size, size),
            Font = Enum.Font.GothamBold, Text = tostring(str),
            TextSize = math.max(math.floor(s * size + 0.5), 6),
            TextColor3 = color, Parent = root,
        }))
    end
    return root, b, fills, strokes, texts
end

-- ===== ไอคอนจากรูปในแมพ / โมเดลในแมพ / id ที่เป็น Decal =====
-- รูปที่ดึงได้จาก Instance (ImageLabel / ImageButton / Decal / Texture / Tool.TextureId) ไม่มี = nil
local function instanceImage(inst)
    local ok, img = pcall(function()
        if inst:IsA("ImageLabel") or inst:IsA("ImageButton") then return inst.Image end
        if inst:IsA("Decal") then return inst.Texture end      -- Texture สืบทอดจาก Decal
        if inst:IsA("Tool") then return inst.TextureId end
        return nil
    end)
    if ok and type(img) == "string" and img ~= "" then return img end
    return nil
end

-- วาดโมเดล / ชิ้นส่วนจากแมพเป็นภาพ 3 มิติใน ViewportFrame (ก๊อปมาวาด ไม่ไปแตะของจริงในแมพ)
local STRIP_CLASSES = {
    "LuaSourceContainer", "Sound", "ParticleEmitter", "Beam", "Trail", "BillboardGui", "SurfaceGui",
    "Highlight", "Humanoid", "Camera",
}
local function modelViewport(inst, parent, size)
    local ok, clone = pcall(function() return inst:Clone() end)       -- Archivable = false → Clone ได้ nil
    if not ok or typeof(clone) ~= "Instance" then return nil end
    -- ตัดของที่ไม่ต้องใช้ตอนวาดภาพ: สคริปต์ / เสียง / เอฟเฟค / ชิ้นส่วนที่มองไม่เห็น (กล่อง hitbox ทำให้กรอบภาพกว้างเกินจริง)
    local function strip(o)
        for _, cls in ipairs(STRIP_CLASSES) do
            if o:IsA(cls) then o:Destroy() return true end
        end
        if o:IsA("BasePart") and o.Transparency >= 0.99 then o:Destroy() return true end
        return false
    end
    local okSelf, gone = pcall(strip, clone)
    if okSelf and gone then return nil end
    for _, d in ipairs(clone:GetDescendants()) do pcall(strip, d) end

    local wrap = Instance.new("Model")
    clone.Parent = wrap
    local okBox, cf, sz = pcall(function() return wrap:GetBoundingBox() end)
    if not okBox or typeof(sz) ~= "Vector3" or sz.Magnitude < 0.01 then
        wrap:Destroy()
        return nil
    end

    local vp = new("ViewportFrame", {
        Name = "Icon", BackgroundTransparency = 1, BorderSizePixel = 0,
        Size = UDim2.fromOffset(size, size),
        Ambient = Color3.fromRGB(190, 190, 200),
        LightColor = Color3.fromRGB(255, 255, 255),
        LightDirection = Vector3.new(-0.6, -1, -0.5),
        Parent = parent,
    })
    wrap.Parent = vp
    local cam = Instance.new("Camera")
    cam.FieldOfView = 30
    cam.Parent = vp
    vp.CurrentCamera = cam
    -- ถอยกล้องให้ทรงกลมที่หุ้มโมเดลพอดีกรอบ (มองจากหน้า-ขวา-เฉียงบนเล็กน้อย)
    local radius = sz.Magnitude / 2
    local dist = radius / math.sin(math.rad(cam.FieldOfView / 2)) * 0.86
    local look = Vector3.new(0.85, 0.5, 1).Unit
    cam.CFrame = CFrame.lookAt(cf.Position + look * dist, cf.Position)
    return vp
end

-- id ที่เป็น Decal (ไม่ใช่ Image) ใช้เป็นรูปตรง ๆ ไม่ได้ → ถ้ารูปโหลดไม่ขึ้น ลองดึง Texture จริงของ Decal มาแทน
-- (ต้องมี game:GetObjects ของ executor ถ้าไม่มี/ล้มเหลวก็เงียบ ๆ ไม่กระทบอะไร)
local function resolveDecalIcon(image, url)
    local id = string.match(url, "^rbxassetid://(%d+)")
    if not id then return end
    task.spawn(function()
        pcall(function() ContentProvider:PreloadAsync({ image }) end)
        if not image.Parent or image.IsLoaded then return end
        local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. id) end)
        local first = (ok and type(objs) == "table") and objs[1] or nil
        if first then
            local okTex, tex = pcall(function() return first:IsA("Decal") and first.Texture or nil end)
            if okTex and type(tex) == "string" and tex ~= "" and image.Parent then image.Image = tex end
            pcall(function() first:Destroy() end)
        end
    end)
end

-- fixed = true → ไม่ย้อมสีรูป (ใช้สีเดิมของรูป)
local function makeIcon(parent, spec, size, color, fixed)
    local entry = findIcon(spec)
    if entry == nil then return nil end
    size = tonumber(size) or 16
    color = color or Color3.new(1, 1, 1)
    local root, fills, strokes, texts, image, kind
    if typeof(entry) == "Instance" then
        -- รูปในแมพ → ใช้รูปนั้นเลย / โมเดลในแมพ → วาดเป็นภาพ 3 มิติ
        local img = instanceImage(entry)
        if img then
            image = new("ImageLabel", {
                Name = "Icon", BackgroundTransparency = 1, BorderSizePixel = 0,
                Size = UDim2.fromOffset(size, size), ScaleType = Enum.ScaleType.Fit,
                Image = img, ImageColor3 = fixed and Color3.new(1, 1, 1) or color, Parent = parent,
            })
            pcall(function()
                if entry:IsA("ImageLabel") or entry:IsA("ImageButton") then
                    image.ImageRectOffset = entry.ImageRectOffset       -- รูปที่ตัดมาจาก spritesheet
                    image.ImageRectSize = entry.ImageRectSize
                end
            end)
            root, kind = image, "image"
        else
            root = modelViewport(entry, parent, size)
            if not root then return nil end
            kind = "viewport"
        end
    elseif type(entry) ~= "function" then
        if not isAsset(entry) then return nil end
        local url = assetUrl(entry)
        image = new("ImageLabel", {
            Name = "Icon", BackgroundTransparency = 1, BorderSizePixel = 0,
            Size = UDim2.fromOffset(size, size), ScaleType = Enum.ScaleType.Fit,
            Image = url, ImageColor3 = fixed and Color3.new(1, 1, 1) or color, Parent = parent,
        })
        root, kind = image, "image"
        resolveDecalIcon(image, url)
    else
        local b
        root, b, fills, strokes, texts = iconCanvas(parent, size, color)
        root.Parent = parent
        local ok = pcall(entry, b)
        if not ok then root:Destroy() return nil end
        kind = "drawn"
    end
    local scale = new("UIScale", { Scale = 1, Parent = root })
    local obj = { Instance = root, Scale = scale, Color = color, Kind = kind, Fixed = fixed == true }
    function obj.SetColor(c, animate)
        if typeof(c) ~= "Color3" then return end
        obj.Color = c
        local function put(inst, prop)
            if animate then tween(inst, { [prop] = c }, 0.18) else inst[prop] = c end
        end
        if image and not fixed then put(image, "ImageColor3") end
        for _, f in ipairs(fills or {}) do put(f, "BackgroundColor3") end
        for _, st in ipairs(strokes or {}) do put(st, "Color") end
        for _, t in ipairs(texts or {}) do put(t, "TextColor3") end
    end
    function obj.Destroy() root:Destroy() end
    return obj
end

-- library.CreateIcon(parent, icon, size, color)  → obj (obj.Instance / obj.SetColor(color) / obj.Scale)
-- library.CreateIcon(parent, icon, size, color, keepColor)   keepColor = true → ไม่ย้อมสีรูป (ใช้สีเดิมของรูป)
function library.CreateIcon(a, b, c, d, e, f)
    if a == library then a, b, c, d, e = b, c, d, e, f end
    if typeof(a) ~= "Instance" then return nil end
    return makeIcon(a, b, c, d, e == true)
end

function library.HasIcon(a, b)
    if a == library then a = b end
    return hasIcon(a)
end

function library.ListIcons()
    local out = {}
    for k in pairs(ICONS) do table.insert(out, k) end
    table.sort(out)
    return out
end

-- library.RegisterIcon("mypic", "rbxassetid://123", "alias1", "alias2")  หรือ  library.RegisterIcon("mine", function(b) ... end)
function library.RegisterIcon(a, b, ...)
    local name, entry, rest
    if a == library then
        name, entry, rest = b, ..., { select(2, ...) }
    else
        name, entry, rest = a, b, { ... }
    end
    if name == nil or entry == nil then return false end
    if type(entry) ~= "function" and not isAsset(entry) and typeof(entry) ~= "Instance" then return false end
    regIcon(name, entry, table.unpack(rest))
    return true
end

regIcon("home", function(b)
    b.line(0.08, 0.5, 0.5, 0.12, 0.12)
    b.line(0.5, 0.12, 0.92, 0.5, 0.12)
    b.line(0.22, 0.44, 0.22, 0.88, 0.12)
    b.line(0.78, 0.44, 0.78, 0.88, 0.12)
    b.line(0.22, 0.88, 0.78, 0.88, 0.12)
    b.rect(0.43, 0.58, 0.14, 0.3)
end, "house", "general", "main", "lobby")
regIcon("user", function(b)
    b.dot(0.5, 0.28, 0.34)
    b.rect(0.18, 0.56, 0.64, 0.34, 0.42)
end, "player", "status", "profile", "person", "account")
regIcon("users", function(b)
    b.dot(0.36, 0.3, 0.28)
    b.rect(0.08, 0.58, 0.56, 0.32, 0.42)
    b.dot(0.72, 0.34, 0.24)
    b.rect(0.54, 0.6, 0.4, 0.28, 0.42)
end, "friends", "party", "team", "group", "players")
regIcon("settings", function(b)
    b.rect(0.795, 0.4, 0.17, 0.2, 0.1, 90)
    b.rect(0.605, 0.729, 0.17, 0.2, 0.1, 150)
    b.rect(0.225, 0.729, 0.17, 0.2, 0.1, 210)
    b.rect(0.035, 0.4, 0.17, 0.2, 0.1, 270)
    b.rect(0.225, 0.071, 0.17, 0.2, 0.1, 330)
    b.rect(0.605, 0.071, 0.17, 0.2, 0.1, 390)
    b.ring(0.5, 0.5, 0.7, 0.2)
end, "gear", "setting", "config", "cog", "options")
regIcon("stats", function(b)
    b.rect(0.1, 0.56, 0.22, 0.34, 0.15)
    b.rect(0.39, 0.3, 0.22, 0.6, 0.15)
    b.rect(0.68, 0.1, 0.22, 0.8, 0.15)
end, "chart", "statistics", "graph", "bars", "data")
regIcon("teleport", function(b)
    b.line(0.5, 0.1, 0.5, 0.5, 0.12)
    b.tri(0.5, 0.2, 0.46, 0.3, "up")
    b.box(0.1, 0.6, 0.8, 0.3, 0.11, 0.5)
    b.dot(0.5, 0.75, 0.14)
end, "tp", "portal", "warp", "travel")
regIcon("sword", function(b)
    b.line(0.3, 0.7, 0.84, 0.16, 0.14)
    b.line(0.24, 0.5, 0.5, 0.76, 0.12)
    b.line(0.3, 0.7, 0.14, 0.86, 0.12)
    b.dot(0.13, 0.87, 0.16)
end, "weapon", "blade", "attack")
regIcon("swords", function(b)
    b.line(0.14, 0.86, 0.86, 0.14, 0.11)
    b.line(0.86, 0.86, 0.14, 0.14, 0.11)
    b.line(0.1, 0.22, 0.26, 0.38, 0.1)
    b.line(0.9, 0.22, 0.74, 0.38, 0.1)
    b.dot(0.12, 0.88, 0.14)
    b.dot(0.88, 0.88, 0.14)
end, "pvp", "combat", "fight", "battle", "war")
regIcon("sparkle", function(b)
    b.tri(0.5, 0.26, 0.34, 0.5, "up")
    b.tri(0.5, 0.74, 0.34, 0.5, "down")
    b.tri(0.26, 0.5, 0.5, 0.34, "left")
    b.tri(0.74, 0.5, 0.5, 0.34, "right")
    b.dot(0.5, 0.5, 0.24)
end, "mastery", "magic", "skill", "effects", "shine")
regIcon("star", function(b)
    b.line(0.5, 0.1, 0.759, 0.896, 0.1)
    b.line(0.759, 0.896, 0.082, 0.404, 0.1)
    b.line(0.082, 0.404, 0.918, 0.404, 0.1)
    b.line(0.918, 0.404, 0.241, 0.896, 0.1)
    b.line(0.241, 0.896, 0.5, 0.1, 0.1)
end, "favorite", "fav", "rating")
regIcon("shield", function(b)
    b.rect(0.18, 0.1, 0.64, 0.42, 0.1)
    b.tri(0.5, 0.68, 0.64, 0.5, "down")
end, "defense", "protect", "guard", "armor")
regIcon("heart", function(b)
    b.dot(0.33, 0.33, 0.42)
    b.dot(0.67, 0.33, 0.42)
    b.tri(0.5, 0.58, 0.76, 0.54, "down")
end, "health", "hp", "like", "life")
regIcon("bolt", function(b)
    b.line(0.62, 0.08, 0.3, 0.54, 0.14)
    b.line(0.3, 0.54, 0.7, 0.48, 0.14)
    b.line(0.7, 0.48, 0.38, 0.92, 0.14)
end, "speed", "fast", "lightning", "energy")
regIcon("eye", function(b)
    b.box(0.05, 0.27, 0.9, 0.46, 0.1, 0.5)
    b.dot(0.5, 0.5, 0.28)
end, "esp", "visual", "view", "visuals", "look")
regIcon("lock", function(b)
    b.box(0.3, 0.08, 0.4, 0.56, 0.1, 0.5)
    b.rect(0.18, 0.44, 0.64, 0.46, 0.14)
end, "locked", "private", "secure")
regIcon("unlock", function(b)
    b.box(0.42, 0.04, 0.4, 0.5, 0.1, 0.5)
    b.rect(0.16, 0.44, 0.64, 0.46, 0.14)
end, "unlocked", "open", "public")
regIcon("key", function(b)
    b.ring(0.3, 0.7, 0.42, 0.12)
    b.line(0.42, 0.58, 0.88, 0.12, 0.12)
    b.line(0.72, 0.28, 0.84, 0.4, 0.1)
    b.line(0.6, 0.4, 0.7, 0.5, 0.1)
end, "keys", "getkey", "license")
regIcon("bell", function(b)
    b.dot(0.5, 0.1, 0.12)
    b.rect(0.24, 0.16, 0.52, 0.5, 0.45)
    b.rect(0.1, 0.58, 0.8, 0.14, 0.5)
    b.dot(0.5, 0.86, 0.16)
end, "notification", "notify", "alert", "alarm")
regIcon("search", function(b)
    b.ring(0.42, 0.42, 0.62, 0.13)
    b.line(0.68, 0.68, 0.9, 0.9, 0.16)
end, "find", "magnifier", "zoom")
regIcon("list", function(b)
    b.dot(0.13, 0.24, 0.13)
    b.line(0.34, 0.24, 0.9, 0.24, 0.11)
    b.dot(0.13, 0.5, 0.13)
    b.line(0.34, 0.5, 0.9, 0.5, 0.11)
    b.dot(0.13, 0.76, 0.13)
    b.line(0.34, 0.76, 0.9, 0.76, 0.11)
end, "menu2", "logs", "todo")
regIcon("menu", function(b)
    b.line(0.12, 0.24, 0.88, 0.24, 0.12)
    b.line(0.12, 0.5, 0.88, 0.5, 0.12)
    b.line(0.12, 0.76, 0.88, 0.76, 0.12)
end, "hamburger", "bars3")
regIcon("grid", function(b)
    b.rect(0.1, 0.1, 0.35, 0.35, 0.2)
    b.rect(0.1, 0.55, 0.35, 0.35, 0.2)
    b.rect(0.55, 0.1, 0.35, 0.35, 0.2)
    b.rect(0.55, 0.55, 0.35, 0.35, 0.2)
end, "apps", "modules", "dashboard")
regIcon("pin", function(b)
    b.tri(0.5, 0.7, 0.4, 0.4, "down")
    b.ring(0.5, 0.34, 0.62, 0.2)
    b.dot(0.5, 0.34, 0.14)
end, "location", "waypoint", "place", "marker")
regIcon("flag", function(b)
    b.line(0.22, 0.08, 0.22, 0.92, 0.11)
    b.rect(0.22, 0.12, 0.62, 0.42, 0.06)
end, "checkpoint", "goal", "finish")
regIcon("target", function(b)
    b.ring(0.5, 0.5, 0.62, 0.1)
    b.line(0.5, 0.04, 0.5, 0.26, 0.1)
    b.line(0.5, 0.74, 0.5, 0.96, 0.1)
    b.line(0.04, 0.5, 0.26, 0.5, 0.1)
    b.line(0.74, 0.5, 0.96, 0.5, 0.1)
    b.dot(0.5, 0.5, 0.14)
end, "aim", "aimbot", "crosshair", "lockon")
regIcon("crown", function(b)
    b.rect(0.14, 0.52, 0.72, 0.34, 0.1)
    b.tri(0.22, 0.34, 0.24, 0.44, "up")
    b.tri(0.5, 0.28, 0.28, 0.56, "up")
    b.tri(0.78, 0.34, 0.24, 0.44, "up")
end, "vip", "king", "premium2")
regIcon("gem", function(b)
    b.rect(0.14, 0.2, 0.72, 0.22, 0.06)
    b.tri(0.5, 0.66, 0.72, 0.52, "down")
end, "diamond", "premium", "crystal")
regIcon("coin", function(b)
    b.ring(0.5, 0.5, 0.86, 0.11)
    b.text(0.5, 0.5, 0.5, "$")
end, "money", "cash", "gold", "currency")
regIcon("bag", function(b)
    b.box(0.3, 0.06, 0.4, 0.46, 0.1, 0.5)
    b.rect(0.14, 0.34, 0.72, 0.56, 0.14)
end, "inventory", "shop", "store", "backpack", "items")
regIcon("gift", function(b)
    b.box(0.14, 0.44, 0.72, 0.46, 0.09, 0.08)
    b.box(0.1, 0.3, 0.8, 0.16, 0.09, 0.08)
    b.rect(0.44, 0.3, 0.12, 0.6)
    b.ring(0.36, 0.18, 0.22, 0.09)
    b.ring(0.64, 0.18, 0.22, 0.09)
end, "reward", "present", "bonus")
regIcon("clock", function(b)
    b.ring(0.5, 0.5, 0.86, 0.1)
    b.line(0.5, 0.5, 0.5, 0.25, 0.1)
    b.line(0.5, 0.5, 0.68, 0.6, 0.1)
end, "time", "timer", "schedule", "delay")
regIcon("swap", function(b)
    b.line(0.1, 0.32, 0.72, 0.32, 0.11)
    b.tri(0.84, 0.32, 0.26, 0.3, "right")
    b.line(0.9, 0.68, 0.28, 0.68, 0.11)
    b.tri(0.16, 0.68, 0.26, 0.3, "left")
end, "trade", "sync", "exchange", "transfer")
regIcon("play", function(b)
    b.tri(0.54, 0.5, 0.62, 0.76, "right")
end, "start", "run", "begin")
regIcon("pause", function(b)
    b.rect(0.2, 0.14, 0.2, 0.72, 0.15)
    b.rect(0.6, 0.14, 0.2, 0.72, 0.15)
end, "wait", "hold")
regIcon("stop", function(b)
    b.rect(0.2, 0.2, 0.6, 0.6, 0.15)
end, "halt", "end", "square")
regIcon("maximize", function(b)
    b.box(0.2, 0.2, 0.6, 0.6, 0.12, 0.12)
end, "expand", "fullscreen")
regIcon("plus", function(b)
    b.line(0.5, 0.14, 0.5, 0.86, 0.14)
    b.line(0.14, 0.5, 0.86, 0.5, 0.14)
end, "add", "new", "create")
regIcon("minus", function(b)
    b.line(0.14, 0.5, 0.86, 0.5, 0.14)
end, "remove", "less", "subtract")
regIcon("check", function(b)
    b.line(0.14, 0.54, 0.4, 0.8, 0.14)
    b.line(0.4, 0.8, 0.88, 0.22, 0.14)
end, "ok", "done", "yes", "tick", "success")
regIcon("close", function(b)
    b.line(0.16, 0.16, 0.84, 0.84, 0.14)
    b.line(0.84, 0.16, 0.16, 0.84, 0.14)
end, "x", "cross", "no", "cancel")
regIcon("info", function(b)
    b.ring(0.5, 0.5, 0.86, 0.1)
    b.dot(0.5, 0.3, 0.11)
    b.line(0.5, 0.46, 0.5, 0.72, 0.11)
end, "about", "help2", "details")
regIcon("warn", function(b)
    b.line(0.5, 0.1, 0.92, 0.86, 0.1)
    b.line(0.92, 0.86, 0.08, 0.86, 0.1)
    b.line(0.08, 0.86, 0.5, 0.1, 0.1)
    b.line(0.5, 0.4, 0.5, 0.62, 0.1)
    b.dot(0.5, 0.74, 0.1)
end, "warning", "caution", "danger")
regIcon("folder", function(b)
    b.rect(0.1, 0.16, 0.38, 0.2, 0.3)
    b.rect(0.1, 0.28, 0.8, 0.6, 0.1)
end, "directory", "files", "configs")
regIcon("file", function(b)
    b.box(0.2, 0.06, 0.6, 0.88, 0.1, 0.1)
    b.line(0.34, 0.36, 0.66, 0.36, 0.08)
    b.line(0.34, 0.54, 0.66, 0.54, 0.08)
    b.line(0.34, 0.72, 0.54, 0.72, 0.08)
end, "document", "script2", "page")
regIcon("cloud", function(b)
    b.rect(0.12, 0.5, 0.76, 0.3, 0.5)
    b.dot(0.36, 0.46, 0.34)
    b.dot(0.6, 0.38, 0.44)
end, "server", "online", "host")
regIcon("sun", function(b)
    b.dot(0.5, 0.5, 0.36)
    b.line(0.8, 0.5, 0.94, 0.5, 0.09)
    b.line(0.712, 0.712, 0.811, 0.811, 0.09)
    b.line(0.5, 0.8, 0.5, 0.94, 0.09)
    b.line(0.288, 0.712, 0.189, 0.811, 0.09)
    b.line(0.2, 0.5, 0.06, 0.5, 0.09)
    b.line(0.288, 0.288, 0.189, 0.189, 0.09)
    b.line(0.5, 0.2, 0.5, 0.06, 0.09)
    b.line(0.712, 0.288, 0.811, 0.189, 0.09)
end, "light", "day", "bright")
regIcon("signal", function(b)
    b.rect(0.08, 0.7, 0.15, 0.2, 0.3)
    b.rect(0.31, 0.5, 0.15, 0.4, 0.3)
    b.rect(0.54, 0.3, 0.15, 0.6, 0.3)
    b.rect(0.77, 0.1, 0.15, 0.8, 0.3)
end, "ping", "network", "wifi", "fps", "connection")
regIcon("code", function(b)
    b.line(0.34, 0.26, 0.1, 0.5, 0.11)
    b.line(0.1, 0.5, 0.34, 0.74, 0.11)
    b.line(0.66, 0.26, 0.9, 0.5, 0.11)
    b.line(0.9, 0.5, 0.66, 0.74, 0.11)
    b.line(0.56, 0.2, 0.44, 0.8, 0.09)
end, "script", "dev", "lua", "executor")
regIcon("bug", function(b)
    b.rect(0.3, 0.3, 0.4, 0.58, 0.5)
    b.dot(0.5, 0.24, 0.24)
    b.line(0.3, 0.44, 0.1, 0.34, 0.09)
    b.line(0.7, 0.44, 0.9, 0.34, 0.09)
    b.line(0.3, 0.6, 0.1, 0.6, 0.09)
    b.line(0.7, 0.6, 0.9, 0.6, 0.09)
    b.line(0.3, 0.76, 0.1, 0.86, 0.09)
    b.line(0.7, 0.76, 0.9, 0.86, 0.09)
end, "debug", "exploit", "error")
regIcon("tool", function(b)
    b.line(0.2, 0.8, 0.58, 0.42, 0.17)
    b.ring(0.68, 0.32, 0.46, 0.16)
end, "wrench", "build", "tools", "fix", "repair")
regIcon("flame", function(b)
    b.dot(0.5, 0.64, 0.56)
    b.tri(0.5, 0.34, 0.44, 0.56, "up")
end, "fire", "hot", "burn")
regIcon("leaf", function(b)
    b.rect(0.11, 0.28, 0.78, 0.44, 0.5, -45)
    b.line(0.18, 0.82, 0.42, 0.58, 0.09)
end, "farm", "plant", "nature", "grow")
regIcon("paw", function(b)
    b.dot(0.5, 0.64, 0.42)
    b.dot(0.18, 0.44, 0.2)
    b.dot(0.38, 0.26, 0.2)
    b.dot(0.62, 0.26, 0.2)
    b.dot(0.82, 0.44, 0.2)
end, "pet", "pets", "animal")
regIcon("rocket", function(b)
    b.rect(0.38, 0.08, 0.24, 0.6, 0.5)
    b.line(0.38, 0.56, 0.2, 0.78, 0.1)
    b.line(0.62, 0.56, 0.8, 0.78, 0.1)
    b.tri(0.5, 0.82, 0.16, 0.2, "down")
end, "launch", "boost", "fly")
regIcon("trophy", function(b)
    b.rect(0.26, 0.1, 0.48, 0.42, 0.2)
    b.ring(0.2, 0.28, 0.28, 0.09)
    b.ring(0.8, 0.28, 0.28, 0.09)
    b.rect(0.44, 0.5, 0.12, 0.26)
    b.rect(0.28, 0.74, 0.44, 0.14, 0.2)
end, "rank", "win", "leaderboard", "winner")
regIcon("globe", function(b)
    b.ring(0.5, 0.5, 0.86, 0.09)
    b.box(0.3, 0.07, 0.4, 0.86, 0.08, 0.5)
    b.line(0.08, 0.5, 0.92, 0.5, 0.08)
end, "world", "map", "web", "region")
regIcon("camera", function(b)
    b.box(0.08, 0.28, 0.84, 0.58, 0.1, 0.14)
    b.rect(0.34, 0.14, 0.32, 0.14, 0.3)
    b.ring(0.5, 0.57, 0.34, 0.1)
end, "screenshot", "photo", "capture")
regIcon("music", function(b)
    b.dot(0.3, 0.78, 0.3)
    b.dot(0.72, 0.7, 0.3)
    b.line(0.4, 0.76, 0.4, 0.2, 0.11)
    b.line(0.82, 0.68, 0.82, 0.12, 0.11)
    b.line(0.4, 0.2, 0.82, 0.12, 0.12)
end, "song", "audio", "note")
regIcon("volume", function(b)
    b.rect(0.08, 0.38, 0.2, 0.24, 0.1)
    b.tri(0.4, 0.5, 0.3, 0.6, "left")
    b.line(0.66, 0.36, 0.66, 0.64, 0.09)
    b.line(0.84, 0.22, 0.84, 0.78, 0.09)
end, "sound", "speaker", "sfx")
regIcon("chat", function(b)
    b.box(0.06, 0.12, 0.88, 0.58, 0.1, 0.2)
    b.tri(0.3, 0.76, 0.22, 0.2, "down")
    b.dot(0.3, 0.41, 0.1)
    b.dot(0.5, 0.41, 0.1)
    b.dot(0.7, 0.41, 0.1)
end, "message", "discord", "comment", "talk")
regIcon("trash", function(b)
    b.line(0.12, 0.26, 0.88, 0.26, 0.1)
    b.rect(0.38, 0.08, 0.24, 0.1, 0.3)
    b.box(0.22, 0.3, 0.56, 0.6, 0.1, 0.1)
    b.line(0.42, 0.44, 0.42, 0.76, 0.07)
    b.line(0.58, 0.44, 0.58, 0.76, 0.07)
end, "delete", "clear", "bin")
regIcon("edit", function(b)
    b.line(0.2, 0.8, 0.76, 0.24, 0.17)
    b.line(0.12, 0.88, 0.2, 0.8, 0.1)
    b.line(0.8, 0.2, 0.86, 0.14, 0.12)
end, "pencil", "rename", "write")
regIcon("copy", function(b)
    b.box(0.1, 0.1, 0.52, 0.6, 0.1, 0.1)
    b.box(0.38, 0.3, 0.52, 0.6, 0.1, 0.1)
end, "duplicate", "clone", "clipboard")
regIcon("download", function(b)
    b.line(0.5, 0.08, 0.5, 0.56, 0.12)
    b.tri(0.5, 0.58, 0.5, 0.3, "down")
    b.line(0.14, 0.88, 0.86, 0.88, 0.12)
end, "save", "import", "get")
regIcon("upload", function(b)
    b.line(0.5, 0.92, 0.5, 0.44, 0.12)
    b.tri(0.5, 0.42, 0.5, 0.3, "up")
    b.line(0.14, 0.12, 0.86, 0.12, 0.12)
end, "export", "send", "post")
regIcon("up", function(b)
    b.line(0.15, 0.66, 0.5, 0.31, 0.13)
    b.line(0.5, 0.31, 0.85, 0.66, 0.13)
end, "chevronup", "arrowup")
regIcon("down", function(b)
    b.line(0.15, 0.34, 0.5, 0.69, 0.13)
    b.line(0.5, 0.69, 0.85, 0.34, 0.13)
end, "chevrondown", "arrowdown", "expand")
regIcon("left", function(b)
    b.line(0.66, 0.15, 0.31, 0.5, 0.13)
    b.line(0.31, 0.5, 0.66, 0.85, 0.13)
end, "chevronleft", "arrowleft", "back", "prev")
regIcon("right", function(b)
    b.line(0.34, 0.15, 0.69, 0.5, 0.13)
    b.line(0.69, 0.5, 0.34, 0.85, 0.13)
end, "chevronright", "arrowright", "next", "forward")
regIcon("power", function(b)
    b.ring(0.5, 0.56, 0.7, 0.1)
    b.line(0.5, 0.06, 0.5, 0.52, 0.13)
end, "off", "shutdown", "toggle")
regIcon("fish", function(b)
    b.rect(0.08, 0.3, 0.6, 0.4, 0.5)
    b.tri(0.8, 0.5, 0.26, 0.5, "left")
end, "fishing", "fisch", "sea")
regIcon("egg", function(b)
    b.dot(0.5, 0.62, 0.62)
    b.dot(0.5, 0.38, 0.42)
    b.rect(0.2, 0.38, 0.6, 0.24)
end, "eggs", "hatch", "monster")
regIcon("mouse", function(b)
    b.box(0.24, 0.06, 0.52, 0.88, 0.1, 0.5)
    b.line(0.5, 0.08, 0.5, 0.4, 0.09)
    b.line(0.26, 0.4, 0.74, 0.4, 0.09)
end, "cursor", "click", "autoclick")
regIcon("walk", function(b)
    b.dot(0.58, 0.14, 0.2)
    b.line(0.54, 0.3, 0.46, 0.58, 0.13)
    b.line(0.46, 0.58, 0.28, 0.88, 0.12)
    b.line(0.46, 0.58, 0.66, 0.74, 0.12)
    b.line(0.66, 0.74, 0.62, 0.9, 0.11)
    b.line(0.54, 0.34, 0.76, 0.46, 0.1)
    b.line(0.52, 0.34, 0.32, 0.44, 0.1)
end, "run2", "movement", "legs")
regIcon("dot", function(b)
    b.dot(0.5, 0.5, 0.44)
end, "bullet", "circle")
regIcon("repeat", function(b)
    b.box(0.1, 0.22, 0.8, 0.5, 0.11, 0.35)
    b.tri(0.72, 0.22, 0.28, 0.3, "right")
    b.tri(0.28, 0.72, 0.28, 0.3, "left")
end, "loop", "refresh", "reload", "rejoin")
-- ไอคอนแผงด้านซ้าย (ปุ่มสลับแถบแท็บที่หัวหน้าต่าง)
regIcon("sidebar", function(b)
    b.box(0.08, 0.16, 0.84, 0.68, 0.1, 0.16)
    b.rect(0.3, 0.2, 0.09, 0.6, 0)
end, "panel", "panelleft", "layout", "sidepanel")

-- ===== ไอคอนชุดใหม่: ทึบ เรียบ คมชัด (สไตล์เดียวกับรูปตัวอย่าง) =====
-- ใช้ทับของเดิมที่ชื่อเดียวกัน ส่วนชื่อ alias เดิมยังใช้ได้ทั้งหมด
regIcon("home", function(b)
    b.tri(0.5, 0.27, 0.98, 0.5, "up")            -- หลังคา
    b.rect(0.17, 0.46, 0.22, 0.46, 0.08)         -- ผนังซ้าย
    b.rect(0.61, 0.46, 0.22, 0.46, 0.08)         -- ผนังขวา
    b.rect(0.17, 0.46, 0.66, 0.2, 0.08)          -- คานเหนือประตู (เว้นช่องประตูโปร่ง)
end, "house", "general", "main", "lobby")
regIcon("user", function(b)
    b.clip()
    b.dot(0.5, 0.27, 0.38)                       -- หัว
    b.rect(0.14, 0.57, 0.72, 0.8, 0.28)          -- ไหล่ (ล้นล่างแล้วโดนตัดให้เรียบ)
end, "player", "status", "profile", "person", "account")
regIcon("settings", function(b)
    for i = 0, 7 do                              -- ฟันเฟือง 8 ซี่
        local a = math.rad(i * 45)
        b.crect(0.5 + 0.395 * math.cos(a), 0.5 + 0.395 * math.sin(a), 0.17, 0.2, i * 45 + 90, 0.15)
    end
    b.ring(0.5, 0.5, 0.74, 0.22)                 -- ตัวเฟือง (รูกลางโปร่ง)
end, "gear", "setting", "config", "cog", "options")
regIcon("stats", function(b)
    b.rect(0.08, 0.08, 0.1, 0.84, 0.3)           -- แกนตั้ง
    b.rect(0.08, 0.82, 0.86, 0.1, 0.3)           -- แกนนอน
    b.line(0.3, 0.66, 0.46, 0.46, 0.1)           -- เส้นกราฟ
    b.line(0.46, 0.46, 0.6, 0.58, 0.1)
    b.line(0.6, 0.58, 0.84, 0.24, 0.1)
    b.dot(0.84, 0.24, 0.17)
end, "chart", "statistics", "graph", "bars", "data", "stat")
local function pinGlyph(b)
    b.tri(0.5, 0.685, 0.56, 0.55, "down")        -- ปลายหมุด
    b.ring(0.5, 0.35, 0.66, 0.24)                -- หัวหมุด (รูกลางโปร่ง)
end
regIcon("pin", pinGlyph, "location", "waypoint", "place", "marker")
regIcon("teleport", pinGlyph, "tp", "portal", "warp", "travel")
regIcon("database", function(b)
    b.rect(0.1, 0.06, 0.8, 0.26, 0.5)            -- แผ่นซ้อน 3 ชั้น
    b.rect(0.1, 0.37, 0.8, 0.26, 0.5)
    b.rect(0.1, 0.68, 0.8, 0.26, 0.5)
end, "items", "item", "storage", "stack")
regIcon("sparkle", function(b)
    b.tri(0.5, 0.27, 0.28, 0.54, "up")           -- ดาว 4 แฉกเรียวแหลม
    b.tri(0.5, 0.73, 0.28, 0.54, "down")
    b.tri(0.27, 0.5, 0.54, 0.28, "left")
    b.tri(0.73, 0.5, 0.54, 0.28, "right")
end, "mastery", "magic", "skill", "effects", "shine")
regIcon("fruit", function(b)
    b.dot(0.36, 0.6, 0.52)                       -- ตัวแอปเปิล
    b.dot(0.64, 0.6, 0.52)
    b.rect(0.2, 0.42, 0.6, 0.36, 0.4)
    b.line(0.5, 0.38, 0.56, 0.12, 0.08)          -- ก้าน
    b.crect(0.7, 0.2, 0.24, 0.12, -28, 0.5)      -- ใบ
end, "apple", "devilfruit", "fruits", "df")

-- ไอคอนแบบเส้นสไตล์รูปตัวอย่าง
do
    local function path(b, t, ...)
        local p = { ... }
        for i = 1, #p - 3, 2 do b.line(p[i], p[i + 1], p[i + 2], p[i + 3], t) end
    end
    local function arc(b, cx, cy, r, a0, a1, t)
        local n = math.max(math.ceil((a1 - a0) / 30), 2)
        local px, py
        for i = 0, n do
            local a = math.rad(a0 + (a1 - a0) * i / n)
            local x, y = cx + math.cos(a) * r, cy + math.sin(a) * r
            if px then b.line(px, py, x, y, t) end
            px, py = x, y
        end
    end
    regIcon("component", function(b)
        for _, c in ipairs({ { 0.5, 0.21 }, { 0.21, 0.5 }, { 0.79, 0.5 }, { 0.5, 0.79 } }) do
            local x, y, d = c[1], c[2], 0.16
            path(b, 0.09, x, y - d, x + d, y, x, y + d, x - d, y, x, y - d)
        end
    end, "general")
    regIcon("feather", function(b)
        path(b, 0.09, 0.24, 0.76, 0.24, 0.46, 0.56, 0.12, 0.76, 0.12, 0.88, 0.24, 0.88, 0.44, 0.54, 0.76, 0.24, 0.76)
        path(b, 0.09, 0.1, 0.9, 0.62, 0.38)
    end, "automatic", "auto")
    regIcon("bag", function(b)
        b.box(0.12, 0.1, 0.76, 0.8, 0.09, 0.2)
        path(b, 0.09, 0.14, 0.32, 0.86, 0.32)
        path(b, 0.09, 0.34, 0.48, 0.42, 0.62, 0.58, 0.62, 0.66, 0.48)
    end, "inventory", "shop", "store", "backpack", "items")
    regIcon("fingerprint", function(b)
        arc(b, 0.5, 0.52, 0.42, 160, 350, 0.08)
        arc(b, 0.5, 0.52, 0.27, 180, 380, 0.08)
        path(b, 0.08, 0.23, 0.52, 0.2, 0.74)
        arc(b, 0.5, 0.52, 0.12, 180, 360, 0.08)
        path(b, 0.08, 0.38, 0.52, 0.36, 0.86)
        path(b, 0.08, 0.62, 0.52, 0.66, 0.82)
        path(b, 0.08, 0.5, 0.52, 0.5, 0.93)
    end, "misc", "miscellaneous")
    regIcon("sliders", function(b)
        b.ring(0.24, 0.27, 0.36, 0.1)
        path(b, 0.1, 0.5, 0.27, 0.9, 0.27)
        b.ring(0.76, 0.73, 0.36, 0.1)
        path(b, 0.1, 0.1, 0.73, 0.5, 0.73)
    end)
    regIcon("shrink", function(b)
        path(b, 0.11, 0.92, 0.08, 0.59, 0.41)
        path(b, 0.11, 0.59, 0.13, 0.59, 0.41, 0.87, 0.41)
        path(b, 0.11, 0.08, 0.92, 0.41, 0.59)
        path(b, 0.11, 0.13, 0.59, 0.41, 0.59, 0.41, 0.87)
    end, "collapse")
    local function gearGlyph(b)
        local p = {}
        for i = 0, 7 do
            for _, s in ipairs({ { -15, 0.33 }, { -8, 0.45 }, { 8, 0.45 }, { 15, 0.33 } }) do
                local a = math.rad(i * 45 + s[1])
                p[#p + 1] = 0.5 + math.cos(a) * s[2]
                p[#p + 1] = 0.5 + math.sin(a) * s[2]
            end
        end
        p[#p + 1], p[#p + 2] = p[1], p[2]
        path(b, 0.085, table.unpack(p))
        b.ring(0.5, 0.5, 0.32, 0.085)
    end
    regIcon("settings", gearGlyph, "gear", "setting", "config", "cog", "options")
    local function outlinePin(b)
        arc(b, 0.5, 0.4, 0.33, 148, 392, 0.09)
        path(b, 0.09, 0.22, 0.575, 0.5, 0.93, 0.78, 0.575)
        b.ring(0.5, 0.4, 0.24, 0.085)
    end
    regIcon("pin", outlinePin, "location", "waypoint", "place", "marker")
    regIcon("teleport", outlinePin, "tp", "portal", "warp", "travel")
end

-- จบการลากเมื่อนิ้ว/เมาส์ปล่อย "หรือถูกยกเลิก" (Cancel เกิดบนมือถือเมื่อระบบแย่งนิ้วไปเลื่อนหน้า)
-- เดิมรับแค่ End → ถ้านิ้วถูก Cancel ตัว onEnd ไม่ทำงาน แล้วหน้าจะเลื่อนไม่ได้อีกเลย
local function dragSession(input, onMove, onEnd)
    local finished = false
    local moveConn, endConn, upConn
    local function finish()
        if finished then return end
        finished = true
        if moveConn then moveConn:Disconnect() end
        if endConn then endConn:Disconnect() end
        if upConn then upConn:Disconnect() end
        if onEnd then onEnd() end
    end
    moveConn = UserInputService.InputChanged:Connect(function(i)
        if not isMove(i) then return end
        -- นิ้ว: ตามเฉพาะนิ้วที่เริ่มลาก (นิ้วอื่น เช่นนิ้วที่คุมจอยเดิน จะไม่ดึงหน้าต่าง/สไลเดอร์ให้กระโดด)
        if input.UserInputType == Enum.UserInputType.Touch then
            if i ~= input then return end
        elseif i.UserInputType ~= Enum.UserInputType.MouseMovement then
            return
        end
        onMove(i.Position)
    end)
    endConn = input.Changed:Connect(function()
        local st = input.UserInputState
        if st == Enum.UserInputState.End or st == Enum.UserInputState.Cancel then finish() end
    end)
    -- ตัวสำรอง: ถ้าไม่มีสัญญาณ Changed มา ก็ยังจบได้เมื่อ input เดียวกันถูกปล่อย
    upConn = UserInputService.InputEnded:Connect(function(i)
        if i == input or (i.UserInputType == input.UserInputType and i.UserInputType == Enum.UserInputType.MouseButton1) then
            finish()
        end
    end)
end

-- นับจำนวนการลากสไลเดอร์/สีที่กำลังทำอยู่ ใช้ตรวจว่าหน้าควรเลื่อนได้หรือไม่
local activeDrags = 0

local function bindDrag(area, getScroll, onMove)
    connect(area.InputBegan, function(input)
        if not isPress(input) then return end
        local sc = getScroll and getScroll()
        if sc then sc.ScrollingEnabled = false end
        activeDrags = activeDrags + 1
        onMove(input.Position)
        dragSession(input, onMove, function()
            activeDrags = math.max(0, activeDrags - 1)
            if sc and activeDrags == 0 then sc.ScrollingEnabled = true end
        end)
    end)
end

local function pick(o, ...)
    for i = 1, select("#", ...) do
        local v = o[select(i, ...)]
        if v ~= nil then return v end
    end
    return nil
end

local function A(obj, a, b)
    if a == obj then return b end
    return a
end

local argOrder = {
    Window      = { "Name", "Theme", "Subtitle" },
    Tab         = { "Name", "Image" },
    Section     = { "Name", "Side", "Icon" },
    Label       = { "Text", "Flag" },
    Toggle      = { "Name", "Value", "Callback", "Flag" },
    Button      = { "Name", "Callback", "Icon" },
    Banner      = { "Image", "Height", "Title", "Sub" },
    Slider      = { "Name", "Value", "Callback", "Flag", "Location", "LocationFlag", "UnloadValue", "UnloadFunc", "Min", "Max", "Decimals" },
    Dropdown    = { "Name", "Value", "Callback", "Flag", "Location", "LocationFlag", "UnloadValue", "UnloadFunc", "List" },
    Textbox     = { "Name", "Value", "Callback", "Flag" },
    Keybind     = { "Name", "Value", "Callback", "Flag" },
    Colorpicker = { "Name", "Value", "Callback", "Flag" },
}

local function resolve(kind, first, ...)
    if type(first) == "table" then return first end
    local o = {}
    local map = argOrder[kind]
    local args = table.pack(first, ...)
    for i = 1, args.n do
        if map[i] ~= nil and args[i] ~= nil then o[map[i]] = args[i] end
    end
    return o
end

local function commit(o, value)
    if o.Flag then library.flags[o.Flag] = value end
    if o.Location and o.LocationFlag then o.Location[o.LocationFlag] = value end
end

local function register(o, obj)
    if o.Flag then library.elements[o.Flag] = obj end
end

local function spawnCallback(fn, ...)
    if type(fn) == "function" then task.spawn(fn, ...) end
end

local function mountGui(gui)
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.DisplayOrder = 999
    if syn and syn.protect_gui then pcall(syn.protect_gui, gui) end
    local ok = false
    if gethui then
        ok = pcall(function() gui.Parent = gethui() end)
    end
    if not ok or not gui.Parent then
        ok = pcall(function() gui.Parent = CoreGui end)
    end
    if not ok or not gui.Parent then
        gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    end
end

-- ===================== ภาษา (ไทย / English) =====================
--   library.SetLanguage("th" | "en")
--   แปลเมนูของคุณเอง: library.AddTranslations({ ["Auto Farm"] = "ออโต้ฟาร์ม" })
do
    -- ไม่จำภาษาข้ามรอบ : รันใหม่ใช้ configuration.language (อังกฤษ) เสมอ
    local dict, chosen = {}, nil

    function library.GetLanguage()
        return chosen or library.configuration.language or "en"
    end
    function library.T(text)
        local entry = dict[text]
        return entry and entry[library.GetLanguage()] or text
    end
    function library.AddTranslations(a, b)
        for en, th in pairs((a == library) and b or a) do
            local entry = { en = en, th = th }
            dict[en], dict[th] = entry, entry
        end
    end

    local function textProp(inst)
        if inst:IsA("TextBox") then return "PlaceholderText" end   -- ไม่แตะข้อความที่ผู้ใช้พิมพ์
        if inst:IsA("TextLabel") or inst:IsA("TextButton") then return "Text" end
        return nil
    end
    local function apply(inst)
        local prop = textProp(inst)
        if not prop then return end
        local now = inst[prop]
        local want = library.T(now)
        if want ~= now then inst[prop] = want end
    end
    local function watch(inst)
        local prop = textProp(inst)
        if not prop or inst:GetAttribute("i18n") then return end
        inst:SetAttribute("i18n", true)
        apply(inst)
        inst:GetPropertyChangedSignal(prop):Connect(function() apply(inst) end)
    end
    function library._i18nWatch(gui)
        gui.DescendantAdded:Connect(watch)
        for _, d in ipairs(gui:GetDescendants()) do watch(d) end
    end
    function library.SetLanguage(a, b)
        local v = (a == library) and b or a
        if v ~= "th" and v ~= "en" then return false end
        chosen = v
        if library.gui then
            for _, d in ipairs(library.gui:GetDescendants()) do apply(d) end
        end
        return true
    end

    library.AddTranslations({
        ["Tab layout"] = "รูปแบบแท็บ", ["Top"] = "บน", ["Side"] = "ข้าง",
        ["Theme"] = "ธีม", ["Seasonal themes"] = "ธีมตามฤดูกาล",
        ["Tap a card to change the mood"] = "แตะการ์ดเพื่อเปลี่ยนบรรยากาศ",
        ["‹ Back"] = "‹ กลับ", ["Effects: On"] = "เอฟเฟกต์: เปิด", ["Effects: Off"] = "เอฟเฟกต์: ปิด",
        ["✓ In use"] = "✓ กำลังใช้", ["Use"] = "กดใช้",
        ["Default"] = "ดั้งเดิม", ["Christmas"] = "คริสต์มาส", ["New Year"] = "ปีใหม่",
        ["Valentine"] = "วาเลนไทน์", ["Sakura"] = "ซากุระ", ["Songkran"] = "สงกรานต์",
        ["Loy Krathong"] = "ลอยกระทง", ["Halloween"] = "ฮาโลวีน", ["Autumn"] = "ใบไม้ร่วง",
        ["Search"] = "ค้นหา", ["Search..."] = "ค้นหา...", ["Search options..."] = "ค้นหาตัวเลือก...",
        ["No results"] = "ไม่พบผลลัพธ์", ["Hours"] = "ชม.", ["Minutes"] = "นาที", ["Seconds"] = "วิ",
        ["Initializing"] = "กำลังเริ่มต้น", ["Loading modules"] = "กำลังโหลดโมดูล",
        ["Building interface"] = "กำลังสร้างหน้าจอ", ["Ready"] = "พร้อมใช้งาน",
        ["UI hidden. Press %s to open it again."] = "ซ่อน UI แล้ว กด %s เพื่อเปิดอีกครั้ง",
        ["Cannot write files here"] = "executor ไม่รองรับ writefile",
        ["Cannot read files here"] = "executor ไม่รองรับ readfile",
        ["Config file not found"] = "ไม่พบไฟล์คอนฟิก", ["Invalid JSON"] = "JSON ไม่ถูกต้อง", ["Done"] = "สำเร็จ",
    })
end

local function ensureGui()
    if library.gui and library.gui.Parent then return library.gui end
    local gui = Instance.new("ScreenGui")
    gui.Name = "MapoUI"
    mountGui(gui)
    library.gui = gui
    library._i18nWatch(gui)

    local holder = new("Frame", {
        Name = "Notifications",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -16, 1, -16),
        Size = UDim2.new(0, 280, 1, -32),
        Parent = gui,
    })
    listLayout(holder, 8, nil, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Bottom)
    library.notifyHolder = holder
    library.notifyScale = new("UIScale", { Scale = 1, Parent = holder })
    return gui
end

-- ===== ระบบเสียง =====
local soundCache = {}

local function asList(v)
    if type(v) == "table" then return v end
    if type(v) == "string" and v ~= "" then return { v } end
    return {}
end

-- true = โหลดได้, false = โหลดไม่ได้, nil = ตรวจไม่ได้ (เช่น executor ไม่รองรับ PreloadAsync)
local function probeSound(id)
    local ok, loaded = pcall(function()
        local s = Instance.new("Sound")
        s.SoundId = id
        s.Volume = 0
        s.Parent = ensureGui()
        Debris:AddItem(s, 15)
        ContentProvider:PreloadAsync({ s })
        local good = s.IsLoaded and s.TimeLength > 0
        s:Destroy()
        return good
    end)
    if not ok then return nil end
    return loaded
end

-- คืน id ที่ใช้งานได้ (nil ถ้ายังตรวจไม่เสร็จ) และเริ่มตรวจเบื้องหลังครั้งแรกครั้งเดียว
local function sourceFor(key)
    local st = soundCache[key]
    if st then return st.id end
    st = { id = nil }
    soundCache[key] = st
    task.spawn(function()
        local list = asList(key)
        for _, id in ipairs(list) do
            if probeSound(id) ~= false then
                st.id = id
                return
            end
        end
        if #list > 0 then
            warn("[QuickX Hub] โหลดเสียงไม่สำเร็จ — ใส่ rbxassetid ของเสียงที่ใช้ได้ใน library.configuration.sounds.base")
        end
    end)
    return nil
end

function library.PreloadSounds()
    local cfg = library.configuration.sounds
    if type(cfg) ~= "table" or cfg.enabled == false then return end
    sourceFor(cfg.base)
    for _, ev in pairs(cfg.events or {}) do
        if ev.id then sourceFor(ev.id) end
    end
end

-- เปลี่ยนเสียงพื้นฐานทั้ง UI ตอนรันสคริปต์: library.SetSound("rbxassetid://ไอดีเสียง")
function library.SetSound(id)
    local cfg = library.configuration.sounds
    if type(cfg) ~= "table" then return end
    if type(id) == "number" then id = "rbxassetid://" .. id end
    if type(id) == "string" and id ~= "" then
        cfg.base = { id }
        sourceFor(cfg.base)
    end
end

-- library.PlaySound("open" | "close")   (เหลือแค่เสียงเปิด/ปิด UI)
function library.PlaySound(a, b)
    local cfg = library.configuration.sounds
    if type(cfg) ~= "table" or cfg.enabled == false then return end
    local ev = cfg.events and cfg.events[A(library, a, b)]
    if not ev then return end
    local gui = library.gui
    if not gui or not gui.Parent then return end
    local id = sourceFor(ev.id or cfg.base)
    if not id then return end
    pcall(function()
        local s = Instance.new("Sound")
        s.SoundId = id
        s.Volume = math.clamp((tonumber(ev.volume) or 0.5) * (tonumber(cfg.volume) or 1), 0, 10)
        s.PlaybackSpeed = tonumber(ev.speed) or 1
        s.Parent = gui
        s:Play()
        Debris:AddItem(s, 5)
    end)
end

-- โลโก้สามเหลี่ยมน้ำเงินเรืองแสง (แบบในรูปตัวอย่าง) วาดด้วยโค้ดล้วน ๆ ไม่ต้องใช้รูปจาก Roblox
-- ใช้เมื่อ logo = "triangle"  ตำแหน่ง/ขนาดทุกอย่างเป็นสัดส่วนของกรอบ จึงย่อขยายตามขนาดปุ่มได้
-- ข้อความเล็ก ๆ ด้านล่างโลโก้: library.configuration.logoText (ค่าเริ่มต้น "V2", ใส่ "" ถ้าไม่เอา)
local function makeTriangleLogo(parent, size)
    local th = math.max(1, size * 0.04)               -- ความหนาเส้น (พิกเซล) เทียบกับขนาดโลโก้
    local bright = Color3.fromRGB(150, 196, 255)      -- สีเส้นสว่างตรงกลาง (ขอบเรืองใช้สีธีม)

    local f = new("Frame", {
        Name = "TriangleLogo",
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Size = UDim2.fromOffset(size, size),
        Parent = parent,
    })
    new("UICorner", { CornerRadius = UDim.new(0.22, 0), Parent = f })
    -- พื้นหลังดำน้ำเงินเข้ม ไล่เป็นแสงน้ำเงินด้านล่าง
    new("UIGradient", {
        Rotation = 90,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(1, 3, 12)),
            ColorSequenceKeypoint.new(0.6, Color3.fromRGB(2, 8, 30)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 40, 140)),
        }),
        Parent = f,
    })

    -- วงแหวนด้านหลัง (วงนอกจาง ๆ ให้ดูเรืองแสง + วงในคม)
    local function ring(d, cy, thick, transp)
        local r = new("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, cy),
            Size = UDim2.fromScale(d, d),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Parent = f,
        })
        new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = r })
        return accent(new("UIStroke", {
            Thickness = thick,
            Transparency = transp,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Parent = r,
        }), "Color")
    end
    ring(0.76, 0.47, th * 2.4, 0.82)
    local core = ring(0.64, 0.47, th, 0.15)

    -- เส้นตรงปลายมน + ขอบเรือง (พิกัดเป็นสัดส่วนของกรอบ)
    local function line(x1, y1, x2, y2, t)
        local dx, dy = x2 - x1, y2 - y1
        local seg = new("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale((x1 + x2) / 2, (y1 + y2) / 2),
            Size = UDim2.new(math.sqrt(dx * dx + dy * dy), 0, 0, t),
            Rotation = math.deg(math.atan2(dy, dx)),
            BackgroundColor3 = bright,
            BorderSizePixel = 0,
            Parent = f,
        })
        new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = seg })
        accent(new("UIStroke", {
            Thickness = t * 1.7,
            Transparency = 0.55,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Parent = seg,
        }), "Color")
        return seg
    end
    -- สามเหลี่ยมหัวกลับ (มุมทั้งสามยื่นเลยวงแหวนออกมานิดหน่อย)
    line(0.2, 0.25, 0.8, 0.25, th * 1.2)
    line(0.8, 0.25, 0.5, 0.79, th * 1.2)
    line(0.5, 0.79, 0.2, 0.25, th * 1.2)
    -- ตัว V ข้างใน (เส้นหนากว่า เป็นจุดเด่นของโลโก้)
    line(0.35, 0.36, 0.5, 0.64, th * 1.7)
    line(0.5, 0.64, 0.65, 0.36, th * 1.7)
    -- จุดแสงสว่างที่ปลาย V
    local spot = new("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.68),
        Size = UDim2.fromScale(0.09, 0.09),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
        Parent = f,
    })
    new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = spot })
    accent(new("UIStroke", {
        Thickness = th * 2.2,
        Transparency = 0.5,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = spot,
    }), "Color")

    local txt = library.configuration.logoText
    if txt == nil then txt = "V2" end
    txt = tostring(txt)
    if txt ~= "" then
        textOf(f, {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.91),
            Size = UDim2.fromScale(0.4, 0.13),
            Text = txt,
            Font = Enum.Font.GothamBlack,
            TextScaled = true,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextColor3 = bright,
        })
    end

    -- วงแหวนหายใจ (เรืองขึ้น-จางลงช้า ๆ) ปิดได้ที่ effects.borderFlow
    if fxOn("borderFlow") then
        TweenService:Create(core, TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Transparency = 0.7 }):Play()
    end
    return f
end

local function makeLogo(parent, size, image, letter)
    if type(image) == "string" and (string.lower(image) == "triangle" or string.lower(image) == "v2") then
        return makeTriangleLogo(parent, size)
    end
    if image then
        return new("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(size, size),
            Image = assetUrl(image),
            Parent = parent,
        })
    end
    local f = new("Frame", {
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
        Size = UDim2.fromOffset(size, size),
        Parent = parent,
    })
    -- ใช้สัดส่วน (scale) ทั้งหมด เพื่อให้โลโก้ย่อ/ขยายตามขนาดที่ตั้งทีหลังได้ (เช่นปุ่มมือถือ)
    new("UICorner", { CornerRadius = UDim.new(0.3, 0), Parent = f })
    new("UIGradient", {
        Rotation = 45,
        Color = ColorSequence.new(Color3.fromRGB(120, 170, 255), Color3.fromRGB(20, 50, 210)),
        Parent = f,
    })
    new("UIPadding", {
        PaddingLeft = UDim.new(0.17, 0), PaddingRight = UDim.new(0.17, 0),
        PaddingTop = UDim.new(0.17, 0), PaddingBottom = UDim.new(0.17, 0),
        Parent = f,
    })
    textOf(f, {
        Size = UDim2.fromScale(1, 1),
        Text = letter or "H",
        Font = Enum.Font.GothamBlack,
        TextScaled = true,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextColor3 = Color3.new(1, 1, 1),
    })
    return f
end

-- Small blue gear: round body + 6 teeth + a hole in the middle. d = body size, bg = color shown inside the hole.
local function makeGear(parent, cx, cy, d, bg)
    local tooth = d * 0.24
    local full = d + tooth * 2
    local gear = new("Frame", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(cx, cy),
        Size = UDim2.fromOffset(full, full),
        Parent = parent,
    })
    for _, rot in ipairs({ 0, 60, 120 }) do
        local bar = new("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(full, d * 0.32),
            Rotation = rot,
            BorderSizePixel = 0,
            Parent = gear,
        })
        accent(bar, "BackgroundColor3")
    end
    local body = new("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(d, d),
        BorderSizePixel = 0,
        Parent = gear,
    })
    accent(body, "BackgroundColor3")
    new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = body })
    local hole = new("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(d * 0.42, d * 0.42),
        BackgroundColor3 = bg,
        BorderSizePixel = 0,
        Parent = gear,
    })
    new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = hole })
    return gear
end

function library.Notify(a, b, c, d)
    local o
    if a == library then a, b, c = b, c, d end
    if type(a) == "table" then
        o = a
    else
        o = { Title = a, Text = b, Duration = c }
    end
    ensureGui()
    local duration = tonumber(o.Duration) or 4

    -- wrap = ช่องใน layout (ใช้ยุบความสูงตอนหายไป) / toast = ตัวการ์ดที่เลื่อนเข้า-ออก
    local wrap = new("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = library.notifyHolder,
    })
    local toast = new("CanvasGroup", {
        BackgroundColor3 = colors.window,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(70, 0),
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        GroupTransparency = 1,
        Parent = wrap,
    })
    round(toast, 9)
    accent(outline(toast, colors.accent, 1.5), "Color")
    padding(toast, 12, 10)
    listLayout(toast, 3)
    accent(textOf(toast, {
        Text = tostring(o.Title or library.configuration.name or "QuickX Hub"),
        Size = UDim2.new(1, 0, 0, 18),
        Font = Enum.Font.GothamBold,
        TextSize = 14,
        LayoutOrder = 1,
    }), "TextColor3")
    if o.Text then
        textOf(toast, {
            Text = tostring(o.Text),
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            TextWrapped = true,
            TextTruncate = Enum.TextTruncate.None,
            TextSize = 13,
            TextColor3 = colors.subtext,
            LayoutOrder = 2,
        })
    end

    -- แถบเวลาที่ค่อย ๆ หดลงตามระยะเวลาแจ้งเตือน
    local barTrack = new("Frame", {
        BackgroundColor3 = colors.line,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 3),
        LayoutOrder = 3,
        Parent = toast,
    })
    round(barTrack, 2)
    local bar = new("Frame", { BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), Parent = barTrack })
    accent(bar, "BackgroundColor3")
    round(bar, 2)

    tween(toast, { GroupTransparency = 0 }, 0.28, Enum.EasingStyle.Quad)
    tween(toast, { Position = UDim2.fromOffset(0, 0) }, 0.45, Enum.EasingStyle.Quint)
    tween(bar, { Size = UDim2.fromScale(0, 1) }, duration, Enum.EasingStyle.Linear)

    task.delay(duration, function()
        if not wrap.Parent or not library.gui then return end
        if toast.Parent then
            tween(toast, { GroupTransparency = 1, Position = UDim2.fromOffset(70, 0) }, 0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            task.wait(0.3)
        end
        if not wrap.Parent or not library.gui then return end
        -- ยุบความสูงช่องของการ์ด เพื่อให้การ์ดอื่นเลื่อนลงมาแทนอย่างนุ่มนวล
        local k = (library.notifyScale and library.notifyScale.Scale) or 1
        local h = wrap.AbsoluteSize.Y / math.max(k, 0.05)
        wrap.AutomaticSize = Enum.AutomaticSize.None
        wrap.ClipsDescendants = true
        wrap.Size = UDim2.new(1, 0, 0, h)
        tween(wrap, { Size = UDim2.new(1, 0, 0, 0) }, 0.22, Enum.EasingStyle.Quint)
        task.wait(0.24)
        wrap:Destroy()
    end)
    return toast
end
library.Notification = library.Notify

local function encode(kind, v)
    if kind == "Colorpicker" then
        return { v.R, v.G, v.B }
    elseif kind == "Keybind" then
        return v and v.Name or "None"
    end
    return v
end

local function decode(kind, v)
    if kind == "Colorpicker" then
        if type(v) == "table" and v[1] and v[2] and v[3] then
            return Color3.new(v[1], v[2], v[3])
        end
        return nil
    elseif kind == "Keybind" then
        if v == nil or v == "None" then return nil end
        local ok, key = pcall(function() return Enum.KeyCode[v] end)
        return ok and key or nil
    end
    return v
end

function library.GetConfigJSON()
    local data = {}
    for flag, obj in pairs(library.elements) do
        if obj.Get and obj.Type ~= "Button" and obj.Type ~= "Label" then
            data[flag] = encode(obj.Type, obj.Get())
        end
    end
    return HttpService:JSONEncode(data)
end

function library.LoadConfigJSON(a, b)
    local json = (a == library) and b or a
    local ok, data = pcall(HttpService.JSONDecode, HttpService, json)
    if not ok or type(data) ~= "table" then return false, "JSON ไม่ถูกต้อง" end
    for flag, v in pairs(data) do
        local obj = library.elements[flag]
        if obj and obj.Set and obj.Type ~= "Button" and obj.Type ~= "Label" then
            local value = decode(obj.Type, v)
            if value ~= nil or obj.Type == "Keybind" then
                pcall(obj.Set, obj, value)
            end
        end
    end
    return true
end

local function configPath(name)
    return library.WorkspaceName .. "/" .. tostring(name) .. ".json"
end

function library.SaveConfig(a, b)
    local name = (a == library) and b or a
    if not writefile then return false, "executor ไม่รองรับ writefile" end
    if makefolder and isfolder and not isfolder(library.WorkspaceName) then
        pcall(makefolder, library.WorkspaceName)
    end
    return pcall(writefile, configPath(name), library.GetConfigJSON())
end

function library.LoadConfig(a, b)
    local name = (a == library) and b or a
    if not (readfile and isfile) then return false, "executor ไม่รองรับ readfile" end
    local path = configPath(name)
    if not isfile(path) then return false, "ไม่พบไฟล์คอนฟิก" end
    return library.LoadConfigJSON(readfile(path))
end

function library.ListConfigs()
    local out = {}
    if listfiles and isfolder and isfolder(library.WorkspaceName) then
        local ok, files = pcall(listfiles, library.WorkspaceName)
        if ok then
            for _, f in ipairs(files) do
                local n = string.match(f, "([^/\\]+)%.json$")
                if n then table.insert(out, n) end
            end
        end
    end
    return out
end

-- ===================== การ์ดรายละเอียดของแต่ละฟังก์ชัน =====================
-- เมาส์ชี้ค้าง / นิ้วกดค้างครบ 3 วินาที → การ์ดดำ-ขาวเลื่อนออกมาข้างแถวนั้นแบบนุ่ม ๆ
-- เก็บกลับเมื่อ: เมาส์ออกจากแถว / กด / เลื่อนหน้า / ย้ายหน้าต่าง / เปลี่ยนแท็บ / ย่อหรือซ่อน UI
-- ข้อความในการ์ด = Tooltip ของฟังก์ชันนั้น (หรือ Details / Info) ถ้าไม่ใส่จะใช้ Sub / Description ที่ใส่ไว้
--   section:AddToggle({ Name = "Auto Farm", Tooltip = "Fights nearby enemies for you." })
-- ปรับเวลา: library.configuration.tooltip.delay = 3     ปิดทั้งหมด: library.configuration.tooltip.enabled = false
local TIP_W, TIP_PAD = 224, 12                     -- หน่วยตอนออกแบบ (ก่อนซูม)
local TIP_BODY = Color3.fromRGB(198, 200, 208)
local tipUI, tipOwner, tipBeat, tipToken = nil, nil, nil, 0

local function tipCfg()
    local c = library.configuration.tooltip
    if type(c) ~= "table" then return true, 3 end
    return c.enabled ~= false, math.max(tonumber(c.delay) or 3, 0.2)
end

-- แถวนี้ยังอยู่ให้เห็นไหม (หน้าต่างเปิดอยู่ ไม่ได้ย่อ ไม่ได้อยู่ในแท็บ/ส่วนที่ซ่อนไว้)
local function tipRowAlive(row)
    local gui = library.gui
    local win = library.window
    if not gui or not row.Parent or not win or not win.Visible or win.Minimized then return false end
    local inst = row
    while inst and inst ~= gui do
        if inst:IsA("GuiObject") and not inst.Visible then return false end
        inst = inst.Parent
    end
    return inst == gui
end

local function getTipUI()
    if tipUI and tipUI.holder.Parent then return tipUI end
    local gui = ensureGui()
    local WHITE = Color3.new(1, 1, 1)
    -- holder = กรอบตำแหน่ง (หน่วยพิกเซลจริง) / card = ตัวการ์ด (จางเข้า + เด้ง) / content = ข้อความ (หน่วยออกแบบ + ซูมตามหน้าต่าง)
    local holder = new("Frame", {
        Name = "DetailCard", BackgroundTransparency = 1, Visible = false, ZIndex = 90,
        Size = UDim2.fromOffset(TIP_W, 40), Parent = gui,
    })
    local card = new("CanvasGroup", {
        BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, GroupTransparency = 1,
        Size = UDim2.fromScale(1, 1), Parent = holder,
    })
    local corner = new("UICorner", { CornerRadius = UDim.new(0, 9), Parent = card })
    outline(card, WHITE, 1, 0.78)
    local pop = new("UIScale", { Scale = 1, Parent = card })
    local content = new("Frame", {
        BackgroundTransparency = 1, Size = UDim2.fromOffset(TIP_W, 40), Parent = card,
    })
    local cscale = new("UIScale", { Scale = 1, Parent = content })
    local bar = new("Frame", {
        BackgroundColor3 = WHITE, BorderSizePixel = 0,
        Position = UDim2.fromOffset(0, 9), Size = UDim2.new(0, 2, 1, -18), Parent = content,
    })
    round(bar, 1)
    local textW = -(TIP_PAD * 2 + 2)
    local title = textOf(content, {
        Name = "Title", Position = UDim2.fromOffset(TIP_PAD + 2, 9), Size = UDim2.new(1, textW, 0, 16),
        Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = WHITE,
    })
    local body = textOf(content, {
        Name = "Body", Position = UDim2.fromOffset(TIP_PAD + 2, 27), Size = UDim2.new(1, textW, 0, 14),
        Font = FONT_SEMI, TextSize = 11, TextColor3 = TIP_BODY,
        TextWrapped = true, TextTruncate = Enum.TextTruncate.None, TextYAlignment = Enum.TextYAlignment.Top,
    })
    tipUI = {
        holder = holder, card = card, corner = corner, pop = pop, content = content,
        cscale = cscale, bar = bar, title = title, body = body, dir = 1, homeX = 0, homeY = 0, s = 1,
    }
    return tipUI
end

-- เก็บการ์ดกลับ: เลื่อนกลับเข้าหาแถวนิดหนึ่งแล้วจางหาย
local function hideTip(instant)
    tipToken = tipToken + 1
    local my = tipToken
    tipOwner = nil
    if tipBeat then tipBeat:Disconnect() tipBeat = nil end
    local ui = tipUI
    if not ui or not ui.holder.Parent or not ui.holder.Visible then return end
    if instant then
        ui.holder.Visible = false
        return
    end
    tween(ui.card, { GroupTransparency = 1 }, 0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    tween(ui.pop, { Scale = 0.96 }, 0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    tween(ui.holder, { Position = UDim2.fromOffset(ui.homeX, ui.homeY - ui.dir * 8 * ui.s) }, 0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
    task.delay(0.2, function()
        if tipToken == my and ui.holder.Parent then ui.holder.Visible = false end
    end)
end
function library.HideTip() hideTip() end

-- โชว์การ์ดข้างแถว (ใต้แถว ถ้าที่ว่างด้านล่างไม่พอจะขึ้นไปอยู่เหนือแถว) คืนค่าเลขรอบที่โชว์
local function showTip(row, data)
    local enabled = tipCfg()
    if not enabled or not tipRowAlive(row) then return nil end
    local ui = getTipUI()
    local gui = library.gui
    local win = library.window

    local gs = gui.AbsoluteSize
    if gs.X < 50 or gs.Y < 50 then
        local cam = Workspace.CurrentCamera
        gs = cam and cam.ViewportSize or Vector2.new(1280, 720)
    end
    local gp = gui.AbsolutePosition
    local s = math.clamp(tonumber(win.fit) or 1, 0.8, 3)
    if TIP_W * s > gs.X - 16 then s = (gs.X - 16) / TIP_W end

    -- ใส่ข้อความ แล้ววัดความสูงของเนื้อหาตามความกว้างที่ตัดบรรทัด
    local bodyW = TIP_W - (TIP_PAD * 2 + 2)
    ui.title.Text = data.name
    ui.body.Text = data.text
    local okh, sz = pcall(function()
        return TextService:GetTextSize(data.text, 11, FONT_SEMI, Vector2.new(bodyW, 10000))
    end)
    local bodyH = math.max(math.ceil((okh and sz and sz.Y) or 14), 13)
    local h = 27 + bodyH + 11
    ui.body.Size = UDim2.new(1, -(TIP_PAD * 2 + 2), 0, bodyH)
    ui.content.Size = UDim2.fromOffset(TIP_W, h)
    ui.cscale.Scale = s
    ui.corner.CornerRadius = UDim.new(0, 9 * s)
    local cw, ch = TIP_W * s, h * s
    ui.holder.Size = UDim2.fromOffset(cw, ch)

    -- ตำแหน่ง: ชิดซ้ายของแถว ไม่ล้นจอ
    local rp, rs = row.AbsolutePosition, row.AbsoluteSize
    local gap = 7 * s
    local rowTop, rowBottom = rp.Y - gp.Y, rp.Y - gp.Y + rs.Y
    local x = math.clamp(rp.X - gp.X, 8, math.max(gs.X - cw - 8, 8))
    local below = rowBottom + gap + ch <= gs.Y - 8
    local dir = below and 1 or -1
    local y = below and (rowBottom + gap) or (rowTop - gap)
    ui.dir, ui.homeX, ui.homeY, ui.s = dir, x, y, s

    tipToken = tipToken + 1
    local my = tipToken
    tipOwner = row
    if tipBeat then tipBeat:Disconnect() tipBeat = nil end

    -- เริ่มจากแนบแถว (เล็กลงนิด + โปร่งใส) แล้วเลื่อนออกมา / ตัวหนังสือจางเข้าตามมาทีละบรรทัด / เส้นขาวด้านซ้ายยืดลง
    ui.holder.AnchorPoint = Vector2.new(0, below and 0 or 1)
    ui.card.AnchorPoint = Vector2.new(0, below and 0 or 1)
    ui.card.Position = UDim2.fromScale(0, below and 0 or 1)
    ui.holder.Position = UDim2.fromOffset(x, y - dir * 16 * s)
    ui.card.GroupTransparency = 1
    ui.pop.Scale = 0.93
    ui.title.TextTransparency = 1
    ui.body.TextTransparency = 1
    ui.bar.Size = UDim2.new(0, 2, 0, 0)
    ui.holder.Visible = true
    tween(ui.holder, { Position = UDim2.fromOffset(x, y) }, 0.45, Enum.EasingStyle.Quint)
    tween(ui.card, { GroupTransparency = 0 }, 0.3, Enum.EasingStyle.Quad)
    tween(ui.pop, { Scale = 1 }, 0.5, Enum.EasingStyle.Back)
    tween(ui.bar, { Size = UDim2.new(0, 2, 1, -18) }, 0.5, Enum.EasingStyle.Quint)
    task.delay(0.06, function()
        if tipToken == my then tween(ui.title, { TextTransparency = 0 }, 0.28, Enum.EasingStyle.Quad) end
    end)
    task.delay(0.12, function()
        if tipToken == my then tween(ui.body, { TextTransparency = 0 }, 0.3, Enum.EasingStyle.Quad) end
    end)

    -- แถวขยับ (เลื่อนหน้า / ลากหน้าต่าง) หรือถูกซ่อน → เก็บการ์ด
    local lastPos = row.AbsolutePosition
    tipBeat = RunService.Heartbeat:Connect(function()
        if tipToken ~= my then return end
        if not tipRowAlive(row) or (row.AbsolutePosition - lastPos).Magnitude > 1.5 then
            hideTip()
        end
    end)
    return my
end

-- ผูกการ์ดเข้ากับแถวของฟังก์ชัน  text = Tooltip / Details / Info ถ้าไม่มีใช้ Sub / Description
local function tipAttach(row, o, name, sub)
    local text = pick(o, "Tooltip", "ToolTip", "Details", "Detail", "Info", "Help", "Hint")
    if text == nil or tostring(text) == "" then text = sub end
    if text == nil then return end
    text = tostring(text)
    if text == "" then return end
    local data = { name = tostring(name or ""), text = text }

    -- เมาส์: ชี้ค้างครบเวลา (ขยับไปบนปุ่ม/ช่องข้างในแถวไม่นับว่าออก)
    local hovering, dismissed, timerToken, leaveToken, holdToken = false, false, 0, 0, 0
    fxRaw(row, function(on)
        if UserInputService:GetLastInputType() == Enum.UserInputType.Touch then return end
        leaveToken = leaveToken + 1
        if on then
            if hovering then return end
            hovering = true
            local enabled, delay = tipCfg()
            if not enabled then return end
            timerToken = timerToken + 1
            local my = timerToken
            task.delay(delay, function()
                if timerToken == my and hovering and not dismissed then showTip(row, data) end
            end)
        else
            local lt = leaveToken
            task.delay(0.12, function()
                if leaveToken ~= lt then return end
                hovering, dismissed = false, false
                timerToken = timerToken + 1
                if tipOwner == row then hideTip() end
            end)
        end
    end)

    connect(row.InputBegan, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            -- กดแล้ว = กำลังใช้งานอยู่ ไม่ต้องโชว์ จนกว่าจะเอาเมาส์ออกแล้วชี้ใหม่
            dismissed = true
            timerToken = timerToken + 1
            if tipOwner == row then hideTip() end
        elseif input.UserInputType == Enum.UserInputType.Touch then
            -- นิ้ว: กดค้างครบเวลาโดยไม่เลื่อนนิ้ว
            local enabled, delay = tipCfg()
            if not enabled then return end
            holdToken = holdToken + 1
            local my = holdToken
            local start = input.Position
            local shownTok, locked = nil, false
            task.delay(delay, function()
                if holdToken ~= my then return end
                local st = input.UserInputState
                if st == Enum.UserInputState.End or st == Enum.UserInputState.Cancel then return end
                if (input.Position - start).Magnitude > 14 then return end
                shownTok = showTip(row, data)
                -- ปล่อยนิ้วหลังอ่านการ์ดแล้ว จะไม่ไปกดปุ่มโดยไม่ตั้งใจ
                if shownTok and row:IsA("GuiButton") then
                    locked = pcall(function() row.Interactable = false end)
                    task.delay(8, function()
                        if locked then pcall(function() row.Interactable = true end) end
                    end)
                end
            end)
            local c
            c = input.Changed:Connect(function()
                local st = input.UserInputState
                if st ~= Enum.UserInputState.End and st ~= Enum.UserInputState.Cancel then return end
                if c then c:Disconnect() c = nil end
                holdToken = holdToken + 1
                local tok = shownTok
                if locked then
                    task.delay(0.25, function() pcall(function() row.Interactable = true end) end)
                end
                -- ปล่อยนิ้วแล้ว ให้การ์ดค้างอีกแป๊บให้อ่านจบ ค่อยเก็บ
                if tok then
                    task.delay(2.4, function()
                        if tipToken == tok then hideTip() end
                    end)
                end
            end)
        end
    end)
end

local Window, Tab, Section = {}, {}, {}
Window.__index, Tab.__index, Section.__index = Window, Tab, Section

-- plain = true  -> no visible background (toggle rows sit directly on the section panel)
local function newRow(height, clickable, plain)
    local row = Instance.new(clickable and "TextButton" or "Frame")
    row.BackgroundColor3 = colors.row
    if plain then row.BackgroundTransparency = 1 else applyTrans("row", row) end
    row.BorderSizePixel = 0
    row.Size = UDim2.new(1, 0, 0, height)
    if clickable then
        row.Text = ""
        row.AutoButtonColor = false
        if plain then
            connect(row.MouseEnter, function() tween(row, { BackgroundTransparency = 0.6 }, 0.12) end)
            connect(row.MouseLeave, function() tween(row, { BackgroundTransparency = 1 }, 0.12) end)
        else
            connect(row.MouseEnter, function() tween(row, { BackgroundColor3 = colors.rowHover }, 0.12) end)
            connect(row.MouseLeave, function() tween(row, { BackgroundColor3 = colors.row }, 0.12) end)
        end
    end
    round(row, 3)
    fxAttach(row, clickable)
    return row
end

local function titleBlock(parent, name, sub, x, rightPad, align, topY, subSize)
    align = align or Enum.TextXAlignment.Left
    local holder = new("Frame", {
        BackgroundTransparency = 1,
        AnchorPoint = topY and Vector2.new(0, 0) or Vector2.new(0, 0.5),
        Position = topY and UDim2.new(0, x, 0, topY) or UDim2.new(0, x, 0.5, 0),
        Size = UDim2.new(1, -(x + rightPad), 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = parent,
    })
    listLayout(holder, 0, nil, (align == Enum.TextXAlignment.Center) and Enum.HorizontalAlignment.Center or Enum.HorizontalAlignment.Left)
    -- name = bold white, second line = slightly smaller and a little dimmer (same as the reference)
    local n = textOf(holder, { Text = name, Size = UDim2.new(1, 0, 0, 14), LayoutOrder = 1, TextXAlignment = align, Font = Enum.Font.GothamBold, TextSize = UI.rowText })
    local s
    if sub and sub ~= "" then
        s = textOf(holder, {
            Text = tostring(sub), Size = UDim2.new(1, 0, 0, 13), TextSize = subSize or UI.textSub,
            Font = Enum.Font.GothamBold, TextColor3 = colors.sub, LayoutOrder = 2, TextXAlignment = align,
        })
    end
    return holder, n, s
end

-- ===== ไอคอนหน้าแถวฟังก์ชัน (Toggle / Button / Slider / Dropdown / Textbox / Keybind / Colorpicker) =====
-- iconTile = กรอบสี่เหลี่ยมมนเล็ก ๆ (โทนเดียวกับกล่องติ๊กของ Toggle) + ไอคอนอยู่ตรงกลาง
--   ชี้ที่แถว → ขอบกรอบ + ไอคอนเปลี่ยนเป็นสีธีม และไอคอนเด้งนิด ๆ ; ฟังก์ชันที่เปิดอยู่ (Toggle เปิด / Dropdown กางอยู่) ไอคอนค้างสีธีมไว้
--   ใช้ได้กับ Icon ทุกแบบ: ชื่อไอคอน / id / รูปในแมพ / โมเดลในแมพ / ฟังก์ชันวาดเอง (ดูคำอธิบายด้านบนตรงระบบไอคอน)
-- opt: boxed (false = ไม่มีกรอบ) / tint (nil = สีธีม, false = สีเดิมของรูป, Color3 = ย้อมสีคงที่) / bg / radius / gap
-- คืนค่า ri: Tile, Icon, TextX (ตำแหน่ง x ที่ข้อความควรเริ่ม), SetHover(on), SetActive(on, instant), SetIcon(spec), Destroy()
local ICON_IDLE = Color3.fromRGB(206, 209, 218)

local function iconTile(parent, spec, size, x, y, opt)
    opt = opt or {}
    if spec == nil or not hasIcon(spec) then return nil end
    local boxed = opt.boxed ~= false
    local tint = opt.tint
    local fixed = (tint == false)
    local custom = (typeof(tint) == "Color3") and tint or nil
    local idle = custom or ICON_IDLE

    local tile = new("Frame", {
        Name = "IconTile",
        AnchorPoint = Vector2.new(0, y and 0 or 0.5),
        Position = y and UDim2.fromOffset(x, y) or UDim2.new(0, x, 0.5, 0),
        Size = UDim2.fromOffset(size, size),
        BackgroundColor3 = opt.bg or colors.field,
        BackgroundTransparency = boxed and 0 or 1,
        BorderSizePixel = 0,
        Parent = parent,
    })
    local stroke
    if boxed then
        round(tile, opt.radius or 6)
        stroke = outline(tile, colors.line, 1, 0.3)
        -- ไล่เฉดนิด ๆ จากบนลงล่าง ให้กรอบดูมีมิติ
        new("UIGradient", {
            Rotation = 90,
            Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(160, 162, 170)),
            Parent = tile,
        })
    end

    local ri = { Tile = tile, Size = size, TextX = x + size + (opt.gap or 8) }
    local active, hover = false, false
    local ic

    local function paint(animate)
        local on = (active or hover) and not custom
        if ic and not custom then ic.SetColor(on and colors.accent or idle, animate) end
        if stroke then
            local sc = on and colors.accent or colors.line
            local st = on and 0.05 or 0.3
            if animate then
                tween(stroke, { Color = sc, Transparency = st }, 0.18)
            else
                stroke.Color = sc
                stroke.Transparency = st
            end
        end
    end

    local function build(newSpec)
        local made = makeIcon(tile, newSpec, boxed and math.floor(size * 0.66 + 0.5) or (size - 2), idle, fixed)
        if not made then return nil end
        made.Instance.AnchorPoint = Vector2.new(0.5, 0.5)
        made.Instance.Position = UDim2.fromScale(0.5, 0.5)
        -- โมเดล 3 มิติ / รูปสีเดิม ให้ใหญ่เกือบเต็มกรอบ (ไอคอนวาดเองกับรูปที่ย้อมสีคงขนาดตามที่วาดไว้)
        if made.Kind == "viewport" or (made.Kind == "image" and fixed) then
            local n = boxed and (size - 4) or size
            made.Instance.Size = UDim2.fromOffset(n, n)
        end
        return made
    end

    ic = build(spec)
    if not ic then
        tile:Destroy()
        return nil
    end
    ri.Icon = ic
    paint(false)

    function ri.SetHover(on)
        hover = on and true or false
        paint(true)
        if ic then
            tween(ic.Scale, { Scale = hover and 1.15 or 1 }, 0.2, hover and Enum.EasingStyle.Back or Enum.EasingStyle.Quint)
        end
    end
    function ri.SetActive(on, instant)
        active = on and true or false
        paint(not instant)
    end
    function ri.SetIcon(newSpec)
        if newSpec == nil or not hasIcon(newSpec) then return false end
        local made = build(newSpec)
        if not made then return false end
        if ic then ic.Destroy() end
        ic = made
        ri.Icon = made
        paint(false)
        return true
    end
    function ri.Destroy() tile:Destroy() end
    onAccent(function() paint(false) end)
    return ri
end

-- ไอคอนหน้าแถว: อ่านจากตัวเลือกของฟังก์ชัน  Icon / IconId / IconID / IconModel  +  IconColor / IconBox
-- size = ขนาดกรอบ (px) / x = ระยะจากซ้าย / y = ระยะจากบน (nil = กลางแถวแนวตั้ง)
local function rowIcon(row, o, size, x, y)
    local ri = iconTile(row, pick(o, "Icon", "IconId", "IconID", "IconModel"), size, x, y, {
        boxed = o.IconBox ~= false,
        tint = o.IconColor,
    })
    if ri then fxListen(row, function(on) ri.SetHover(on) end) end
    return ri
end

local function makeKeyChip(parent, initial, onChange, onPress)
    local key = initial
    local listening = false
    local chip = new("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -8, 0.5, 0),
        Size = UDim2.fromOffset(60, 19),
        BackgroundColor3 = colors.field,
        AutoButtonColor = false,
        Text = "",
        BorderSizePixel = 0,
        Parent = parent,
    })
    round(chip, 4)
    local chipStroke = outline(chip, colors.line, 1)
    fxFollow(parent, chip)
    fxPop(chip, 1.07, 0.94)
    local txt = textOf(chip, {
        Size = UDim2.new(1, -8, 1, 0), Position = UDim2.fromOffset(4, 0),
        TextSize = 11, TextXAlignment = Enum.TextXAlignment.Center, TextColor3 = colors.subtext,
    })
    local function show()
        txt.Text = listening and "..." or (key and key.Name or "None")
        txt.TextColor3 = listening and colors.accent or colors.subtext
        chipStroke.Color = listening and colors.accent or colors.line
    end
    show()
    connect(chip.Activated, function()
        listening = true
        show()
    end)
    connect(UserInputService.InputBegan, function(input, gp)
        if listening then
            if input.UserInputType == Enum.UserInputType.Keyboard then
                listening = false
                local old = key
                if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then
                    key = nil
                else
                    key = input.KeyCode
                end
                show()
                onChange(key, old)
            end
            return
        end
        if not gp and key and input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == key then
            onPress(input)
        end
    end)
    return {
        Get = function() return key end,
        Set = function(k, silent)
            local old = key
            key = k
            show()
            if not silent then onChange(key, old) end
        end,
    }
end

-- ===== แบนเนอร์รูปใหญ่ =====
-- กรอบรูปใหญ่ (รูป id / รูปในแมพ / โมเดลในแมพ) มีเงาไล่เฉดด้านล่าง ขอบมน ชี้แล้วรูปซูมเข้านิด ๆ + เส้นสีธีมยืดตามขอบล่าง
-- opt: scale ("crop" / "fit" / "stretch") / allowEmpty (รูปใช้ไม่ได้ก็ยังเก็บกรอบไว้)
local function makeBanner(parent, spec, height, opt)
    opt = opt or {}
    local entry = findIcon(spec)
    local holder = new("Frame", {
        Name = "Banner", BackgroundColor3 = colors.row, BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, height), ClipsDescendants = true, Parent = parent,
    })
    round(holder, 6)
    local border = outline(holder, colors.line, 1, 0.3)

    local mode = Enum.ScaleType.Crop
    local want = string.lower(tostring(opt.scale or "crop"))
    if want == "fit" then
        mode = Enum.ScaleType.Fit
    elseif want == "stretch" then
        mode = Enum.ScaleType.Stretch
    end

    local pic
    local function newPic(img)
        return new("ImageLabel", {
            Name = "Picture", BackgroundTransparency = 1, BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1), ScaleType = mode, Image = img, Parent = holder,
        })
    end
    if typeof(entry) == "Instance" then
        local img = instanceImage(entry)
        if img then
            pic = newPic(img)
            pcall(function()
                if entry:IsA("ImageLabel") or entry:IsA("ImageButton") then
                    pic.ImageRectOffset = entry.ImageRectOffset
                    pic.ImageRectSize = entry.ImageRectSize
                end
            end)
        else
            pic = modelViewport(entry, holder, 100)
            if pic then
                pic.AnchorPoint = Vector2.new(0.5, 0.5)
                pic.Position = UDim2.fromScale(0.5, 0.5)
                pic.Size = UDim2.fromScale(1, 1)
            end
        end
    elseif entry ~= nil and type(entry) ~= "function" and isAsset(entry) then
        local url = assetUrl(entry)
        pic = newPic(url)
        resolveDecalIcon(pic, url)
    end
    if not pic and not opt.allowEmpty then
        holder:Destroy()
        return nil
    end

    -- เงาไล่เฉดจากใสไปเข้มด้านล่าง (ให้ตัวหนังสือทับรูปอ่านง่าย และกรอบดูมีมิติ)
    local shade = new("Frame", {
        Name = "Shade", BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1), Parent = holder,
    })
    round(shade, 6)
    new("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.55, 0.88),
            NumberSequenceKeypoint.new(1, 0.4),
        }),
        Parent = shade,
    })
    local bar = new("Frame", {
        Name = "Bar", BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1), Size = UDim2.new(0, 0, 0, 2), Parent = holder,
    })
    accent(bar, "BackgroundColor3")

    local b = { Instance = holder, Picture = pic }
    function b.SetHover(on)
        on = on and fxOn("hover") and true or false
        if pic then
            tween(pic, { Size = UDim2.fromScale(on and 1.08 or 1, on and 1.08 or 1) }, 0.4, Enum.EasingStyle.Quint)
        end
        tween(bar, { Size = UDim2.new(on and 1 or 0, 0, 0, 2) }, on and 0.35 or 0.22, Enum.EasingStyle.Quint)
        tween(border, { Color = on and colors.accent or colors.line, Transparency = on and 0.1 or 0.3 }, 0.2)
    end
    function b.SetImage(newSpec)
        local e = findIcon(newSpec)
        if e == nil or type(e) == "function" or not pic or not pic:IsA("ImageLabel") then return false end
        local url
        if typeof(e) == "Instance" then
            url = instanceImage(e)
        elseif isAsset(e) then
            url = assetUrl(e)
        end
        if not url then return false end
        pic.Image = url
        resolveDecalIcon(pic, url)
        return true
    end
    return b
end

-- Banner = id ที่ใส่ในฟังก์ชัน → ห่อฟังก์ชันนั้นด้วยการ์ด: แบนเนอร์อยู่ด้านบน แถวฟังก์ชันอยู่ด้านล่าง (ไม่ใส่ Banner = ไม่ห่อ)
local function bannerCard(frame, o)
    local spec = pick(o, "Banner", "BannerImage", "BannerId", "BannerID", "BannerModel")
    if spec == nil then return nil end
    local height = math.clamp(tonumber(pick(o, "BannerHeight", "BannerSize")) or 84, 30, 400)
    local card = new("Frame", {
        Name = "BannerCard", BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
    })
    listLayout(card, 3)
    local banner = makeBanner(card, spec, height, { scale = pick(o, "BannerScale", "BannerScaleType") })
    if not banner then
        card:Destroy()
        return nil
    end
    banner.Instance.LayoutOrder = 1
    frame.LayoutOrder = 2
    frame.Parent = card
    -- ชี้ที่รูป หรือชี้ที่แถวฟังก์ชันด้านล่าง → รูปซูมเหมือนกัน (Dropdown / Colorpicker ใช้แถวหัวที่อยู่ในกล่อง)
    local hookRow = frame
    if not fxHandles[hookRow] then
        for _, c in ipairs(frame:GetChildren()) do
            if fxHandles[c] then
                hookRow = c
                break
            end
        end
    end
    fxListen(hookRow, function(on) banner.SetHover(on) end)
    bindHover(banner.Instance, function(on) banner.SetHover(on) end)
    return card
end

function Section:_scroller()
    local p = self.frame and self.frame.Parent
    if p and p:IsA("ScrollingFrame") then return p end
end

function Section:_register(frame, text, o)
    self._order = self._order + 1
    local host = frame
    if type(o) == "table" then
        local card = bannerCard(frame, o)
        if card then host = card end
    end
    host.LayoutOrder = self._order
    host.Parent = self.content
    local entry = { frame = host, text = string.lower(text or "") }
    table.insert(self.entries, entry)
    return entry
end

function Section:AddLabel(...)
    local o = resolve("Label", ...)
    local text = tostring(pick(o, "Text", "Value", "Name") or "")
    local lbl = textOf(nil, {
        Text = text,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        TextWrapped = true,
        TextTruncate = Enum.TextTruncate.None,
        Font = Enum.Font.GothamBold,
        TextSize = UI.rowText,
        TextColor3 = colors.text,
        RichText = pick(o, "Rich", "RichText") and true or false,
    })
    lbl.BackgroundColor3 = colors.row
    applyTrans("row", lbl)
    round(lbl, 3)
    padding(lbl, 8, 7)
    local entry = self:_register(lbl, text)
    local obj = { Type = "Label", Name = text, Options = o, Parent = self, Instance = lbl }
    obj.Set = function(a, b)
        local t = tostring(A(obj, a, b))
        lbl.Text = t
        entry.text = string.lower(t)
        commit(o, t)
        return t
    end
    obj.RawSet = obj.Set
    obj.Get = function() return lbl.Text end
    obj.Update = obj.Get
    obj.Reset = function() lbl.Text = text return text end
    commit(o, text)
    register(o, obj)
    return obj
end

function Section:AddToggle(...)
    local o = resolve("Toggle", ...)
    local name = tostring(pick(o, "Name", "Text") or "Toggle")
    local sub = pick(o, "Sub", "Description", "Subtitle")
    local state = pick(o, "Value", "Enabled", "Default") == true
    local default = state
    local locked = pick(o, "Locked") == true
    local row = newRow(sub and UI.rowHSub or UI.rowH, true)

    -- ช่องติ๊ก: ปิด = เทาเข้ม / เปิด = เขียวไล่เฉด + ติ๊กสีเขียวเข้ม
    local box = new("Frame", {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 5, 0.5, 0),
        Size = UDim2.fromOffset(18, 18),
        BackgroundColor3 = colors.check,
        BorderSizePixel = 0,
        Parent = row,
    })
    round(box, 3)
    local boxStroke = outline(box, colors.check, 1)
    local boxShade = new("UIGradient", {
        Rotation = 90, Enabled = false,
        Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(165, 165, 165)),
        Parent = box,
    })
    local function tickColor()
        if contrastOn(colors.accent).R > 0.5 then return Color3.new(1, 1, 1) end
        return colors.accent:Lerp(Color3.new(0, 0, 0), 0.68)
    end
    local check = new("Frame", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        Visible = false,
        Parent = box,
    })
    local checkScale = new("UIScale", { Scale = 0.01, Parent = check })
    local checkBars = {}
    for _, s in ipairs({ { 4.6, 45, 6.3, 10.4 }, { 9, -45, 10.8, 9 } }) do
        local bar = new("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(s[3], s[4]),
            Size = UDim2.fromOffset(s[1], 2),
            Rotation = s[2],
            BackgroundColor3 = tickColor(),
            BorderSizePixel = 0,
            Parent = check,
        })
        round(bar, 2)
        table.insert(checkBars, bar)
    end

    local paint
    local function setState(v, silent)
        v = v and true or false
        if v == state then return state end
        if not silent and o.Condition and not o.Condition(v, state) then return state end
        local old = state
        state = v
        commit(o, state)
        paint()
        if not silent then spawnCallback(o.Callback, state, old) end
        return state
    end

    -- ผู้ใช้กดเอง (คลิกแถว / กดคีย์ลัด) → สลับสถานะ (ไม่มีเสียง)
    local function userToggle()
        if locked then return end
        setState(not state)
    end

    -- the text starts well to the right of the checkbox, like the reference
    -- ไอคอน (Icon = ...) อยู่ระหว่างกล่องติ๊กกับชื่อ
    local ri = rowIcon(row, o, 18, 29)
    local textX = ri and ri.TextX or 30
    local holder, nameLabel = titleBlock(row, name, sub, textX, 8)

    local kb = pick(o, "Keybind", "Key", "KeyBind")
    local chipCtl
    if kb then
        local kbo = (type(kb) == "table") and kb or {}
        local initialKey = (typeof(kb) == "EnumItem") and kb or kbo.Value
        chipCtl = makeKeyChip(row, initialKey,
            function(newKey, oldKey)
                if kbo.Flag then library.flags[kbo.Flag] = newKey end
                spawnCallback(kbo.Callback, newKey, oldKey)
            end,
            function(input)
                spawnCallback(kbo.Pressed, input)
                userToggle()
            end)
        if kbo.Flag then library.flags[kbo.Flag] = initialKey end
        holder.Size = UDim2.new(1, -(textX + 72), 0, 0)
    end

    paint = function(instant)
        local fill = state and colors.accent or colors.check
        local sc = fill
        boxShade.Enabled = state
        -- เครื่องหมายถูกตัดกับสีธีมเสมอ
        local tick = tickColor()
        for _, bar in ipairs(checkBars) do bar.BackgroundColor3 = tick end
        if instant then
            box.BackgroundColor3 = fill
            boxStroke.Color = sc
            check.Visible = state
            checkScale.Scale = state and 1 or 0.01
        else
            tween(box, { BackgroundColor3 = fill }, 0.22, Enum.EasingStyle.Quint)
            tween(boxStroke, { Color = sc }, 0.22, Enum.EasingStyle.Quint)
            if state then
                -- เครื่องหมายถูกเด้งขึ้นมา (Back = เกินนิดแล้วเด้งกลับ)
                check.Visible = true
                checkScale.Scale = 0.2
                fxPulse(box)
                tween(checkScale, { Scale = 1 }, 0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
            else
                tween(checkScale, { Scale = 0.01 }, 0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                task.delay(0.17, function()
                    if not state then check.Visible = false end
                end)
            end
        end
        nameLabel.TextTransparency = locked and 0.55 or 0
        -- เปิดอยู่ → ไอคอนค้างสีธีม
        if ri then ri.SetActive(state, instant) end
    end
    paint(true)
    onAccent(function() paint(true) end)
    -- ชี้ที่แถว → กรอบกล่องเรืองสีธีมให้เห็นว่ากดตรงนี้ได้
    fxListen(row, function(on)
        if locked or state then return end
        tween(boxStroke, { Color = on and colors.accent or colors.check }, 0.18)
    end)

    connect(row.Activated, userToggle)

    tipAttach(row, o, name, sub)

    self:_register(row, name .. " " .. tostring(sub or ""), o)
    local obj = { Type = "Toggle", Name = name, Default = default, Options = o, Parent = self, Instance = row }
    obj.SetIcon = function(a, b) return ri ~= nil and ri.SetIcon(A(obj, a, b)) or false end   -- เปลี่ยนไอคอน (ต้องใส่ Icon ตอนสร้างไว้ก่อน)
    obj.Set = function(a, b) return setState(A(obj, a, b)) end
    obj.RawSet = function(a, b) return setState(A(obj, a, b), true) end
    obj.Get = function() return state end
    obj.Update = obj.Get
    obj.Reset = function() return setState(default) end
    -- obj:Toggle() / obj.Flip() = สลับสถานะ (เรียก Callback ตามปกติ, ไม่มีเสียงเพราะเป็นการสั่งจากสคริปต์)
    obj.Toggle = function() return setState(not state) end
    obj.Flip = obj.Toggle
    obj.SetLocked = function(a, b)
        local v = A(obj, a, b)
        if v == nil then locked = not locked else locked = v and true or false end
        paint(true)
        return locked
    end
    obj.Lock = function() obj.SetLocked(true) return locked end
    obj.Unlock = function() obj.SetLocked(false) return locked end
    obj.SetCondition = function(a, b) o.Condition = A(obj, a, b) return o.Condition end
    obj.Keybind = chipCtl
    commit(o, state)
    register(o, obj)
    if state then task.defer(spawnCallback, o.Callback, state, false) end
    return obj
end

function Section:AddButton(...)
    local o = resolve("Button", ...)
    local name = tostring(pick(o, "Name", "Text") or "Button")
    local sub = pick(o, "Sub", "Description", "Subtitle")
    local locked = pick(o, "Locked") == true
    local presses = 0
    local row = newRow(sub and UI.btnHSub or UI.btnH, true)
    -- ไอคอนซ้ายของปุ่ม (Icon = "copy" / id / โมเดลในแมพ) ชี้แล้วเปลี่ยนเป็นสีธีม ; ข้อความอยู่กึ่งกลางตรงที่เหลือ
    local ri = rowIcon(row, o, sub and 22 or 18, 6)
    local padX = ri and ri.TextX or 8
    local _, nameLabel = titleBlock(row, name, sub, padX, 8, Enum.TextXAlignment.Left)

    local function press()
        if locked then return end
        if o.Condition and not o.Condition(presses) then return end
        presses = presses + 1
        row.BackgroundColor3 = colors.accentDark
        tween(row, { BackgroundColor3 = colors.rowHover }, 0.35)
        spawnCallback(o.Callback, presses)
    end
    connect(row.Activated, press)

    tipAttach(row, o, name, sub)

    self:_register(row, name .. " " .. tostring(sub or ""), o)
    local obj = { Type = "Button", Name = name, Options = o, Parent = self, Instance = row }
    obj.SetIcon = function(a, b) return ri ~= nil and ri.SetIcon(A(obj, a, b)) or false end   -- เปลี่ยนไอคอน (ต้องใส่ Icon ตอนสร้างไว้ก่อน)
    obj.Press = function() press() end
    obj.RawPress = function() spawnCallback(o.Callback, presses) end
    obj.Get = function() return o.Callback, presses end
    obj.Update = function() return name end
    obj.SetText = function(a, b)
        local t = tostring(A(obj, a, b))
        nameLabel.Text = t
        obj.Name = t
        return t
    end
    obj.SetCallback = function(a, b) o.Callback = A(obj, a, b) return o.Callback end
    obj.SetCondition = function(a, b) o.Condition = A(obj, a, b) return o.Condition end
    obj.SetLocked = function(a, b)
        local v = A(obj, a, b)
        if v == nil then locked = not locked else locked = v and true or false end
        nameLabel.TextTransparency = locked and 0.55 or 0
        return locked
    end
    obj.Lock = function() obj.SetLocked(true) return locked end
    obj.Unlock = function() obj.SetLocked(false) return locked end
    return obj
end

function Section:AddSlider(...)
    local o = resolve("Slider", ...)
    local name = tostring(pick(o, "Name", "Text") or "Slider")
    local sub = pick(o, "Sub", "Description", "Subtitle")
    local min = tonumber(pick(o, "Min", "Minimum")) or 0
    local max = tonumber(pick(o, "Max", "Maximum")) or 100
    local decimals = tonumber(pick(o, "Decimals", "Precision", "Precise"))
    if decimals == nil then decimals = ((max - min) > 20) and 0 or 2 end
    local mult = 10 ^ decimals
    local function snap(v)
        v = math.clamp(v, min, max)
        return math.floor(v * mult + 0.5) / mult
    end
    local value = snap(tonumber(pick(o, "Value", "Default")) or min)
    local default = value
    local fmtOpt = pick(o, "Format")
    local function fmt(v)
        if type(fmtOpt) == "function" then
            local ok, r = pcall(fmtOpt, v, value)
            if ok and r ~= nil then return tostring(r) end
        elseif type(fmtOpt) == "string" then
            return (string.gsub(fmtOpt, "%%s", tostring(v)))
        end
        return tostring(v)
    end

    -- Layout copied from the reference: name + small line on the top left, number box on the top right,
    -- thin track along the bottom (inset from both sides), solid knob with no white ring.
    local height = sub and 46 or 38
    local row = newRow(height, false)
    row.BackgroundColor3 = colors.rowSoft
    local ri = rowIcon(row, o, sub and 20 or 16, 6, sub and 6 or 4)
    titleBlock(row, name, sub, ri and ri.TextX or 8, 56, nil, 5, 10)

    local box = new("TextBox", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -6, 0, 4),
        Size = UDim2.fromOffset(44, 17),
        BackgroundColor3 = colors.box,
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        ClearTextOnFocus = true,
        Text = "",
        Parent = row,
    })
    accent(box, "TextColor3")
    round(box, 3)
    outline(box, colors.line, 1, 0.45)
    fxFollow(row, box)
    -- ตัวเลขเด้งนิด ๆ ทุกครั้งที่ค่าเปลี่ยน
    local boxScale = new("UIScale", { Scale = 1, Parent = box })
    local function boxPop()
        if not fxOn("hover") then return end
        boxScale.Scale = 1.1
        tween(boxScale, { Scale = 1 }, 0.25, Enum.EasingStyle.Quint)
    end

    local track = new("Frame", {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 12, 0, height - 9),
        Size = UDim2.new(1, -24, 0, 4),
        BackgroundColor3 = colors.track,
        BorderSizePixel = 0,
        Parent = row,
    })
    round(track, 2)
    local fill = new("Frame", { Size = UDim2.new(0, 0, 1, 0), BorderSizePixel = 0, Parent = track })
    accent(fill, "BackgroundColor3")
    round(fill, 2)
    -- แถบเติมไล่เฉดจากเข้มไปสว่าง (คูณกับสีธีม จึงเปลี่ยนตามธีมได้)
    new("UIGradient", { Color = ColorSequence.new(Color3.new(0.5, 0.5, 0.5), Color3.new(1, 1, 1)), Parent = fill })
    local knob = new("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.fromOffset(11, 11),
        BorderSizePixel = 0,
        Parent = track,
    })
    accent(knob, "BackgroundColor3")
    new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = knob })
    -- วงแสงรอบลูกบิด: ใหญ่ขึ้นตอนชี้ ใหญ่สุดตอนลาก
    local halo = new("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(11, 11),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Parent = knob,
    })
    accent(halo, "BackgroundColor3")
    new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = halo })
    local knobHover, knobDrag = false, false
    local function refreshHalo()
        local lit = fxOn("hover") and (knobHover or knobDrag)
        if ri then ri.SetActive(fxOn("hover") and knobDrag) end     -- ลากอยู่ → ไอคอนค้างสีธีม
        local px = lit and (knobDrag and 30 or 24) or 11
        tween(halo, {
            Size = UDim2.fromOffset(px, px),
            BackgroundTransparency = lit and (knobDrag and 0.62 or 0.78) or 1,
        }, 0.22, lit and Enum.EasingStyle.Back or Enum.EasingStyle.Quint)
    end
    fxListen(row, function(on)
        knobHover = on
        refreshHalo()
    end)
    local hit = new("TextButton", {
        BackgroundTransparency = 1,
        Text = "",
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 4, 0, height - 9),
        Size = UDim2.new(1, -8, 0, 18),
        Parent = row,
    })
    fxFollow(row, hit)

    local function render(instant)
        local a = (max == min) and 0 or (value - min) / (max - min)
        local fs, kp = UDim2.new(a, 0, 1, 0), UDim2.new(a, 0, 0.5, 0)
        if instant then
            fill.Size = fs
            knob.Position = kp
        else
            tween(fill, { Size = fs }, 0.16, Enum.EasingStyle.Quint)
            tween(knob, { Position = kp }, 0.16, Enum.EasingStyle.Quint)
        end
        box.Text = fmt(value)
    end

    local function setValue(v, silent)
        v = snap(v)
        if v == value then render() return value end
        local old = value
        value = v
        if not knobDrag then boxPop() end      -- ตอนลากไม่เด้ง ตัวเลขจะได้ไม่สั่น
        render()
        commit(o, value)
        if not silent then spawnCallback(o.Callback, value, old) end
        return value
    end

    bindDrag(hit, function() return self:_scroller() end, function(pos)
        local a = math.clamp((pos.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
        setValue(min + (max - min) * a)
    end)
    -- ลูกบิดขยายตอนจับ แล้วหดกลับตอนปล่อย
    connect(hit.InputBegan, function(input)
        if not isPress(input) then return end
        tween(knob, { Size = UDim2.fromOffset(16, 16) }, 0.2, Enum.EasingStyle.Back)
        knobDrag = true
        refreshHalo()
        local c
        c = input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End or input.UserInputState == Enum.UserInputState.Cancel then
                c:Disconnect()
                knobDrag = false
                refreshHalo()
                tween(knob, { Size = UDim2.fromOffset(11, 11) }, 0.22, Enum.EasingStyle.Quint)
            end
        end)
    end)
    connect(box.FocusLost, function()
        local n = tonumber(string.match(box.Text, "-?%d+%.?%d*"))
        if n == nil then render() return end
        if o.IllegalInput then
            value = n
            commit(o, value)
            render()
        else
            setValue(n)
        end
    end)

    render(true)
    tipAttach(row, o, name, sub)
    self:_register(row, name .. " " .. tostring(sub or ""), o)
    local obj = { Type = "Slider", Name = name, Default = default, Options = o, Parent = self, Instance = row }
    obj.SetIcon = function(a, b) return ri ~= nil and ri.SetIcon(A(obj, a, b)) or false end   -- เปลี่ยนไอคอน (ต้องใส่ Icon ตอนสร้างไว้ก่อน)
    obj.Set = function(a, b) return setValue(A(obj, a, b)) end
    obj.RawSet = function(a, b) return setValue(A(obj, a, b), true) end
    obj.Get = function() return value end
    obj.Update = obj.Get
    obj.Reset = function() return setValue(default) end
    obj.SetConstraints = function(a, b, c)
        if a == obj then a, b = b, c end
        min, max = tonumber(a) or min, tonumber(b) or max
        setValue(value, true)
    end
    obj.SetMin = function(a, b) min = tonumber(A(obj, a, b)) or min setValue(value, true) end
    obj.SetMax = function(a, b) max = tonumber(A(obj, a, b)) or max setValue(value, true) end
    commit(o, value)
    register(o, obj)
    return obj
end

-- แปลงรายการ → (ชื่อตัวเลือก, แผนที่ไอคอน)  ตัวเลือกเขียนได้หลายแบบ:
--   "Sword"   |   { Name = "Sword", Icon = 123456789 }   |   { "Sword", 123456789 }
--   ใส่ Instance เป็นรายการ (หรือให้ List เป็น Instance) + ModelIcons = true → ใช้ตัวมันเองเป็นไอคอน (รูป/โมเดลจากแมพ)
local function resolveList(l, sortOpt, modelIcons)
    if type(l) == "function" then
        local ok, r = pcall(l)
        l = ok and r or {}
    end
    local out, icons = {}, {}
    if typeof(l) == "table" then
        for _, v in ipairs(l) do
            if type(v) == "table" then
                local n = v.Name or v.Text or v.Title or v.Value or v[1]
                if n ~= nil then
                    n = tostring(n)
                    table.insert(out, n)
                    local ic = v.Icon or v.IconId or v.IconID or v.Image or v.Model or v[2]
                    if ic ~= nil then icons[n] = ic end
                end
            else
                local n = tostring(v)
                table.insert(out, n)
                if modelIcons and typeof(v) == "Instance" then icons[n] = v end
            end
        end
    elseif typeof(l) == "Enum" then
        for _, item in ipairs(l:GetEnumItems()) do table.insert(out, item.Name) end
    elseif typeof(l) == "Instance" then
        for _, c in ipairs(l:GetChildren()) do
            table.insert(out, c.Name)
            if modelIcons then icons[c.Name] = c end
        end
    end
    if sortOpt then
        if type(sortOpt) == "function" then
            table.sort(out, sortOpt)
        else
            table.sort(out, function(x, y) return string.lower(x) < string.lower(y) end)
        end
    end
    return out, icons
end

-- ===== Dropdown แบบป๊อปอัพลอย (เหมือนรูปตัวอย่าง) =====
-- กดที่กล่อง Dropdown → ป๊อปอัพลอยเหนือหน้าต่าง: ช่องค้นหาด้านบน + แถวตัวเลือก (ไอคอนซ้าย · ชื่อ · ช่องติ๊กขวา)
--   • เลือกได้หลายตัว (MultiSelect) = ช่องติ๊กสี่เหลี่ยม   • เลือกตัวเดียว = ช่องกลมมีจุด
--   • Search = false  → ไม่เอาช่องค้นหา    SearchPlaceholder = "Search options..."    MaxRows = 7 (จำนวนแถวที่เห็นก่อนเลื่อน)
--   • ไอคอนตัวเลือกใช้สีเดิมของรูป (ItemIconColor = Color3 → ย้อมสีเอง)
-- เปิดได้ทีละกล่อง (เปิดกล่องใหม่ กล่องเก่าปิดเอง) / กดนอกป๊อปอัพ = ปิด / ป๊อปอัพเลื่อนตามกล่องเวลาเลื่อนหน้า-ลากหน้าต่าง
local ddOpenClose = nil

function Section:AddDropdown(...)
    local o = resolve("Dropdown", ...)
    local name = tostring(pick(o, "Name", "Text") or "Dropdown")
    local sub = pick(o, "Sub", "Description", "Subtitle")
    local multi = pick(o, "MultiSelect", "Multi", "Multiple") and true or false
    local blank = tostring(pick(o, "Nothing", "BlankValue", "NoValueString") or "None")
    local sortOpt = pick(o, "Sort")
    local searchable = pick(o, "Search", "Searchable")
    if searchable == nil then searchable = true end
    searchable = searchable and true or false
    local searchHint = tostring(pick(o, "SearchPlaceholder", "SearchHint") or "Search options...")
    local maxRows = math.max(math.floor(tonumber(pick(o, "MaxRows", "VisibleRows")) or 7), 3)

    -- ไอคอนของตัวเลือก (Dropdown):
    --   List = { { Name = "ดาบ", Icon = 123456789 }, { Name = "ธนู", Icon = workspace.Map.Bow } }
    --   Icons = { ["ดาบ"] = "rbxassetid://123", ["ธนู"] = workspace.Map.Bow }      (ใช้กับ List ธรรมดาได้)
    --   List = workspace.Map.Weapons, ModelIcons = true                            (ลูกทุกตัวในโฟลเดอร์ใช้ตัวเองเป็นไอคอน)
    --   ItemIconColor = Color3 (ย้อมสีไอคอนตัวเลือก) | ไม่ใส่ = ใช้สีเดิมของรูป     Icon = ... (ไอคอนหน้าชื่อกล่อง Dropdown เอง)
    local modelIcons = pick(o, "ModelIcons", "AutoIcons") and true or false
    local itemTint = o.ItemIconColor
    local itemColor = (typeof(itemTint) == "Color3") and itemTint or ICON_IDLE
    local keepColor = (itemTint == nil or itemTint == false)      -- ไม่ได้สั่งย้อมสี → ใช้สีเดิมของรูป
    local baseIcons, itemIcons = {}, {}
    do
        local m = pick(o, "Icons", "ItemIcons")
        if type(m) == "table" then
            for k, v in pairs(m) do baseIcons[tostring(k)] = v end
        end
    end
    local function mergeIcons(listIcons)
        itemIcons = {}
        for k, v in pairs(listIcons or {}) do itemIcons[k] = v end
        for k, v in pairs(baseIcons) do itemIcons[k] = v end
    end

    local list, listIcons = resolveList(pick(o, "List", "Items", "Values"), sortOpt, modelIcons)
    mergeIcons(listIcons)
    local selected, set = nil, {}
    local function toSet(v)
        local s = {}
        if type(v) == "table" then
            for k, x in pairs(v) do
                if x == true and type(k) == "string" then
                    s[k] = true
                elseif type(x) == "string" then
                    s[x] = true
                end
            end
        elseif v ~= nil then
            s[tostring(v)] = true
        end
        return s
    end
    local initial = pick(o, "Value", "Default")
    if multi then
        set = toSet(initial)
    elseif initial ~= nil then
        selected = tostring(initial)
    end
    local default = multi and toSet(initial) or selected

    local function getValue()
        if multi then
            local out, seen = {}, {}
            for _, item in ipairs(list) do
                if set[item] then
                    table.insert(out, item)
                    seen[item] = true
                end
            end
            for k in pairs(set) do
                if not seen[k] then table.insert(out, k) end
            end
            return out
        end
        return selected
    end

    local holder = new("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    })
    listLayout(holder, 4)
    local head = newRow(sub and UI.ddHSub or UI.ddH, true)
    head.LayoutOrder = 1
    head.Parent = holder
    local ri = rowIcon(head, o, 15, 7, sub and 8 or 4)
    local titleX = ri and ri.TextX or 8
    local title = titleBlock(head, name, sub, titleX, 8, nil, sub and 4 or 5)
    local field = new("Frame", {
        Name = "Field", BackgroundColor3 = colors.field, BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -4),
        Size = UDim2.new(1, -10, 0, 15), Parent = head,
    })
    round(field, 3)
    local valueLabel = textOf(field, {
        Position = UDim2.fromOffset(18, 0),
        Size = UDim2.new(1, -36, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextColor3 = Color3.fromRGB(190, 192, 198),
        Font = Enum.Font.GothamBold,
        TextSize = 9,
    })
    -- ลูกศรเล็กจาง ๆ ด้านขวาของช่อง
    local arrow = new("Frame", {
        Name = "Arrow",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.fromOffset(7, 4),
        Parent = field,
    })
    for i = 0, 3 do
        new("Frame", {
            BackgroundColor3 = colors.tabText,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, i),
            Size = UDim2.fromOffset(7 - 2 * i, 1),
            Parent = arrow,
        })
    end

    local items = {}                 -- แถวในป๊อปอัพ (สร้างตอนเปิดครั้งแรก / หลัง UpdateList)
    local open = false
    local built = false
    local visibleCount = 0
    local rowH, hasIcons = 30, false
    local setOpen, closeSelf         -- ประกาศไว้ก่อน (ใช้ข้ามกัน)

    local valueIcon, valueIconSpec
    local function display()
        local v = getValue()
        if multi then
            valueLabel.Text = (#v > 0) and table.concat(v, ", ") or blank
        else
            valueLabel.Text = v or blank
        end
        -- ไอคอนของตัวที่เลือก (โหมดเลือกได้ตัวเดียว) โชว์หน้าชื่อค่าที่เลือก
        local spec = (not multi and v ~= nil) and itemIcons[v] or nil
        if spec ~= nil and not hasIcon(spec) then spec = nil end
        if spec ~= valueIconSpec then
            valueIconSpec = spec
            if valueIcon then
                valueIcon.Destroy()
                valueIcon = nil
            end
            if spec ~= nil then
                valueIcon = makeIcon(field, spec, 12, itemColor, keepColor)
                if valueIcon then
                    valueIcon.Instance.AnchorPoint = Vector2.new(0, 0.5)
                    valueIcon.Instance.Position = UDim2.new(0, 4, 0.5, 0)
                end
            end
        end
    end

    local function isOn(item)
        if multi then return set[item] and true or false end
        return selected == item
    end

    -- ทาสีแถว: พื้น (ชี้ / เลือกอยู่) + ช่องติ๊ก
    local function paintRow(it, instant)
        local on = isOn(it.item)
        local hov = it.hover
        it.row.BackgroundColor3 = on and colors.accent or Color3.new(1, 1, 1)
        local bgT = on and (hov and 0.78 or 0.88) or (hov and 0.93 or 1)
        local boxC = on and colors.accent or colors.popupField
        local lineC = on and colors.accent or (hov and colors.subtext or colors.popupLine)
        if instant then
            it.row.BackgroundTransparency = bgT
            it.box.BackgroundColor3 = boxC
            it.boxStroke.Color = lineC
        else
            tween(it.row, { BackgroundTransparency = bgT }, 0.12)
            tween(it.box, { BackgroundColor3 = boxC }, 0.14)
            tween(it.boxStroke, { Color = lineC }, 0.14)
        end
        local ink = contrastOn(colors.accent)
        if it.markObj then it.markObj.SetColor(ink, false) end
        if it.dot then it.dot.BackgroundColor3 = ink end
        if it.mark then it.mark.Visible = on end
    end

    local function paintItems(instant)
        for _, it in ipairs(items) do paintRow(it, instant) end
    end
    onAccent(function() paintItems(true) end)

    -- ===== ป๊อปอัพ (สร้างครั้งแรกที่เปิด) =====
    local shell, blocker, holderP, scaler, uiScale, shadow, popup, searchInput, listF, emptyLbl
    local searchH = searchable and 46 or 8
    local curW, curH, dir = 240, 100, 1
    local lastSig = ""
    local beat
    local applyFilter                -- ประกาศไว้ก่อน (ช่องค้นหาเรียกใช้ตอนพิมพ์)

    local function buildShell()
        if shell and shell.Parent then return end
        local gui = ensureGui()
        shell = new("Frame", {
            Name = "DropdownPopup", BackgroundTransparency = 1, BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1), ZIndex = 80, Visible = false, Parent = gui,
        })
        -- ชั้นกันคลิก: กดตรงไหนนอกป๊อปอัพ = ปิด
        blocker = new("TextButton", {
            Name = "Blocker", BackgroundTransparency = 1, AutoButtonColor = false, Text = "",
            BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ZIndex = 1, Parent = shell,
        })
        holderP = new("Frame", { Name = "Holder", BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2, Parent = shell })
        -- scaler = ขนาดหน่วยออกแบบ + UIScale ให้ตัวหนังสือ/แถวใหญ่เท่ากับหน้าต่างหลัก
        scaler = new("Frame", { Name = "Scaler", BackgroundTransparency = 1, BorderSizePixel = 0, Parent = holderP })
        uiScale = new("UIScale", { Scale = 1, Parent = scaler })
        shadow = new("Frame", {
            Name = "Shadow", BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0,
            Position = UDim2.fromOffset(-7, -3), Size = UDim2.new(1, 14, 1, 14), ZIndex = 1, Parent = scaler,
        })
        round(shadow, 10)
        popup = new("CanvasGroup", {
            Name = "Popup", BackgroundColor3 = colors.popup, BorderSizePixel = 0, GroupTransparency = 1,
            Size = UDim2.fromScale(1, 1), ZIndex = 2, Parent = scaler,
        })
        round(popup, 6)
        outline(popup, colors.popupLine, 1, 0.05)

        if searchable then
            local sw = new("Frame", {
                Name = "SearchBox", BackgroundColor3 = colors.popupField, BorderSizePixel = 0,
                Position = UDim2.fromOffset(8, 8), Size = UDim2.new(1, -16, 0, 30), Parent = popup,
            })
            round(sw, 4)
            local sStroke = outline(sw, colors.popupLine, 1, 0.1)
            local sIcon = makeIcon(sw, "search", 14, colors.subtext)
            if sIcon then
                sIcon.Instance.AnchorPoint = Vector2.new(0, 0.5)
                sIcon.Instance.Position = UDim2.new(0, 10, 0.5, 0)
            end
            searchInput = new("TextBox", {
                BackgroundTransparency = 1, BorderSizePixel = 0,
                Position = UDim2.fromOffset(32, 0), Size = UDim2.new(1, -40, 1, 0),
                Text = "", PlaceholderText = searchHint, PlaceholderColor3 = colors.subtext,
                TextColor3 = colors.text, Font = FONT_SEMI, TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                ClearTextOnFocus = false, Parent = sw,
            })
            connect(searchInput.Focused, function()
                tween(sStroke, { Color = colors.accent, Transparency = 0.15 }, 0.15)
            end)
            connect(searchInput.FocusLost, function()
                tween(sStroke, { Color = colors.popupLine, Transparency = 0.1 }, 0.18)
            end)
            connect(searchInput:GetPropertyChangedSignal("Text"), function()
                if applyFilter then applyFilter() end
            end)
        end

        listF = new("ScrollingFrame", {
            Name = "List", BackgroundTransparency = 1, BorderSizePixel = 0,
            Position = UDim2.fromOffset(0, searchH), Size = UDim2.new(1, 0, 0, 100),
            CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollBarThickness = 3, ScrollingDirection = Enum.ScrollingDirection.Y, Parent = popup,
        })
        accent(listF, "ScrollBarImageColor3")
        listLayout(listF, 0)
        padding(listF, 6, 2, 6, 6)
        emptyLbl = textOf(listF, {
            Name = "Empty", Text = "No results", Size = UDim2.new(1, 0, 0, 40), LayoutOrder = 999999,
            TextXAlignment = Enum.TextXAlignment.Center, TextColor3 = colors.subtext,
            Font = FONT_SEMI, TextSize = 12, Visible = false,
        })

        connect(blocker.Activated, function() if setOpen then setOpen(false) end end)
    end

    -- จัดขนาด + ตำแหน่ง : force = คำนวณขนาด/ทิศทางใหม่ (ตอนเปิด / ค้นหา / ย่อขยาย) ; ไม่ force = แค่ตามกล่องไป
    local function place(force)
        if not open or not shell or not shell.Parent then return end
        local k = fxK()
        local sp, ss = shell.AbsolutePosition, shell.AbsoluteSize
        if ss.X < 50 or ss.Y < 50 then
            local cam = Workspace.CurrentCamera
            ss = cam and cam.ViewportSize or Vector2.new(1280, 720)
        end
        local hp, hs = head.AbsolutePosition, head.AbsoluteSize
        if force then
            local W = math.clamp(math.floor(hs.X / k + 0.5), 224, 340)
            local content = (visibleCount > 0) and (visibleCount * rowH) or 40
            local H = math.min(searchH + content + 8, searchH + maxRows * rowH + 8)
            local below = (sp.Y + ss.Y) - (hp.Y + hs.Y) - 10 * k
            local above = (hp.Y - sp.Y) - 10 * k
            local d = 1
            if H * k > below then
                if above > below then
                    d = -1
                    H = math.min(H, math.max(above / k, searchH + 3 * rowH))
                else
                    H = math.min(H, math.max(below / k, searchH + 3 * rowH))
                end
            end
            curW, curH, dir = W, H, d
            scaler.Size = UDim2.fromOffset(W, H)
            scaler.AnchorPoint = Vector2.new(0, d == 1 and 0 or 1)
            scaler.Position = UDim2.fromScale(0, d == 1 and 0 or 1)
            holderP.Size = UDim2.fromOffset(W * k, H * k)
            listF.Size = UDim2.new(1, 0, 0, H - searchH)
            if not shell:GetAttribute("animating") then uiScale.Scale = k end
        end
        local x = math.clamp(hp.X - sp.X, 6, math.max(ss.X - curW * k - 6, 6))
        local y
        if dir == 1 then
            y = hp.Y - sp.Y + hs.Y + 5 * k
        else
            y = hp.Y - sp.Y - 5 * k - curH * k
        end
        holderP.Position = UDim2.fromOffset(x, y)
    end

    applyFilter = function()
        local q = searchInput and string.lower(searchInput.Text or "") or ""
        q = q:gsub("^%s+", ""):gsub("%s+$", "")
        local n = 0
        for _, it in ipairs(items) do
            local show = (q == "") or (string.find(it.lower, q, 1, true) ~= nil)
            it.row.Visible = show
            if show then n = n + 1 end
        end
        visibleCount = n
        if emptyLbl then emptyLbl.Visible = (n == 0) and (#items > 0) end
        if open then place(true) end
    end

    local function commitChange(old, silent)
        local v = getValue()
        commit(o, v)
        display()
        paintItems()
        if not silent then spawnCallback(o.Callback, v, old) end
    end

    local function choose(item)
        local old = getValue()
        if multi then
            set[item] = (not set[item]) or nil
        else
            if selected == item then
                setOpen(false)
                return
            end
            selected = item
            setOpen(false)
        end
        commitChange(old)
    end

    local function build()
        for _, it in ipairs(items) do it.row:Destroy() end
        items = {}
        -- มีตัวเลือกไหนมีไอคอนไหม → ถ้ามี ทุกแถวเว้นที่ซ้ายเท่ากัน (ตัวที่ไม่มีไอคอนจะได้ตรงแนวเดียวกัน)
        hasIcons = false
        for _, item in ipairs(list) do
            local sp = itemIcons[item]
            if sp ~= nil and hasIcon(sp) then
                hasIcons = true
                break
            end
        end
        rowH = hasIcons and 36 or 30
        local ICON = 22
        local baseX = hasIcons and (10 + ICON + 10) or 12
        for i, item in ipairs(list) do
            local row = new("TextButton", {
                Name = "Item", BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1,
                AutoButtonColor = false, Text = "", BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, rowH), LayoutOrder = i, Parent = listF,
            })
            round(row, 3)
            local it = { item = item, row = row, lower = string.lower(item), hover = false }
            if hasIcons then
                local sp = itemIcons[item]
                if sp ~= nil and hasIcon(sp) then
                    local ic = makeIcon(row, sp, ICON, itemColor, keepColor)
                    if ic then
                        ic.Instance.AnchorPoint = Vector2.new(0, 0.5)
                        ic.Instance.Position = UDim2.new(0, 10, 0.5, 0)
                        it.icon = ic
                    end
                end
            end
            it.text = textOf(row, {
                Text = item, Position = UDim2.fromOffset(baseX, 0), Size = UDim2.new(1, -(baseX + 40), 1, 0),
                Font = FONT_SEMI, TextSize = 12,
            })
            -- ช่องติ๊กด้านขวา: หลายตัว = สี่เหลี่ยมมีเครื่องหมายถูก / ตัวเดียว = วงกลมมีจุด
            local box = new("Frame", {
                Name = "Check", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0),
                Size = UDim2.fromOffset(16, 16), BackgroundColor3 = colors.popupField, BorderSizePixel = 0, Parent = row,
            })
            round(box, multi and 5 or 8)
            it.box = box
            it.boxStroke = outline(box, colors.popupLine, 1.2, 0)
            if multi then
                local chk = makeIcon(box, "check", 11, contrastOn(colors.accent))
                if chk then
                    chk.Instance.AnchorPoint = Vector2.new(0.5, 0.5)
                    chk.Instance.Position = UDim2.fromScale(0.5, 0.5)
                    chk.Instance.Visible = false
                    it.markObj, it.mark = chk, chk.Instance
                end
            else
                local dot = new("Frame", {
                    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromOffset(6, 6), BackgroundColor3 = contrastOn(colors.accent),
                    BorderSizePixel = 0, Visible = false, Parent = box,
                })
                round(dot, 3)
                it.dot, it.mark = dot, dot
            end
            if i < #list then
                new("Frame", {
                    Name = "Divider", BackgroundColor3 = colors.popupLine, BackgroundTransparency = 0.55, BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 1, 0), Size = UDim2.new(1, -20, 0, 1), Parent = row,
                })
            end
            connect(row.Activated, function() choose(item) end)
            -- ชี้ที่แถว → พื้นสว่างขึ้น + ชื่อขยับเข้าไปนิด
            bindHover(row, function(on)
                if not fxOn("hover") then on = false end
                it.hover = on
                paintRow(it)
                tween(it.text, { Position = UDim2.fromOffset(on and (baseX + 3) or baseX, 0) }, 0.14, Enum.EasingStyle.Quint)
            end)
            items[i] = it
        end
        built = true
        paintItems(true)
        applyFilter()
    end

    local openToken = 0
    local function openNow()
        buildShell()
        if not built then build() end
        if searchInput then searchInput.Text = "" end
        applyFilter()
        shell.Visible = true
        lastSig = tostring(fxK()) .. "|" .. tostring(head.AbsoluteSize.X)
        place(true)
        -- เด้งออกมาจากกล่อง : จางเข้า + ขยายจาก 94% → 100%
        local k = fxK()
        shell:SetAttribute("animating", true)
        popup.GroupTransparency = 1
        uiScale.Scale = k * 0.94
        shadow.BackgroundTransparency = 1
        tween(popup, { GroupTransparency = 0 }, 0.16, Enum.EasingStyle.Quad)
        tween(uiScale, { Scale = k }, 0.24, Enum.EasingStyle.Back)
        tween(shadow, { BackgroundTransparency = 0.74 }, 0.22, Enum.EasingStyle.Quad)
        local tok = openToken
        task.delay(0.26, function()
            if shell and shell.Parent and tok == openToken then shell:SetAttribute("animating", nil) end
        end)
        -- ตามกล่องไปทุกเฟรม (เลื่อนหน้า / ลากหน้าต่าง / ย่อขยาย) ; กล่องหาย (ซ่อนแท็บ / ปิดหน้าต่าง) → ปิดเอง
        if beat then beat:Disconnect() end
        beat = RunService.Heartbeat:Connect(function()
            if not open then return end
            if not shell or not shell.Parent or not tipRowAlive(head) then
                setOpen(false)
                return
            end
            local win = library.window
            -- ยึดคอลัมน์เลื่อนที่ครอบกล่องนี้จริง (หน้า PcTool ไม่ได้อยู่ใน window.pages)
            local pg = head:FindFirstAncestorWhichIsA("ScrollingFrame") or (win and win.pages)
            if pg and pg.Parent and pg.Visible then
                local pp, ps = pg.AbsolutePosition, pg.AbsoluteSize
                local c = head.AbsolutePosition + head.AbsoluteSize / 2
                if ps.X > 2 and (c.X < pp.X or c.X > pp.X + ps.X or c.Y < pp.Y or c.Y > pp.Y + ps.Y) then
                    setOpen(false)
                    return
                end
            end
            local sig = tostring(fxK()) .. "|" .. tostring(head.AbsoluteSize.X)
            if sig ~= lastSig then
                lastSig = sig
                place(true)
            else
                place(false)
            end
        end)
    end

    local function closeNow()
        if beat then
            beat:Disconnect()
            beat = nil
        end
        if not shell or not shell.Parent then return end
        local k = fxK()
        shell:SetAttribute("animating", true)
        tween(popup, { GroupTransparency = 1 }, 0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        tween(uiScale, { Scale = k * 0.96 }, 0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        tween(shadow, { BackgroundTransparency = 1 }, 0.12, Enum.EasingStyle.Quad)
        if searchInput and searchInput:IsFocused() then searchInput:ReleaseFocus() end
        local tok = openToken
        task.delay(0.14, function()
            if tok == openToken and not open and shell and shell.Parent then
                shell.Visible = false
                shell:SetAttribute("animating", nil)
                if searchInput then searchInput.Text = "" end
            end
        end)
    end

    setOpen = function(s)
        if s and #list == 0 then return end
        s = s and true or false
        if s == open then return end
        if s and ddOpenClose and ddOpenClose ~= closeSelf then pcall(ddOpenClose) end
        open = s
        openToken = openToken + 1
        fxActive(head, s)
        if ri then ri.SetActive(s) end
        if arrow then tween(arrow, { Rotation = s and 180 or 0 }, 0.25, Enum.EasingStyle.Quint) end
        if s then
            ddOpenClose = closeSelf
            openNow()
        else
            if ddOpenClose == closeSelf then ddOpenClose = nil end
            closeNow()
        end
    end
    closeSelf = function() setOpen(false) end

    local function rebuild()
        built = false
        for _, it in ipairs(items) do it.row:Destroy() end
        items = {}
        visibleCount = 0
        if open then
            build()
            place(true)
        end
    end

    connect(head.Activated, function()
        setOpen(not open)
    end)

    local function setValue(v, silent)
        local old = getValue()
        if multi then
            set = toSet(v)
        else
            selected = (v ~= nil) and tostring(v) or nil
        end
        commitChange(old, silent)
        return getValue()
    end

    rebuild()
    display()
    tipAttach(head, o, name, sub)
    self:_register(holder, name .. " " .. tostring(sub or ""), o)
    local obj = { Type = "Dropdown", Name = name, Default = default, Options = o, Parent = self, Instance = holder }
    obj.Set = function(a, b) return setValue(A(obj, a, b)) end
    obj.RawSet = function(a, b) return setValue(A(obj, a, b), true) end
    obj.Update = function() display() paintItems() end
    obj.Get = function() return getValue() end
    obj.Reset = function() return setValue(multi and toSet(default) or default) end
    obj.Open = function() setOpen(true) end
    obj.Close = function() setOpen(false) end
    -- dropdown:UpdateList(list)  /  dropdown:UpdateList(list, { ["ดาบ"] = icon })  ไอคอนที่ส่งมาจะจำไว้ใช้ต่อ
    obj.UpdateList = function(a, b, c)
        local newList, extra = b, c
        if a ~= obj then newList, extra = a, b end
        local newIcons
        list, newIcons = resolveList(newList, sortOpt, modelIcons)
        if type(extra) == "table" then
            for k, v in pairs(extra) do baseIcons[tostring(k)] = v end
        end
        mergeIcons(newIcons)
        rebuild()
        display()
        return list
    end
    obj.Refresh = obj.UpdateList
    -- dropdown:Add("ดาบ")  /  dropdown:Add("ดาบ", icon)
    obj.Add = function(a, b, c)
        local item, icon = b, c
        if a ~= obj then item, icon = a, b end
        item = tostring(item)
        table.insert(list, item)
        if icon ~= nil then
            baseIcons[item] = icon
            itemIcons[item] = icon
        end
        rebuild()
    end
    -- dropdown:SetIcon("ดาบ", icon) = ใส่/เปลี่ยนไอคอนของตัวเลือก   |   dropdown:SetIcon(icon) = เปลี่ยนไอคอนหน้าชื่อกล่อง Dropdown
    obj.SetIcon = function(a, b, c)
        local item, icon = b, c
        if a ~= obj then item, icon = a, b end
        if icon == nil then
            return ri ~= nil and ri.SetIcon(item) or false
        end
        item = tostring(item)
        baseIcons[item] = icon
        itemIcons[item] = icon
        rebuild()
        display()
        return true
    end
    -- dropdown:SetIcons({ ["ดาบ"] = icon, ["ธนู"] = icon })
    obj.SetIcons = function(a, b)
        local map = A(obj, a, b)
        if type(map) ~= "table" then return false end
        for k, v in pairs(map) do
            baseIcons[tostring(k)] = v
            itemIcons[tostring(k)] = v
        end
        rebuild()
        display()
        return true
    end
    obj.Remove = function(a, b)
        local target = tostring(A(obj, a, b))
        for i = #list, 1, -1 do
            if list[i] == target then table.remove(list, i) end
        end
        rebuild()
    end
    obj.Clear = function()
        list = {}
        setOpen(false)
        rebuild()
    end
    obj.Validate = function(a, b)
        local fallback = A(obj, a, b)
        if multi then return true end
        for _, item in ipairs(list) do
            if item == selected then return true end
        end
        setValue(fallback)
        return false
    end
    commit(o, getValue())
    register(o, obj)
    return obj
end

function Section:AddTextbox(...)
    local o = resolve("Textbox", ...)
    local name = tostring(pick(o, "Name", "Text") or "Textbox")
    local sub = pick(o, "Sub", "Description", "Subtitle")
    local numeric = (pick(o, "Type") == "number") or pick(o, "Numeric") == true
    local min, max = tonumber(o.Min), tonumber(o.Max)
    local value = pick(o, "Value", "Default")
    if numeric then
        value = tonumber(value) or 0
    else
        value = (value ~= nil) and tostring(value) or ""
    end
    local default = value

    local row = newRow(sub and UI.ddHSub or UI.ddH, false)
    local ri = rowIcon(row, o, 15, 7, sub and 8 or 4)
    local titleX = ri and ri.TextX or 8
    titleBlock(row, name, sub, titleX, 8, nil, sub and 4 or 5)
    local box = new("TextBox", {
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, -4),
        Size = UDim2.new(1, -10, 0, 15),
        BackgroundColor3 = colors.field,
        BorderSizePixel = 0,
        Text = tostring(value),
        PlaceholderText = tostring(pick(o, "Placeholder") or ""),
        PlaceholderColor3 = colors.subtext,
        TextColor3 = colors.text,
        Font = Enum.Font.GothamMedium,
        TextSize = 9,
        ClearTextOnFocus = false,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Center,
        Parent = row,
    })
    padding(box, 6, 0)
    round(box, 3)
    local boxStroke = outline(box, colors.line, 1)
    fxFollow(row, box)
    connect(box.Focused, function()
        tween(boxStroke, { Color = colors.accent })
        fxActive(row, true)
        if ri then ri.SetActive(true) end
    end)

    local function setValue(v, silent)
        if numeric then
            v = tonumber(v)
            if v == nil then
                box.Text = tostring(value)
                return value
            end
            if min then v = math.max(v, min) end
            if max then v = math.min(v, max) end
        else
            v = tostring(v)
        end
        box.Text = tostring(v)
        if v == value then return value end
        local old = value
        value = v
        commit(o, value)
        if not silent then spawnCallback(o.Callback, value, old) end
        return value
    end
    connect(box.FocusLost, function()
        tween(boxStroke, { Color = colors.line })
        fxActive(row, false)
        if ri then ri.SetActive(false) end
        setValue(box.Text)
    end)

    tipAttach(row, o, name, sub)

    self:_register(row, name .. " " .. tostring(sub or ""), o)
    local obj = { Type = "Textbox", Name = name, Default = default, Options = o, Parent = self, Instance = box }
    obj.SetIcon = function(a, b) return ri ~= nil and ri.SetIcon(A(obj, a, b)) or false end   -- เปลี่ยนไอคอน (ต้องใส่ Icon ตอนสร้างไว้ก่อน)
    obj.Set = function(a, b) return setValue(A(obj, a, b)) end
    obj.RawSet = function(a, b) return setValue(A(obj, a, b), true) end
    obj.Get = function() return value end
    obj.Update = obj.Get
    obj.Reset = function() return setValue(default) end
    commit(o, value)
    register(o, obj)
    return obj
end

function Section:AddKeybind(...)
    local o = resolve("Keybind", ...)
    local name = tostring(pick(o, "Name", "Text") or "Keybind")
    local sub = pick(o, "Sub", "Description", "Subtitle")
    local initial = pick(o, "Value", "Default")
    local default = initial
    local row = newRow(sub and UI.rowHSub or UI.rowH, false)
    local ri = rowIcon(row, o, 24, 7)
    local titleX = ri and ri.TextX or 8
    local title = titleBlock(row, name, sub, titleX, 0)
    title.Size = UDim2.new(1, -(titleX + 72), 0, 0)
    local ctl = makeKeyChip(row, initial,
        function(newKey, oldKey)
            commit(o, newKey)
            spawnCallback(o.Callback, newKey, oldKey)
        end,
        function(input)
            spawnCallback(o.Pressed, input)
        end)
    tipAttach(row, o, name, sub)
    self:_register(row, name .. " " .. tostring(sub or ""), o)
    local obj = { Type = "Keybind", Name = name, Default = default, Options = o, Parent = self, Instance = row }
    obj.SetIcon = function(a, b) return ri ~= nil and ri.SetIcon(A(obj, a, b)) or false end   -- เปลี่ยนไอคอน (ต้องใส่ Icon ตอนสร้างไว้ก่อน)
    obj.Set = function(a, b) ctl.Set(A(obj, a, b)) return ctl.Get() end
    obj.RawSet = function(a, b)
        ctl.Set(A(obj, a, b), true)
        commit(o, ctl.Get())
        return ctl.Get()
    end
    obj.Get = function() return ctl.Get() end
    obj.Update = obj.Get
    obj.Reset = function() ctl.Set(default) return ctl.Get() end
    commit(o, initial)
    register(o, obj)
    return obj
end

function Section:AddColorpicker(...)
    local o = resolve("Colorpicker", ...)
    local name = tostring(pick(o, "Name", "Text") or "Color")
    local sub = pick(o, "Sub", "Description", "Subtitle")
    local color = pick(o, "Value", "Default", "Color")
    if typeof(color) ~= "Color3" then color = Color3.fromRGB(255, 255, 255) end
    local default = color
    local h, s, v = color:ToHSV()

    local holder = new("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    })
    listLayout(holder, 4)
    local head = newRow(sub and UI.rowHSub or UI.rowH, true)
    head.LayoutOrder = 1
    head.Parent = holder
    local ri = rowIcon(head, o, 24, 7)
    local titleX = ri and ri.TextX or 8
    local title = titleBlock(head, name, sub, titleX, 0)
    title.Size = UDim2.new(1, -(titleX + 44), 0, 0)
    local swatch = new("Frame", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -8, 0.5, 0),
        Size = UDim2.fromOffset(28, 16),
        BackgroundColor3 = color,
        BorderSizePixel = 0,
        Parent = head,
    })
    round(swatch, 4)
    outline(swatch, colors.line, 1)

    local panel = new("Frame", {
        BackgroundColor3 = colors.field,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 108),
        Visible = false,
        LayoutOrder = 2,
        Parent = holder,
    })
    round(panel, 5)
    outline(panel, colors.line, 1)
    padding(panel, 6)

    local sv = new("Frame", {
        Size = UDim2.new(1, -22, 1, 0),
        BackgroundColor3 = Color3.fromHSV(h, 1, 1),
        BorderSizePixel = 0,
        Parent = panel,
    })
    round(sv, 5)
    local white = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = sv })
    round(white, 5)
    new("UIGradient", {
        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }),
        Parent = white,
    })
    local black = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, Parent = sv })
    round(black, 5)
    new("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) }),
        Parent = black,
    })
    local svCursor = new("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(10, 10),
        BackgroundTransparency = 1,
        Parent = sv,
    })
    round(svCursor, 5)
    outline(svCursor, Color3.new(1, 1, 1), 2)
    local svHit = new("TextButton", { BackgroundTransparency = 1, Text = "", Size = UDim2.fromScale(1, 1), ZIndex = 5, Parent = sv })

    local hue = new("Frame", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.new(0, 14, 1, 0),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
        Parent = panel,
    })
    round(hue, 5)
    local keys = {}
    for i = 0, 6 do
        table.insert(keys, ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6, 1, 1)))
    end
    new("UIGradient", { Rotation = 90, Color = ColorSequence.new(keys), Parent = hue })
    local hueCursor = new("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.new(1, 4, 0, 4),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
        Parent = hue,
    })
    round(hueCursor, 2)
    outline(hueCursor, Color3.new(0, 0, 0), 1)
    local hueHit = new("TextButton", { BackgroundTransparency = 1, Text = "", Size = UDim2.fromScale(1, 1), ZIndex = 5, Parent = hue })

    local function render()
        color = Color3.fromHSV(h, s, v)
        swatch.BackgroundColor3 = color
        sv.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
        svCursor.Position = UDim2.new(s, 0, 1 - v, 0)
        hueCursor.Position = UDim2.new(0.5, 0, h, 0)
    end
    local function fire(old, silent)
        commit(o, color)
        if not silent then spawnCallback(o.Callback, color, old) end
    end

    bindDrag(svHit, function() return self:_scroller() end, function(pos)
        local old = color
        s = math.clamp((pos.X - sv.AbsolutePosition.X) / math.max(sv.AbsoluteSize.X, 1), 0, 1)
        v = 1 - math.clamp((pos.Y - sv.AbsolutePosition.Y) / math.max(sv.AbsoluteSize.Y, 1), 0, 1)
        render()
        fire(old)
    end)
    bindDrag(hueHit, function() return self:_scroller() end, function(pos)
        local old = color
        h = math.clamp((pos.Y - hue.AbsolutePosition.Y) / math.max(hue.AbsoluteSize.Y, 1), 0, 1)
        render()
        fire(old)
    end)
    connect(head.Activated, function()
        panel.Visible = not panel.Visible
        if ri then ri.SetActive(panel.Visible) end
    end)

    render()
    tipAttach(head, o, name, sub)
    self:_register(holder, name .. " " .. tostring(sub or ""), o)
    local obj = { Type = "Colorpicker", Name = name, Default = default, Options = o, Parent = self, Instance = holder }
    obj.SetIcon = function(a, b) return ri ~= nil and ri.SetIcon(A(obj, a, b)) or false end   -- เปลี่ยนไอคอน (ต้องใส่ Icon ตอนสร้างไว้ก่อน)
    local function setColor(c, silent)
        if typeof(c) ~= "Color3" then return color end
        local old = color
        h, s, v = c:ToHSV()
        render()
        fire(old, silent)
        return color
    end
    obj.Set = function(a, b) return setColor(A(obj, a, b)) end
    obj.RawSet = function(a, b) return setColor(A(obj, a, b), true) end
    obj.Get = function() return color end
    obj.Update = obj.Get
    obj.Reset = function() return setColor(default) end
    commit(o, color)
    register(o, obj)
    return obj
end

-- แบนเนอร์เดี่ยว ๆ ไม่ผูกกับฟังก์ชัน: section:AddBanner({ Image = id, Height = 100, Title = "ออโต้ทำดาบ", Sub = "...", Callback = function() end })
function Section:AddBanner(...)
    local o = resolve("Banner", ...)
    local spec = pick(o, "Image", "Id", "ID", "Icon", "Banner", "Asset", "Model")
    local height = math.clamp(tonumber(pick(o, "Height", "BannerHeight", "Size")) or 96, 30, 400)
    local title = pick(o, "Title", "Name", "Text")
    local sub = pick(o, "Sub", "Description", "Subtitle")
    local b = makeBanner(nil, spec, height, { scale = pick(o, "Scale", "ScaleType", "BannerScale"), allowEmpty = true })
    local holder = b.Instance

    local titleLabel = textOf(holder, {
        Name = "Title", Text = tostring(title or ""), Size = UDim2.new(1, -20, 0, 16),
        Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = Color3.new(1, 1, 1),
    })
    local subLabel = textOf(holder, {
        Name = "Sub", Text = tostring(sub or ""), Size = UDim2.new(1, -20, 0, 13),
        Font = FONT_SEMI, TextSize = 11, TextColor3 = colors.sub,
    })
    local function layoutText()
        local hasSub = subLabel.Text ~= ""
        titleLabel.Position = UDim2.new(0, 10, 1, hasSub and -36 or -24)
        subLabel.Position = UDim2.new(0, 10, 1, -20)
        subLabel.Visible = hasSub
    end
    layoutText()

    local hoverTarget = holder
    if type(o.Callback) == "function" then
        local hit = new("TextButton", {
            Name = "Hit", BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
            Size = UDim2.fromScale(1, 1), Parent = holder,
        })
        connect(hit.Activated, function() spawnCallback(o.Callback) end)
        hoverTarget = hit
    end
    bindHover(hoverTarget, function(on) b.SetHover(on) end)

    self:_register(holder, tostring(title or "") .. " " .. tostring(sub or ""))
    local obj = { Type = "Banner", Name = tostring(title or "Banner"), Options = o, Parent = self, Instance = holder }
    obj.SetImage = function(a, c) return b.SetImage(A(obj, a, c)) end
    obj.SetTitle = function(a, c)
        local t = tostring(A(obj, a, c))
        titleLabel.Text = t
        obj.Name = t
        return t
    end
    obj.SetSub = function(a, c)
        local t = tostring(A(obj, a, c) or "")
        subLabel.Text = t
        layoutText()
        return t
    end
    obj.Get = function() return titleLabel.Text end
    obj.Update = obj.Get
    register(o, obj)
    return obj
end

for _, alias in ipairs({ "CreateBanner", "NewBanner", "Banner", "AddImage", "CreateImage" }) do Section[alias] = Section.AddBanner end
for _, alias in ipairs({ "CreateToggle", "NewToggle", "Toggle", "Tog" }) do Section[alias] = Section.AddToggle end
for _, alias in ipairs({ "CreateButton", "NewButton", "Button" }) do Section[alias] = Section.AddButton end
for _, alias in ipairs({ "CreateSlider", "NewSlider", "Slider", "Slide", "NumberConstraint" }) do Section[alias] = Section.AddSlider end
for _, alias in ipairs({ "AddDropDown", "NewDropDown", "NewDropdown", "CreateDropdown", "DropDown", "Dropdown", "DD" }) do Section[alias] = Section.AddDropdown end
for _, alias in ipairs({ "AddTextBox", "NewTextBox", "CreateTextBox", "TextBox", "NewTextbox", "CreateTextbox", "Textbox", "Box" }) do Section[alias] = Section.AddTextbox end
for _, alias in ipairs({ "NewKeybind", "CreateKeybind", "Keybind", "Bind" }) do Section[alias] = Section.AddKeybind end
for _, alias in ipairs({ "NewLabel", "CreateLabel", "Label", "Text" }) do Section[alias] = Section.AddLabel end
for _, alias in ipairs({ "AddColorPicker", "NewColorpicker", "NewColorPicker", "CreateColorpicker", "CreateColorPicker" }) do Section[alias] = Section.AddColorpicker end

function Section:SetCollapsed(state, instant)
    state = state and true or false
    if state == self.collapsed then return end
    self.collapsed = state
    local content = self.content
    tween(self.chevron, { Rotation = state and -90 or 0 }, 0.22, Enum.EasingStyle.Quint)
    self._ctoken = (self._ctoken or 0) + 1
    local token = self._ctoken

    -- k = ตัวคูณซูมของหน้าต่าง (header สูง 20 หน่วยเสมอ) ใช้แปลงความสูงจริงเป็นหน่วยตอนออกแบบ
    local k = self.header.AbsoluteSize.Y / UI.secHeadH
    if k < 0.1 then instant = true end
    if content.Visible and content.AutomaticSize == Enum.AutomaticSize.Y then
        self._fullH = content.AbsoluteSize.Y / math.max(k, 0.1)
    end
    local full = self._fullH

    local function settle(hidden)
        content.AutomaticSize = Enum.AutomaticSize.Y
        content.Size = UDim2.new(1, 0, 0, 0)
        content.ClipsDescendants = false
        content.Visible = not hidden
    end

    if instant or not full or full < 2 then
        settle(state)
        return
    end

    if state then
        if content.AutomaticSize == Enum.AutomaticSize.Y then
            content.AutomaticSize = Enum.AutomaticSize.None
            content.Size = UDim2.new(1, 0, 0, full)
        end
        content.ClipsDescendants = true
        tween(content, { Size = UDim2.new(1, 0, 0, 0) }, 0.24, Enum.EasingStyle.Quint)
        task.delay(0.25, function()
            if token == self._ctoken and self.collapsed then settle(true) end
        end)
    else
        if not content.Visible then
            content.AutomaticSize = Enum.AutomaticSize.None
            content.Size = UDim2.new(1, 0, 0, 0)
            content.Visible = true
        end
        content.ClipsDescendants = true
        tween(content, { Size = UDim2.new(1, 0, 0, full) }, 0.3, Enum.EasingStyle.Quint)
        task.delay(0.31, function()
            if token == self._ctoken and not self.collapsed then settle(false) end
        end)
    end
end
function Section:Collapse() self:SetCollapsed(true) end
function Section:Expand() self:SetCollapsed(false) end
function Section:ToggleCollapsed() self:SetCollapsed(not self.collapsed) end
function Section:IsCollapsed() return self.collapsed end

function Tab:CreateSection(...)
    local o = resolve("Section", ...)
    local name = tostring(pick(o, "Name", "Text") or "Section")
    local side = string.lower(tostring(pick(o, "Side") or ""))
    local column
    if side == "right" then
        column = self.right
    elseif side == "left" then
        column = self.left
    else
        column = (self.count.left <= self.count.right) and self.left or self.right
    end
    if column == self.left then
        self.count.left = self.count.left + 1
    else
        self.count.right = self.count.right + 1
    end

    local frame = new("Frame", {
        BackgroundColor3 = colors.panel,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = #self.sections + 1,
        Parent = column,
    })
    frame.BackgroundTransparency = 1
    listLayout(frame, 3)
    local topLine = new("Frame", {
        Name = "TopLine", Size = UDim2.new(1, 0, 0, 2), BorderSizePixel = 0, LayoutOrder = -1, Parent = frame,
    })
    accent(topLine, "BackgroundColor3")

    local header = new("TextButton", {
        BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
        Size = UDim2.new(1, 0, 0, UI.secHeadH), LayoutOrder = 0, Parent = frame,
    })
    local secTitle = textOf(header, {
        Text = name, Size = UDim2.new(1, -20, 1, 0), TextSize = UI.textSection,
        Font = Enum.Font.GothamBold, TextColor3 = colors.text,
    })
    -- ไอคอนหน้าชื่อ Section (Icon = "star")
    local secSpec = pick(o, "Icon")
    if secSpec == nil then secSpec = "sliders" end
    local secIcon = makeIcon(header, secSpec, 14, colors.accent)
    if secIcon then
        secIcon.Instance.AnchorPoint = Vector2.new(0, 0.5)
        secIcon.Instance.Position = UDim2.new(0, 6, 0.5, 0)
        secTitle.Position = UDim2.fromOffset(28, 0)
        secTitle.Size = UDim2.new(1, -48, 1, 0)
        onAccent(function() secIcon.SetColor(colors.accent, false) end)
    end
    -- ชี้ที่ชื่อ Section → ชื่อเปลี่ยนเป็นสีธีม
    bindHover(header, function(on)
        if not fxOn("hover") then on = false end
        tween(secTitle, { TextColor3 = on and colors.accent or colors.text }, 0.18)
        if secIcon then
            tween(secIcon.Scale, { Scale = on and 1.15 or 1 }, 0.2, on and Enum.EasingStyle.Back or Enum.EasingStyle.Quint)
        end
    end)
    local chevron = textOf(header, {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.fromOffset(14, 14), Text = "▼", TextSize = 8,
        TextXAlignment = Enum.TextXAlignment.Center, TextColor3 = colors.subtext,
        Visible = library.configuration.showSectionArrow == true,
    })
    local content = new("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = 1,
        Parent = frame,
    })
    listLayout(content, UI.contentGap)

    local sec = setmetatable({
        Type = "Section", Name = name, Parent = self, frame = frame, content = content,
        chevron = chevron, header = header, page = self.page, entries = {}, _order = 0, collapsed = false,
        Instance = frame, Flags = library.flags, _column = column,
    }, Section)
    -- ตอนแท็บอยู่ด้านข้าง → Section ใหม่ลงคอลัมน์เดียวเต็มความกว้างเลย (ไม่แบ่งซ้าย/ขวา)
    if self.Parent and self.Parent.single then frame.Parent = self.left end
    connect(header.Activated, function()
        sec:ToggleCollapsed()
    end)
    table.insert(self.sections, sec)
    return sec
end
for _, alias in ipairs({ "AddSection", "NewSection", "Section", "Sec", "S" }) do Tab[alias] = Tab.CreateSection end

-- โหมดแท็บด้านข้าง: ชื่อแท็บบรรทัดเดียวชิดซ้ายถัดจากไอคอน (ตัดท้ายด้วย ... ถ้ายาว) และซ่อนบรรทัดรอง
-- เพราะแถบข้างแคบ ข้อความรองยาว ๆ จะล้นไปทับไอคอนและโดนตัดขอบ ; โหมดแท็บบนกลับเป็นแบบเดิม
function Tab:_applySideText(side)
    local active = self.Parent ~= nil and self.Parent.activeTab == self
    local align = side and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
    local trunc = side and Enum.TextTruncate.AtEnd or Enum.TextTruncate.None
    if self.nameLabel then
        self.nameLabel.TextXAlignment = align
        self.nameLabel.TextTruncate = trunc
        self.nameLabel.TextSize = side and 12 or 11
    end
    if self.subLabel then
        self.subLabel.TextXAlignment = align
        self.subLabel.TextTruncate = trunc
    end
    if self.corner then self.corner.CornerRadius = UDim.new(0, 3) end
    if self.icon then
        self.icon.Instance.Position = UDim2.new(0, (side and 11 or 8) + (self.iconPx or 17) / 2, 0.5, 0)
    end
    -- แถบข้าง = ขีดสีธีมด้านขวา / แถบบน = เส้นใต้
    if self.marker then
        self.marker.Visible = side and active
        self.marker.Size = UDim2.fromOffset(6, (side and active) and 25 or 0)
    end
    if self.underline then self.underline.Visible = (not side) and active end
end

-- single = true เฉพาะตอนหน้าต่างแคบ (ปกติสองคอลัมน์ เลื่อนแยกกัน)
function Tab:_applyColumns(single)
    local half = math.ceil(UI.colGap / 2)
    if single then
        self.left.Size = UDim2.new(1, 0, 1, 0)
        self.right.Visible = false
        for _, sec in ipairs(self.sections) do
            sec.frame.Parent = self.left
        end
    else
        self.left.Size = UDim2.new(0.5, -half, 1, 0)
        self.right.Visible = true
        for _, sec in ipairs(self.sections) do
            sec.frame.Parent = sec._column or self.left
        end
    end
end

function Window:_singleColumn()
    local w = (self.dw or UI.winW) - (self.tabSide and (UI.sideR + 14) or 2 * UI.pad)
    return w < 300
end

-- ===================== อนิเมชันสลับแท็บ =====================
-- ปิดได้ที่ library.configuration.effects.tabTransition = false (สลับแท็บแบบทันที)

-- tween ของ holder (หน้าเนื้อหา) แบบยกเลิกตัวเก่าที่ค้างอยู่ก่อน กันชนกันตอนกดรัว ๆ
local function holderTween(t, props, dur, style, dir)
    t._tw = t._tw or {}
    for k in pairs(props) do
        if t._tw[k] then t._tw[k]:Cancel() end
    end
    local tw = tween(t.holder, props, dur, style, dir)
    for k in pairs(props) do t._tw[k] = tw end
    return tw
end

local function holderReset(t)
    if t._tw then
        for _, tw in pairs(t._tw) do tw:Cancel() end
    end
    t._tw = {}
    t.holder.Position = UDim2.fromOffset(0, 0)
    t.holder.GroupTransparency = 0
end

-- ===================== สลับตำแหน่งแท็บ: ด้านบน <-> ด้านข้าง =====================
-- ปุ่มที่หัวหน้าต่าง (ไอคอนกรอบ + แถบสี) หรือ window:ToggleTabLayout() / window:SetTabLayout("side" | "top")
-- กดแล้วแท็บทุกอันไหลจากแถวด้านบนไปเรียงเป็นแถบด้านข้าง (หรือกลับกัน) ทีละอัน, พื้นที่เนื้อหาเลื่อนตาม
-- ปิดอนิเมชันได้ที่ library.configuration.effects.tabTransition = false (สลับแบบทันที)

-- ตำแหน่ง/ขนาดของ แถบแท็บ และ พื้นที่เนื้อหา ในแต่ละโหมด (จุดเริ่มของแถบแท็บอยู่ที่เดิมทั้งสองโหมด)
function Window:_tabRects(side)
    local barPos = UDim2.fromOffset(side and UI.sideX or 10, side and UI.sideBarY or UI.barY)
    local barSize, pagesPos, pagesSize
    if side then
        -- แถบข้างอยู่ใต้บล็อกโลโก้/ชื่อ (คอลัมน์ซ้าย) ; เนื้อหาเริ่มหลังเส้นแบ่งแนวตั้ง และอยู่ใต้เส้นใต้หัวหน้าต่าง
        local sw = UI.sideW
        barSize = UDim2.new(0, sw, 1, -(UI.sideBarY + 10))
        local left, top = UI.sideR + 8, UI.header + 3
        pagesPos = UDim2.fromOffset(left, top)
        pagesSize = UDim2.new(1, -(left + 5), 1, -(top + 6))
    else
        local pagesTop = UI.barY + UI.barH + 8
        barSize = UDim2.new(1, -20, 0, UI.barH)
        pagesPos = UDim2.fromOffset(UI.pad, pagesTop)
        pagesSize = UDim2.new(1, -2 * UI.pad, 1, -(pagesTop + 8))
    end
    return barPos, barSize, pagesPos, pagesSize
end

-- เป้าหมายของปุ่มแท็บแต่ละอัน (ตำแหน่ง + ขนาด + กรอบตัวหนังสือ) ในแต่ละโหมด  /  total = ความยาวรวมของแถว
function Window:_tabTargets(side)
    local list, x, y = {}, 0, 0
    local innerW = UI.sideW - 2 * UI.tabPad
    local gpos = {}                    -- ชื่อกลุ่ม → ตำแหน่ง Y ของหัวข้อกลุ่ม (โหมดข้างเท่านั้น)
    local prevGroup = nil
    for i, t in ipairs(self.tabs) do
        local c = {}
        if side then
            -- เจอกลุ่มใหม่ → เว้นช่องไฟ + วางหัวข้อกลุ่ม (BOSSES / WORLD / ...) ก่อนแท็บของกลุ่มนั้น
            local g = t.group
            if g ~= prevGroup then
                prevGroup = g
                if y > 0 then y = y + UI.groupGap end
                if g then
                    gpos[g] = y
                    y = y + UI.groupH + 2
                end
            end
            local hidden = (g ~= nil) and self.groupCollapsed ~= nil and self.groupCollapsed[g] == true
            c.hidden = hidden
            c.pos = UDim2.fromOffset(0, y)
            c.size = UDim2.fromOffset(innerW, UI.sideTabH)
            -- ตัวหนังสืออยู่ชิดซ้ายถัดจากไอคอน (เหมือนรูป)
            local lead = (t.iconShift > 0) and (11 + (t.iconPx or 17) + 9) or 12
            local cw = math.max(innerW - lead - 6, 10)
            c.cpos = UDim2.fromOffset(lead, 0)
            c.csize = UDim2.new(0, cw, 1, 0)
            if not hidden then y = y + UI.sideTabH + UI.sideItemGap end
        else
            c.pos = UDim2.fromOffset(x, 0)
            c.size = UDim2.fromOffset(t.width, UI.tabH)
            c.cpos = UDim2.fromOffset(t.iconShift, 0)
            c.csize = UDim2.new(1, -t.iconShift, 1, 0)
            x = x + t.width + UI.tabGap
        end
        list[i] = c
    end
    local total = side and math.max(y, 0) or math.max(x - UI.tabGap, 0)
    return list, total, gpos
end

-- ===================== กลุ่มแท็บ (หัวข้อ BOSSES / WORLD / SYSTEM ในแถบข้าง) =====================
-- window:CreateTab({ Name = "Shops", Icon = "bag", Group = "WORLD" })  → แท็บที่ Group เดียวกันจะอยู่ใต้หัวข้อเดียวกัน
-- กดที่หัวข้อกลุ่มเพื่อพับ/ขยาย  ·  window:SetGroupCollapsed("WORLD", true)  ·  ใช้เฉพาะโหมดแท็บข้าง (แท็บบนไม่มีหัวข้อ)
function Window:_ensureGroup(name)
    self.groupMap = self.groupMap or {}
    self.groups = self.groups or {}
    self.groupCollapsed = self.groupCollapsed or {}
    local g = self.groupMap[name]
    if g then return g end
    local btn = new("TextButton", {
        Name = "Group", BackgroundTransparency = 1, AutoButtonColor = false, Text = "", BorderSizePixel = 0,
        Size = UDim2.fromOffset(UI.sideW - 2 * UI.tabPad, UI.groupH), Visible = false, Parent = self.tabBar,
    })
    local label = textOf(btn, {
        Name = "Label", Text = string.upper(name), Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -30, 1, 0),
        Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = colors.groupText,
    })
    local chev = makeIcon(btn, "down", 10, colors.groupText)
    if chev then
        chev.Instance.AnchorPoint = Vector2.new(0.5, 0.5)
        chev.Instance.Position = UDim2.new(1, -14, 0.5, 0)
    end
    g = { name = name, button = btn, label = label, chev = chev }
    bindHover(btn, function(on)
        if not fxOn("hover") then on = false end
        tween(label, { TextColor3 = on and colors.tabText or colors.groupText }, 0.14)
        if chev then chev.SetColor(on and colors.tabText or colors.groupText, true) end
    end)
    connect(btn.Activated, function()
        self:SetGroupCollapsed(name, not self.groupCollapsed[name])
    end)
    self.groupMap[name] = g
    table.insert(self.groups, g)
    return g
end

-- วางหัวข้อกลุ่มตามตำแหน่งที่ _tabTargets คำนวณ (โหมดบน = ซ่อนทั้งหมด) ; fade = ค่อย ๆ จางเข้า
function Window:_placeGroups(side, gpos, fade)
    for _, g in ipairs(self.groups or {}) do
        local y = side and gpos and gpos[g.name] or nil
        if y ~= nil then
            g.button.Position = UDim2.fromOffset(0, y)
            g.button.Size = UDim2.fromOffset(UI.sideW - 2 * UI.tabPad, UI.groupH)
            if fade and not g.button.Visible then
                g.label.TextTransparency = 1
                tween(g.label, { TextTransparency = 0 }, 0.3, Enum.EasingStyle.Quad)
            end
            g.button.Visible = true
        else
            g.button.Visible = false
        end
    end
end

-- จัดแท็บแถบข้างใหม่ทันที (ตอนพับ/ขยายกลุ่ม) — ตัวที่เหลือเลื่อนนุ่ม ๆ
function Window:_relayoutSide(animate)
    local targets, total, gpos = self:_tabTargets(true)
    self.tabBar.CanvasSize = UDim2.fromOffset(0, total + 2 * UI.tabPad)
    for i, t in ipairs(self.tabs) do
        local c = targets[i]
        if c.hidden then
            t.button.Visible = false
            t.button.Position = c.pos
        else
            local wasHidden = not t.button.Visible
            t.button.Visible = true
            if animate and not wasHidden then
                tween(t.button, { Position = c.pos }, 0.25, Enum.EasingStyle.Quint)
            else
                t.button.Position = c.pos
            end
        end
    end
    for _, g in ipairs(self.groups or {}) do
        local y = gpos[g.name]
        if y ~= nil then
            if animate then
                tween(g.button, { Position = UDim2.fromOffset(0, y) }, 0.25, Enum.EasingStyle.Quint)
            else
                g.button.Position = UDim2.fromOffset(0, y)
            end
        end
    end
end

function Window:SetGroupCollapsed(name, state)
    local g = self.groupMap and self.groupMap[tostring(name)]
    if not g then return false end
    state = state and true or false
    if (self.groupCollapsed[g.name] == true) == state then return state end
    self.groupCollapsed[g.name] = state or nil
    if g.chev then tween(g.chev.Instance, { Rotation = state and -90 or 0 }, 0.22, Enum.EasingStyle.Quint) end
    if self.tabSide and not self._layoutBusy then self:_relayoutSide(true) end
    return state
end
function Window:IsGroupCollapsed(name)
    return self.groupCollapsed ~= nil and self.groupCollapsed[tostring(name)] == true
end

function Window:_cancelLayoutTweens()
    if self._lt then
        for _, tw in ipairs(self._lt) do pcall(function() tw:Cancel() end) end
    end
    self._lt = {}
end

local function layoutTween(self, inst, props, dur, style, dir)
    local tw = tween(inst, props, dur, style, dir)
    self._lt[#self._lt + 1] = tw
    return tw
end

-- กรอบแถบแท็บ (พื้น + ขอบ) : ซ่อนตอนปุ่มแท็บกำลังบินสลับตำแหน่ง แล้วค่อยจางกลับมา
function Window:_showStrip(fade)
    local bar, st = self.tabBar, self.barStroke
    -- แถบข้าง = พื้นโปร่งไม่มีกรอบ (แยกจากเนื้อหาด้วยเส้นแบ่งแนวตั้ง) / แถบบน = กรอบมนมีขอบ
    local flat = self.tabSide == true
    bar:SetAttribute("SideFlat", flat)
    local bg = flat and 1 or trans("panel")
    local stT = flat and 1 or 0.1
    if fade then
        bar.BackgroundTransparency = 1
        tween(bar, { BackgroundTransparency = bg }, 0.3)
        if st then
            st.Transparency = 1
            tween(st, { Transparency = stT }, 0.3)
        end
    else
        bar.BackgroundTransparency = bg
        if st then st.Transparency = stT end
    end
end

function Window:_hideStrip()
    self.tabBar.BackgroundTransparency = 1
    if self.barStroke then self.barStroke.Transparency = 1 end
end

function Window:_applyTabLayout(side, animate)
    side = side and true or false
    local from = self.tabSide
    self.tabSide = side
    self._layoutToken = (self._layoutToken or 0) + 1
    local token = self._layoutToken
    self:_cancelLayoutTweens()

    local bar, pages = self.tabBar, self.pages
    local barPos, barSize, pagesPos, pagesSize = self:_tabRects(side)
    local targets, total, gpos = self:_tabTargets(side)
    local canvas = side and UDim2.fromOffset(0, total + 2 * UI.tabPad) or UDim2.fromOffset(total + 2 * UI.tabPad, 0)
    local scrollDir = side and Enum.ScrollingDirection.Y or Enum.ScrollingDirection.X

    -- เส้นแบ่งที่หัวหน้าต่าง/แถบข้าง (แนวตั้งยาวลงมาเมื่อแท็บอยู่ข้าง)
    if self._setChrome then self._setChrome(side, animate and from ~= nil and from ~= side) end

    local function finalize(fade)
        self._layoutBusy = false
        self:_showStrip(fade)
        bar.Position = barPos
        bar.Size = barSize
        bar.AutomaticCanvasSize = Enum.AutomaticSize.None
        bar.CanvasSize = canvas
        bar.ScrollingDirection = scrollDir
        bar.CanvasPosition = Vector2.new(0, 0)
        pages.Position = pagesPos
        pages.Size = pagesSize
        self.single = self:_singleColumn()
        for i, t in ipairs(self.tabs) do
            local c = targets[i]
            t:_applyColumns(self.single)
            t:_applySideText(side)
            t.button.Position = c.pos
            t.button.Size = c.size
            t.content.Position = c.cpos
            t.content.Size = c.csize
            t.button.Visible = not c.hidden          -- แท็บในกลุ่มที่พับอยู่ซ่อนไว้ (เฉพาะแถบข้าง)
        end
        self:_placeGroups(side, gpos, fade)
    end

    local canAnimate = animate and from ~= nil and from ~= side and #self.tabs > 0
        and fxOn("tabTransition") and self.root.Visible
    if not canAnimate then
        finalize()
        return
    end

    -- ===== อนิเมชัน =====
    self._layoutBusy = true
    local dur = 0.55
    local topT, topTotal = self:_tabTargets(false)
    local sideT, sideTotal = self:_tabTargets(true)

    -- ระหว่างเคลื่อนที่ ให้แถบแท็บ (โปร่งใส) ใหญ่เต็มพื้นที่ แล้วค่อยหดเป็นขนาดจริงตอนจบ → ปุ่มไม่โดนตัดขอบระหว่างบิน
    self:_hideStrip()
    if not side then self:_placeGroups(false) end      -- กลับขึ้นบน: หัวข้อกลุ่มหายไปก่อน
    for _, t in ipairs(self.tabs) do t.button.Visible = true end   -- ระหว่างบินให้เห็นครบทุกแท็บ (กลุ่มที่พับจะซ่อนตอนจบ)
    bar.Position = barPos
    bar.Size = UDim2.new(1, -20, 1, -(UI.barY + 10))
    bar.AutomaticCanvasSize = Enum.AutomaticSize.None
    bar.CanvasSize = UDim2.fromOffset(topTotal + 2 * UI.tabPad, sideTotal + 2 * UI.tabPad)
    bar.ScrollingDirection = Enum.ScrollingDirection.XY
    if bar.CanvasPosition.Magnitude > 0.5 then
        layoutTween(self, bar, { CanvasPosition = Vector2.new(0, 0) }, dur, Enum.EasingStyle.Quint)
    end

    -- ปุ่มแท็บไหลไปตำแหน่งใหม่ทีละอัน (หน่วงเวลาต่อกัน) + ขอบวาบสีธีม + ตัวหนังสือสไลด์ตาม
    local n = #self.tabs
    local stagger = math.min(0.045, 0.22 / math.max(n - 1, 1))
    local order = {}
    for i = 1, n do order[i] = i end
    if not side then
        -- ย้อนกลับขึ้นด้านบน: ให้ตัวล่างสุดนำก่อน จะได้ดูเหมือน "ดูดกลับขึ้นไป"
        for i = 1, n do order[i] = n - i + 1 end
    end
    local lastDelay = 0
    for step, i in ipairs(order) do
        local t, c = self.tabs[i], targets[i]
        local delay = (step - 1) * stagger
        lastDelay = delay
        task.delay(delay, function()
            if self._layoutToken ~= token then return end
            layoutTween(self, t.button, { Position = c.pos, Size = c.size }, dur, Enum.EasingStyle.Quint)
            layoutTween(self, t.content, { Position = c.cpos, Size = c.csize }, dur, Enum.EasingStyle.Quint)
            t.stroke.Thickness = 2.6
            layoutTween(self, t.stroke, { Thickness = 1.4 }, 0.5, Enum.EasingStyle.Quint)
        end)
    end

    -- พื้นที่เนื้อหา: จางหาย → ย้ายไปที่ใหม่ตอนมองไม่เห็น → สไลด์เข้ามาแล้วชัดขึ้น
    local act = self.activeTab
    if act then
        holderTween(act, { GroupTransparency = 1 }, 0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    end
    task.delay(0.18, function()
        if self._layoutToken ~= token then return end
        pages.Position = pagesPos
        pages.Size = pagesSize
        self.single = self:_singleColumn()
        for _, t in ipairs(self.tabs) do t:_applyColumns(self.single); t:_applySideText(side) end
        local a = self.activeTab
        if a then
            a.holder.Position = side and UDim2.fromOffset(-26, 0) or UDim2.fromOffset(0, -18)
            holderTween(a, { Position = UDim2.fromOffset(0, 0) }, 0.5, Enum.EasingStyle.Quint)
            holderTween(a, { GroupTransparency = 0 }, 0.34, Enum.EasingStyle.Quad)
        end
    end)

    -- ขอบหน้าต่างวาบ + หน้าต่างเด้งเบา ๆ (เหมือนตอนสลับแท็บ)
    if self.glowStroke then
        self.glowStroke.Transparency = 0.5
        layoutTween(self, self.glowStroke, { Transparency = 0.97 }, 0.7, Enum.EasingStyle.Quad)
    end
    if self.mainStroke then
        self.mainStroke.Thickness = 2
        layoutTween(self, self.mainStroke, { Thickness = UI.winStroke }, 0.55, Enum.EasingStyle.Quint)
    end
    if fxOn("bounce") then
        local fit = self.fit or 1
        self.scale.Scale = fit * 0.986
        layoutTween(self, self.scale, { Scale = fit }, 0.5, Enum.EasingStyle.Back)
    end

    -- จบอนิเมชัน: ตั้งค่าจริง (หดแถบแท็บ, ตั้งทิศการเลื่อน) แล้วเลื่อนให้เห็นแท็บที่เลือก
    task.delay(dur + lastDelay + 0.06, function()
        if self._layoutToken ~= token then return end
        finalize(true)
        local a = self.activeTab
        if a then
            holderTween(a, { GroupTransparency = 0 }, 0.05)
            self:_revealTab(a)
        end
    end)
end

-- window:SetTabLayout("side")  แท็บอยู่ด้านข้าง
-- window:SetTabLayout("top")   แท็บอยู่ด้านบน
-- window:SetTabLayout()        สลับไปอีกแบบ (เหมือนกดปุ่ม)
function Window:SetTabLayout(mode, silent)
    local side
    if type(mode) == "string" then
        local m = string.lower(mode)
        side = (m == "side" or m == "left" or m == "sidebar" or m == "vertical")
    elseif type(mode) == "boolean" then
        side = mode
    else
        side = not self.tabSide
    end
    if side == self.tabSide then return side end
    self:_applyTabLayout(side, not silent)
    return side
end
function Window:ToggleTabLayout() return self:SetTabLayout() end
function Window:IsTabSide() return self.tabSide == true end

-- เลื่อนแถบแท็บให้แท็บที่เลือกมาอยู่กลางแถบ (กรณีมีแท็บเยอะจนต้องเลื่อน)
function Window:_revealTab(tab)
    local bar, btn = self.tabBar, tab.button
    if not bar or not btn then return end
    if self._layoutBusy then return end
    if self.tabSide then
        -- แท็บอยู่ด้านข้าง → เลื่อนขึ้น/ลง
        if bar.AbsoluteSize.Y < 2 or btn.AbsoluteSize.Y < 2 then return end
        local barH = bar.AbsoluteSize.Y
        local canvasH = bar.AbsoluteCanvasSize.Y
        if canvasH <= barH + 1 then return end
        local kk = fxK()
        local btnMid = btn.AbsolutePosition.Y - bar.AbsolutePosition.Y + btn.AbsoluteSize.Y / 2
        local goal = math.clamp(bar.CanvasPosition.Y + (btnMid - barH / 2) / kk, 0, (canvasH - barH) / kk)
        tween(bar, { CanvasPosition = Vector2.new(0, goal) }, 0.38, Enum.EasingStyle.Quint)
        return
    end
    if bar.AbsoluteSize.X < 2 or btn.AbsoluteSize.X < 2 then return end
    local barW = bar.AbsoluteSize.X
    local canvasW = bar.AbsoluteCanvasSize.X
    if canvasW <= barW + 1 then return end
    local k = fxK()
    local btnCenter = btn.AbsolutePosition.X - bar.AbsolutePosition.X + btn.AbsoluteSize.X / 2
    local target = math.clamp(bar.CanvasPosition.X + (btnCenter - barW / 2) / k, 0, (canvasW - barW) / k)
    tween(bar, { CanvasPosition = Vector2.new(target, 0) }, 0.38, Enum.EasingStyle.Quint)
end

-- เอฟเฟคฉากหลังตอนสลับแท็บ: แสงกวาด + Section เด้งทีละอัน + ขอบหน้าต่างวาบ + หน้าต่างกระแทกเบา ๆ
function Window:_playTabFx(tab, dir)
    -- 1) แถบแสงสีธีมกวาดผ่านพื้นที่เนื้อหา (ไปทางเดียวกับที่หน้าใหม่เลื่อนเข้ามา)
    local band = new("Frame", {
        Name = "TabSweep",
        BackgroundColor3 = colors.accent,
        BorderSizePixel = 0,
        Active = false,
        Size = UDim2.fromScale(1, 1),
        ZIndex = 20,
        Parent = self.pages,
    })
    accent(band, "BackgroundColor3")
    local grad = new("UIGradient", {
        Rotation = 14,
        Offset = Vector2.new(dir, 0),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.34, 1),
            NumberSequenceKeypoint.new(0.5, 0.7),
            NumberSequenceKeypoint.new(0.66, 1),
            NumberSequenceKeypoint.new(1, 1),
        }),
        Parent = band,
    })
    tween(grad, { Offset = Vector2.new(-dir, 0) }, 0.6, Enum.EasingStyle.Quint)
    Debris:AddItem(band, 0.75)

    -- 2) Section ในหน้าใหม่เด้งขึ้นมาทีละอัน (ซ้าย→ขวา / บน→ล่าง) — เฉพาะตอนเปิด effects.bounce
    for i, sec in ipairs(tab.sections) do
        if i > 8 or not fxOn("bounce") then break end
        local f = sec.frame
        local old = f:FindFirstChild("TabPop")
        if old then old:Destroy() end
        local us = new("UIScale", { Name = "TabPop", Scale = 0.93, Parent = f })
        task.delay(0.05 + (i - 1) * 0.055, function()
            if not us.Parent then return end
            tween(us, { Scale = 1 }, 0.45, Enum.EasingStyle.Back)
            task.delay(0.5, function() us:Destroy() end)
        end)
    end

    -- 3) ขอบหน้าต่างวาบเป็นสีธีม + หน้าต่างยุบนิดแล้วเด้งกลับ
    if self.Visible then
        if self.glowStroke then
            self.glowStroke.Transparency = 0.5
            tween(self.glowStroke, { Transparency = 0.97 }, 0.7, Enum.EasingStyle.Quad)
        end
        if self.mainStroke then
            self.mainStroke.Thickness = 2
            tween(self.mainStroke, { Thickness = UI.winStroke }, 0.55, Enum.EasingStyle.Quint)
        end
        if fxOn("bounce") then
            local fit = self.fit or 1
            self.scale.Scale = fit * 0.986
            tween(self.scale, { Scale = fit }, 0.5, Enum.EasingStyle.Back)
        end
    end
end

function Tab:_iconColor(on)
    return on and colors.accent or colors.accent:Lerp(colors.window, 0.3)
end

function Window:SelectTab(tab, dirHint)
    if type(tab) == "number" then tab = self.tabs[tab] end
    if not tab then return end
    -- เลือกแท็บที่อยู่ในกลุ่มที่พับไว้ → กางกลุ่มให้เห็นแท็บ
    if tab.group and self.groupCollapsed and self.groupCollapsed[tab.group] then
        self:SetGroupCollapsed(tab.group, false)
    end
    local prev = self.activeTab
    local newIdx, prevIdx = 0, 0
    for i, t in ipairs(self.tabs) do
        if t == tab then newIdx = i end
        if t == prev then prevIdx = i end
    end
    local changed = (prev ~= tab)
    local animate = changed and prev ~= nil and fxOn("tabTransition") and self.root.Visible
    local dir = dirHint or ((newIdx >= prevIdx) and 1 or -1)
    self._selToken = (self._selToken or 0) + 1
    local token = self._selToken

    for _, t in ipairs(self.tabs) do
        local on = (t == tab)

        -- การ์ดแท็บ: สีพื้นเท่ากันทุกอัน ตัวที่เลือกสว่างกว่า + ขีดสีธีมด้านขวา
        if on and animate then
            t.button.BackgroundColor3 = colors.tab:Lerp(colors.accent, 0.22)
        end
        tween(t.button, { BackgroundColor3 = colors.tab, BackgroundTransparency = 0 }, (on and animate) and 0.5 or 0.2, Enum.EasingStyle.Quint)
        tween(t.stroke, { Transparency = 1 }, 0.2, Enum.EasingStyle.Quint)
        tween(t.nameLabel, { TextColor3 = on and colors.text or colors.tabText }, 0.2, Enum.EasingStyle.Quint)
        if t.subLabel then
            tween(t.subLabel, { TextColor3 = on and colors.subtext or colors.tabSub }, 0.2, Enum.EasingStyle.Quint)
        end
        if t.icon then
            t.icon.SetColor(t:_iconColor(on), true)
            if on and animate then
                -- ไอคอนหมุนเข้ามา
                t.icon.Instance.Rotation = -200
                tween(t.icon.Instance, { Rotation = 0 }, 0.55, Enum.EasingStyle.Back)
            end
        end
        t.marker.Visible = on and self.tabSide == true
        if on and animate then t.marker.Size = UDim2.fromOffset(6, 4) end
        tween(t.marker, { Size = UDim2.fromOffset(6, on and 25 or 0) }, 0.3, Enum.EasingStyle.Back)
        if on then
            if changed and not self.tabSide then
                -- underline grows out from the middle of the selected tab
                t.underline.Size = UDim2.new(0, 0, 0, 1)
                t.underline.Visible = true
                tween(t.underline, { Size = UDim2.new(0.55, 0, 0, 1) }, 0.32, Enum.EasingStyle.Quint)
            end
        else
            t.underline.Visible = false
        end

        -- หน้าเนื้อหา
        local h = t.holder
        if on then
            holderReset(t)
            h.Visible = true
            if animate then
                -- หน้าใหม่รอหน้าเก่าออกนิดนึง แล้วสไลด์เข้า + ค่อย ๆ ชัด
                h.Position = UDim2.fromOffset(dir * 46, 0)
                h.GroupTransparency = 1
                task.delay(0.08, function()
                    if self._selToken ~= token then return end
                    holderTween(t, { Position = UDim2.fromOffset(0, 0) }, 0.46, Enum.EasingStyle.Quint)
                    holderTween(t, { GroupTransparency = 0 }, 0.32, Enum.EasingStyle.Quad)
                end)
            end
        elseif t == prev and animate then
            -- หน้าเก่าสไลด์สวนทางออกไป + จางหาย
            holderTween(t, { Position = UDim2.fromOffset(-dir * 46, 0) }, 0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            holderTween(t, { GroupTransparency = 1 }, 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            task.delay(0.26, function()
                if self._selToken == token then h.Visible = false end
            end)
        else
            holderReset(t)
            h.Visible = false
        end
    end

    self.activeTab = tab
    if self._setSwitchLabel then self._setSwitchLabel(tab.Name, animate) end
    if changed and prev ~= nil and self.root.Visible then self:_revealTab(tab) end
    if animate then self:_playTabFx(tab, dir) end
    self:_applySearch()
end

-- สลับแท็บไปข้างหน้า (step = 1) หรือย้อนกลับ (step = -1) วนรอบได้
function Window:CycleTab(step)
    local n = #self.tabs
    if n < 2 then return self.activeTab end
    local idx = 1
    for i, t in ipairs(self.tabs) do
        if t == self.activeTab then idx = i break end
    end
    step = ((tonumber(step) or 1) >= 0) and 1 or -1
    local nxt = ((idx - 1 + step) % n) + 1
    self:SelectTab(self.tabs[nxt], step)
    return self.activeTab
end
function Window:NextTab() return self:CycleTab(1) end
function Window:PrevTab() return self:CycleTab(-1) end

function Window:_applySearch()
    local q = string.lower(self.searchBox.Text or "")
    q = q:gsub("^%s+", ""):gsub("%s+$", "")
    local tab = self.activeTab
    if not tab then return end
    for _, sec in ipairs(tab.sections) do
        if q == "" then
            sec.frame.Visible = true
            for _, e in ipairs(sec.entries) do e.frame.Visible = true end
        else
            local secMatch = string.find(string.lower(sec.Name), q, 1, true) ~= nil
            local any = secMatch
            for _, e in ipairs(sec.entries) do
                local m = secMatch or (string.find(e.text, q, 1, true) ~= nil)
                e.frame.Visible = m
                any = any or m
            end
            sec.frame.Visible = any
        end
    end
end

function Window:CreateTab(...)
    local o = resolve("Tab", ...)
    local name = tostring(pick(o, "Name", "Text") or "Tab")
    local sub = pick(o, "Sub", "Description", "Subtitle")
    if sub ~= nil then sub = tostring(sub) end
    if sub == "" then sub = nil end
    -- Group = "BOSSES" → แท็บอยู่ใต้หัวข้อกลุ่มนี้ในแถบข้าง (แท็บกลุ่มเดียวกันจะถูกจัดให้ติดกันเอง)
    local group = pick(o, "Group", "Category")
    if group ~= nil then
        group = tostring(group)
        if group == "" then group = nil end
    end
    if group then self:_ensureGroup(group) end
    -- หัวเรื่องใหญ่ + คำอธิบายบนสุดของหน้า (ตามรูปตัวอย่าง) : PageHeader = false ปิดเฉพาะแท็บนี้
    local pageHead = pick(o, "PageHeader")
    if pageHead == nil then pageHead = library.configuration.pageHeader end
    pageHead = (pageHead ~= false)
    local PH = pageHead and (sub and 54 or 36) or 0

    -- ความกว้างแท็บคำนวณจากข้อความ ครั้งเดียวตอนสร้าง (ขั้นต่ำเท่ากันทุกแท็บ เหมือนในรูป)
    -- ไม่ใช้ AutomaticSize / UIListLayout กับตัวปุ่ม → กดเลือกแล้วแท็บจะไม่ขยายใหญ่อีก
    local nameSize, subSize = 11, 9
    local textW = measure(name, nameSize, Enum.Font.GothamBold)
    if sub then textW = math.max(textW, measure(sub, subSize, FONT_SEMI)) end
    -- ไอคอนหน้าชื่อแท็บ: Icon = "home" (หรืออาร์กิวเมนต์ที่ 2 ของ CreateTab) / rbxassetid / ฟังก์ชันวาดเอง
    local iconSpec = pick(o, "Icon", "Image")
    -- ไม่ใส่ Icon → เลือกให้จากชื่อแท็บ (General / Shop / Teleport ...) ; Icon = false → ไม่มีไอคอน
    if iconSpec == nil then iconSpec = hasIcon(string.lower(name)) and string.lower(name) or "component" end
    if not hasIcon(iconSpec) then iconSpec = nil end
    local ICON_PX = 17
    local iconShift = (iconSpec ~= nil) and (ICON_PX + 6) or 0
    local width = math.max(UI.tabMinW, math.ceil(textW) + 16 + iconShift)

    local button = new("TextButton", {
        BackgroundColor3 = colors.tab,
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "",
        Size = UDim2.fromOffset(width, UI.tabH),
        LayoutOrder = #self.tabs + 1,
        Parent = self.tabBar,
    })
    local corner = round(button, 3)
    -- thin grey-blue border; the selected tab gets the bright accent border + underline
    local stroke = outline(button, colors.tabOnLine, 1.2, 1)

    -- ข้อความอยู่ใน content (มี layout ของตัวเอง) ส่วน underline เป็นลูกของปุ่มโดยตรง
    -- จึงไม่ถูก layout นับรวม และมีขนาดเป็นพิกเซลคงที่
    local content = new("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(iconShift, 0),
        Size = UDim2.new(1, -iconShift, 1, 0),
        Parent = button,
    })
    local tabIcon
    if iconSpec ~= nil then
        tabIcon = makeIcon(button, iconSpec, ICON_PX, colors.accent)
        if tabIcon then
            tabIcon.Instance.AnchorPoint = Vector2.new(0.5, 0.5)
            tabIcon.Instance.Position = UDim2.new(0, 8 + ICON_PX / 2, 0.5, 0)
        end
    end
    listLayout(content, 0, nil, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)
    local nameLabel = textOf(content, {
        Text = name, Size = UDim2.new(1, -8, 0, 13), LayoutOrder = 1,
        TextTruncate = Enum.TextTruncate.None, TextXAlignment = Enum.TextXAlignment.Center,
        Font = Enum.Font.GothamBold, TextSize = nameSize, TextColor3 = colors.tabText,
    })
    local subLabel
    if sub then
        subLabel = textOf(content, {
            Text = sub, Size = UDim2.new(1, -8, 0, 12), LayoutOrder = 2,
            TextTruncate = Enum.TextTruncate.None, TextXAlignment = Enum.TextXAlignment.Center,
            Font = Enum.Font.GothamBold, TextSize = subSize, TextColor3 = colors.tabSub,
        })
    end
    local marker = new("Frame", {
        Name = "Marker", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -1, 0.5, 0),
        Size = UDim2.fromOffset(6, 0), BorderSizePixel = 0, Visible = false, ZIndex = 3, Parent = button,
    })
    accent(marker, "BackgroundColor3")
    round(marker, 3)
    local underline = new("Frame", {
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, -2),
        Size = UDim2.new(0.55, 0, 0, 1),
        BorderSizePixel = 0,
        Visible = false,
        Parent = button,
    })
    accent(underline, "BackgroundColor3")
    round(underline, 1)

    -- holder = CanvasGroup ห่อหน้าเนื้อหา เพื่อให้ทั้งหน้า "จาง + สไลด์" ตอนสลับแท็บได้ (GroupTransparency / Position)
    local holder = new("CanvasGroup", {
        Name = "PageHolder",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        GroupTransparency = 0,
        Size = UDim2.fromScale(1, 1),
        Visible = false,
        Parent = self.pages,
    })
    if pageHead then
        local phf = new("Frame", {
            Name = "PageHeader", BackgroundTransparency = 1, BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, PH), Parent = holder,
        })
        textOf(phf, {
            Name = "Title", Text = name, Position = UDim2.fromOffset(3, 4), Size = UDim2.new(1, -6, 0, 24),
            Font = Enum.Font.GothamBold, TextSize = 19,
        })
        if sub then
            textOf(phf, {
                Name = "Description", Text = sub, Position = UDim2.fromOffset(3, 30), Size = UDim2.new(1, -6, 0, 16),
                Font = FONT_SEMI, TextSize = 11, TextColor3 = colors.subtext,
            })
        end
    end
    -- สองคอลัมน์ เลื่อนแยกกัน (แบบในรูปตัวอย่าง)
    local page = new("Frame", {
        Name = "Page", BackgroundTransparency = 1, BorderSizePixel = 0,
        Position = UDim2.fromOffset(0, PH), Size = UDim2.new(1, 0, 1, -PH), Parent = holder,
    })
    listLayout(page, UI.colGap, Enum.FillDirection.Horizontal)
    local half = math.ceil(UI.colGap / 2)
    local function column(order)
        local col = new("ScrollingFrame", {
            Name = "Column" .. order, BackgroundTransparency = 1, BorderSizePixel = 0,
            Size = UDim2.new(0.5, -half, 1, 0), LayoutOrder = order,
            CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollBarThickness = 2, ScrollBarImageColor3 = colors.scroll,
            ScrollingDirection = Enum.ScrollingDirection.Y, Parent = page,
        })
        padding(col, 1, 1, 4, 8)
        listLayout(col, UI.secGap)
        -- ตัวกันพลาด: ถ้าเผลอค้างสถานะ "ปิดการเลื่อน" ไว้ แตะอีกครั้งจะกลับมาเลื่อนได้
        connect(col.InputBegan, function(input)
            if isPress(input) and activeDrags == 0 and not col.ScrollingEnabled then
                col.ScrollingEnabled = true
            end
        end)
        return col
    end
    local left, right = column(1), column(2)

    local tab = setmetatable({
        Type = "Tab", Name = name, Parent = self, button = button, stroke = stroke,
        underline = underline, marker = marker, page = page, holder = holder, left = left, right = right, icon = tabIcon, nameLabel = nameLabel, subLabel = subLabel,
        content = content, width = width, textW = textW, iconShift = iconShift, iconPx = ICON_PX,
        group = group, corner = corner,
        sections = {}, count = { left = 0, right = 0 }, Instance = page, Flags = library.flags,
    }, Tab)
    -- แท็บที่มี Group เดียวกันต้องอยู่ติดกัน → แทรกต่อท้ายแท็บสุดท้ายของกลุ่มนั้น
    local insertAt = #self.tabs + 1
    if group then
        for i = #self.tabs, 1, -1 do
            if self.tabs[i].group == group then
                insertAt = i + 1
                break
            end
        end
    end
    table.insert(self.tabs, insertAt, tab)
    -- จัดตำแหน่งแท็บตามโหมดปัจจุบัน (บน / ข้าง) — ไม่ใช้ UIListLayout แล้ว เพื่อให้ทุกปุ่มเคลื่อนที่ได้
    self:_applyTabLayout(self.tabSide, false)
    -- มีตั้งแต่ 2 แท็บขึ้นไป → โชว์ปุ่มสลับแท็บ ‹ › ที่หัวหน้าต่าง
    if self.layoutHeader then self.layoutHeader() end
    -- เอาเมาส์ชี้แท็บที่ยังไม่ถูกเลือก → สว่างขึ้นเล็กน้อย
    -- ชี้/แตะแท็บที่ยังไม่ถูกเลือก → พื้นสว่างขึ้น + ขอบเรืองสีธีม + เส้นใต้สั้น ๆ โผล่ ; กด → คลื่นกระจาย
    local tabHover = false
    bindHover(button, function(on)
        if not fxOn("hover") then on = false end
        tabHover = on
        if tabIcon then
            tween(tabIcon.Scale, { Scale = on and 1.2 or 1 }, 0.2, on and Enum.EasingStyle.Back or Enum.EasingStyle.Quint)
        end
        if self.activeTab == tab then return end
        tween(button, { BackgroundColor3 = on and colors.rowHover or colors.tab }, 0.15)
        tween(nameLabel, { TextColor3 = on and colors.text or colors.tabText }, 0.15)
        if tabIcon then tabIcon.SetColor(tab:_iconColor(on), true) end
        if on and not self.tabSide then
            underline.Size = UDim2.new(0, 0, 0, 1)
            underline.Visible = true
            tween(underline, { Size = UDim2.new(0.28, 0, 0, 1) }, 0.22, Enum.EasingStyle.Quint)
        else
            tween(underline, { Size = UDim2.new(0, 0, 0, 1) }, 0.16, Enum.EasingStyle.Quint)
            task.delay(0.17, function()
                if self.activeTab ~= tab and not tabHover then underline.Visible = false end
            end)
        end
    end)
    onAccent(function()
        if tabIcon then tabIcon.SetColor(tab:_iconColor(self.activeTab == tab), false) end
    end)
    local tabLayer = fxLayer(button, 3)
    connect(button.InputBegan, function(input)
        if isPress(input) then fxRipple(tabLayer, button, input.Position) end
    end)
    connect(button.Activated, function()
        self:SelectTab(tab)
    end)
    if not self.activeTab then self:SelectTab(tab) end
    return tab
end
for _, alias in ipairs({ "AddTab", "NewTab", "Tab", "T" }) do Window[alias] = Window.CreateTab end

-- window:Toggle()        สลับเปิด/ปิด
-- window:Toggle(true)    เปิด      window:Toggle(false)  ปิด
-- window:Toggle(x, true) ตัวที่สอง = silent (ไม่เล่นเสียง)
function Window:Toggle(state, silent)
    local island = self._island
    if state == nil then
        -- ย่ออยู่ใน Dynamic Island = ตอนนี้ไม่เห็นหน้าต่าง → กดครั้งเดียวต้องเปิดออกมาเลย
        if island and self.Minimized then state = true else state = not self.Visible end
    end
    state = state and true or false

    -- ย่ออยู่ (หน้าต่างอยู่ในแถบแล้ว) : เปิด = ขยายออกจากแถบ / ปิด = จำไว้เฉย ๆ (แถบอยู่บนจอตลอด)
    if island and self.Minimized then
        self.Visible = state
        if state then
            self._silent = silent          -- Toggle(true, true) = ขยายกลับแบบไม่มีเสียง
            self:Minimize(false)
            self._silent = nil
        end
        return state
    end

    if state == self.Visible then return state end
    self.Visible = state
    self._anim = (self._anim or 0) + 1
    local token = self._anim
    local root, body, main, scale = self.root, self.body, self.main, self.scale
    local glow, fit = self.glowStroke, self.fit

    if not silent then library.PlaySound(state and "open" or "close") end

    -- ปุ่มลอยบนมือถือหมุน 180° แล้วหมุนกลับ (แบบไฟล์ตัวอย่าง) — ไม่หมุนตอนเปิดครั้งแรกตอนรันสคริปต์
    if self.mobileSpin and not silent then
        self.mobileSpin()
    end

    -- มี Dynamic Island: หน้าต่างพุ่งออกจาก / เข้าไปในแถบ (ยกเว้นช่วง Intro ที่เด้งขึ้นกลางจอแบบเดิม)
    if self._morph and not self._intro then
        self._morph(state)
        return state
    end

    if state then
        if not root.Visible then
            -- เริ่มจากเล็ก + จาง + ต่ำลงเล็กน้อย แล้วเด้งขึ้นมา
            scale.Scale = fxOn("zoom") and fit * 0.88 or fit
            main.GroupTransparency = 1
            body.Position = UDim2.new(0.5, 0, 0.5, 22)
            if glow then glow.Transparency = 1 end
            root.Visible = true
        end
        if fxOn("zoom") then
            tween(scale, { Scale = fit }, 0.42, fxOn("bounce") and Enum.EasingStyle.Back or Enum.EasingStyle.Quint)
        else
            scale.Scale = fit
        end
        tween(body, { Position = UDim2.fromScale(0.5, 0.5) }, 0.4, Enum.EasingStyle.Quint)
        tween(main, { GroupTransparency = 0 }, 0.28, Enum.EasingStyle.Quad)
        if glow then tween(glow, { Transparency = 0.97 }, 0.55, Enum.EasingStyle.Quad) end
    else
        if fxOn("zoom") then tween(scale, { Scale = fit * 0.9 }, 0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.In) end
        tween(body, { Position = UDim2.new(0.5, 0, 0.5, 14) }, 0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
        tween(main, { GroupTransparency = 1 }, 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        if glow then tween(glow, { Transparency = 1 }, 0.2) end
        task.delay(0.24, function()
            if self._anim == token and not self.Visible then root.Visible = false end
        end)
    end
    return state
end
function Window:Show(silent) return self:Toggle(true, silent) end
function Window:Hide(silent) return self:Toggle(false, silent) end
function Window:IsVisible() return self.Visible end

-- ฟังก์ชัน Toggle ระดับ library (ใช้กับหน้าต่างล่าสุดที่สร้าง)
--   library:Toggle() / library.Toggle()   สลับเปิด/ปิด
--   library:Toggle(true) / library:Toggle(false)
--   library:Show() / library:Hide() / library:IsVisible()
function library.Toggle(a, b)
    local w = library.window
    if not w then return nil end
    return w:Toggle(A(library, a, b))
end
function library.Show() if library.window then return library.window:Toggle(true) end end
function library.Hide() if library.window then return library.window:Toggle(false) end end
function library.IsVisible() return library.window ~= nil and library.window.Visible end

function Window:Notify(...) return library.Notify(...) end

function Window:SetTitle(text)
    self.titleLabel.Text = tostring(text)
    if self._layoutTitle then self._layoutTitle() end
end

-- ข้อความเล็กสีเทาข้างชื่อ (เช่นชื่อเกม)
function Window:SetSubtitle(text)
    if self._setSubtitle then self._setSubtitle(text) end
end

-- ช่องค้นหา (ปุ่มแว่นขยายที่หัวหน้าต่าง / Ctrl+F)
function Window:SetBreadcrumb(text) if self._setBreadcrumb then self._setBreadcrumb(text) end end
function Window:OpenSearch() if self._openSearch then self._openSearch(true) end end
function Window:CloseSearch() if self._closeSearch then self._closeSearch() end end

-- ย่อหน้าต่างให้เหลือแค่แถบหัว / ขยายเต็มจอ  (ไม่ใส่ค่า = สลับ)
function Window:Minimize(state)
    if not self._setMinimized then return false end
    if state == nil then state = not self.Minimized end
    return self._setMinimized(state)
end
function Window:Maximize(state)
    if not self._setMaximized then return false end
    if state == nil then state = not self.Maximized end
    return self._setMaximized(state)
end
function Window:IsMinimized() return self.Minimized == true end
function Window:IsMaximized() return self.Maximized == true end

function Window:Destroy()
    library.Unload()
end

local function stripSelf(self, ...)
    if self == library then return ... end
    return self, ...
end

local function currentView(gui)
    local view = gui.AbsoluteSize
    if view.X < 50 or view.Y < 50 then
        local camera = Workspace.CurrentCamera
        view = camera and camera.ViewportSize or Vector2.new(1280, 720)
    end
    return view
end

-- ตัวคูณขยายให้หน้าต่างพอดีกับหน้าจอ (ใช้ได้ทั้ง PC และมือถือ)
--  • จอใหญ่ (สูง >= 900px)  : หน้าต่างกว้าง ~54% สูง ~60% ของจอ  = สัดส่วนเดียวกับรูปตัวอย่าง
--  • จอเล็ก (สูง <= 420px)  : ค่อย ๆ เพิ่มเป็น ~78% x 88% เพื่อให้ตัวหนังสืออ่านออก
-- ปรับได้ที่ library.configuration.windowFraction / windowFractionSmall / minScale / maxScale
local function fitScale(view, w, h)
    local cfg = library.configuration
    local t = math.clamp((900 - view.Y) / 480, 0, 1)
    local big, small = cfg.windowFraction, cfg.windowFractionSmall
    local fx = big.X + (small.X - big.X) * t
    local fy = big.Y + (small.Y - big.Y) * t
    local s = math.min(view.X * fx / w, view.Y * fy / h) * (tonumber(cfg.sizeMultiplier) or 1)
    return math.clamp(s, cfg.minScale, cfg.maxScale)
end

-- library.SetUISize(1.5) = ปรับขนาด UI ทั้งหมดตอนใช้งาน (1 = ขนาดเดิม)
function library.SetUISize(a, b)
    local v = tonumber((a == library) and b or a)
    if not v then return end
    library.configuration.sizeMultiplier = math.clamp(v, 0.5, 3)
    local w = library.window
    if w and w.Refit then w.Refit() end
end

-- ===================== ธีมตามฤดูกาล (หน้าเลือกธีม + ของตก + ของตกแต่ง) =====================
--   library.SetTheme("christmas")  /  library:CreateWindow({ Theme = "christmas" })  /  window:OpenThemes()
--   ชื่อธีม: default christmas newyear valentine sakura songkran loykrathong halloween autumn
--   เพิ่มธีมเอง = เพิ่ม 1 บล็อกในตาราง LIST  (speed ติดลบ = ลอยขึ้น, รูปทรงของตกอยู่ในฟังก์ชัน falling)
do
    local RGB, WHITE = Color3.fromRGB, Color3.new(1, 1, 1)
    local LIST = {
        { key = "default", name = "ดั้งเดิม", icon = "🌙", bg = RGB(33, 34, 38), top = RGB(24, 92, 62), bottom = RGB(26, 27, 31) },
        { key = "christmas", name = "คริสต์มาส", icon = "🎄", accent = RGB(214, 40, 57), bg = RGB(5, 13, 20),
          top = RGB(30, 72, 104), bottom = RGB(10, 48, 34), count = 75, speed = 0.085, sway = 0.025,
          snow = true,
          lights = { RGB(255, 70, 70), RGB(70, 225, 115), RGB(255, 208, 70), RGB(80, 170, 255) } },
        { key = "newyear", name = "ปีใหม่", icon = "🎆", accent = RGB(205, 150, 25), bg = RGB(8, 6, 18),
          top = RGB(52, 30, 100), bottom = RGB(12, 8, 30), count = 35, speed = 0.11, sway = 0.02,
          fireworks = true,
          confetti = { RGB(255, 214, 80), RGB(255, 90, 150), RGB(90, 200, 255), RGB(160, 255, 140) },
          lights = { RGB(255, 214, 80), RGB(255, 245, 200) } },
        { key = "valentine", name = "วาเลนไทน์", icon = "💝", accent = RGB(232, 62, 120), bg = RGB(20, 4, 11),
          top = RGB(140, 30, 74), bottom = RGB(52, 8, 30), count = 24, speed = -0.06, sway = 0.03,
          
          lights = { RGB(255, 90, 140), RGB(255, 190, 210) } },
        { key = "sakura", name = "ซากุระ", icon = "🌸", accent = RGB(224, 100, 150), bg = RGB(18, 8, 15),
          top = RGB(142, 80, 126), bottom = RGB(50, 24, 48), count = 34, speed = 0.07, sway = 0.06, wind = 0.02,
          dot = RGB(255, 180, 210), 
          lights = { RGB(255, 170, 205), RGB(255, 225, 235) } },
        { key = "songkran", name = "สงกรานต์", icon = "💦", accent = RGB(0, 150, 214), bg = RGB(2, 14, 23),
          top = RGB(0, 112, 164), bottom = RGB(2, 46, 74), count = 36, speed = 0.17, sway = 0.015,
          dot = RGB(150, 225, 255), 
          lights = { RGB(90, 215, 255), RGB(255, 220, 80), RGB(255, 110, 160) } },
        { key = "loykrathong", name = "ลอยกระทง", icon = "🏮", accent = RGB(228, 128, 28), bg = RGB(5, 7, 21),
          top = RGB(26, 34, 96), bottom = RGB(58, 28, 40), count = 30, speed = -0.04, sway = 0.025,
          dot = RGB(255, 210, 120), 
          lights = { RGB(255, 165, 50), RGB(255, 220, 130) } },
        { key = "halloween", name = "ฮาโลวีน", icon = "🎃", accent = RGB(232, 103, 20), bg = RGB(12, 4, 17),
          top = RGB(68, 26, 100), bottom = RGB(24, 8, 30), count = 22, speed = 0.025, sway = 0.05, wind = 0.05,
          dot = RGB(255, 150, 40), 
          lights = { RGB(255, 130, 20), RGB(165, 85, 255) } },
        { key = "autumn", name = "ใบไม้ร่วง", icon = "🍁", accent = RGB(196, 88, 32), bg = RGB(17, 9, 4),
          top = RGB(130, 72, 30), bottom = RGB(48, 24, 12), count = 24, speed = 0.08, sway = 0.07, wind = 0.015,
          
          lights = { RGB(255, 150, 50), RGB(255, 205, 100) } },
    }
    local byKey = {}
    for _, t in ipairs(LIST) do byKey[t.key] = t end
    local FILE = "HayateUI_theme.txt"

    local function any(t) return t[math.random(#t)] end
    local function box(parent, w, h, color, alpha, z)
        local f = new("Frame", {
            BackgroundColor3 = color, BackgroundTransparency = alpha or 0, BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(w, h), ZIndex = z or 1, Parent = parent,
        })
        new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = f })
        return f
    end
    local function emoji(parent, text, size, z)
        return textOf(parent, {
            Text = text, TextSize = size, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(size + 6, size + 6),
            TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.None,
            TextColor3 = WHITE, ZIndex = z or 1,
        })
    end

    -- ===================== งานวาดในตัว (ไม่ใช้รูปภายนอก) : ทุกชิ้นใช้หน่วยสัดส่วน จึงคมทุกขนาด =====================
    local DARK = RGB(14, 9, 18)
    local function part(p, x, y, w, h, color, alpha, rot, radius)
        local f = new("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(x, y), Size = UDim2.fromScale(w, h),
            BackgroundColor3 = color, BackgroundTransparency = alpha or 0, Rotation = rot or 0,
            BorderSizePixel = 0, ZIndex = #p:GetChildren() + 1, Parent = p,
        })
        new("UICorner", { CornerRadius = UDim.new(radius or 0.5, 0), Parent = f })
        return f
    end
    local function grad(f, a, b, rot)
        f.BackgroundColor3 = WHITE
        new("UIGradient", { Color = ColorSequence.new(a, b), Rotation = rot or 90, Parent = f })
        return f
    end
    local function sprite(p, s, z)
        return new("Frame", {
            BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromOffset(s, s), ZIndex = z or 1, Parent = p,
        })
    end
    local function glow(p, x, y, d, color, power)
        local halos = {}
        for i = 1, 4 do
            local k = d * (1.2 - i * 0.2)
            halos[i] = part(p, x, y, k, k, color, 1 - (power or 0.06))
        end
        return halos
    end

    local Art = {}
    function Art.dot(p, s, color, alpha)
        local f = sprite(p, s)
        part(f, 0.5, 0.5, 1.8, 1.8, color, 0.88)
        part(f, 0.5, 0.5, 0.75, 0.75, color, alpha)
        return f
    end
    function Art.flake(p, s)
        local f = sprite(p, s)
        for i = 0, 5 do
            local a = math.rad(i * 60)
            local cx, cy = math.cos(a), math.sin(a)
            part(f, 0.5 + cx * 0.23, 0.5 + cy * 0.23, 0.48, 0.08, WHITE, 0.08, i * 60)
            for _, side in ipairs({ -45, 45 }) do
                local b = a + math.rad(side)
                part(f, 0.5 + cx * 0.3 + math.cos(b) * 0.07, 0.5 + cy * 0.3 + math.sin(b) * 0.07, 0.17, 0.065, WHITE, 0.2, i * 60 + side)
            end
        end
        part(f, 0.5, 0.5, 0.18, 0.18, RGB(215, 235, 255))
        return f
    end
    function Art.petal(p, s, a, b)
        local f = sprite(p, s)
        local i = grad(part(f, 0.5, 0.5, 1, 0.64, WHITE, 0.05), a, b, 0)
        return f, i
    end
    function Art.leaf(p, s, a, b)
        local f = sprite(p, s)
        local i = sprite(f, 0)
        i.Position, i.Size = UDim2.fromScale(0.5, 0.5), UDim2.fromScale(1, 1)
        grad(part(i, 0.45, 0.5, 0.92, 0.56, WHITE), a or RGB(255, 180, 55), b or RGB(180, 55, 20), 25)
        part(i, 0.55, 0.5, 0.85, 0.05, RGB(110, 45, 15), 0.25)
        return f, i
    end
    function Art.heart(p, s, color)
        local f, a = sprite(p, s), 0.58
        local c = color or RGB(255, 85, 135)
        part(f, 0.5, 0.58, a, a, c, 0, 45, 0.08)
        part(f, 0.5 - a * 0.354, 0.58 - a * 0.354, a, a, c)
        part(f, 0.5 + a * 0.354, 0.58 - a * 0.354, a, a, c)
        part(f, 0.25, 0.3, 0.17, 0.11, WHITE, 0.35, -35)
        return f
    end
    function Art.flower(p, s, a, b)
        local f = sprite(p, s)
        for i = 0, 4 do
            local r = math.rad(i * 72 - 90)
            grad(part(f, 0.5 + math.cos(r) * 0.24, 0.5 + math.sin(r) * 0.24, 0.5, 0.36, WHITE, 0, i * 72 - 90),
                a or RGB(255, 135, 180), b or RGB(255, 225, 238), 0)
        end
        part(f, 0.5, 0.5, 0.2, 0.2, RGB(255, 200, 60))
        return f
    end
    function Art.spark(p, s, color)
        local f = sprite(p, s)
        glow(f, 0.5, 0.5, 0.9, color, 0.09)
        part(f, 0.5, 0.5, 1, 0.09, color)
        part(f, 0.5, 0.5, 0.09, 1, color)
        part(f, 0.5, 0.5, 0.42, 0.07, color, 0.2, 45)
        part(f, 0.5, 0.5, 0.42, 0.07, color, 0.2, -45)
        part(f, 0.5, 0.5, 0.2, 0.2, WHITE)
        return f
    end
    function Art.ornament(p, s, color)
        local f = sprite(p, s)
        color = color or RGB(225, 40, 55)
        part(f, 0.5, 0.16, 0.26, 0.2, RGB(235, 195, 90), 0, 0, 0.2)
        grad(part(f, 0.5, 0.6, 0.78, 0.78, WHITE), color:Lerp(WHITE, 0.35), color:Lerp(DARK, 0.45), 60)
        part(f, 0.36, 0.45, 0.18, 0.13, WHITE, 0.25, -35)
        return f
    end
    function Art.holly(p, s)
        local f = sprite(p, s)
        for _, r in ipairs({ -22, 202 }) do
            local a = math.rad(r)
            grad(part(f, 0.5 + math.cos(a) * 0.3, 0.5 + math.sin(a) * 0.3, 0.68, 0.34, WHITE, 0, r), RGB(20, 100, 55), RGB(75, 180, 95), 0)
        end
        for _, v in ipairs({ { 0.4, 0.48 }, { 0.6, 0.48 }, { 0.5, 0.65 } }) do
            part(f, v[1], v[2], 0.26, 0.26, RGB(225, 35, 50))
            part(f, v[1] - 0.04, v[2] - 0.05, 0.07, 0.07, WHITE, 0.2)
        end
        return f
    end
    function Art.lantern(p, s)
        local f = sprite(p, s)
        local halo = glow(f, 0.5, 0.55, 1.7, RGB(255, 150, 45), 0.07)
        grad(part(f, 0.5, 0.52, 0.66, 0.8, WHITE, 0, 0, 0.32), RGB(232, 100, 35), RGB(255, 232, 150))
        part(f, 0.36, 0.52, 0.035, 0.74, RGB(170, 60, 20), 0.55)
        part(f, 0.64, 0.52, 0.035, 0.74, RGB(170, 60, 20), 0.55)
        part(f, 0.5, 0.11, 0.42, 0.07, RGB(120, 45, 20))
        part(f, 0.5, 0.93, 0.36, 0.07, RGB(120, 45, 20))
        part(f, 0.5, 0.78, 0.14, 0.18, RGB(255, 252, 215))
        return f, halo
    end
    function Art.pumpkin(p, s)
        local f = sprite(p, s)
        glow(f, 0.5, 0.6, 1.4, RGB(255, 125, 20), 0.05)
        part(f, 0.53, 0.22, 0.1, 0.25, RGB(75, 120, 40), 0, 18, 0.3)
        for _, v in ipairs({ { 0.3, 0.46 }, { 0.7, 0.46 }, { 0.5, 0.54 } }) do
            grad(part(f, v[1], 0.62, v[2], 0.66, WHITE), RGB(255, 155, 35), RGB(180, 65, 8))
        end
        local eye = RGB(255, 232, 110)
        part(f, 0.36, 0.55, 0.11, 0.11, eye, 0, 45, 0)
        part(f, 0.64, 0.55, 0.11, 0.11, eye, 0, 45, 0)
        part(f, 0.5, 0.74, 0.36, 0.08, eye)
        return f
    end
    function Art.bat(p, s)
        local f = sprite(p, s)
        local i = sprite(f, 0)
        i.Position, i.Size = UDim2.fromScale(0.5, 0.5), UDim2.fromScale(1, 1)
        for _, d in ipairs({ -1, 1 }) do
            part(i, 0.5 + d * 0.23, 0.45, 0.48, 0.2, DARK, 0, d * 18)
            part(i, 0.5 + d * 0.39, 0.54, 0.24, 0.12, DARK, 0, -d * 42)
            part(i, 0.5 + d * 0.06, 0.34, 0.07, 0.16, DARK, 0, d * 22)
        end
        part(i, 0.5, 0.5, 0.2, 0.3, DARK)
        part(i, 0.46, 0.45, 0.045, 0.045, RGB(255, 165, 40))
        part(i, 0.54, 0.45, 0.045, 0.045, RGB(255, 165, 40))
        return f, i
    end
    function Art.moon(p, s)
        local f = sprite(p, s)
        glow(f, 0.5, 0.5, 2, RGB(255, 242, 205), 0.045)
        grad(part(f, 0.5, 0.5, 0.82, 0.82, WHITE), RGB(255, 252, 232), RGB(226, 210, 165), 45)
        for _, v in ipairs({ { 0.38, 0.4, 0.17 }, { 0.62, 0.6, 0.13 }, { 0.6, 0.32, 0.08 } }) do
            part(f, v[1], v[2], v[3], v[3], RGB(195, 178, 135), 0.55)
        end
        return f
    end
    function Art.tree(p, s, lights)
        local f = sprite(p, s)
        local balls = { RGB(255, 75, 75), RGB(255, 210, 75), RGB(90, 180, 255) }
        glow(f, 0.5, 0.55, 1.15, RGB(90, 255, 160), 0.025)
        part(f, 0.5, 0.91, 0.13, 0.16, RGB(105, 65, 35), 0, 0, 0.15)
        for _, t in ipairs({ { 0.48, 0.84, 0.86 }, { 0.3, 0.64, 0.68 }, { 0.14, 0.43, 0.48 } }) do
            local top, bot, width = t[1], t[2], t[3]
            for r = 0, 6 do
                local k = r / 6
                part(f, 0.5, top + (bot - top) * k, 0.06 + (width - 0.06) * k, (bot - top) / 6 + 0.02,
                    RGB(45, 150, 85):Lerp(RGB(8, 72, 45), k), 0, 0, 0.3)
            end
            for j = 0, 4 do
                part(f, 0.5 - width * 0.42 + width * 0.21 * j, bot + 0.01, 0.11, 0.045, RGB(238, 246, 255))
            end
        end
        for i, v in ipairs({ { 0.44, 0.33 }, { 0.6, 0.4 }, { 0.36, 0.55 }, { 0.55, 0.58 }, { 0.68, 0.76 }, { 0.3, 0.77 }, { 0.5, 0.74 } }) do
            local halo = part(f, v[1], v[2], 0.14, 0.14, balls[i % 3 + 1], 0.75)
            part(f, v[1], v[2], 0.065, 0.065, balls[i % 3 + 1])
            if lights then table.insert(lights, { obj = halo, base = 0.72, phase = i * 1.7 }) end
        end
        local star = Art.spark(f, 0, RGB(255, 218, 80))
        star.Position, star.Size, star.ZIndex = UDim2.fromScale(0.5, 0.11), UDim2.fromScale(0.26, 0.26), 99
        return f
    end
    function Art.snowman(p, s)
        local f = sprite(p, s)
        local snowA, snowB, red = WHITE, RGB(180, 202, 235), RGB(215, 40, 55)
        grad(part(f, 0.5, 0.73, 0.56, 0.54, WHITE), snowA, snowB)
        grad(part(f, 0.5, 0.37, 0.39, 0.39, WHITE), snowA, snowB)
        part(f, 0.5, 0.52, 0.4, 0.09, red)
        part(f, 0.64, 0.62, 0.1, 0.2, red, 0, -14, 0.3)
        part(f, 0.44, 0.34, 0.05, 0.05, DARK)
        part(f, 0.56, 0.34, 0.05, 0.05, DARK)
        part(f, 0.57, 0.41, 0.17, 0.05, RGB(255, 140, 35), 0, 10)
        part(f, 0.5, 0.67, 0.05, 0.05, DARK)
        part(f, 0.5, 0.77, 0.05, 0.05, DARK)
        part(f, 0.5, 0.11, 0.25, 0.19, DARK, 0, 0, 0.1)
        part(f, 0.5, 0.17, 0.25, 0.05, red, 0, 0, 0)
        part(f, 0.5, 0.21, 0.43, 0.055, DARK)
        return f
    end

    -- ชิ้นเอกของแต่ละธีม (ใช้ทั้งการ์ด มุมหน้าต่าง และของตกแต่งบนปุ่ม)
    local function feature(key, p, s, lights)
        if key == "christmas" then return Art.tree(p, s, lights) end
        if key == "newyear" then return Art.spark(p, s, RGB(255, 210, 85)) end
        if key == "valentine" then return Art.heart(p, s) end
        if key == "sakura" then return Art.flower(p, s) end
        if key == "songkran" then return Art.flower(p, s, RGB(255, 205, 45), WHITE) end
        if key == "loykrathong" then return (Art.lantern(p, s)) end
        if key == "halloween" then return Art.pumpkin(p, s) end
        if key == "autumn" then return (Art.leaf(p, s)) end
        return Art.moon(p, s)
    end

    local CONFETTI = { RGB(255, 214, 80), RGB(255, 90, 150), RGB(90, 200, 255), RGB(160, 255, 140) }
    local LEAVES = { { RGB(255, 190, 60), RGB(220, 100, 25) }, { RGB(240, 110, 40), RGB(145, 35, 20) }, { RGB(230, 165, 55), RGB(130, 75, 30) } }
    -- ของตก: d = ความลึก 0(ไกล) - 1(ใกล้) ; คืนค่า sprite, ชิ้นที่พลิก, ความเร็วหมุน
    local function falling(key, p, d)
        local spin = math.random(-55, 55)
        if key == "christmas" then
            if d > 0.78 then return Art.flake(p, 11 + (d - 0.78) * 40), nil, spin * 0.6 end
            return Art.dot(p, 2 + d * 5, WHITE, 0.55 - d * 0.55)
        elseif key == "sakura" then
            local f, i = Art.petal(p, 6 + d * 9, RGB(255, 140, 185), RGB(255, 232, 242))
            return f, i, spin
        elseif key == "autumn" then
            local c = any(LEAVES)
            local f, i = Art.leaf(p, 9 + d * 12, c[1], c[2])
            return f, i, spin * 1.4
        elseif key == "valentine" then
            local f = Art.heart(p, 6 + d * 11, any({ RGB(255, 70, 120), RGB(255, 130, 170), RGB(225, 40, 80) }))
            f.Rotation = math.random(-20, 20)
            return f
        elseif key == "songkran" then
            if d > 0.72 then
                local f = sprite(p, 6 + d * 10)
                outline(part(f, 0.5, 0.5, 1, 1, WHITE, 0.9), RGB(190, 238, 255), 1, 0.25)
                part(f, 0.34, 0.32, 0.22, 0.16, WHITE, 0.15, -35)
                return f
            end
            local f = sprite(p, 9 + d * 12)
            grad(part(f, 0.5, 0.5, 0.13, 1, WHITE, 0.15), RGB(60, 165, 225), RGB(225, 250, 255))
            return f
        elseif key == "loykrathong" then
            if d > 0.62 then return (Art.lantern(p, 10 + (d - 0.62) * 34)) end
            return Art.dot(p, 2 + d * 3, RGB(255, 205, 105), 0.25)
        elseif key == "halloween" then
            if d > 0.74 then
                local f, i = Art.bat(p, 16 + (d - 0.74) * 60)
                return f, i, 0
            end
            return Art.dot(p, 2 + d * 3, RGB(255, 140, 35), 0.3)
        end
        local f = sprite(p, 5 + d * 5)
        local i = part(f, 0.5, 0.5, 1, 0.55, any(CONFETTI), 0.4 - d * 0.4, 0, 0.15)
        return f, i, spin * 3
    end

    function library._attachThemes(window, menu, layoutRow, setMenu, layoutBtn, startKey)
        local main, body = window.main, window.body
        local baseAccent = colors.accent
        local current, fxEnabled, open = byKey.default, true, false
        local deco, particles, twinkle, cards = {}, {}, {}, {}
        local done = setmetatable({}, { __mode = "k" })

        local backdrop = new("Frame", {
            Name = "ThemeBackdrop", BackgroundColor3 = WHITE, BackgroundTransparency = 1, BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1), ZIndex = 0, Parent = main,
        })
        local backGrad = new("UIGradient", { Rotation = 90, Parent = backdrop })
        -- ชั้นของตก อยู่นอก CanvasGroup จะได้ลื่นกว่า และไม่บังการกด
        local overlay = new("Frame", {
            Name = "ThemeParticles", BackgroundTransparency = 1, ClipsDescendants = true,
            Size = UDim2.fromScale(1, 1), ZIndex = 3, Parent = body,
        })

        -- ----- ตกแต่งแถว / ปุ่มแท็บแบบสุ่ม -----
        local function decorate(row)
            local t = current
            if done[row] or not fxEnabled or t.key == "default" then return end
            local isTab = row.Parent == window.tabBar and row:IsA("TextButton")
            if not isTab and not (fxHandles[row] and row.BackgroundTransparency < 1) then return end
            done[row] = true
            local holder = new("Frame", {
                Name = "ThemeDeco", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 5, Parent = row,
            })
            table.insert(deco, holder)
            if t.snow then
                local x, w = math.random(2, 50) / 100, math.random(28, 48) / 100
                local cap = box(holder, 0, 0, WHITE, 0, 2)
                cap.AnchorPoint, cap.Position, cap.Size = Vector2.new(0, 0.5), UDim2.fromScale(x, 0), UDim2.new(w, 0, 0, 4)
                grad(cap, WHITE, RGB(190, 212, 245))
                for i = 1, 6 do
                    local d = math.random(4, 7)
                    local bx = x + w * (i - 0.5) / 6
                    grad(box(holder, d * 1.5, d, WHITE, 0, 2), WHITE, RGB(200, 220, 248)).Position = UDim2.new(bx, 0, 0, math.random(-1, 0))
                    if i % 2 == 0 and math.random() < 0.7 then -- น้ำแข็งย้อย
                        local len = math.random(4, 8)
                        for j = 0, 2 do
                            box(holder, 3 - j, len / 3 + 1, RGB(200, 232, 255), 0.1 + j * 0.18, 1).Position = UDim2.new(bx, 0, 0, 2 + j * len / 3)
                        end
                    end
                end
            end
            if math.random() < (t.snow and 0.4 or 0.55) then
                local size = math.random(12, 16)
                local m
                if t.snow then
                    m = (math.random() < 0.6) and Art.holly(holder, size + 2) or Art.ornament(holder, size - 2, any(t.lights))
                else
                    m = feature(t.key, holder, size)
                end
                m.ZIndex = 4
                m.Position = UDim2.new(isTab and 0.92 or math.random(46, 86) / 100, 0, 0, 0)
            end
        end

        local function build()
            for _, d in ipairs(deco) do d:Destroy() end
            for _, p in ipairs(particles) do p.obj:Destroy() end
            deco, particles, twinkle = {}, {}, {}
            done = setmetatable({}, { __mode = "k" })
            local t = current
            main.BackgroundColor3 = t.bg
            backdrop.BackgroundTransparency = (t.key == "default") and 1 or 0.45
            backGrad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, t.top), ColorSequenceKeypoint.new(0.55, t.top:Lerp(t.bottom, 0.75)),
                ColorSequenceKeypoint.new(1, t.bottom),
            })
            if t.key == "default" or not fxEnabled then return end

            -- แสงบรรยากาศฟุ้ง ๆ ด้านหลังเมนู
            for _, v in ipairs({ { 0.88, 0.14, t.lights[1] }, { 0.3, 1, t.lights[#t.lights] } }) do
                local f = sprite(backdrop, 300)
                f.Position = UDim2.fromScale(v[1], v[2])
                glow(f, 0.5, 0.5, 1, v[3], 0.035)
                table.insert(deco, f)
            end
            for _ = 1, t.count do
                local depth = math.random()
                local obj, flip, spin = falling(t.key, overlay, depth)
                table.insert(particles, {
                    obj = obj, flip = flip, spin = spin, rate = 1.5 + math.random() * 2.5,
                    x = math.random(), y = math.random(), speed = t.speed * (0.45 + depth), phase = math.random() * 6.28,
                })
            end
            -- สายไฟประดับ: สายโค้งหย่อน + ขั้ว + หลอด + แสงฟุ้ง (อยู่ชั้นบน จึงกระพริบได้ลื่น)
            local function sag(x) return 1 + 3 * math.abs(math.sin(x * math.pi * 6)) end
            for i = 0, 59 do
                local y1, y2 = sag(i / 60), sag((i + 1) / 60)
                local wire = box(overlay, 0, 1, RGB(45, 80, 60), 0.15, 2)
                wire.Position = UDim2.new((i + 0.5) / 60, 0, 0, (y1 + y2) / 2)
                wire.Size, wire.Rotation = UDim2.new(1 / 60, 1, 0, 1), math.deg(math.atan2(y2 - y1, 9.5))
                table.insert(deco, wire)
            end
            for i = 1, 24 do
                local x, color = (i - 0.5) / 24, t.lights[(i - 1) % #t.lights + 1]
                local y = sag(x)
                local halo = box(overlay, 14, 14, color, 0.82, 2)
                local cap = box(overlay, 3, 3, RGB(40, 55, 48), 0, 3)
                local bulb = grad(box(overlay, 4, 7, color, 0, 3), color:Lerp(WHITE, 0.75), color)
                halo.Position, cap.Position, bulb.Position = UDim2.new(x, 0, 0, y + 5), UDim2.new(x, 0, 0, y + 1), UDim2.new(x, 0, 0, y + 5)
                table.insert(twinkle, { obj = halo, base = 0.76, phase = i * 2.1 })
                table.insert(deco, halo)
                table.insert(deco, cap)
                table.insert(deco, bulb)
            end
            -- เนินหิมะนุ่ม ๆ 2 ชั้น
            if t.snow then
                for layer = 1, 2 do
                    for i = 0, 22 do
                        local d = math.random(34, 46)
                        local rise = math.sin(i * 0.55 + layer * 2) * 3 + (layer == 1 and 12 or 6)
                        local s = box(main, d * 1.5, d, WHITE, 0, 6 + layer)
                        s.Position = UDim2.new(i / 22, 0, 1, d / 2 - rise)
                        if layer == 1 then
                            grad(s, RGB(150, 180, 225), RGB(85, 115, 170))
                        else
                            grad(s, WHITE, RGB(175, 200, 238))
                        end
                        table.insert(deco, s)
                    end
                end
            end
            -- ชิ้นเอกที่มุมหน้าต่าง
            local big = feature(t.key, overlay, t.snow and 82 or 38, twinkle)
            local small = t.snow and Art.snowman(overlay, 50) or feature(t.key, overlay, 24)
            big.Position = t.snow and UDim2.new(0, 36, 1, -40) or UDim2.new(0, 24, 1, -24)
            small.Position = UDim2.new(1, -52, 1, t.snow and -27 or -18)
            big.ZIndex, small.ZIndex = 4, 4
            table.insert(deco, big)
            table.insert(deco, small)
            for _, d in ipairs(main:GetDescendants()) do decorate(d) end
        end

        local function firework(color)
            local cx, cy = math.random(15, 85) / 100, math.random(14, 55) / 100
            local flash = box(overlay, 10, 10, WHITE, 0.2)
            flash.Position = UDim2.fromScale(cx, cy)
            tween(flash, { Size = UDim2.fromOffset(70, 70), BackgroundTransparency = 1 }, 0.5)
            Debris:AddItem(flash, 0.6)
            for i = 1, 28 do
                local a, r = i / 28 * math.pi * 2, (i % 2 == 0) and math.random(48, 62) or math.random(24, 34)
                local s = box(overlay, 10, 2, (i % 2 == 0) and color or color:Lerp(WHITE, 0.6))
                s.Position, s.Rotation = UDim2.fromScale(cx, cy), math.deg(a)
                tween(s, {
                    Position = UDim2.new(cx, math.cos(a) * r, cy, math.sin(a) * r + 14),
                    Size = UDim2.fromOffset(2, 2), BackgroundTransparency = 1,
                }, 1.3, Enum.EasingStyle.Quart)
                Debris:AddItem(s, 1.4)
            end
        end

        local clock, nextBoom = 0, 0
        connect(RunService.Heartbeat, function(dt)
            if not window.root.Visible or not overlay.Parent then return end
            clock = clock + dt
            local t = current
            local gust = math.sin(clock * 0.35) * 0.018
            for _, p in ipairs(particles) do
                p.y = p.y + p.speed * dt
                p.x = (p.x + ((t.wind or 0) + gust) * dt) % 1
                if p.y > 1.06 then
                    p.y, p.x = -0.06, math.random()
                elseif p.y < -0.06 then
                    p.y, p.x = 1.06, math.random()
                end
                local x = p.x + math.sin(clock * 1.3 + p.phase) * t.sway
                p.obj.Position = UDim2.fromScale(x, p.y)
                p.obj.Visible = x > 0.015 and x < 0.985 and p.y > 0.02 and p.y < 0.975
                if p.spin then p.obj.Rotation = p.obj.Rotation + p.spin * dt end
                if p.flip then -- พลิกตัวกลางอากาศ
                    p.flip.Size = UDim2.fromScale(0.22 + 0.78 * math.abs(math.cos(clock * p.rate + p.phase)), p.flip.Size.Y.Scale)
                end
            end
            for _, l in ipairs(twinkle) do
                l.obj.BackgroundTransparency = l.base + (0.98 - l.base) * (0.5 + 0.5 * math.sin(clock * 2.6 + l.phase))
            end
            if t.fireworks and fxEnabled and clock > nextBoom then
                nextBoom = clock + 0.9 + math.random()
                firework(any(t.confetti))
            end
        end)

        -- ----- แถว "ธีม" ในเมนูเฟือง -----
        menu.Size = UDim2.fromOffset(180, 80)
        layoutRow.Size = UDim2.new(1, 0, 0, 32)
        local themeRow = new("TextButton", {
            BackgroundColor3 = colors.row, AutoButtonColor = false, Text = "", BorderSizePixel = 0,
            Position = UDim2.fromOffset(0, 36), Size = UDim2.new(1, 0, 0, 32), Parent = menu,
        })
        round(themeRow, 6)
        textOf(themeRow, { Text = "ธีม", Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -60, 1, 0), Font = FONT_SEMI, TextSize = 11 })
        local themeValue = textOf(themeRow, {
            Text = "", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 0), Size = UDim2.new(0, 30, 1, 0),
            TextXAlignment = Enum.TextXAlignment.Right, TextSize = 14,
        })
        bindHover(themeRow, function(on)
            tween(themeRow, { BackgroundColor3 = on and colors.rowHover or colors.row }, 0.12)
        end)

        -- ----- หน้าเลือกธีม -----
        local page = new("Frame", {
            Name = "ThemePage", BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 2,
            Position = UDim2.fromOffset(0, UI.header), Size = UDim2.new(1, 0, 1, -UI.header), Parent = main,
        })
        textOf(page, { Text = "ธีมตามฤดูกาล", Position = UDim2.fromOffset(14, 6), Size = UDim2.new(1, -200, 0, 22), Font = Enum.Font.GothamBold, TextSize = 17 })
        textOf(page, { Text = "แตะการ์ดเพื่อเปลี่ยนบรรยากาศ", Position = UDim2.fromOffset(14, 28), Size = UDim2.new(1, -200, 0, 14), TextSize = 10, TextColor3 = colors.subtext })
        local function topButton(text, right, width)
            local b = new("TextButton", {
                AutoButtonColor = false, Text = text, Font = FONT_SEMI, TextSize = 11, TextColor3 = colors.text,
                BackgroundColor3 = colors.row, BorderSizePixel = 0, AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -right, 0, 11), Size = UDim2.fromOffset(width, 26), Parent = page,
            })
            round(b, 7)
            return b
        end
        local backBtn = topButton("‹ กลับ", 12, 62)
        local fxBtn = topButton("เอฟเฟกต์: เปิด", 80, 100)
        local list = new("ScrollingFrame", {
            BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(10, 48),
            Size = UDim2.new(1, -20, 1, -56), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollBarThickness = 2, Parent = page,
        })
        padding(list, 4, 4, 5, 10)
        new("UIGridLayout", {
            CellSize = UDim2.new(1 / 3, -6, 0, 104), CellPadding = UDim2.fromOffset(8, 8),
            SortOrder = Enum.SortOrder.LayoutOrder, Parent = list,
        })

        local function refresh()
            for _, c in ipairs(cards) do
                local on = c.t == current
                c.use.Text = on and "✓ กำลังใช้" or "กดใช้"
                c.use.TextColor3 = on and Color3.new(0, 0, 0) or WHITE
                c.use.BackgroundTransparency = on and 0 or 0.78
                c.stroke.Transparency = on and 0 or 0.85
            end
            themeValue.Text = current.icon
        end
        local function apply(key, silent)
            local t = byKey[string.lower(tostring(key or ""))]
            if not t then return false end
            if not current.accent then baseAccent = colors.accent end
            local recolor = t.accent or current.accent
            current = t
            if recolor then library.SetAccent(t.accent or baseAccent) end
            build()
            refresh()
            if not silent and writefile then pcall(writefile, FILE, t.key) end
            return true
        end

        for i, t in ipairs(LIST) do
            local card = new("TextButton", {
                AutoButtonColor = false, Text = "", BackgroundTransparency = 1, BorderSizePixel = 0,
                LayoutOrder = i, Parent = list,
            })
            round(card, 12)
            -- ภาพฉากย่อ (CanvasGroup ตัดมุมมนให้เนียน)
            local art = new("CanvasGroup", {
                BackgroundColor3 = WHITE, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ZIndex = 0, Parent = card,
            })
            round(art, 12)
            grad(art, t.top, t.bottom)
            local function put(obj, x, y, z)
                obj.Position, obj.ZIndex = UDim2.fromScale(x, y), z
                return obj
            end
            for _ = 1, 9 do
                put(Art.dot(art, math.random(1, 2), WHITE, math.random(2, 6) / 10), math.random(4, 96) / 100, math.random(4, 55) / 100, 1)
            end
            if t.key ~= "default" then put(Art.moon(art, 15), 0.14, 0.2, 2) end
            local ground = t.snow and RGB(170, 195, 232) or t.bottom:Lerp(t.top, 0.45)
            for _, v in ipairs({ { 0.2, 1.02, 1, 0.5, ground }, { 0.82, 1.06, 1.1, 0.52, ground:Lerp(t.bottom, 0.4) } }) do
                local h = box(art, 0, 0, v[5], 0, 3)
                h.Position, h.Size = UDim2.fromScale(v[1], v[2]), UDim2.fromScale(v[3], v[4])
            end
            if t.key ~= "default" then
                for n = 1, 6 do
                    put(falling(t.key, art, n / 6.5), math.random(28, 62) / 100, math.random(10, 58) / 100, 4)
                end
            end
            put(feature(t.key, art, (t.key == "default") and 30 or t.snow and 58 or 40), 0.77, 0.46, 5)
            local shade = box(art, 0, 0, DARK, 0, 6)
            shade.AnchorPoint, shade.Position, shade.Size = Vector2.new(0, 1), UDim2.fromScale(0, 1), UDim2.fromScale(1, 0.55)
            shade:FindFirstChildOfClass("UICorner"):Destroy()
            new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0.15), Parent = shade })

            textOf(card, { Text = t.name, ZIndex = 2, Position = UDim2.new(0, 10, 1, -40), Size = UDim2.new(1, -16, 0, 16), Font = Enum.Font.GothamBold, TextSize = 13 })
            local use = textOf(card, {
                ZIndex = 2, Position = UDim2.new(0, 10, 1, -21), Size = UDim2.fromOffset(70, 15), BackgroundColor3 = WHITE,
                TextXAlignment = Enum.TextXAlignment.Center, Font = FONT_SEMI, TextSize = 10,
            })
            round(use, 8)
            local scale = new("UIScale", { Parent = card })
            table.insert(cards, { t = t, use = use, scale = scale, stroke = outline(card, WHITE, 1.6, 0.82) })
            bindHover(card, function(on) tween(scale, { Scale = on and 1.04 or 1 }, 0.18) end)
            connect(card.Activated, function() apply(t.key) end)
        end

        local function closePage()
            if not open then return end
            open = false
            page.Visible = false
            window.tabBar.Visible, window.pages.Visible = true, true
            window._chromeVisible(true)
            if window.activeTab then window._setSwitchLabel(window.activeTab.Name, true) end
        end
        local function openPage()
            setMenu(false)
            if open then return end
            if window.Minimized then window:Minimize(false) end
            open = true
            window.tabBar.Visible, window.pages.Visible = false, false
            window._chromeVisible(false)
            window._setSwitchLabel("ธีม", true)
            page.Visible = true
            page.Position = UDim2.fromOffset(40, UI.header)
            tween(page, { Position = UDim2.fromOffset(0, UI.header) }, 0.35, Enum.EasingStyle.Quint)
            for i, c in ipairs(cards) do
                c.scale.Scale = 0.75
                task.delay(i * 0.035, function() tween(c.scale, { Scale = 1 }, 0.35, Enum.EasingStyle.Back) end)
            end
        end

        window._closeThemePage, window.CloseThemes = closePage, closePage
        window.OpenThemes = function() openPage() end
        window.SelectTab = function(self, ...)
            closePage()
            return Window.SelectTab(self, ...)
        end
        library.SetTheme = function(a, b)
            if a == library then return apply(b) end
            return apply(a)
        end

        connect(themeRow.Activated, openPage)
        connect(backBtn.Activated, closePage)
        connect(layoutRow.Activated, closePage)
        connect(layoutBtn.Activated, closePage)
        connect(window.searchBox.Focused, closePage)
        connect(fxBtn.Activated, function()
            fxEnabled = not fxEnabled
            fxBtn.Text = fxEnabled and "เอฟเฟกต์: เปิด" or "เอฟเฟกต์: ปิด"
            build()
        end)
        connect(main.DescendantAdded, function(d) task.defer(decorate, d) end)

        local saved
        if readfile then pcall(function() saved = readfile(FILE) end) end
        if not apply(startKey or saved, true) then apply("default", true) end
    end
end

-- ===================== PcTool : เครื่องมือสำหรับ PC (ปุ่มเฟือง → PcTool) =====================
do
    local Lighting = game:GetService("Lighting")
    local Stats = game:GetService("Stats")

    local function L(en, th)        -- ลงทะเบียนคำสองภาษา แล้วคืนคำของภาษาปัจจุบัน
        library.AddTranslations({ [en] = th })
        return library.T(en)
    end

    local function recorder()       -- จำค่าเดิมก่อนแก้ เพื่อคืนค่าได้
        local old = {}
        return function(inst, prop, value)
            old[inst] = old[inst] or {}
            if old[inst][prop] == nil then old[inst][prop] = inst[prop] end
            inst[prop] = value
        end, function()
            for inst, props in pairs(old) do
                for prop, value in pairs(props) do pcall(function() inst[prop] = value end) end
            end
            table.clear(old)
        end
    end

    function library._attachPcTool(window, main, menu, layoutRow, setMenu)
        -- ----- แถว PcTool ในเมนูเฟือง -----
        menu.Size = UDim2.fromOffset(180, 116)
        local row = new("TextButton", {
            BackgroundColor3 = colors.row, AutoButtonColor = false, Text = "", BorderSizePixel = 0,
            Position = UDim2.fromOffset(0, 72), Size = UDim2.new(1, 0, 0, 32), Parent = menu,
        })
        round(row, 6)
        textOf(row, { Text = "PcTool", Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -40, 1, 0), Font = FONT_SEMI, TextSize = 11 })
        accent(textOf(row, { Text = "›", Position = UDim2.new(1, -20, 0, 0), Size = UDim2.new(0, 10, 1, 0), TextSize = 16 }), "TextColor3")
        bindHover(row, function(on) tween(row, { BackgroundColor3 = on and colors.rowHover or colors.row }, 0.12) end)

        -- ----- หน้า PcTool -----
        local page = new("Frame", {
            Name = "PcToolPage", BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 2,
            Position = UDim2.fromOffset(0, UI.header), Size = UDim2.new(1, 0, 1, -UI.header), Parent = main,
        })
        textOf(page, { Text = "PcTool", Position = UDim2.fromOffset(14, 4), Size = UDim2.new(1, -100, 0, 22), Font = Enum.Font.GothamBold, TextSize = 17 })
        textOf(page, {
            Text = L("Fine-tune everything for PC", "ปรับแต่งสำหรับ PC แบบละเอียด"), TextColor3 = colors.subtext,
            Position = UDim2.fromOffset(14, 26), Size = UDim2.new(1, -100, 0, 14), TextSize = 10,
        })
        local back = new("TextButton", {
            AutoButtonColor = false, Text = "‹ Back", Font = FONT_SEMI, TextSize = 11, TextColor3 = colors.text,
            BackgroundColor3 = colors.row, BorderSizePixel = 0, AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -12, 0, 9), Size = UDim2.fromOffset(62, 26), Parent = page,
        })
        round(back, 7)
        local body = new("Frame", {
            BackgroundTransparency = 1, Position = UDim2.fromOffset(UI.pad, 46),
            Size = UDim2.new(1, -2 * UI.pad, 1, -52), Parent = page,
        })
        local function column(x)
            local col = new("ScrollingFrame", {
                BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.new(x, x > 0 and 4 or 0, 0, 0),
                Size = UDim2.new(0.5, -4, 1, 0), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
                ScrollBarThickness = 2, ScrollBarImageColor3 = colors.scroll,
                ScrollingDirection = Enum.ScrollingDirection.Y, Parent = body,
            })
            padding(col, 1, 1, 4, 8)
            listLayout(col, UI.secGap)
            return col
        end
        -- ใช้ Section / Slider / Toggle ตัวเดียวกับแท็บปกติ แต่ไม่สร้างปุ่มแท็บ
        local tab = setmetatable({
            Type = "Tab", Name = "PcTool", page = body, left = column(0), right = column(0.5),
            sections = {}, count = { left = 0, right = 0 },
        }, Tab)

        local opened = false
        local function close(keepHidden)
            if not opened then return end
            opened = false
            page.Visible = false
            if not keepHidden then
                window.tabBar.Visible, window.pages.Visible = true, true
                window._chromeVisible(true)
            end
        end

        local resettable = {}
        local function keep(control) table.insert(resettable, control) return control end
        local set, restore = recorder()
        local gset, grestore = recorder()

        -- เป้าเล็ง + FPS อยู่นอกหน้าต่าง จึงยังเห็นตอนซ่อน UI
        local overlay = Instance.new("ScreenGui")
        overlay.Name = "HayateOverlay"
        overlay.IgnoreGuiInset = true
        mountGui(overlay)
        overlay.DisplayOrder = 998

        -- ===== ภาษา / ธีม =====
        local s = tab:CreateSection(L("Language & theme", "ภาษาและธีม"), "left")
        s:AddDropdown({
            Name = L("Language", "ภาษา"), List = { "ไทย", "English" }, Search = false, Flag = "pc_lang",
            Default = library.GetLanguage() == "en" and "English" or "ไทย",
            Callback = function(v) library.SetLanguage(v == "English" and "en" or "th") end,
        })
        s:AddButton({ Name = L("Choose theme", "เลือกธีม"), Callback = function()
            close()
            if window.OpenThemes then window.OpenThemes() end
        end })
        s:AddColorpicker({ Name = L("Accent color", "สีหลัก"), Default = colors.accent, Callback = function(v) library.SetAccent(v) end })

        -- ===== หน้าต่าง =====
        local w = tab:CreateSection(L("UI window", "หน้าต่าง UI"), "left")
        local wantSize, sizing = 1, false
        keep(w:AddSlider({
            Name = L("UI size", "ขนาด UI"), Min = 0.6, Max = math.max(2, library.configuration.sizeMultiplier), Decimals = 2, Flag = "pc_uisize",
            Default = library.configuration.sizeMultiplier,
            Callback = function(v)          -- ปรับตอนปล่อยเมาส์ กันแถบเลื่อนหนีเมาส์
                wantSize = v
                if sizing then return end
                sizing = true
                while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do task.wait() end
                library.SetUISize(wantSize)
                sizing = false
            end,
        }))
        local trans = library.configuration.transparency
        for i, t in ipairs({
            { "window", "Window transparency", "ความโปร่งหน้าต่าง" },
            { "panel", "Panel transparency", "ความโปร่งแผง" },
            { "row", "Row transparency", "ความโปร่งแถว" },
        }) do
            keep(w:AddSlider({
                Name = L(t[2], t[3]), Min = 0, Max = 0.9, Decimals = 2, Flag = "pc_trans_" .. t[1],
                Default = type(trans) == "table" and trans[t[1]] or 0,
                Callback = function(v)
                    local a = { nil, nil, nil }
                    a[i] = v
                    library.SetTransparency(a[1], a[2], a[3])
                end,
            }))
        end
        local fx = library.configuration.effects
        keep(w:AddToggle({
            Name = L("Animations", "อนิเมชัน"), Flag = "pc_anim",
            Default = type(fx) == "table" and fx.enabled ~= false,
            Callback = function(v) library.SetEffects(v) end,
        }))
        local hideKey
        hideKey = keep(w:AddKeybind({
            Name = L("Show/hide key", "ปุ่มซ่อน/แสดง"), Default = library.configuration.hideKeybind, Flag = "pc_hidekey",
            Callback = function(k)          -- Esc / Backspace = กลับเป็น RightShift
                if not k and hideKey then hideKey.RawSet(Enum.KeyCode.RightShift) end
                task.defer(function() library.configuration.hideKeybind = k or Enum.KeyCode.RightShift end)
            end,
        }))

        -- ===== เมาส์ / เป้าเล็ง =====
        local m = tab:CreateSection(L("Mouse & crosshair", "เมาส์และเป้าเล็ง"), "left")
        keep(m:AddSlider({
            Name = L("Mouse sensitivity", "ความไวเมาส์"), Min = 0.1, Max = 4, Decimals = 2, Flag = "pc_sens",
            Default = UserInputService.MouseDeltaSensitivity,
            Callback = function(v) set(UserInputService, "MouseDeltaSensitivity", v) end,
        }))
        local cross = { on = false, dot = false, size = 8, thick = 2, gap = 4, color = Color3.fromRGB(0, 255, 120) }
        local bars = {}
        for i = 1, 5 do
            bars[i] = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0, Visible = false, Parent = overlay })
        end
        local function drawCross()
            local d, a, b = cross.gap + cross.size / 2, cross.size, cross.thick
            local spots = { { 0, -d, b, a }, { 0, d, b, a }, { -d, 0, a, b }, { d, 0, a, b }, { 0, 0, b, b } }
            for i, bar in ipairs(bars) do
                local p = spots[i]
                bar.Position, bar.Size = UDim2.new(0.5, p[1], 0.5, p[2]), UDim2.fromOffset(p[3], p[4])
                bar.BackgroundColor3 = cross.color
                bar.Visible = cross.on and (i < 5 or cross.dot)
            end
        end
        local function crossSet(key)
            return function(v) cross[key] = v drawCross() end
        end
        keep(m:AddToggle({ Name = L("Crosshair", "เป้าเล็ง"), Flag = "pc_cross", Callback = crossSet("on") }))
        keep(m:AddToggle({ Name = L("Center dot", "จุดกลางเป้า"), Flag = "pc_dot", Callback = crossSet("dot") }))
        keep(m:AddSlider({ Name = L("Crosshair length", "ความยาวเป้า"), Min = 2, Max = 30, Decimals = 0, Default = 8, Flag = "pc_clen", Callback = crossSet("size") }))
        keep(m:AddSlider({ Name = L("Crosshair thickness", "ความหนาเป้า"), Min = 1, Max = 8, Decimals = 0, Default = 2, Flag = "pc_cthick", Callback = crossSet("thick") }))
        keep(m:AddSlider({ Name = L("Center gap", "ช่องว่างกลางเป้า"), Min = 0, Max = 20, Decimals = 0, Default = 4, Flag = "pc_cgap", Callback = crossSet("gap") }))
        keep(m:AddColorpicker({ Name = L("Crosshair color", "สีเป้า"), Default = cross.color, Flag = "pc_ccolor", Callback = crossSet("color") }))

        -- ===== กล้อง =====
        local c = tab:CreateSection(L("Camera", "กล้อง"), "right")
        keep(c:AddSlider({
            Name = L("Field of view (FOV)", "มุมมองกล้อง (FOV)"), Min = 40, Max = 120, Decimals = 0, Flag = "pc_fov",
            Default = workspace.CurrentCamera.FieldOfView,
            Callback = function(v) set(workspace.CurrentCamera, "FieldOfView", v) end,
        }))
        local zoom = LocalPlayer.CameraMaxZoomDistance
        keep(c:AddSlider({
            Name = L("Max zoom distance", "ซูมออกไกลสุด"), Min = 10, Max = math.max(500, zoom), Decimals = 0,
            Default = zoom, Flag = "pc_zoom",
            Callback = function(v) set(LocalPlayer, "CameraMaxZoomDistance", v) end,
        }))

        -- ===== ประสิทธิภาพ =====
        local p = tab:CreateSection(L("Performance", "ประสิทธิภาพ"), "right")
        local hud = new("TextLabel", {
            AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 1, -10), Size = UDim2.fromOffset(240, 24),
            BackgroundColor3 = colors.panel, BorderSizePixel = 0, TextColor3 = colors.text,
            Font = Enum.Font.GothamBold, TextSize = 12, Text = "FPS ...", Visible = false, Parent = overlay,
        })
        round(hud, 6)
        local frames, since = 0, os.clock()
        connect(RunService.RenderStepped, function()
            frames = frames + 1
            local dt = os.clock() - since
            if dt < 0.5 then return end
            if hud.Visible then
                local ping, mem = 0, 0
                pcall(function() ping = Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
                pcall(function() mem = Stats:GetTotalMemoryUsageMb() end)
                hud.Text = string.format("FPS %d  |  Ping %d ms  |  %d MB", math.floor(frames / dt), math.floor(ping), math.floor(mem))
            end
            frames, since = 0, os.clock()
        end)
        keep(p:AddToggle({ Name = L("Show FPS / ping / RAM", "แสดง FPS / ปิง / แรม"), Flag = "pc_hud", Callback = function(v) hud.Visible = v end }))
        if setfpscap then
            local cap = getfpscap and getfpscap() or 60
            keep(p:AddSlider({
                Name = L("FPS limit", "จำกัด FPS"), Min = 30, Max = 360, Decimals = 0, Flag = "pc_fpscap",
                Default = cap > 0 and cap or 360, Callback = function(v) setfpscap(v) end,
            }))
        else
            p:AddLabel(L("FPS limit: not supported", "จำกัด FPS: ไม่รองรับ"))
        end
        keep(p:AddToggle({
            Name = L("Low graphics", "โหมดลื่น (ลดกราฟิก)"), Flag = "pc_lowgfx",
            Callback = function(on)
                if not on then return grestore() end
                gset(Lighting, "GlobalShadows", false)
                for _, holder in ipairs({ workspace, Lighting }) do
                    for _, d in ipairs(holder:GetDescendants()) do
                        if d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Smoke") or d:IsA("Fire")
                            or d:IsA("Sparkles") or d:IsA("PostEffect") then
                            gset(d, "Enabled", false)
                        end
                    end
                end
            end,
        }))
        local exposure = Lighting.ExposureCompensation
        keep(p:AddSlider({
            Name = L("Brightness", "ความสว่าง"), Min = math.min(-2, exposure), Max = math.max(2, exposure), Decimals = 2,
            Default = exposure, Flag = "pc_bright",
            Callback = function(v) set(Lighting, "ExposureCompensation", v) end,
        }))

        -- ===== บันทึก / คืนค่า =====
        local g = tab:CreateSection(L("Saved settings", "การบันทึกค่า"), "right")
        local function report(ok, err)
            library.Notify({ Title = "PcTool", Text = library.T(ok and "Done" or tostring(err)), Duration = 3 })
        end
        g:AddButton({ Name = L("Save all settings", "บันทึกค่าทั้งหมด"), Callback = function() report(library.SaveConfig("PcTool")) end })
        g:AddButton({ Name = L("Load saved settings", "โหลดค่าที่บันทึก"), Callback = function() report(library.LoadConfig("PcTool")) end })
        g:AddButton({ Name = L("Reset PcTool", "คืนค่า PcTool"), Callback = function()
            for _, control in ipairs(resettable) do control.Reset() end
        end })

        -- ----- เปิด / ปิดหน้า -----
        connect(row.Activated, function()
            setMenu(false)
            if opened then return end
            if window._closeThemePage then window._closeThemePage() end
            if window.Minimized then window:Minimize(false) end
            opened = true
            window.tabBar.Visible, window.pages.Visible = false, false
            window._chromeVisible(false)
            page.Visible = true
            page.Position = UDim2.fromOffset(40, UI.header)
            tween(page, { Position = UDim2.fromOffset(0, UI.header) }, 0.35, Enum.EasingStyle.Quint)
        end)
        connect(back.Activated, function() close() end)
        connect(layoutRow.Activated, function() close() end)
        connect(window.searchBox.Focused, function() close() end)
        local themePage = main:FindFirstChild("ThemePage")
        if themePage then
            connect(themePage:GetPropertyChangedSignal("Visible"), function()
                if themePage.Visible then close(true) end
            end)
        end
        local selectTab, closeThemes = window.SelectTab, window._closeThemePage
        window.SelectTab = function(self, ...)
            close()
            return selectTab(self, ...)
        end
        window._closeThemePage = function()
            close()
            if closeThemes then closeThemes() end
        end

        -- library.Unload() → คืนค่าเกมเดิมและลบ overlay
        table.insert(library.signals, { Disconnect = function()
            restore()
            grestore()
            overlay:Destroy()
        end })
    end
end

-- ===================== อนิเมชันเปิดตอนรันครั้งแรก (Intro) =====================
-- โลโก้เด้งขึ้นกลางจอ + วงแหวนหมุน/ปล่อยคลื่น + ชื่อไล่ขึ้นทีละตัวอักษร + เส้นแสง + แถบโหลดพร้อมข้อความสถานะ
-- จบแล้วฉากค่อยจางออก พร้อมให้หน้าต่างหลักเด้งขึ้นมาแทน (ซ้อนกันให้ต่อเนื่อง) ; แตะที่จอเพื่อข้ามได้
-- ตั้งค่าที่ library.configuration.intro   ปิดทั้งหมดด้วย CreateWindow({ Intro = false })
local function playIntro(gui, name, subtitle, logoImage, letter, onDone)
    local cfg = (type(library.configuration.intro) == "table") and library.configuration.intro or {}
    local total = math.clamp(tonumber(cfg.duration) or 2.6, 1.2, 10)
    local dim = math.clamp(tonumber(cfg.dim) or 0.6, 0, 1)
    local steps = (type(cfg.steps) == "table" and #cfg.steps > 0) and cfg.steps
        or { "Initializing", "Loading modules", "Building interface", "Ready" }

    local opened, finished = false, false
    local overlay, hb
    local function openWindow()
        if opened then return end
        opened = true
        if gui.Parent then onDone() end
    end
    local function cleanup()
        if hb then
            hb:Disconnect()
            hb = nil
        end
        if overlay then
            overlay:Destroy()
            overlay = nil
        end
    end

    local ok = pcall(function()
        local accentColor = colors.accent
        local rng = Random.new()

        -- ขนาดจอ + ขอบบน (topbar) : ฉากต้องคลุมทั้งจอ แต่กึ่งกลางต้องตรงกับหน้าต่างหลัก
        local inset = Vector2.new(0, 0)
        if not gui.IgnoreGuiInset then
            pcall(function() inset = game:GetService("GuiService"):GetGuiInset() end)
        end
        local view = gui.AbsoluteSize
        if view.X < 50 or view.Y < 50 then
            local cam = Workspace.CurrentCamera
            view = cam and cam.ViewportSize or Vector2.new(1280, 720)
        end
        local fit = math.clamp(math.min(view.X / 700, view.Y / 400), 0.7, 1.5)

        overlay = new("TextButton", {
            Name = "Intro", Text = "", AutoButtonColor = false,
            BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0,
            Position = UDim2.fromOffset(0, -inset.Y), Size = UDim2.new(1, 0, 1, inset.Y),
            ZIndex = 200, Parent = gui,
        })
        tween(overlay, { BackgroundTransparency = 1 - dim }, 0.35, Enum.EasingStyle.Quad)

        -- fade = CanvasGroup คลุมทุกอย่าง เพื่อให้ทั้งฉากจางเข้า/ออกพร้อมกัน
        local fade = new("CanvasGroup", {
            Name = "Fade", BackgroundTransparency = 1, BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1), GroupTransparency = 1, Parent = overlay,
        })
        tween(fade, { GroupTransparency = 0 }, 0.3, Enum.EasingStyle.Quad)

        -- ฝุ่นแสงลอยขึ้นช้า ๆ ด้านหลัง
        if cfg.particles ~= false then
            for i = 1, 18 do
                local d = rng:NextInteger(2, 4)
                local px, py = rng:NextNumber(0.05, 0.95), rng:NextNumber(0.45, 1)
                local p = new("Frame", {
                    BackgroundColor3 = (i % 3 == 0) and Color3.new(1, 1, 1) or accentColor,
                    BackgroundTransparency = 1, BorderSizePixel = 0,
                    Position = UDim2.fromScale(px, py), Size = UDim2.fromOffset(d, d), Parent = fade,
                })
                new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = p })
                local dur = rng:NextNumber(1.6, 2.8)
                local rise = rng:NextNumber(0.12, 0.28)
                local alpha = rng:NextNumber(0.35, 0.65)
                task.delay(rng:NextNumber(0, 0.7), function()
                    if not p.Parent then return end
                    tween(p, { BackgroundTransparency = alpha }, 0.5)
                    tween(p, { Position = UDim2.fromScale(px, py - rise) }, dur, Enum.EasingStyle.Sine)
                end)
            end
        end

        -- จุดกึ่งกลางฉาก (ขนาด 0) ; ทุกอย่างวางเป็นพิกเซลรอบจุดนี้ แล้ว UIScale ปรับตามขนาดจอ
        local center = new("Frame", {
            Name = "Center", BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, inset.Y / 2),
            Size = UDim2.fromOffset(0, 0), Parent = fade,
        })
        new("UIScale", { Scale = fit, Parent = center })

        local LOGO_Y, LOGO = -44, 60
        local TITLE_Y, TITLE_SIZE = 36, 24
        local LINE_Y, SUB_Y, BAR_Y, STATUS_Y, BAR_W = 58, 72, 96, 112, 220

        local function circle(d, y)
            local f = new("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(0, y or 0),
                Size = UDim2.fromOffset(d, d), BackgroundTransparency = 1, BorderSizePixel = 0, Parent = center,
            })
            new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = f })
            return f
        end

        -- แสงเรืองหลังโลโก้ (ซ้อนหลายวงให้ขอบนุ่ม) หายใจเข้า-ออกช้า ๆ
        local glow = new("Frame", {
            BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(0, LOGO_Y), Size = UDim2.fromOffset(0, 0), Parent = center,
        })
        for _, g in ipairs({ { 200, 0.95 }, { 155, 0.91 }, { 115, 0.86 } }) do
            local c = new("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(0, 0),
                Size = UDim2.fromOffset(g[1], g[1]), BackgroundColor3 = accentColor,
                BackgroundTransparency = g[2], BorderSizePixel = 0, Parent = glow,
            })
            new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = c })
        end
        local glowScale = new("UIScale", { Scale = 0.6, Parent = glow })
        tween(glowScale, { Scale = 1 }, 0.9, Enum.EasingStyle.Quint)
        task.delay(0.9, function()
            if not glowScale.Parent then return end
            TweenService:Create(glowScale, TweenInfo.new(1.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Scale = 1.12 }):Play()
        end)

        -- วงแหวนคลื่นปล่อยออกจากโลโก้
        local function pulse(delay, d0, d1, thick, dur)
            task.delay(delay, function()
                if not overlay then return end
                local r = circle(d0, LOGO_Y)
                local st = outline(r, accentColor, thick, 0.25)
                tween(r, { Size = UDim2.fromOffset(d1, d1) }, dur, Enum.EasingStyle.Quint)
                tween(st, { Transparency = 1 }, dur, Enum.EasingStyle.Quad)
                Debris:AddItem(r, dur + 0.15)
            end)
        end
        pulse(0.18, 64, 210, 2.2, 1.1)
        pulse(0.52, 64, 240, 1.4, 1.3)

        -- วงแหวนส่วนโค้งหมุนวนรอบโลโก้ (หางจางไปหาหัว) : วงในหมุนเร็ว วงนอกหมุนสวนช้า ๆ
        local function arcRing(d, thick, period, dir, finalAlpha)
            local r = circle(d, LOGO_Y)
            local st = outline(r, accentColor, thick, 1)
            local grad = new("UIGradient", {
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.5, 1),
                    NumberSequenceKeypoint.new(1, 0),
                }),
                Parent = st,
            })
            TweenService:Create(grad, TweenInfo.new(period, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1), { Rotation = 360 * dir }):Play()
            tween(st, { Transparency = finalAlpha }, 0.6, Enum.EasingStyle.Quad)
        end
        arcRing(100, 2.5, 1.1, 1, 0)
        arcRing(118, 1.2, 2.4, -1, 0.35)

        -- โลโก้: เด้งขยายออกมาพร้อมหมุนนิดหน่อย
        local logoHolder = new("Frame", {
            Name = "Logo", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(0, LOGO_Y), Size = UDim2.fromOffset(LOGO, LOGO),
            Rotation = -24, Parent = center,
        })
        local logoScale = new("UIScale", { Scale = 0, Parent = logoHolder })
        local logoObj = makeLogo(logoHolder, LOGO, logoImage, letter)
        logoObj.AnchorPoint = Vector2.new(0.5, 0.5)
        logoObj.Position = UDim2.fromScale(0.5, 0.5)
        if logoImage and not logoObj:FindFirstChildOfClass("UICorner") then
            new("UICorner", { CornerRadius = UDim.new(0.22, 0), Parent = logoObj })
        end
        task.delay(0.08, function()
            tween(logoScale, { Scale = 1 }, 0.7, Enum.EasingStyle.Back)
            tween(logoHolder, { Rotation = 0 }, 0.7, Enum.EasingStyle.Quint)
        end)

        -- ชื่อ: ชื่ออังกฤษไล่ขึ้นทีละตัวอักษร (ตัวอักษรไทยมีสระ/วรรณยุกต์ซ้อน จึงขึ้นทั้งบรรทัดแทน เพื่อไม่ให้สระหลุด)
        local letters = {}
        local titleFont = Enum.Font.GothamBlack
        if (not string.find(name, "[\128-\255]")) and #name <= 30 then
            local row = new("Frame", {
                Name = "Title", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromOffset(0, TITLE_Y), Size = UDim2.fromOffset(0, 30),
                AutomaticSize = Enum.AutomaticSize.X, Parent = center,
            })
            listLayout(row, 0, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)
            local i = 0
            for ch in string.gmatch(name, ".") do
                i = i + 1
                local w = (ch == " ") and 8 or (math.ceil(measure(ch, TITLE_SIZE, titleFont)) + 2)
                local cell = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(w, 30), LayoutOrder = i, Parent = row })
                table.insert(letters, textOf(cell, {
                    Text = ch, Size = UDim2.fromScale(1, 1), Position = UDim2.fromOffset(0, 14),
                    Font = titleFont, TextSize = TITLE_SIZE, TextColor3 = accentColor, TextTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.None,
                }))
            end
        else
            table.insert(letters, textOf(center, {
                Name = "Title", Text = name, AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromOffset(0, TITLE_Y + 14), Size = UDim2.fromOffset(380, 30),
                Font = titleFont, TextSize = TITLE_SIZE, TextColor3 = accentColor, TextTransparency = 1,
                TextXAlignment = Enum.TextXAlignment.Center,
            }))
        end
        for i, lbl in ipairs(letters) do
            local rest = (#letters == 1) and UDim2.fromOffset(0, TITLE_Y) or UDim2.fromOffset(0, 0)
            task.delay(0.42 + (i - 1) * 0.045, function()
                if not lbl.Parent then return end
                tween(lbl, { Position = rest, TextTransparency = 0 }, 0.5, Enum.EasingStyle.Back)
                task.delay(0.12, function()
                    if lbl.Parent then tween(lbl, { TextColor3 = Color3.new(1, 1, 1) }, 0.5, Enum.EasingStyle.Quad) end
                end)
            end)
        end

        -- เส้นแสงใต้ชื่อ ยืดออกจากกลาง (ปลายทั้งสองข้างจาง)
        local streak = new("Frame", {
            BackgroundColor3 = accentColor, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(0, LINE_Y), Size = UDim2.fromOffset(0, 1), Parent = center,
        })
        new("UIGradient", {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1),
            }),
            Parent = streak,
        })
        task.delay(0.6, function() tween(streak, { Size = UDim2.fromOffset(240, 1) }, 0.7, Enum.EasingStyle.Quint) end)

        -- ชื่อเกม/คำอธิบายตัวเล็ก (ถ้าตั้งไว้)
        if subtitle and subtitle ~= "" then
            local sub = textOf(center, {
                Name = "Subtitle", Text = subtitle, AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromOffset(0, SUB_Y), Size = UDim2.fromOffset(340, 14),
                Font = FONT_SEMI, TextSize = 11, TextColor3 = colors.subtext, TextTransparency = 1,
                TextXAlignment = Enum.TextXAlignment.Center,
            })
            task.delay(0.8, function() if sub.Parent then tween(sub, { TextTransparency = 0 }, 0.5) end end)
        end

        -- แถบโหลด: รางขยายออกจากกลาง + แถบเติมไล่เฉด + แสงวิ่งผ่านเฉพาะส่วนที่เติมแล้ว
        local track = new("Frame", {
            Name = "Bar", BackgroundColor3 = Color3.fromRGB(44, 46, 58), BackgroundTransparency = 0.15,
            BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(0, BAR_Y),
            Size = UDim2.fromOffset(0, 4), ClipsDescendants = true, Parent = center,
        })
        new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = track })
        local fill = new("Frame", {
            BackgroundColor3 = accentColor, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1),
            ClipsDescendants = true, Parent = track,
        })
        new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = fill })
        new("UIGradient", { Color = ColorSequence.new(Color3.new(0.55, 0.55, 0.55), Color3.new(1, 1, 1)), Parent = fill })
        local shine = new("Frame", {
            BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.5, BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(-0.2, 0), Size = UDim2.fromScale(0.25, 1), Parent = fill,
        })
        new("UIGradient", {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1),
            }),
            Parent = shine,
        })
        TweenService:Create(shine, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1), { Position = UDim2.fromScale(1.2, 0) }):Play()
        task.delay(0.7, function() if track.Parent then tween(track, { Size = UDim2.fromOffset(BAR_W, 4) }, 0.45, Enum.EasingStyle.Quint) end end)

        local status = textOf(center, {
            Name = "Status", Text = "", AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromOffset(-BAR_W / 2, STATUS_Y), Size = UDim2.fromOffset(BAR_W - 50, 14),
            Font = FONT_SEMI, TextSize = 11, TextColor3 = colors.subtext, TextTransparency = 1,
        })
        local pct = textOf(center, {
            Name = "Percent", Text = "0%", AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.fromOffset(BAR_W / 2, STATUS_Y), Size = UDim2.fromOffset(46, 14),
            Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = Color3.new(1, 1, 1),
            TextXAlignment = Enum.TextXAlignment.Right, TextTransparency = 1,
        })
        task.delay(0.8, function() if pct.Parent then tween(pct, { TextTransparency = 0 }, 0.35) end end)
        local function setStatus(text)
            if not status.Parent then return end
            status.Text = tostring(text)
            status.Position = UDim2.fromOffset(-BAR_W / 2, STATUS_Y + 4)
            status.TextTransparency = 0.7
            tween(status, { Position = UDim2.fromOffset(-BAR_W / 2, STATUS_Y), TextTransparency = 0 }, 0.25, Enum.EasingStyle.Quint)
        end
        hb = RunService.Heartbeat:Connect(function()
            if fill.Parent then pct.Text = math.floor(fill.Size.X.Scale * 100 + 0.5) .. "%" end
        end)

        -- จบ: แถบเต็ม → วงแหวนวาบ + โลโก้พองนิด + ฉากจาง ; หน้าต่างหลักเริ่มเด้งขึ้นพร้อมกัน
        local function finish()
            if finished then return end
            finished = true
            setStatus(steps[#steps])
            tween(fill, { Size = UDim2.fromScale(1, 1) }, 0.18, Enum.EasingStyle.Quad)
            task.delay(0.3, function()
                if not overlay then return end
                openWindow()
                pulse(0, 64, 280, 3, 0.7)
                tween(logoScale, { Scale = 1.18 }, 0.3, Enum.EasingStyle.Quad)
                tween(fade, { GroupTransparency = 1 }, 0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                tween(overlay, { BackgroundTransparency = 1 }, 0.5, Enum.EasingStyle.Quad)
                task.delay(0.65, cleanup)
            end)
        end
        if cfg.skippable ~= false then
            overlay.Activated:Connect(finish)
        end

        -- ความคืบหน้าแบบเป็นช่วง ๆ (ไม่เรียบเกินไป จะได้ดูเหมือนโหลดจริง) พร้อมเปลี่ยนข้อความสถานะ
        local tIn = 0.9
        local tBar = math.max(total - tIn - 0.55, 0.6)
        task.spawn(function()
            task.wait(tIn)
            local marks = { 0.24, 0.52, 0.81, 1 }
            local share = { 0.2, 0.32, 0.28, 0.2 }
            for i, m in ipairs(marks) do
                if finished then return end
                setStatus(steps[1 + math.floor((i - 1) / (#marks - 1) * (#steps - 1) + 0.5)])
                local dur = tBar * share[i]
                tween(fill, { Size = UDim2.fromScale(m, 1) }, dur, Enum.EasingStyle.Quart)
                task.wait(dur)
            end
            finish()
        end)
    end)

    if not ok then
        -- สร้างฉากไม่สำเร็จ → ข้ามไปเปิดหน้าต่างเลย (ไม่ให้สคริปต์พัง)
        cleanup()
        openWindow()
        return
    end
    -- กันเหนียว: ต่อให้อนิเมชันค้างด้วยเหตุใดก็ตาม หน้าต่างต้องเปิดและฉากต้องหายไป
    task.delay(total + 3, function()
        finished = true
        openWindow()
        cleanup()
    end)
end

local function createWindow(first, ...)
    local o = resolve("Window", first or {}, ...)
    local name = tostring(pick(o, "Name", "Title") or library.configuration.name or "QuickX Hub")
    local gui = ensureGui()

    -- baseW/baseH = ขนาด "ตอนออกแบบ" (ก่อนซูม) ส่วน dw/dh คือขนาดปัจจุบัน (ลาก grip เปลี่ยนได้)
    local baseW, baseH = UI.winW, UI.winH
    local sz = o.Size
    if typeof(sz) == "Vector2" then
        baseW, baseH = sz.X, sz.Y
    elseif typeof(sz) == "UDim2" then
        baseW, baseH = sz.X.Offset, sz.Y.Offset
    end
    local dw, dh = baseW, baseH
    local fit = 1
    local fixedScale = tonumber(o.Scale)

    -- root = กรอบที่มีขนาดจริงบนจอ (ใช้ลาก/ย้าย), body = เนื้อหาขนาดตอนออกแบบ + UIScale
    local root = new("Frame", {
        Name = "Root",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(dw, dh),
        Parent = gui,
    })
    local body = new("Frame", {
        Name = "Body",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(dw, dh),
        Parent = root,
    })
    local scale = new("UIScale", { Scale = 1, Parent = body })

    local glow = new("Frame", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(1, 5, 1, 5),
        Parent = body,
    })
    round(glow, UI.winRadius + 2)
    local glowStroke = accent(outline(glow, colors.accent, 2, 0.97), "Color")

    -- main เป็น CanvasGroup เพื่อให้ทั้งหน้าต่างจางเข้า/ออกพร้อมกันได้ (GroupTransparency)
    local main = new("CanvasGroup", {
        Name = "Main",
        BackgroundColor3 = colors.window,
        BorderSizePixel = 0,
        GroupTransparency = 0,
        Size = UDim2.fromScale(1, 1),
        Parent = body,
    })
    round(main, UI.winRadius)
    applyTrans("window", main)   -- พื้นหลังหน้าต่างมองทะลุได้นิดหน่อย (ปรับที่ configuration.transparency)
    local mainStroke
    if fxOn("borderFlow") then
        mainStroke = accent(outline(main, colors.accent, UI.winStroke), "Color")
    else
        mainStroke = outline(main, colors.line, UI.winStroke, 0.4)
    end
    -- แสงสว่างวิ่งวนรอบขอบหน้าต่าง (คูณกับสีธีม จึงเปลี่ยนตามธีมได้) — ปิดได้ที่ effects.borderFlow
    if fxOn("borderFlow") then
        local flow = new("UIGradient", {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(0.38, 0.38, 0.38)),
                ColorSequenceKeypoint.new(0.3, Color3.new(1, 1, 1)),
                ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
                ColorSequenceKeypoint.new(0.8, Color3.new(0.38, 0.38, 0.38)),
                ColorSequenceKeypoint.new(1, Color3.new(0.38, 0.38, 0.38)),
            }),
            Parent = mainStroke,
        })
        connect(RunService.Heartbeat, function(dt)
            if root.Visible then flow.Rotation = (flow.Rotation + dt * 75) % 360 end
        end)
    end

    -- ===== หัวหน้าต่าง =====
    --   ซ้าย : ป้ายแบรนด์ใหญ่บนแถบข้าง (แท็บอยู่ด้านบน = โลโก้เล็ก)
    --   กลาง : ชื่อ UI (ตัวหนา) + คำอธิบาย / วันที่ (ตัวเล็กสีเทา)
    --   ขวา  : ค้นหา · เฟือง · ย่อ   (ปุ่มขยาย / ปิด เปิดได้ที่ configuration.headerButtons)
    local header = new("Frame", { Name = "Header", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, UI.header), Parent = main })
    local letter = "H"
    local okc, ch = pcall(function() return utf8.char(utf8.codepoint(name, 1)) end)
    if okc and ch then letter = string.upper(ch) end
    local LOGO = 28
    local logo = makeLogo(header, LOGO, pick(o, "Image", "Logo") or library.configuration.logo, letter)
    logo.AnchorPoint = Vector2.new(0, 0.5)
    logo.Position = UDim2.new(0, 12, 0.5, 0)
    fxPop(logo, 1.12, 0.92)

    local HB, HG = 26, 2                             -- ปุ่มไอคอน: ขนาด / ช่องไฟ
    local titleX = 12 + LOGO + 9
    local titleLabel = textOf(header, {
        Name = "Title", Text = name,
        Position = UDim2.fromOffset(titleX, 11),
        Size = UDim2.fromOffset(200, 17),
        Font = Enum.Font.GothamBold, TextSize = 14,
    })
    local subLabel = textOf(header, {
        Name = "Subtitle", Text = "",
        Position = UDim2.fromOffset(titleX, 29),
        Size = UDim2.fromOffset(200, 13),
        Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = colors.subtext,
        Visible = false,
    })

    -- ===== ป้ายแบรนด์บนแถบข้าง: โลโก้ + ชื่อตัวหนาเอียง + คำเล็กสีธีม (หรือรูปของคุณเอง) =====
    local brand = new("Frame", {
        Name = "Brand", BackgroundTransparency = 1, Size = UDim2.fromOffset(UI.sideR, UI.sideBarY - 7),
        Visible = false, Parent = main,
    })
    do
        new("Frame", {
            BackgroundColor3 = colors.stripLine, BackgroundTransparency = 0.3, BorderSizePixel = 0,
            Position = UDim2.new(0, UI.sideX + 3, 1, 0), Size = UDim2.new(1, -2 * UI.sideX - 6, 0, 1), Parent = brand,
        })
        local image = pick(o, "BrandImage") or library.configuration.brandImage
        if image ~= nil and image ~= "" then
            new("ImageLabel", {
                BackgroundTransparency = 1, Position = UDim2.fromOffset(8, 5), Size = UDim2.new(1, -16, 1, -10),
                ScaleType = Enum.ScaleType.Fit, Image = assetUrl(image), Parent = brand,
            })
        else
            local first, rest = string.match(name, "^%s*(%S+)%s*(.-)%s*$")
            local big = pick(o, "Brand") or library.configuration.brand
            if big == nil or big == "" then big = first or name end
            local tag = pick(o, "BrandTag") or library.configuration.brandTag
            if tag == nil or tag == "" then tag = rest or "" end
            local mark = makeLogo(brand, 52, pick(o, "Image", "Logo") or library.configuration.logo, letter)
            mark.AnchorPoint = Vector2.new(0, 0.5)
            mark.Position = UDim2.new(0, 14, 0.5, 0)
            local function italic(t)
                return "<i>" .. string.gsub(string.upper(tostring(t)), "[<>&]", { ["<"] = "&lt;", [">"] = "&gt;", ["&"] = "&amp;" }) .. "</i>"
            end
            local avail, bigSize = UI.sideR - 80, 22
            local bw = measure(string.upper(tostring(big)), bigSize, Enum.Font.GothamBlack)
            if bw > avail then bigSize = math.max(math.floor(bigSize * avail / bw), 9) end
            textOf(brand, {
                Name = "BrandName", RichText = true, Text = italic(big), TextTruncate = Enum.TextTruncate.None,
                Position = UDim2.new(0, 72, 0.5, tag ~= "" and -18 or -12), Size = UDim2.new(1, -74, 0, 24),
                Font = Enum.Font.GothamBlack, TextSize = bigSize,
            })
            if tag ~= "" then
                accent(textOf(brand, {
                    Name = "BrandTag", RichText = true, Text = italic(tag),
                    Position = UDim2.new(0, 72, 0.5, 6), Size = UDim2.new(1, -82, 0, 12),
                    TextXAlignment = Enum.TextXAlignment.Right, Font = Enum.Font.GothamBlack, TextSize = 11,
                }), "TextColor3")
            end
        end
    end

    local today = (os.date("%A, %B %d %Y"):gsub(" 0", " "))
    local function expandDate(t) return (tostring(t):gsub("{date}", today)) end
    local subtitleText = ""
    do
        local st = pick(o, "Subtitle", "Sub", "Game", "GameName", "Description")
        if st == nil then st = library.configuration.subtitle end
        if st ~= nil then subtitleText = expandDate(st) end
    end
    local function layoutTitle()
        subLabel.Text = subtitleText
        subLabel.Visible = (subtitleText ~= "")
    end
    layoutTitle()

    -- ปุ่มไอคอนล้วน: ปกติโปร่งใส สีเทา / ชี้แล้วมีพื้นจาง ๆ + ไอคอนสว่างขึ้น (ตำแหน่งจัดใน layoutHeader)
    local function headerButton(bname, icon, hoverColor, idleColor)
        idleColor = idleColor or colors.subtext
        local btn = new("TextButton", {
            Name = bname,
            BackgroundColor3 = colors.rowHover,
            BackgroundTransparency = 1,
            AutoButtonColor = false,
            Text = "",
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -8, 0.5, 0),
            Size = UDim2.fromOffset(HB, HB),
            Parent = header,
        })
        round(btn, 6)
        local layer = fxLayer(btn, 6)
        local ic = makeIcon(btn, icon, 14, idleColor)
        if ic then
            ic.Instance.AnchorPoint = Vector2.new(0.5, 0.5)
            ic.Instance.Position = UDim2.fromScale(0.5, 0.5)
        end
        local lit = false
        fxPop(btn, 1.08, 0.86)
        bindHover(btn, function(on)
            if not fxOn("hover") then on = false end
            tween(btn, { BackgroundTransparency = on and 0.5 or 1 }, 0.14)
            if ic then
                ic.SetColor(on and (hoverColor or colors.text) or (lit and colors.accent or idleColor), true)
            end
        end)
        connect(btn.InputBegan, function(input)
            if isPress(input) then fxRipple(layer, btn, input.Position) end
        end)
        -- เปิดสถานะ "กำลังใช้งาน" (ไอคอนเป็นสีธีม) เช่นตอนเมนูตั้งค่าเปิดอยู่
        local function setLit(v)
            lit = v and true or false
            if ic then ic.SetColor(lit and colors.accent or idleColor, true) end
        end
        return btn, setLit
    end

    -- ปุ่มสลับแถบแท็บอยู่ในเมนูเฟือง (Tab layout) แทน
    local layoutBtn = headerButton("LayoutButton", "sidebar")
    layoutBtn.Visible = false

    -- ----- ขวา: เฟือง · ปุ่ม Search [Ctrl K] | ย่อ · ขยาย · ปิด -----
    local settingsBtn, settingsLit = headerButton("SettingsButton", "settings")
    local minBtn = headerButton("MinimizeButton", "shrink", nil, colors.text)
    local maxBtn = headerButton("MaximizeButton", "maximize")
    local closeBtn = headerButton("CloseButton", "close", Color3.fromRGB(255, 104, 104))

    -- ปุ่ม Search = กรอบมนมีไอคอนแว่น + คำว่า Search + ป้ายปุ่มลัด (Ctrl K) — กดแล้วกรอบขยายเป็นช่องพิมพ์
    local PILL_H, PILL_OPEN_W = 26, 160
    local hasKeyboard = UserInputService.KeyboardEnabled
    local sk = library.configuration.searchKeybind
    local chipText = "Ctrl " .. tostring((sk and sk.Name) or "K")
    local chipW = math.ceil(measure(chipText, 10, Enum.Font.GothamBold)) + 12
    local pill = new("Frame", {
        Name = "SearchPill", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -100, 0, 20),
        Size = UDim2.fromOffset(PILL_H, PILL_H), BackgroundColor3 = colors.search,
        BorderSizePixel = 0, ClipsDescendants = true, Parent = header,
    })
    round(pill, 4)
    local pillStroke = outline(pill, colors.stripLine, 1.1, 1)
    local pillIcon = makeIcon(pill, "search", 14, colors.subtext)
    if pillIcon then
        pillIcon.Instance.AnchorPoint = Vector2.new(0.5, 0.5)
        pillIcon.Instance.Position = UDim2.new(0, 16, 0.5, 0)
    end
    local pillLabel = textOf(pill, {
        Name = "Label", Text = "Search", Position = UDim2.fromOffset(30, 0), Size = UDim2.new(1, -30, 1, 0),
        Font = FONT_SEMI, TextSize = 11, TextColor3 = colors.subtext,
    })
    local chip = new("Frame", {
        Name = "KeyChip", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -6, 0.5, 0),
        Size = UDim2.fromOffset(chipW, 18), BackgroundColor3 = colors.tabOn, BorderSizePixel = 0, Visible = hasKeyboard, Parent = pill,
    })
    round(chip, 5)
    outline(chip, colors.stripLine, 1, 0.1)
    textOf(chip, {
        Text = chipText, Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center,
        Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = colors.subtext,
    })
    local searchBox = new("TextBox", {
        Name = "SearchInput", BackgroundTransparency = 1, BorderSizePixel = 0,
        Position = UDim2.fromOffset(30, 0), Size = UDim2.new(1, -54, 1, 0),
        Text = "", PlaceholderText = "Search...", PlaceholderColor3 = Color3.fromRGB(172, 174, 180),
        TextColor3 = colors.text, Font = FONT_SEMI, TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
        ClearTextOnFocus = false, Visible = false, Parent = pill,
    })
    local searchClose = new("TextButton", {
        Name = "SearchClose", BackgroundTransparency = 1, AutoButtonColor = false, Text = "", BorderSizePixel = 0,
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -5, 0.5, 0), Size = UDim2.fromOffset(18, 18),
        Visible = false, Parent = pill,
    })
    local closeIc = makeIcon(searchClose, "close", 10, colors.subtext)
    if closeIc then
        closeIc.Instance.AnchorPoint = Vector2.new(0.5, 0.5)
        closeIc.Instance.Position = UDim2.fromScale(0.5, 0.5)
        bindHover(searchClose, function(on) closeIc.SetColor(on and colors.text or colors.subtext, true) end)
    end
    -- ปุ่มโปร่งใสทับกรอบ (กดเปิดช่องค้นหา) — ตอนช่องค้นหาเปิดอยู่จะซ่อน เพื่อให้พิมพ์ได้
    local pillHit = new("TextButton", {
        Name = "SearchButton", BackgroundTransparency = 1, AutoButtonColor = false, Text = "", BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1), ZIndex = 2, Parent = pill,
    })
    bindHover(pillHit, function(on)
        if not fxOn("hover") then on = false end
        tween(pillStroke, { Color = on and colors.tabOnLine or colors.stripLine }, 0.14)
        if pillIcon then pillIcon.SetColor(on and colors.text or colors.subtext, true) end
        tween(pillLabel, { TextColor3 = on and colors.text or colors.subtext }, 0.14)
    end)

    -- คลิกช่องค้นหา → ขอบเป็นสีธีม / ปล่อย → ถ้าไม่ได้พิมพ์อะไรไว้ กรอบหุบกลับเป็นปุ่ม Search
    connect(searchBox.Focused, function()
        tween(pillStroke, { Color = colors.accent }, 0.2, Enum.EasingStyle.Quint)
    end)
    connect(searchBox.FocusLost, function()
        tween(pillStroke, { Color = colors.stripLine }, 0.25, Enum.EasingStyle.Quint)
    end)

    -- ===== แถบแท็บ + พื้นที่เนื้อหา =====
    -- แถบแท็บเป็นกรอบมนมีเส้นขอบบาง ๆ (เลื่อนซ้าย-ขวาได้ถ้าแท็บเยอะ)
    local tabBar = new("ScrollingFrame", {
        Name = "TabBar",
        BackgroundColor3 = colors.stripFill,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(10, UI.barY),
        Size = UDim2.new(1, -20, 0, UI.barH),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.None,   -- คำนวณเองใน Window:_applyTabLayout
        ScrollBarThickness = 0,
        ScrollingDirection = Enum.ScrollingDirection.X,
        Parent = main,
    })
    round(tabBar, 8)
    local barStroke = outline(tabBar, colors.stripLine, 1.2, 0.1)
    applyTrans("panel", tabBar)
    padding(tabBar, UI.tabPad)

    local pagesTop = UI.barY + UI.barH + 8
    local pages = new("Frame", {
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Position = UDim2.fromOffset(UI.pad, pagesTop),
        Size = UDim2.new(1, -2 * UI.pad, 1, -(pagesTop + 8)),
        Parent = main,
    })

    local window = setmetatable({
        Type = "Window", Name = name, Library = library, Gui = gui, root = root, body = body,
        main = main, glowStroke = glowStroke, scale = scale, tabBar = tabBar, pages = pages, searchBox = searchBox,
        titleLabel = titleLabel, tabs = {}, Visible = true, Flags = library.flags, fit = 1,
        mainStroke = mainStroke, barStroke = barStroke, tabSide = false, dw = dw, single = false,
    }, Window)
    library.window = window

    -- เส้นแบ่งแบบในรูปตัวอย่าง: เส้นแนวตั้งตรงขอบคอลัมน์ซ้าย (โหมดแท็บข้าง = ยาวตลอดความสูง / โหมดแท็บบน = อยู่แค่ในหัวหน้าต่าง)
    -- + เส้นใต้หัวหน้าต่างฝั่งขวา (เฉพาะโหมดแท็บข้าง)
    local divV = new("Frame", {
        Name = "SideDivider", BackgroundColor3 = colors.stripLine, BackgroundTransparency = 0.5, BorderSizePixel = 0,
        Position = UDim2.fromOffset(UI.sideR, 0), Size = UDim2.new(0, 1, 1, 0), Visible = false, Parent = main,
    })
    window.sideDivider = divV
    window._setChrome = function(side, animate)
        divV.Visible = side
        if window.layoutHeader then window.layoutHeader(animate) end
    end
    -- ย่อเหลือแต่แถบหัว / เปิดหน้าธีม → ซ่อนป้ายแบรนด์กับเส้นแบ่ง
    window._chromeVisible = function(v)
        window._collapsed = not v
        divV.Visible = v and window.tabSide == true
        if window.layoutHeader then window.layoutHeader() end
    end

    -- ===== จัดตำแหน่งหัวหน้าต่าง (ชื่อ / คำอธิบาย / ปุ่มมุมขวา) + ค้นหา =====
    local layoutHeader, applySize
    do
        window.searchButton, window.settingsButton = pillHit, settingsBtn
        window.minimizeButton, window.maximizeButton, window.closeButton = minBtn, maxBtn, closeBtn
        window.layoutButton = layoutBtn
        -- ปุ่มไอคอนแผงซ้าย = สลับแถบแท็บ ด้านข้าง ⇄ ด้านบน (ในรูปตัวอย่างคือปุ่มพับแถบข้าง)
        connect(layoutBtn.Activated, function() window:ToggleTabLayout() end)

        local searchOpen = false
        local hb = pick(o, "HeaderButtons") or library.configuration.headerButtons or {}
        local function want(key, default)
            local v = hb[key]
            if v == nil then return default end
            return v and true or false
        end
        settingsBtn.Visible = want("settings", true)
        maxBtn.Visible = want("maximize", false)
        closeBtn.Visible = want("close", false)
        local showSearch = want("search", true)

        local function put(inst, props, animate)
            if animate then
                tween(inst, props, 0.22, Enum.EasingStyle.Quint)
            else
                for k, v in pairs(props) do inst[k] = v end
            end
        end

        -- จัดหัวหน้าต่าง: [ค้นหา][เฟือง][ย่อ] ชิดขวา ; ชื่อ/คำอธิบายอยู่ถัดจากแถบข้าง
        layoutHeader = function(animate)
            local big = window.tabSide == true and not window._collapsed
            brand.Visible = big
            logo.Visible = not big

            local r = 8
            for _, btn in ipairs({ closeBtn, maxBtn, minBtn, settingsBtn }) do
                if btn.Visible then
                    btn.Position = UDim2.new(1, -r, 0, 20)
                    r = r + HB + HG
                end
            end

            local x = big and (UI.sideR + 10) or titleX
            pill.Visible = showSearch or searchOpen
            local pw = PILL_H
            if searchOpen then pw = math.clamp(dw - r - x - 90, 100, PILL_OPEN_W) end
            put(pill, { Size = UDim2.fromOffset(pw, PILL_H), Position = UDim2.new(1, -r, 0, 20) }, animate)
            pill.BackgroundTransparency = searchOpen and 0 or 1
            pillStroke.Transparency = searchOpen and 0.1 or 1
            pillLabel.Visible = false
            chip.Visible = false
            searchBox.Visible = searchOpen
            searchClose.Visible = searchOpen
            if pillIcon then
                pillIcon.Instance.Position = searchOpen and UDim2.new(0, 16, 0.5, 0) or UDim2.fromScale(0.5, 0.5)
            end
            if pill.Visible then r = r + pw + HG end

            local room = math.max(dw - x - r - 6, 40)
            local hasSub = subtitleText ~= ""
            put(titleLabel, { Position = UDim2.fromOffset(x, hasSub and 11 or 19), Size = UDim2.fromOffset(room, 17) }, animate)
            put(subLabel, { Position = UDim2.fromOffset(x, 29), Size = UDim2.fromOffset(room, 13) }, animate)
        end
        window.layoutHeader = layoutHeader
        window._layoutTitle = function() layoutTitle() layoutHeader() end
        window._setSubtitle = function(t)
            subtitleText = (t ~= nil) and expandDate(t) or ""
            layoutTitle()
            layoutHeader()
        end
        -- หัวหน้าต่างแบบใหม่ไม่มี breadcrumb (คงฟังก์ชันไว้ให้สคริปต์เดิมไม่ error)
        window._setSwitchLabel = function() end
        window._setBreadcrumb = function() end

        -- ----- ค้นหา : กดปุ่ม Search (หรือ Ctrl+K) → กรอบขยายเป็นช่องพิมพ์ ; กด × / ปล่อยโฟกัสตอนว่าง → หุบกลับ -----
        local function openSearch(focus)
            if not searchOpen then
                searchOpen = true
                tween(pillStroke, { Color = colors.accent }, 0.2, Enum.EasingStyle.Quint)
                pillHit.Visible = false
                layoutHeader(true)
            end
            if focus then
                task.spawn(function()
                    task.wait()
                    searchBox:CaptureFocus()
                end)
            end
        end
        local function closeSearch()
            if not searchOpen then return end
            searchOpen = false
            if searchBox:IsFocused() then searchBox:ReleaseFocus() end
            searchBox.Text = ""      -- ล้างตัวกรองด้วย จะได้ไม่มีของซ่อนค้างอยู่
            tween(pillStroke, { Color = colors.stripLine }, 0.2, Enum.EasingStyle.Quint)
            pillHit.Visible = true
            layoutHeader(true)
        end
        window._openSearch, window._closeSearch = openSearch, closeSearch
        connect(pillHit.Activated, function() openSearch(true) end)
        connect(searchClose.Activated, closeSearch)
        connect(searchBox.FocusLost, function()
            if searchOpen and searchBox.Text == "" then closeSearch() end
        end)

        -- ----- เมนูตั้งค่า (ปุ่มเฟือง) : ตอนนี้มี "Tab layout" สลับแท็บ บน <-> ข้าง -----
        local menuOpen = false
        local menuBlock = new("TextButton", {
            Name = "MenuBlocker", BackgroundTransparency = 1, AutoButtonColor = false, Text = "",
            Size = UDim2.fromScale(1, 1), ZIndex = 40, Visible = false, Parent = main,
        })
        local menu = new("Frame", {
            Name = "SettingsMenu",
            BackgroundColor3 = colors.panel,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -10, 0, UI.header - 6),
            Size = UDim2.fromOffset(180, 44),
            ZIndex = 41,
            Visible = false,
            Parent = main,
        })
        round(menu, 8)
        accent(outline(menu, colors.accent, 1.1, 0.5), "Color")
        local menuScale = new("UIScale", { Scale = 1, Parent = menu })
        padding(menu, 6)
        local layoutRow = new("TextButton", {
            BackgroundColor3 = colors.row, AutoButtonColor = false, Text = "", BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1), Parent = menu,
        })
        round(layoutRow, 6)
        textOf(layoutRow, {
            Text = "Tab layout", Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -80, 1, 0),
            Font = FONT_SEMI, TextSize = 11,
        })
        local menuValue = textOf(layoutRow, {
            Text = "Top", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 0),
            Size = UDim2.new(0, 60, 1, 0), Font = Enum.Font.GothamBold, TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Right,
        })
        accent(menuValue, "TextColor3")
        bindHover(layoutRow, function(on)
            if not fxOn("hover") then on = false end
            tween(layoutRow, { BackgroundColor3 = on and colors.rowHover or colors.row }, 0.12)
        end)
        local function setMenu(state)
            state = state and true or false
            if state == menuOpen then return end
            menuOpen = state
            settingsLit(state)
            if state then
                menuValue.Text = window.tabSide and "Side" or "Top"
                menuBlock.Visible = true
                menu.Visible = true
                menuScale.Scale = 0.88
                tween(menuScale, { Scale = 1 }, 0.22, Enum.EasingStyle.Back)
            else
                menuBlock.Visible = false
                menu.Visible = false
            end
        end
        connect(settingsBtn.Activated, function() setMenu(not menuOpen) end)
        connect(menuBlock.Activated, function() setMenu(false) end)
        connect(layoutRow.Activated, function()
            setMenu(false)
            window:SetTabLayout()
        end)
        library._attachThemes(window, menu, layoutRow, setMenu, layoutBtn, pick(o, "Theme"))
        library._attachPcTool(window, main, menu, layoutRow, setMenu)

        -- ----- ย่อ / ขยาย / ปิด -----
        local minimized, maximized = false, false
        local fullH, restore = dh, nil
        local animToken = 0
        -- เลื่อนขนาดหน้าต่างไปค่าใหม่แบบนุ่ม ๆ  keepTop = ตรึงขอบบนไว้ที่เดิม / ไม่งั้นเลื่อนตำแหน่งไป (offX, offY)
        local function animateWindow(toW, toH, keepTop, offX, offY, dur)
            animToken = animToken + 1
            local token = animToken
            local fromW, fromH = dw, dh
            local p0 = root.Position
            local sw0, sh0 = root.Size.X.Offset, root.Size.Y.Offset
            local t0 = os.clock()
            task.spawn(function()
                while token == animToken do
                    local a = math.clamp((os.clock() - t0) / dur, 0, 1)
                    local e = 1 - (1 - a) ^ 3
                    dw = fromW + (toW - fromW) * e
                    dh = fromH + (toH - fromH) * e
                    applySize()
                    if keepTop then
                        local nw, nh = root.Size.X.Offset, root.Size.Y.Offset
                        root.Position = UDim2.new(p0.X.Scale, p0.X.Offset + (nw - sw0) / 2, p0.Y.Scale, p0.Y.Offset + (nh - sh0) / 2)
                    elseif offX then
                        root.Position = UDim2.new(p0.X.Scale, p0.X.Offset + (offX - p0.X.Offset) * e, p0.Y.Scale, p0.Y.Offset + (offY - p0.Y.Offset) * e)
                    end
                    if a >= 1 then break end
                    RunService.Heartbeat:Wait()
                end
            end)
        end

        -- ===== Dynamic Island =====
        -- แถบดำด้านบน ขึ้นตั้งแต่รันสคริปต์และอยู่บนจอตลอด:
        --   RUNTIME: 0Hours 5Minutes 5Seconds + เส้นแสงสีธีมด้านล่าง (ตามรูปตัวอย่าง)
        -- แตะที่แถบ = เปิด/ปิดหน้าต่าง (หน้าต่างพุ่งเข้า-ออกจากแถบ) / ลากไปวางตรงไหนก็ได้
        -- ปิดได้ที่ library.configuration.dynamicIsland = false (ย่อเหลือแค่แถบหัวแบบเดิม)
        -- เบามือ: ไม่มีโค้ดที่รันทุกเฟรม (ยกเว้นช่วงสั้น ๆ ตอนลาก) ตัวเลขเวลาอัปเดตวินาทีละครั้ง
        local island
        if library.configuration.dynamicIsland ~= false then
            local IH, IPAD, ITOP, IRAD = 34, 40, 12, 12    -- ความสูง / ช่องว่างซ้ายขวา / ระยะจากขอบจอบน / มุมโค้ง
            local INK   = Color3.fromRGB(20, 20, 23)       -- พื้นแถบ
            local EDGE  = Color3.fromRGB(92, 98, 110)      -- ขอบ (โผล่ตอนชี้ / กด / ลาก)
            local UNIT  = "#D4D5DA"                        -- สีคำ Hours / Minutes / Seconds
            local BLACK = Color3.new(0, 0, 0)
            local TFONT, TSIZE = Enum.Font.GothamBold, 14
            local SMALL = UDim2.fromOffset(IH * 2, IH * 0.6)

            -- holder = ตำแหน่งบนจอ + ขนาดซูม / bump = เด้งตอนชี้ ตอนกด ตอนลาก
            local holder = new("Frame", {
                Name = "DynamicIsland",
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.new(0.5, 0, 0, ITOP),
                Size = UDim2.fromOffset(IH * 8, IH),
                Visible = false,
                ZIndex = 250,          -- อยู่เหนือทุกอย่าง รวมถึงฉาก Intro (200)
                Parent = gui,
            })
            local hscale = new("UIScale", { Scale = 1, Parent = holder })
            local bump = new("Frame", {
                Name = "Bump", BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(1, 1), Parent = holder,
            })
            local bumpScale = new("UIScale", { Scale = 1, Parent = bump })

            -- shell = ตัวแถบที่ยืด/หดจากจุดเล็ก ๆ (holder ขนาดคงที่ เพื่อให้ตำแหน่งตอนลากไม่กระโดด)
            local shell = new("Frame", {
                Name = "Shell", BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                Size = SMALL, Parent = bump,
            })

            -- เงาใต้แถบ (2 ชั้น นุ่ม ๆ)
            local shadows = {}
            for i, spec in ipairs({ { 4, 0.82 }, { 12, 0.93 } }) do
                local s = new("Frame", {
                    Name = "Shadow" .. i,
                    BackgroundColor3 = BLACK, BackgroundTransparency = 1, BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 1 + i),
                    Size = UDim2.new(1, spec[1], 1, spec[1]),
                    ZIndex = 1, Parent = shell,
                })
                new("UICorner", { CornerRadius = UDim.new(0, IRAD + spec[1] / 2), Parent = s })
                shadows[i] = { s, spec[2] }
            end

            local pill = new("CanvasGroup", {
                Name = "Pill",
                BackgroundColor3 = INK, BorderSizePixel = 0,
                GroupTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                ZIndex = 2, Parent = shell,
            })
            new("UICorner", { CornerRadius = UDim.new(0, IRAD), Parent = pill })
            local rim = outline(pill, EDGE, 1.4, 1)

            -- เนื้อหา: ขนาดคงที่ วางกึ่งกลาง → ตอนแถบยืด/หด ข้อความจะค่อย ๆ โผล่/ซ่อนจากตรงกลาง
            local content = new("CanvasGroup", {
                Name = "Content", BackgroundTransparency = 1, GroupTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(IH * 8, IH), Parent = pill,
            })
            local contentScale = new("UIScale", { Scale = 1, Parent = content })
            local label = textOf(content, {
                Name = "Runtime", Text = "", RichText = true,
                Size = UDim2.new(1, 0, 1, -3),
                Font = TFONT, TextSize = TSIZE, TextColor3 = Color3.new(1, 1, 1),
                TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.None,
            })

            -- เส้นแสงด้านล่าง: เส้นคม + แสงฟุ้งจาง ๆ ปลายสองข้างจางหาย (สีตามธีม)
            local function glowLine(lineName, height, alpha)
                local f = accent(new("Frame", {
                    Name = lineName, BackgroundTransparency = alpha, BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 1, -3),
                    Size = UDim2.new(1, -20, 0, height), Parent = content,
                }), "BackgroundColor3")
                new("UIGradient", {
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.25, 0.3),
                        NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.75, 0.3),
                        NumberSequenceKeypoint.new(1, 1),
                    }),
                    Parent = f,
                })
                return f
            end
            glowLine("Glow", 6, 0.75)
            glowLine("Line", 2, 0)

            -- ===== การทำงาน =====
            island = { holder = holder }
            local token, shown, W = 0, false, IH * 8
            local userMoved = false
            local hovering, pressing, dragging = false, false, false

            -- ScreenGui ปกติเริ่มวาดใต้แถบปุ่ม Roblox ด้านบน (เมนู/แชท/ตั้งค่า)
            -- วัดความสูงแถบนี้ แล้วดันแถบเราขึ้นไปอยู่ระดับเดียวกับปุ่มของ Roblox
            local insetProbe = new("Frame", {
                Name = "InsetProbe", BackgroundTransparency = 1, BorderSizePixel = 0,
                Size = UDim2.fromOffset(0, 0), Parent = gui,
            })
            local function topInset()
                if gui.IgnoreGuiInset then return 0 end
                local v = insetProbe.AbsolutePosition.Y
                if v <= 0 then
                    local ok, inset = pcall(function() return game:GetService("GuiService"):GetGuiInset() end)
                    v = (ok and inset and inset.Y) or 0
                end
                return math.max(v, 0)
            end

            -- ไม่ให้แถบหลุดขอบจอ (อยู่ในจอก็ไม่แตะค่าเดิม)
            local function clampPos(pos)
                local gs = currentView(gui)
                local s = hscale.Scale
                local w, h = W * s, IH * s
                local cx = pos.X.Scale * gs.X + pos.X.Offset
                local ty = pos.Y.Scale * gs.Y + pos.Y.Offset
                local minY = 4 - topInset()
                local nx = math.clamp(cx, w / 2 + 4, math.max(gs.X - w / 2 - 4, w / 2 + 4))
                local ny = math.clamp(ty, minY, math.max(gs.Y - h - 4, minY))
                if nx == cx and ny == ty then return pos end
                return UDim2.new(0, nx, 0, ny)
            end

            local function esc(s)
                return (s:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
            end

            -- เขียนเวลาที่รันสคริปต์ลงบนแถบ
            function island.refresh()
                local total = math.floor(os.clock() - library.startClock)
                local c = colors.accent
                local hex = string.format("#%02X%02X%02X",
                    math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5))
                local head = tostring(library.configuration.islandLabel or "")
                if head ~= "" then head = head .. ": " end
                local rich, plain = esc(head), head
                for i, t in ipairs({
                    { math.floor(total / 3600), library.T("Hours") },
                    { math.floor(total / 60) % 60, library.T("Minutes") },
                    { total % 60, library.T("Seconds") },
                }) do
                    local gap = (i > 1) and " " or ""
                    rich = rich .. gap .. string.format('<font color="%s">%d</font><font color="%s">%s</font>', hex, t[1], UNIT, t[2])
                    plain = plain .. gap .. t[1] .. t[2]
                end
                label.Text = rich
                -- ความกว้าง: คิดตัวเลขทุกตัวเป็น "0" แถบจึงไม่ขยับทุกวินาที (ขยายเฉพาะตอนจำนวนหลักเพิ่ม)
                local nw = math.ceil(measure((plain:gsub("%d", "0")), TSIZE, TFONT)) + IPAD * 2
                if nw ~= W then
                    W = nw
                    holder.Size = UDim2.fromOffset(W, IH)
                    content.Size = UDim2.fromOffset(W, IH)
                    if shown then tween(shell, { Size = UDim2.fromOffset(W, IH) }, 0.35, Enum.EasingStyle.Back) end
                end
            end

            -- ตำแหน่งเริ่มต้น: กลางจอด้านบน (ถ้าผู้ใช้ลากย้ายแล้ว จะอยู่ที่เดิม)
            function island.rescale()
                hscale.Scale = math.clamp(fit * 0.55, 0.78, 1.25)
                local home = UDim2.new(0.5, 0, 0, ITOP - topInset())
                holder.Position = clampPos(userMoved and holder.Position or home)
            end

            -- จุดกึ่งกลางของแถบบนจอ (ใช้เป็นปลายทางที่หน้าต่างหดเข้าไป)
            function island.center()
                local gs = currentView(gui)
                local p = holder.Position
                return Vector2.new(p.X.Scale * gs.X + p.X.Offset, p.Y.Scale * gs.Y + p.Y.Offset + IH * hscale.Scale / 2)
            end

            -- ชี้ = ขยายนิดหน่อย / กด = ยุบลงนุ่ม ๆ / ลาก = ยกลอยขึ้น / ปล่อย = เด้งกลับแบบสปริง
            local function applyBump()
                if not shown then return end
                local hov = hovering and fxOn("hover")
                local prs = pressing and fxOn("press")
                local lit = hov or prs or dragging
                local target, dur, style = 1, 0.22, Enum.EasingStyle.Quint
                if dragging then
                    target, dur = 1.07, 0.25
                elseif prs then
                    target, dur = 0.92, 0.12
                elseif hov then
                    target, dur, style = 1.05, 0.3, Enum.EasingStyle.Back
                elseif math.abs(bumpScale.Scale - 1) > 0.012 then
                    dur, style = 0.5, Enum.EasingStyle.Back
                end
                tween(bumpScale, { Scale = target }, dur, style)
                tween(rim, { Transparency = lit and 0.3 or 1 }, 0.2)
                for _, s in ipairs(shadows) do
                    tween(s[1], { BackgroundTransparency = dragging and (s[2] - 0.12) or s[2] }, 0.2)
                end
            end

            -- วงขอบสีธีมขยายออกเบา ๆ (ตอนแถบลงตัว และตอนแตะ)
            local function pulse()
                if not fxOn("ripple") or not holder.Parent then return end
                local ring = new("Frame", {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromScale(1, 1), ZIndex = 1, Parent = shell,
                })
                new("UICorner", { CornerRadius = UDim.new(0, IRAD), Parent = ring })
                local st = outline(ring, colors.accent, 1.6, 0.25)
                tween(ring, { Size = UDim2.new(1, 22, 1, 16) }, 0.55, Enum.EasingStyle.Quint)
                tween(st, { Transparency = 1 }, 0.55, Enum.EasingStyle.Quad)
                task.delay(0.6, function() ring:Destroy() end)
            end

            -- เด้งรับเบา ๆ + วงแสง : บอกให้รู้ว่าหน้าต่างเข้ามาเก็บอยู่ตรงนี้
            function island.pop()
                if not shown then return end
                bumpScale.Scale = 1.1
                tween(bumpScale, { Scale = 1 }, 0.45, Enum.EasingStyle.Back)
                pulse()
            end

            -- โผล่ออกมา: จุดเล็ก ๆ → ยืดเป็นแถบแบบเด้งนิด ๆ แล้วข้อความกับเส้นแสงค่อยจางเข้ามา
            function island.show(delay)
                token = token + 1
                local my = token
                island.refresh()
                shown = true
                hovering, pressing, dragging = false, false, false
                island.rescale()
                shell.Size = SMALL
                pill.GroupTransparency = 1
                content.GroupTransparency = 1
                contentScale.Scale = 0.8
                bumpScale.Scale = 1
                rim.Transparency = 1
                for _, s in ipairs(shadows) do s[1].BackgroundTransparency = 1 end
                holder.Visible = true
                task.delay(delay or 0, function()
                    if token ~= my then return end
                    tween(pill, { GroupTransparency = 0 }, 0.16)
                    tween(shell, { Size = UDim2.fromOffset(W, IH) }, 0.6, Enum.EasingStyle.Back)
                    for _, s in ipairs(shadows) do tween(s[1], { BackgroundTransparency = s[2] }, 0.45) end
                    task.delay(0.14, function()
                        if token ~= my then return end
                        tween(content, { GroupTransparency = 0 }, 0.28)
                        tween(contentScale, { Scale = 1 }, 0.5, Enum.EasingStyle.Quint)
                    end)
                    task.delay(0.3, function()
                        if token ~= my then return end
                        pulse()
                    end)
                end)
            end

            -- เดินเวลา: ตื่นหลังขึ้นวินาทีใหม่ (หยุดเองเมื่อ library.Unload())
            task.spawn(function()
                while holder.Parent do
                    task.wait(1.02 - (os.clock() - library.startClock) % 1)
                    if shown and holder.Parent then island.refresh() end
                end
            end)
            onAccent(function()                     -- เปลี่ยนธีม → สีตัวเลขเปลี่ยนตาม
                if holder.Parent then island.refresh() end
            end)

            -- ===== รับการแตะ / ชี้ / ลาก =====
            -- พื้นที่กดใหญ่กว่าตัวแถบเล็กน้อย ให้นิ้วแตะง่ายบนมือถือ
            local hit = new("TextButton", {
                Name = "Hit", BackgroundTransparency = 1, AutoButtonColor = false, Text = "",
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.new(1, 8, 1, 12), ZIndex = 10, Parent = bump,
            })
            bindHover(hit, function(on)
                hovering = on
                if not on and not dragging then pressing = false end
                applyBump()
            end)
            connect(hit.InputBegan, function(input)
                if not isPress(input) or not shown then return end
                pressing = true
                applyBump()
                local start, startPos, moved = input.Position, holder.Position, false
                local last = startPos
                local goTo = glide(holder, startPos.X.Offset, startPos.Y.Offset, function(x, y)
                    if holder.Position ~= last then return false end
                    last = UDim2.new(startPos.X.Scale, x, startPos.Y.Scale, y)
                    holder.Position = last
                end)
                dragSession(input, function(p)
                    local d = p - start
                    if not moved and d.Magnitude > 6 then
                        moved, dragging, userMoved = true, true, true
                        applyBump()
                    end
                    if moved then
                        local gs = currentView(gui)
                        local c = clampPos(UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y))
                        goTo((c.X.Scale - startPos.X.Scale) * gs.X + c.X.Offset, (c.Y.Scale - startPos.Y.Scale) * gs.Y + c.Y.Offset)
                    end
                end, function()
                    pressing = false
                    dragging = false
                    applyBump()
                    if not moved then
                        if window._intro then return end     -- ฉากเปิดยังเล่นอยู่
                        pulse()
                        -- แตะ = สลับเปิด/ปิดหน้าต่าง (หน่วงนิดเดียวให้เห็นเอฟเฟคแตะก่อน)
                        task.delay(0.06, function()
                            if window.Minimized or not window.Visible then
                                window:Toggle(true)
                            else
                                window:Minimize(true)
                            end
                        end)
                    end
                end)
            end)

            window._island = island
        end

        -- หน้าต่างพุ่งเข้าไปหาแคปซูล / พุ่งออกมาจากแคปซูล (ระยะจากกึ่งกลางหน้าต่างถึงกึ่งกลางแคปซูล)
        local function offsetToIsland()
            local gs = currentView(gui)
            local c = island.center()
            local rp = root.Position
            return c.X - (rp.X.Scale * gs.X + rp.X.Offset), c.Y - (rp.Y.Scale * gs.Y + rp.Y.Offset)
        end

        -- หน้าต่างพุ่งออกมาจาก / เข้าไปใน Dynamic Island (ใช้ร่วมกันทั้งปุ่มย่อ ปุ่มลัดซ่อน UI และการแตะแถบ)
        -- กดรัว ๆ ได้ : อนิเมชันใหม่ต่อจากตำแหน่งปัจจุบันเลย ไม่กระโดดกลับไปเริ่มใหม่
        local function morph(open)
            window._anim = (window._anim or 0) + 1          -- ยกเลิกคำสั่งซ่อนที่ค้างอยู่
            local my = window._anim
            island.rescale()
            local dx, dy = offsetToIsland()
            local glow = window.glowStroke
            -- ซูมทำให้ CanvasGroup วาดใหม่ทุกเฟรม → ค่าเริ่มต้นใช้แค่เลื่อน + จาง
            local zoom = fxOn("zoom")
            local slide = zoom and 1 or 0.35
            if open then
                if not root.Visible then
                    scale.Scale = zoom and fit * 0.1 or fit
                    body.Position = UDim2.new(0.5, dx * slide, 0.5, dy * slide)
                    main.GroupTransparency = 1
                    if glow then glow.Transparency = 1 end
                    root.Visible = true
                end
                if zoom then
                    tween(scale, { Scale = fit }, 0.45, fxOn("bounce") and Enum.EasingStyle.Back or Enum.EasingStyle.Quint)
                else
                    scale.Scale = fit
                end
                tween(body, { Position = UDim2.fromScale(0.5, 0.5) }, 0.45, Enum.EasingStyle.Quint)
                tween(main, { GroupTransparency = 0 }, 0.3, Enum.EasingStyle.Quad)
                if glow then tween(glow, { Transparency = 0.97 }, 0.55, Enum.EasingStyle.Quad) end
            else
                if zoom then tween(scale, { Scale = fit * 0.1 }, 0.36, Enum.EasingStyle.Quart) end
                tween(body, { Position = UDim2.new(0.5, dx * slide, 0.5, dy * slide) }, 0.36, Enum.EasingStyle.Quart)
                tween(main, { GroupTransparency = 1 }, 0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                if glow then tween(glow, { Transparency = 1 }, 0.25) end
                task.delay(0.24, function()
                    if window._anim == my then island.pop() end
                end)
                task.delay(0.38, function()
                    if window._anim == my then root.Visible = false end
                end)
            end
        end
        if island then window._morph = morph end

        local function setMinimized(state)
            state = state and true or false
            if state == minimized then return minimized end
            minimized = state
            window.Minimized = state
            setMenu(false)
            if not island and window._closeThemePage then window._closeThemePage() end
            if island then
                -- UI ถูกซ่อนอยู่: จำสถานะไว้เฉย ๆ (แถบอยู่บนจออยู่แล้ว)
                if not window.Visible then return minimized end
                if not window._silent then library.PlaySound(state and "close" or "open") end
                morph(not state)
                return minimized
            end
            local grip = main:FindFirstChild("ResizeGrip")
            if state then
                fullH = dh
                tabBar.Visible = false
                pages.Visible = false
                window._chromeVisible(false)
                if grip then grip.Visible = false end
                animateWindow(dw, UI.header + 4, true, nil, nil, 0.26)
            else
                tabBar.Visible = true
                pages.Visible = true
                window._chromeVisible(true)
                if grip then grip.Visible = true end
                animateWindow(dw, fullH, true, nil, nil, 0.3)
            end
            return minimized
        end

        local function setMaximized(state)
            if minimized then
                setMinimized(false)      -- ถ้าย่ออยู่ ให้กลับมาปกติก่อน
                return maximized
            end
            state = state and true or false
            if state == maximized then return maximized end
            maximized = state
            window.Maximized = state
            setMenu(false)
            if state then
                restore = { w = dw, h = dh, x = root.Position.X.Offset, y = root.Position.Y.Offset }
                local view = currentView(gui)
                animateWindow(math.max(UI.minW, (view.X - 16) / fit), math.max(UI.minH, (view.Y - 16) / fit), false, 0, 0, 0.3)
            elseif restore then
                animateWindow(restore.w, restore.h, false, restore.x, restore.y, 0.3)
            end
            return maximized
        end
        window._setMinimized, window._setMaximized = setMinimized, setMaximized
        connect(minBtn.Activated, function() setMinimized(not minimized) end)
        connect(maxBtn.Activated, function() setMaximized(not maximized) end)

        -- ปิด = ซ่อนหน้าต่าง (เปิดกลับด้วยปุ่มลัด / แตะ Dynamic Island / ปุ่มลอยบนมือถือ) — ถอนสคริปต์จริง ๆ ใช้ library.Unload()
        connect(closeBtn.Activated, function()
            setMenu(false)
            window:Toggle(false)
            if not window._island and not window.mobileButton then
                local key = library.configuration.hideKeybind
                library.Notify({
                    Title = name,
                    Text = string.format(library.T("UI hidden. Press %s to open it again."), key and key.Name or "?"),
                    Duration = 4,
                })
            end
        end)
    end

    -- ตำแหน่งแท็บตอนเริ่ม: CreateWindow({ TabLayout = "side" }) หรือ library.configuration.tabLayout
    do
        local opt = pick(o, "TabLayout", "TabSide", "TabPosition")
        if opt == nil then opt = library.configuration.tabLayout end
        local startSide = (opt == true)
        if type(opt) == "string" then
            local m = string.lower(opt)
            startSide = (m == "side" or m == "left" or m == "sidebar" or m == "vertical")
        end
        window:_applyTabLayout(startSide, false)
    end

    -- ===== ขนาด / การย่อขยายตามหน้าจอ =====
    function applySize()
        root.Size = UDim2.fromOffset(math.floor(dw * fit + 0.5), math.floor(dh * fit + 0.5))
        body.Size = UDim2.fromOffset(dw, dh)
        scale.Scale = fit
        window.fit = fit
        window.dw = dw
        local single = window:_singleColumn()
        if single ~= window.single then
            window.single = single
            for _, t in ipairs(window.tabs) do t:_applyColumns(single) end
        end
        layoutHeader()
        if library.notifyScale then
            library.notifyScale.Scale = math.clamp(fit * 0.7, 0.85, 1.6)
        end
        if window._island then window._island.rescale() end
        local mb = window.mobileButton
        if mb then
            local px = math.floor(math.clamp(50 * fit, 40, 96) + 0.5)
            mb.Size = UDim2.fromOffset(px, px)
        end
    end

    local function refit()
        local view = currentView(gui)
        if fixedScale then
            fit = math.clamp(fixedScale, 0.3, 5)
        elseif o.AutoScale == false then
            fit = 1
        else
            fit = fitScale(view, baseW, baseH)
        end
        -- ไม่ให้หน้าต่างล้นจอ
        dw = math.min(dw, math.max(UI.minW, (view.X - 10) / fit))
        dh = math.min(dh, math.max(UI.minH, (view.Y - 10) / fit))
        applySize()
    end

    window.Refit = refit

    -- window:SetScale(1.2) = บังคับตัวคูณเอง, window:SetScale(nil) = กลับไปปรับอัตโนมัติ
    window.SetScale = function(a, b)
        fixedScale = tonumber(A(window, a, b))
        refit()
        return fit
    end

    -- (แท็บใช้โทนเทาแล้ว ไม่ต้องเปลี่ยนสีตามธีม ยกเว้นเส้นใต้แท็บที่ผูกกับสีธีมอยู่แล้ว)

    connect(searchBox:GetPropertyChangedSignal("Text"), function() window:_applySearch() end)

    local function dragWindow(input)
        if not isPress(input) then return end
        local start, startPos = input.Position, root.Position
        local last = startPos
        local goTo = glide(root, startPos.X.Offset, startPos.Y.Offset, function(x, y)
            if root.Position ~= last then return false end      -- มีอย่างอื่นย้ายหน้าต่างไปแล้ว (เช่นขยายเต็มจอ)
            last = UDim2.new(startPos.X.Scale, x, startPos.Y.Scale, y)
            root.Position = last
        end)
        dragSession(input, function(p)
            local d = p - start
            goTo(startPos.X.Offset + d.X, startPos.Y.Offset + d.Y)
        end)
    end
    connect(header.InputBegan, dragWindow)
    connect(brand.InputBegan, dragWindow)

    -- ===== ปุ่มมุมขวาล่าง: ลากเพื่อปรับขนาดหน้าต่าง (ไอคอนแว่นขยายเหมือนในรูป) =====
    -- gripHit ใหญ่กว่าไอคอน เพื่อให้นิ้วแตะง่ายบนมือถือ
    local gripHit = new("TextButton", {
        Name = "ResizeGrip",
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, 0, 1, 0),
        Size = UDim2.fromOffset(28, 28),
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Text = "",
        BorderSizePixel = 0,
        ZIndex = 10,
        Parent = main,
    })
    -- ขีดเฉียงเล็ก ๆ สีเทา
    local grip = new("Frame", {
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -2, 1, -2),
        Size = UDim2.fromOffset(10, 10),
        BackgroundTransparency = 1,
        ZIndex = 10,
        Parent = gripHit,
    })
    fxPop(grip, 1.2, 0.85, gripHit)
    for _, spec in ipairs({ { 5, 11 }, { 7, 5 } }) do
        new("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(spec[1], spec[1]),
            Size = UDim2.fromOffset(spec[2], 1),
            Rotation = -45,
            BackgroundColor3 = colors.scroll,
            BorderSizePixel = 0,
            ZIndex = 11,
            Parent = grip,
        })
    end

    connect(gripHit.InputBegan, function(input)
        if not isPress(input) then return end
        local start, startPos = input.Position, root.Position
        local w0, h0 = dw, dh
        local sw, sh = root.Size.X.Offset, root.Size.Y.Offset
        -- พื้นที่ที่เหลือ "ขวา/ล่าง" ของมุมซ้ายบนหน้าต่าง (มุมซ้ายบนอยู่ที่เดิมตลอดการลาก)
        -- เดิมใช้ขนาดทั้งจอลบ 10 โดยไม่สนตำแหน่งหน้าต่าง → ถ้าหน้าต่างถูกลากขึ้นไปชิดขอบบน
        -- (หรือทับแถบ Roblox ด้านบน) จะขยายลงไม่ได้ทั้งที่ด้านล่างจอยังว่างอยู่
        local gp, gs = gui.AbsolutePosition, gui.AbsoluteSize
        if gs.X < 50 or gs.Y < 50 then gp, gs = Vector2.new(0, 0), currentView(gui) end
        local rp = root.AbsolutePosition
        local roomW = gp.X + gs.X - rp.X - 6
        local roomH = gp.Y + gs.Y - rp.Y - 6
        local lastW, lastH, lastPos = dw, dh, root.Position
        local goTo = glide(root, dw, dh, function(w, h)
            if dw ~= lastW or dh ~= lastH or root.Position ~= lastPos then return false end
            dw, dh = w, h
            applySize()
            -- root ยึดกึ่งกลาง จึงเลื่อนตำแหน่งครึ่งหนึ่งของที่ขยาย เพื่อให้มุมซ้ายบนอยู่ที่เดิม
            local nw, nh = root.Size.X.Offset, root.Size.Y.Offset
            root.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + (nw - sw) / 2, startPos.Y.Scale, startPos.Y.Offset + (nh - sh) / 2)
            lastW, lastH, lastPos = dw, dh, root.Position
        end)
        dragSession(input, function(p)
            local d = p - start
            -- max(..., w0/h0): ถ้าตอนเริ่มลากหน้าต่างใหญ่เกินพื้นที่อยู่แล้ว จะไม่โดนบีบเล็กลงเองตอนลากลง
            goTo(math.clamp(w0 + d.X / fit, UI.minW, math.max(UI.minW, roomW / fit, w0)),
                math.clamp(h0 + d.Y / fit, UI.minH, math.max(UI.minH, roomH / fit, h0)))
        end)
    end)

    -- ===== ปุ่มสี่เหลี่ยมลอยบนมือถือ (แบบเดิม: สร้างเฉพาะเมื่อ dynamicIsland = false) =====
    local useMobile = o.MobileButton
    if useMobile == nil then
        useMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
    end
    if useMobile and not window._island then
        local mb = new("TextButton", {
            Name = "MobileToggle",
            Text = "",
            AutoButtonColor = false,
            BackgroundColor3 = Color3.fromRGB(2, 5, 16),
            BorderSizePixel = 0,
            Position = UDim2.new(0, 14, 0.3, 0),
            Size = UDim2.fromOffset(48, 48),
            Parent = gui,
        })
        new("UICorner", { CornerRadius = UDim.new(0.22, 0), Parent = mb })
        -- the reference has no thick border: dark rounded square, soft thin edge, logo fills the whole button
        local mbStroke = accent(outline(mb, colors.accent, 1, 0.85), "Color")
        -- ขอบปุ่มกระพริบเบา ๆ ให้รู้ว่ากดได้ (ในรูปตัวอย่างปุ่มแทบไม่มีขอบ จึงทำให้จางกว่าเดิม)
        if fxOn("borderFlow") then
            TweenService:Create(mbStroke, TweenInfo.new(1.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Transparency = 0.5 }):Play()
        end
        local logoImage = pick(o, "Image", "Logo") or library.configuration.logo
        local mlogo = makeLogo(mb, 50, logoImage, letter)
        mlogo.AnchorPoint = Vector2.new(0.5, 0.5)
        mlogo.Position = UDim2.fromScale(0.5, 0.5)
        if logoImage then
            mlogo.Size = UDim2.fromScale(1, 1)
            if not mlogo:FindFirstChildOfClass("UICorner") then
                new("UICorner", { CornerRadius = UDim.new(0.22, 0), Parent = mlogo })
            end
        else
            mlogo.Size = UDim2.fromScale(0.8, 0.8)
        end
        -- อนิเมชันปุ่มแบบไฟล์ตัวอย่าง:
        --   กด  → หมุน 180° (0.2 วิ, Back) แล้วพัก 0.5 วิ → หมุนกลับ 0° (0.2 วิ, Back)
        --   ชี้ปุ่ม (PC / ตอนนิ้วแตะ) → ปุ่มขยายขึ้น  ปล่อย → กลับขนาดเดิม
        local backIO = Enum.EasingStyle.Back
        local hoverScale = new("UIScale", { Scale = 1, Parent = mb })
        local spinToken = 0
        window.mobileSpin = function()
            spinToken = spinToken + 1
            local token = spinToken
            tween(mb, { Rotation = 180 }, 0.2, backIO, Enum.EasingDirection.InOut)
            task.delay(0.5, function()
                if token ~= spinToken then return end
                tween(mb, { Rotation = 0 }, 0.2, backIO, Enum.EasingDirection.InOut)
            end)
        end
        connect(mb.MouseEnter, function()
            tween(hoverScale, { Scale = 1.6 }, 0.2, backIO, Enum.EasingDirection.InOut)
        end)
        connect(mb.MouseLeave, function()
            tween(hoverScale, { Scale = 1 }, 0.2, backIO, Enum.EasingDirection.InOut)
        end)
        connect(mb.InputBegan, function(input)
            if not isPress(input) then return end
            local start, startPos, moved = input.Position, mb.Position, false
            dragSession(input, function(p)
                local d = p - start
                if d.Magnitude > 6 then moved = true end
                if moved then
                    mb.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
                end
            end, function()
                if not moved then window:Toggle() end
            end)
        end)
        window.mobileButton = mb
    end

    refit()
    connect(gui:GetPropertyChangedSignal("AbsoluteSize"), refit)
    if window._island then window._island.show(0.1) end      -- ขึ้นทันทีที่รัน

    connect(UserInputService.InputBegan, function(input, gp)
        if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
        if searchBox:IsFocused() then return end
        if (input.KeyCode == library.configuration.searchKeybind or input.KeyCode == Enum.KeyCode.F)
            and (UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)) then
            if not window.Visible then window:Toggle(true) end
            if window.Minimized then window:Minimize(false) end     -- ย่ออยู่ → ขยายกลับก่อนค้นหา
            window:OpenSearch()
            return
        end
        if not gp and input.KeyCode == library.configuration.hideKeybind then
            window:Toggle()
        end
    end)

    -- อนิเมชันตอนเปิดครั้งแรก (ไม่มีเสียง จะได้ไม่ดังตอนรันสคริปต์)
    -- ปิดได้ด้วย CreateWindow({ Intro = false })
    pcall(library.PreloadSounds)
    if o.Intro ~= false then
        window.Visible = false
        root.Visible = false
        window._intro = true
        local function openWindow()
            if window._island and window.Minimized then
                window.Visible = true      -- สคริปต์สั่งย่อไว้ตั้งแต่เริ่ม → คงเป็นแถบไว้
            else
                window:Toggle(true, true)
            end
            window._intro = nil
            if window._island then window._island.pop() end    -- สะกิดให้เห็นว่าแถบอยู่ตรงนี้
        end
        local cfgIntro = library.configuration.intro
        local played = false
        if type(cfgIntro) ~= "table" or cfgIntro.enabled ~= false then
            played = pcall(playIntro, gui, name, subtitleText, pick(o, "Image", "Logo") or library.configuration.logo, letter, openWindow)
        end
        if not played then openWindow() end
    end

    return window
end

function library.CreateWindow(...)
    return createWindow(stripSelf(...))
end
for _, alias in ipairs({ "NewWindow", "AddWindow", "Window", "W" }) do library[alias] = library.CreateWindow end

function library.Unload()
    for _, c in ipairs(library.signals) do
        pcall(function() c:Disconnect() end)
    end
    library.signals = {}
    if library.gui then pcall(function() library.gui:Destroy() end) end
    library.gui = nil
    for k in pairs(library.flags) do library.flags[k] = nil end
    for k in pairs(library.elements) do library.elements[k] = nil end
    if shared.MapoUILibrary == library then shared.MapoUILibrary = nil end
    if type(library.UnloadCallback) == "function" then pcall(library.UnloadCallback) end
end

return library, library.flags, library.subs
