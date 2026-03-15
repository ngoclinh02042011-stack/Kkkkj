local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/jianlobiano/LOADER/refs/heads/main/JX-UI/JX-UI.lua"))()
local CheatName = "ThanhDuy-The Strongest Battlegounds"

Library.Folders = {
    Directory = CheatName,
    Configs = CheatName .. "/Configs",
    Assets = CheatName .. "/Assets",
}

local Accent = Color3.fromRGB(255, 80, 80)
local Gradient = Color3.fromRGB(120, 20, 20)

Library.Theme.Accent = Accent
Library.Theme.AccentGradient = Gradient
Library:ChangeTheme("Accent", Accent)
Library:ChangeTheme("AccentGradient", Gradient)

local Window = Library:Window({
    Name = "Thanhduyhub",
    SubName = "ThanhDuy | Dsc.gg/MZRAyFEkj",
    Logo = "118072382566178"
})

-- Watermark & Notifications
local KeybindList = Library:KeybindList("Keybinds")
Library:Watermark({ "ThanhDuy", "By ThanhDuy", 85279746515974 })

task.spawn(function()
    while true do
        local FPS = math.floor(1 / game:GetService("RunService").RenderStepped:Wait())
        local pingValue = 0
        pcall(function()
            pingValue = math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())
        end)
        Library:Watermark({
            85279746515974,
            "ThanhDuy | Dsc.gg/MZRAyFEkj",
            "By ThanhDuy",
            "FPS: " .. FPS,
            "Ping: " .. pingValue .. "ms"
        })
        task.wait(1)
    end
end)

-- ===== TECH TAB =====
-- Lưu ý: Sử dụng Window:Category hoặc Window:Page tùy theo phiên bản UI Library bạn đang dùng. 
-- Dựa trên code cũ của bạn, mình dùng Category và Page:
local TechCategory = Window:Category("Tech")
local TechPage = TechCategory:Page({Name = "Tech Scripts", Icon = "4483362458"})
local TechSection = TechPage:Section({Name = "Tech Features", Side = 1})

-- Tech buttons logic
local TechButtons = {
    {"Surfing Tech", "https://raw.githubusercontent.com/Cyborg883/GarouSurfingTech/refs/heads/main/Protected_2674673126232747.lua"},
    {"LoopDash v2 Tech", "https://api.getpolsec.com/scripts/hosted/84e2bd29cccc0f5302267e4dc952cff6816db4af36416cbd477daaa26d60863d.lua"},
    {"Lethal Kiba Tech", "https://raw.githubusercontent.com/MinhNhatHUB/MinhNhat/refs/heads/main/Lethal%20Kiba.lua"},
    {"Auto Tech", "https://raw.githubusercontent.com/Cyborg883/NewAutoTech/refs/heads/main/Protected_6389347658054908.lua"}
    {"Instant Twisted", "https://raw.githubusercontent.com/Cyborg883/InstantTwistedRevamp/refs/heads/main/Protected_7455521176683315.lua"},
    {"Instant Lethal", "https://raw.githubusercontent.com/Cyborg883/InstantLethal/refs/heads/main/Protected_5983112998592296.lua"},
    {"Combat Gui", "https://raw.githubusercontent.com/Cyborg883/CombatGUI/refs/heads/main/TSBCombatGUI"},
    {"Kai Tech", "https://raw.githubusercontent.com/YQANTGV2/YQANTGV2/refs/heads/main/Kai"},
    {"Auto Downslam", "https://raw.githubusercontent.com/kaimm2/TSB/refs/heads/main/atds"},
    {"Gojo Tech Old", "https://raw.githubusercontent.com/ngoclinh02042011-stack/Gojo-Tech/refs/heads/main/DuydepzaiGojoTech.lua"},
    {"Gojo Tech New", "https://gojotech.tsbscripts.workers.dev/"},
    {"Supa v2 Tech Fix", "https://api.getpolsec.com/scripts/hosted/2753546c83053761e44664d36ffe5035d6e20fc8aee1d19f0eb7b933974ae537.lua"},
    {"Side Dash V1", "https://api.getpolsec.com/scripts/hosted/94a29c6b88bfe8c49ea221eaa9225398790c1b7436b0f08caf7517c3002e8782.lua"},
    {"Side Dash V2", "https://api.getpolsec.com/scripts/hosted/52b3b7317bd590bfe678009b3359e74316d9c731ec1395f3e800718d520501f1.lua"},
    {"Lix Tech", "https://raw.githubusercontent.com/Duytsb1609/Lix-Tech/refs/heads/main/Mini%20Lix%20Tech.Vn.net.com.txt.lua"},
    {"Sikibidi Twisted", "https://raw.githubusercontent.com/Duytsb1609/082/refs/heads/main/i8gr8zim.txt"},
    {"Sikibidi Tech V3", "https://raw.githubusercontent.com/Duytsb1609/Also-olsjdjf/refs/heads/main/ph9CvJte.txt"},
    {"Sikibidi Tech V2", "https://raw.githubusercontent.com/Duytsb1609/Hslsbc/refs/heads/main/ypWkRage.txt"},
    {"TwetiQ Tech", "https://pastefy.app/bduzr7pS/raw"},
    {"Lethal Revamp", "https://raw.githubusercontent.com/Cyborg883/InstantLethalRevamp/refs/heads/main/Protected_6977817281150270.lua"},
    {"Reflex Tech", "https://raw.githubusercontent.com/Cyborg883/ReflexTech/refs/heads/main/Protected_7459802026542834.lua"},
    {"Oreo Tech", "https://raw.githubusercontent.com/Cyborg883/OreoTech/refs/heads/main/Protected_6856895483929371.lua"},
    {"Lethal Dash", "https://raw.githubusercontent.com/Cyborg883/InstantLethal/refs/heads/main/Protected_5983112998592296.lua"},
    {"SUPA v3", "https://api.getpolsec.com/scripts/hosted/ea0b7cbd8c395e01ec38271794b2559808d26501bd6e6e30c48660759a7db7b3.lua"},
    {"Kiba", "https://raw.githubusercontent.com/kietsonphongthanhnghia-a11y/Uhyeah/refs/heads/main/Protected_1425045629292384.lua.txt"},
    {"Instant Twisted New", "https://raw.githubusercontent.com/Duytsb1609/Instant-Twisted-Sigma/refs/heads/main/instant_Twisted%20(1).lua"},
    {"3 in 1 Tech", "https://pastefy.app/NJfMV5ze/raw"},
    {"Merck V2 Tech", "https://raw.githubusercontent.com/Duytsb1609/Merck-V2/refs/heads/main/obfuscated_Merck_V2.lua"},
    {"Lix Tech", "https://raw.githubusercontent.com/Duytsb1609/Lix-Tech-V2/refs/heads/main/obfuscated_Lix_Tech.lua"},
    {"Nigger Tech", "https://raw.githubusercontent.com/Duytsb1609/Nga/refs/heads/main/obfuscated_Nga_Tech_ass.txt"},
    {"Kitty Tech", "https://raw.githubusercontent.com/Nhat473/Kitty-Tech/refs/heads/main/TSB"},
    {"Reflex Tech", "https://raw.githubusercontent.com/Cyborg883/ReflexTech/refs/heads/main/Protected_7459802026542834.lua"},
    {"KibaZ Tech", "https://raw.githubusercontent.com/gamerscripter90/Kibaz/main/kibaztech.lua.txt"},
    {"Lethal Dash V2", "https://raw.githubusercontent.com/MerebennieOfficial/ExoticJn/refs/heads/main/Protected_9140705456986362.lua.txt"},
    {"Kiba Tech V2", "https://raw.githubusercontent.com/MinhNhatHUB/MinhNhat/refs/heads/MinhNhatDZ/Kiba%20Tech%20V2.lua"},
    {"Auto Kyoto", "https://raw.githubusercontent.com/Cyborg883/KyotoTechRework/refs/heads/main/Protected_9378660372508532.lua"},
    {"Frezze Tech", "https://arch-http.vercel.app/files/FrezzeTech.lua"},
    {"Auto Uppercut", "https://arch-http.vercel.app/files/Auto Uppercut.lua"},
    {"The Fish X ( Dash )", "https://raw.githubusercontent.com/minhnhatdepzai8-cloud/TheFishX/refs/heads/main/obfuscated_script-1757331576860.lua.txt"},
    {"Auto Kyoto ( By Mark )", "https://raw.githubusercontent.com/Mark22028/Auto-Kyoto-Combo/refs/heads/main/Skibidi%20Sigma%20Combo.txt"},
    {"Auto Kyoto Combo", "https://raw.githubusercontent.com/gamerscripter90/Thestrongesthgg-/main/Kyoto.lua.txt"},
    {"KibaZ V1", "https://raw.githubusercontent.com/gamerscripter90/KIBAZ-TECH-/main/Kibaztechv1.lua.txt"},
    {"Abik Tech", "https://pastefy.app/Emr1fT6C/raw"},
    {"Lethal Dash", "https://raw.githubusercontent.com/Cyborg883/InstantLethal/refs/heads/main/Protected_5983112998592296.lua"},
    {"Auto Combo Kyoto ( by Corex Hub )", "https://raw.githubusercontent.com/gamerscripter90/Thestrongesthgg-/main/Kyoto.lua.txt"},
    {"Lethal Dash V4 ( YQTang )", "https://api.jnkie.com/api/v1/luascripts/public/57a4d240a2440f0450986c966469092ccfb8d4797392cb8f469fa8b6e605e64d/download"},
    {"LoopDash V67", "https://raw.githubusercontent.com/Duytsb1609/LoopDash/refs/heads/main/obfuscated_LoopDash.txt"},
    {"Auto Combo Kyoto ( by Saturn hub )", "https://raw.githubusercontent.com/sigmavexr/AUTO-KYOTO-SATURN-HUB/refs/heads/main/AUTO%20KYOTO"},
    {"Skibidi Tech v3", "https://raw.githubusercontent.com/nguyenduchunganh519-source/IL4SK-skibidi/refs/heads/main/IL4SK%20skibidi"},
    {"Dripz Tech", "https://raw.githubusercontent.com/ngoclinh02042011-stack/DripzTech/refs/heads/main/DripzTech.txt"},
    {"Auto Block V8", "https://api.jnkie.com/api/v1/luascripts/public/5659752fa0f7c10df56777eafd8f4813f15d3cde1b206f7e10f6b87af4fa9dfd/download"},
    {"Oreo Tech V2", "https://raw.githubusercontent.com/Duytsb1609/Oreo-Tech-By-ThanhDuy/refs/heads/main/Oreo%20Tech%20Script%20by%20ThanhDuy.txt"},
    {"Garou Tech", "https://raw.githubusercontent.com/Cyborg883/GarouTechs/refs/heads/main/Protected_9831634675356265.lua"},
    {"Auto Block V1 ( By Cps Network)", "https://api.luarmor.net/files/v3/loaders/6f502e252308fb97855295005faa73a0.lua"},
    {"Anti Counter", "https://raw.githubusercontent.com/minhnhatdepzai8-cloud/Anti-Counter/refs/heads/main/Protected_2567879525890108.lua.txt"},
    {"Garou Damage ( use 2 Garou )", "https://raw.githubusercontent.com/minhnhatdepzai8-cloud/GAROUDAME/refs/heads/main/TSB"},
    {"LoopDash ( YQtang )", "https://api.jnkie.com/api/v1/luascripts/public/28513f51c0ca2c03d4d7d94f59215d13ce1a2a470bf187f0a685b58ccb4dae98/download"},
    {"ThanhDuyTech v2", "https://raw.githubusercontent.com/Duytsb1609/Supa-Tech/refs/heads/main/Supa%20Tech%20V2"},
    {"Hexed Tech", "https://raw.githubusercontent.com/Duytsb1609/Hexed-Tech/refs/heads/main/Hexed%20Tech.%20%20%20%20%20%20%20%20NemBao"},
    {"Kiba V4", "https://raw.githubusercontent.com/Duytsb1609/Kiba-V4.0/refs/heads/main/Kiba%20V4%20(%20(36)%20)"},
    {"Fake Dash", "https://raw.githubusercontent.com/Duytsb1609/Fake-Dash/refs/heads/main/Fake%20Dash%20(%20by%20ThanhDuy%20)"},
    {"Kiba PhongBeo", "https://raw.githubusercontent.com/Duytsb1609/PhongBeo-Kiba-V3.0/refs/heads/main/Le%20Hong%20Hai%20Phong%20Kiba%20Tech%20V3"},
    {"Oreo Tech V1", "https://raw.githubusercontent.com/Duytsb1609/Oreo-Tech-V1/refs/heads/main/obfuscated_Oreo_rework.txt"},
    {"Lethal Dash Rework by ( ThanhDuy )", "https://raw.githubusercontent.com/Duytsb1609/Lethal-Dash-Rework/refs/heads/main/LethalDashrework.lua"},
    {"M1 Reset", "https://rawscripts.net/raw/Universal-Script-M1-RESET-57657"},
}

for _, tech in pairs(TechButtons) do
    TechSection:Button({
        Name = tech[1],
        Callback = function()
            loadstring(game:HttpGet(tech[2]))()
        end
    })
end

-- ===== FIXLAG TAB =====
-- Lưu ý: Sử dụng Window:Category hoặc Window:Page tùy theo phiên bản UI Library bạn đang dùng. 
-- Dựa trên code cũ của bạn, mình dùng Category và Page:
local FixLagCategory = Window:Category("FixLag")
local FixLagPage = FixLagCategory:Page({Name = "FixLag", Icon = "4483362458"})
local FixLagSection = FixLagPage:Section({Name = "FixLag Features", Side = 1})

-- FixLagbuttons logic
local FixLagButtons = {
    {"Fps Booster V3 (By Joshzzz)", "https://raw.githubusercontent.com/JoshzzAlteregooo/JoshzzFpsBoosterVersion3/refs/heads/main/JoshzzNewFpsBooster"},
    {"BloxStrap", "https://raw.githubusercontent.com/qwertyui-is-back/Bloxstrap/main/Initiate.lua"},
    {"Fps Booster V1(By Merebennie)", "https://raw.githubusercontent.com/MerebennieOfficial/ExoticJn/refs/heads/main/FpsBooster"},
    {"Fps Booster V2(By Merebennie)", "https://raw.githubusercontent.com/MerebennieOfficial/ExoticJn/refs/heads/main/Fpsboosterv2"},
    {"Fps Boost (By ItLouisPlay)", "https://raw.githubusercontent.com/minhnhatdepzai8-cloud/ItsLouisPlay-Fps-Booster/refs/heads/main/TSB"},
    {"Fps Boost (By Vikichard)", "https://raw.githubusercontent.com/VikiChardd/AntiLag_TSB/main/Protect_MeowTBS1999.lua.txt"},
    {"Low GFX", "https://rawscripts.net/raw/Universal-Script-Low-GFX-38613"},
    {"Turbo Lite", "https://raw.githubusercontent.com/TurboLite/Script/main/FixLag.lua"},
    {"Turbo Lite ( Blue )", "https://raw.githubusercontent.com/MeoLazy/Script/refs/heads/main/FixLag.lua"},
    {"Fps Boost", "https://raw.githubusercontent.com/minhnhatdepzai8-cloud/Fps-boost/refs/heads/main/029298383"},
    {"Fix Lag", "https://raw.githubusercontent.com/minhnhatdepzai8-cloud/Fix-Lag/refs/heads/main/Made%20By%20MinhNhat"},
    {"Fps Boost V3 (By MinhNhat HUB)", "https://arch-http.vercel.app/files/Fps Boost V3.lua"},
    {"Remove Skill", "https://raw.githubusercontent.com/louismich4el/ItsLouisPlayz-Scripts/main/TSB%20Anti%20Lag.lua"},
    {"Cleaner V4(By Marian)", "https://raw.githubusercontent.com/marianscriptKing/Cleaner-V4.lau/refs/heads/main/Cleaner-V4.lau"},
    {"Fix Lag TSB V2", "https://raw.githubusercontent.com/minhnhatdepzai8-cloud/Fix-Lag-TSB-V2/refs/heads/main/MinhNhat"},
    {"Fix lag (By Mumya)", "https://pastefy.app/dhiPeX7H/raw"},
    {"Kaito FixLag", "https://raw.githubusercontent.com/kaitofixlag-hub/Fixlag/refs/heads/main/fixlag.txt"},
    {"Disable Anim", "https://pastefy.app/60h4CF99/raw"},
    {"MinhNhat PONT", "https://raw.githubusercontent.com/minhnhatdepzai8-cloud/MinhNhat-FONT/refs/heads/main/MINHNHAT%20STUDIO"},
    {"Renderer Universal", "https://raw.githubusercontent.com/JoshzzAlteregooo/JoshzzRendererPanel/refs/heads/main/RendererPanelUniversal"},
    {"Fps Boost v0.5 (By Corex Hub)", "https://raw.githubusercontent.com/gamerscripter90/Fps-booster/main/Fpsbooster.lua.txt"},
}

for _, FixLag in ipairs(FixLagButtons) do
    FixLagTab:CreateButton({  -- SỬA: đổi từ TechTab thành FixLagTab
        Name = FixLag[1],
        Callback = function()
            loadstring(game:HttpGet(FixLag[2]))()
        end,
    })
end  -- THÊM: end để đóng vòng lặp for

-- ===== TSB TAB =====
-- Lưu ý: Sử dụng Window:Category hoặc Window:Page tùy theo phiên bản UI Library bạn đang dùng. 
-- Dựa trên code cũ của bạn, mình dùng Category và Page:
local TsbCategory = Window:Category("Tsb")
local TsbPage = TsbCategory:Page({Name = "Tsb", Icon = "4483362458"})
local TsbSection = TsbPage:Section({Name = "Tsb Features", Side = 1})

-- Tsbbuttons logic
local TsbButtons = {
    {"Trash Can", "https://raw.githubusercontent.com/yes1nt/yes/refs/heads/main/Trashcan%20Man"},
    {"Aimlock Universal", "https://raw.githubusercontent.com/MerebennieOfficial/Bestaimbot/refs/heafs/main/Merebennie"},
    {"Aimlock", "https://raw.githubusercontent.com/MerebennieOfficial/ExoticJn/refs/heads/main/AIMLOCK"},
    {"Napoleon Hub", "https://raw.githubusercontent.com/raydjs/napoleonHub/refs/heads/main/src.lua"},
    {"VexonHub", "https://raw.githubusercontent.com/DiosDi/VexonHub/refs/heads/main/VexonHub"},
    {"Farm Kill v1", "https://raw.githubusercontent.com/ngoclinh02042011-stack/Farm-Kill-V1/refs/heads/main/FarmKillV1.lua"},
    {"Aimlock Old", "https://raw.githubusercontent.com/Mark22028-2ndAcc/Scripts/refs/heads/main/Camlock%20OldV.lua"},
    {"TSB Script (By Emerson)", "https://raw.githubusercontent.com/Emerson2-creator/Scripts-Roblox/refs/heads/main/TSBLuna.lua"},
    {"Khanh Ly Auto Farm Vip [Beta]", "https://raw.githubusercontent.com/khoavipok/ScriptkhanhlyHUB/refs/heads/main/Khanhly%20strongest%20pranium"},
    {"Phantasm Hub", "https://raw.githubusercontent.com/ATrainz/Phantasm/refs/heads/main/Games/TSB.lua"},
    {"Invinsible", "https://raw.githubusercontent.com/minhnhatdepzai8-cloud/Invisible/refs/heads/main/TSB"},
    {"Farm Kill", "https://raw.githubusercontent.com/minhnhatdepzai8-cloud/FARM-KILL/refs/heads/main/TSB"},
    {"Farm Kill V2", "https://raw.githubusercontent.com/minhnhatdepzai8-cloud/Farm-Kill-V2/refs/heads/main/TSB"},
    {"Auto Farm", "https://raw.githubusercontent.com/nullrush0/Auto-Farm/refs/heads/main/Lua"},
    {"DoviHub", "https://raw.githubusercontent.com/Duytsb1609/DoviHub/refs/heads/main/obfuscated_Dovi_HUB_Cracked_by_Merebennie.txt"},
}

for _, Tsb in ipairs(TsbButtons) do
    TsbTab:CreateButton({
        Name = Tsb[1],
        Callback = function()
            loadstring(game:HttpGet(Tsb[2]))()
        end,
    })
end

-- ===== EMOTE TAB =====
local EmoteCategory = Window:Category("Emote")
local EmotePage = EmoteCategory:Page({Name = "Emotes & VFX", Icon = "10734951102"})
local EmoteSection = EmotePage:Section({Name = "Limited Emotes", Side = 1})

-- Services dùng chung
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Debris = game:GetService("Debris")
local TweenService = game:GetService("TweenService")
local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

-- Hàm hỗ trợ dọn dẹp nhanh
local function GetChar() return player.Character or player.CharacterAdded:Wait() end

-- 1. Final Stand
EmoteSection:Button({
    Name = "Final Stand (Limited)",
    Callback = function()
        local char = GetChar()
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://113876851900426"
        char.Humanoid:LoadAnimation(anim):Play()
        task.delay(0.1, function()
            local acc = Instance.new("Accessory", char)
            acc.Name = "#EmoteHolder_" .. math.random(1, 100000)
            require(ReplicatedStorage.Emotes.VFX):MainFunction({Character = char, vfxName = "Final Stand", AnimSent = 113876851900426, RealBind = acc})
        end)
    end
})

-- 2. Inner Rage
EmoteSection:Button({
    Name = "Inner Rage (Limited)",
    Callback = function()
        local char = GetChar()
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://96993907314948"
        char.Humanoid:LoadAnimation(anim):Play()
        local acc = Instance.new("Accessory", char)
        acc.Name = "#EmoteHolder_" .. math.random(1,100000)
        require(ReplicatedStorage.Emotes.VFX):MainFunction({Character = char, vfxName = "Energy Explosion", AnimSent = 96993907314948, RealBind = acc, NoInsertion = true, Colour = Color3.fromRGB(255, 0, 0)})
    end
})

-- 3. Shadow Eruption
EmoteSection:Button({
    Name = "Shadow Eruption",
    Callback = function()
        local char = GetChar()
        local s = Instance.new("Sound", char.PrimaryPart); s.SoundId = "rbxassetid://117425361961655"; s:Play(); Debris:AddItem(s, 5)
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://121032789756540"
        char.Humanoid:LoadAnimation(anim):Play()
        task.delay(0.1, function()
            local acc = Instance.new("Accessory", char)
            acc.Name = "#EmoteHolder_" .. math.random(1, 100000)
            require(ReplicatedStorage.Emotes.VFX):MainFunction({Character = char, vfxName = "Shadow Eruption", AnimSent = 121032789756540, RealBind = acc})
        end)
    end
})

-- 4. Divine Form
EmoteSection:Button({
    Name = "Divine Form",
    Callback = function()
        local char = GetChar()
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://116187503451999"
        char.Humanoid:LoadAnimation(anim):Play()
        local acc = Instance.new("Accessory", char)
        acc.Name = "#EmoteHolder_" .. math.random(1, 100000)
        require(ReplicatedStorage.Emotes.VFX):MainFunction({Character = char, vfxName = "Divine Form", AnimSent = 116187503451999, RealBind = acc})
    end
})

-- 5. The Strongest
EmoteSection:Button({
    Name = "The Strongest",
    Callback = function()
        local char = GetChar()
        local sTable = {[0] = "rbxassetid://117787451950766", [0.01] = "rbxassetid://97998065677521"}
        for t, id in pairs(sTable) do task.delay(t, function() local s = Instance.new("Sound", char.PrimaryPart); s.SoundId = id; s:Play(); Debris:AddItem(s, 10) end) end
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://86505219150915"
        char.Humanoid:LoadAnimation(anim):Play()
        task.delay(0.1, function()
            local bind = Instance.new("Folder", char); bind.Name = "PrideBind"
            require(ReplicatedStorage.Emotes.VFX):MainFunction({Character = char, vfxName = "Boss Raid", AnimSent = 86505219150915, RealBind = bind})
        end)
    end
})

-- 6. Boundless Rage
EmoteSection:Button({
    Name = "Boundless Rage",
    Callback = function()
        local char = GetChar()
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://107649573628906"
        char.Humanoid:LoadAnimation(anim):Play()
        task.delay(0.1, function()
            local acc = Instance.new("Accessory", char); acc.Name = "#EmoteHolder_" .. math.random(1, 100000)
            require(ReplicatedStorage.Emotes.VFX):MainFunction({Character = char, vfxName = "Boundless Rage", AnimSent = 107649573628906, RealBind = acc})
        end)
    end
})

-- 7. The Fallen
EmoteSection:Button({
    Name = "The Fallen",
    Callback = function()
        local char = GetChar()
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://133818134745501"
        char.Humanoid:LoadAnimation(anim):Play()
        task.delay(0.1, function()
            local acc = Instance.new("Accessory", char); acc.Name = "DismantleEffect"
            require(ReplicatedStorage.Emotes.VFX):MainFunction({Character = char, vfxName = "Pride", AnimSent = 133818134745501, RealBind = acc, CanRotate = true})
            local s = Instance.new("Sound", char.PrimaryPart); s.SoundId = "rbxassetid://93369149563360"; s:Play(); Debris:AddItem(s, 10)
        end)
    end
})

-- 8. True Aura
EmoteSection:Button({
    Name = "True Aura",
    Callback = function()
        local char = GetChar()
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://103668868712897"
        char.Humanoid:LoadAnimation(anim):Play()
        task.delay(0.1, function()
            local acc = Instance.new("Accessory", char); acc.Name = "#EmoteHolder_" .. math.random(1, 100000)
            require(ReplicatedStorage.Emotes.VFX):MainFunction({Character = char, vfxName = "True Aura", AnimSent = 103668868712897, RealBind = acc})
            local s = Instance.new("Sound", char:FindFirstChild("Torso") or char.PrimaryPart); s.SoundId = "rbxassetid://83049960731792"; s.Volume = 3; s:Play(); Debris:AddItem(s, 10)
        end)
    end
})

-- 9. Eternal Seal
EmoteSection:Button({
    Name = "Eternal Seal",
    Callback = function()
        local char = GetChar()
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://100255267749203"
        char.Humanoid:LoadAnimation(anim):Play()
        local bind = Instance.new("Folder", char); bind.Name = "RuthlessBind"
        require(ReplicatedStorage.Emotes.VFX):MainFunction({Character = char, vfxName = "Eternal Seal", AnimSent = 100255267749203, RealBind = bind})
    end
})

-- 10. World Cutting Slash
EmoteSection:Button({
    Name = "World Cutting Slash",
    Callback = function()
        local char = GetChar()
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://120001337057214"
        local track = char.Humanoid:LoadAnimation(anim); track:Play()
        task.delay(0.1, function()
            local acc = Instance.new("Accessory", char); acc.Name = "#EmoteHolder_" .. math.random(1, 99999)
            require(ReplicatedStorage.Emotes.VFX):MainFunction({Character = char, vfxName = "HugeSlash", AnimSent = 120001337057214, RealBind = acc, CanRotate = true})
            local s = Instance.new("Sound", char.PrimaryPart); s.SoundId = "rbxassetid://103835306879590"; s.Volume = 3; s:Play(); Debris:AddItem(s, 10)
        end)
    end
})

-- 11. My Brother
EmoteSection:Button({
    Name = "My Brother",
    Callback = function()
        local char = GetChar()
        local Replication = ReplicatedStorage:FindFirstChild("Replication")
        if not Replication then return end
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://123464270068243"
        char.Humanoid:LoadAnimation(anim):Play()
        task.wait(2.4)
        for _,conn in pairs(getconnections(Replication.OnClientEvent)) do
            if conn.Function then pcall(function() conn.Function({Effect = "Best Brother", char = char, Id = 1}) end) end
        end
    end
})

-- 12. Final Spark
EmoteSection:Button({
    Name = "Final Spark",
    Callback = function()
        local char = GetChar()
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://129361308786827"
        char.Humanoid:LoadAnimation(anim):Play()
        local acc = Instance.new("Accessory", char); acc.Name = "#EmoteHolder_" .. math.random(1, 99999)
        require(ReplicatedStorage.Emotes.VFX):MainFunction({Character = char, vfxName = "Final Spark", AnimSent = 129361308786827, RealBind = acc})
    end
})

-- 13. Last Will
EmoteSection:Button({
    Name = "Last Will",
    Callback = function()
        local char = GetChar()
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://113450724032380"
        char.Humanoid:LoadAnimation(anim):Play()
        local acc = Instance.new("Accessory", char); acc.Name = "#EmoteHolder_" .. math.random(1, 99999)
        require(ReplicatedStorage.Emotes.VFX):MainFunction({Character = char, vfxName = "Last Will", AnimSent = 113450724032380, RealBind = acc})
    end
})

-- 14. The Fallen Finisher
EmoteSection:Button({
    Name = "The Fallen Finisher",
    Callback = function()
        local char = GetChar()
        local s1 = Instance.new("Sound", char.PrimaryPart); s1.SoundId = "rbxassetid://113267998039039"; s1.Volume = 1.65; s1:Play(); Debris:AddItem(s1, 10)
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://95171537920426"
        char.Humanoid:LoadAnimation(anim):Play()
        local acc = Instance.new("Accessory", char); acc.Name = "#EmoteHolder_" .. math.random(1, 99999)
        require(ReplicatedStorage.Emotes.VFX):MainFunction({Character = char, vfxName = "slice combo", AnimSent = 95171537920426, RealBind = acc})
    end
})

-- ===== INFO TAB =====
local InfoCategory = Window:Category("Info")
local InfoPage = InfoCategory:Page({Name = "Information", Icon = "4483362458"})
local InfoSection = InfoPage:Section({Name = "Script Info", Side = 1})

InfoSection:Button({
    Name = "Copy Discord Link",
    Callback = function()
        setclipboard("https://discord.gg/MZRAyFEkj")
        Library:Notification({Title = "Copied!", Description = "Discord link copied to clipboard", Duration = 3})
    end,
})

InfoSection:Label("UPDATE SCRIPT:")
InfoSection:Label("[+] Fixed The machine froze")
InfoSection:Label("[+] Added Tech")
InfoSection:Label("[+] Added 3 Emote Limited")
InfoSection:Label("[+] Join the group to learn more")

-- ===== HOP TAB =====
local HopCategory = Window:Category("Hop")
local HopPage = HopCategory:Page({Name = "Server Tools", Icon = "4483362458"})
local HopSection = HopPage:Section({Name = "Teleport & Tools", Side = 1})
local AutoKillSection = HopPage:Section({Name = "Auto Kill & Orbit", Side = 2})

local function formatTime(sec)
    local h = math.floor(sec / 3600)
    local m = math.floor((sec % 3600) / 60)
    local s = math.floor(sec % 60)
    return string.format("%02dh %02dm %02ds", h, m, s)
end

local ServerLabel = HopSection:Label("Loading Server Info...")

task.spawn(function()
    while true do
        local uptime = workspace.DistributedGameTime
        ServerLabel:SetText("👥 Players: " .. #Players:GetPlayers() .. "/" .. Players.MaxPlayers .. 
            "\n⌚ Uptime: " .. formatTime(uptime) .. 
            "\n🧩 JobId: " .. game.JobId)
        task.wait(2)
    end
end)

HopSection:Button({
    Name = "Rejoin Server",
    Callback = function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, Players.LocalPlayer) end
})

HopSection:Button({
    Name = "Hop Server (Random)",
    Callback = function()
        local servers = {}
        local res = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
        for _, srv in ipairs(res.data) do
            if srv.playing < srv.maxPlayers and srv.id ~= game.JobId then table.insert(servers, srv) end
        end
        if #servers > 0 then TeleportService:TeleportToPlaceInstance(game.PlaceId, servers[math.random(1, #servers)].id, Players.LocalPlayer) end
    end
})

-- ===== AUTO KILL LOGIC =====
local killEnabled = false
local orbitEnabled = false
local nameInput = ""

AutoKillSection:Input({
    Name = "Target Username",
    Placeholder = "Empty = nearest",
    Callback = function(text) nameInput = text end
})

AutoKillSection:Toggle({
    Name = "Auto Kill + Orbit",
    Default = false,
    Callback = function(Value)
        killEnabled = Value
        orbitEnabled = Value
    end
})

-- Loop Auto Kill & Orbit (Tối ưu từ code của bạn)
task.spawn(function()
    while task.wait(0.1) do
        if not killEnabled then continue end
        local target = (nameInput ~= "" and Players:FindFirstChild(nameInput)) or nil
        if not target then
            local minDist = math.huge
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= Players.LocalPlayer and p.Character and p.Character:FindFirstChild("Humanoid") and p.Character.Humanoid.Health > 0 then
                    local d = (Players.LocalPlayer.Character.PrimaryPart.Position - p.Character.PrimaryPart.Position).Magnitude
                    if d < minDist then minDist = d; target = p end
                end
            end
        end
        
        if target and target.Character and Players.LocalPlayer.Character then
            local root = target.Character:FindFirstChild("HumanoidRootPart")
            if root and orbitEnabled then
                local char = Players.LocalPlayer.Character
                local offset = Vector3.new(math.cos(tick()*5)*6, 2, math.sin(tick()*5)*6)
                char:SetPrimaryPartCFrame(CFrame.new(root.Position + offset, root.Position))
                
                local comm = char:FindFirstChild("Communicate")
                if comm then comm:FireServer({ Goal = "LeftClick", Mobile = true }) end
            end
        end
    end
end)

-- Khởi tạo Menu
Window:Init()

Library:Notification({
    Title = "LeThanhDuy",
    Description = "Script Loaded Successfully!",
    Duration = 5,
    Icon = "85279746515974"
})
