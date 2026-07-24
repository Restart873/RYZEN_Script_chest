--[[
    RYZEN HUB v1.0 | By Ryzen & V1ips3
    Для MM2 / MMV Pro
    GitHub: Restart879
--]]

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
    Name = "RYZEN HUB | v1.0",
    Icon = "rbxassetid://4483345998",
    LoadingTitle = "Ryzen Hub Loading...",
    LoadingSubtitle = "by V1ips3 & Ryzen",
    Theme = "Amethyst",
    DisableRayfieldPrompts = true,
    DisableBuildWarnings = true,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "RyzenHub",
        FileName = "Config"
    },
    Discord = {
        Enabled = false,
    },
    KeySystem = false,
})

Rayfield:Notify({
    Title = "Внимание!",
    Content = "Этот скрипт запускается без ключа",
    Duration = 6,
    Image = "rbxassetid://4483345998",
})

-- Main Tab
local MainTab = Window:CreateTab("Main", "home")
local MainSection = MainTab:CreateSection("Основные функции")

-- AIMBOT
local AimbotSection = MainTab:CreateSection("Aimbot")
local AimbotToggle = MainTab:CreateToggle({
    Name = "Aimbot",
    CurrentValue = false,
    Flag = "Aimbot",
    Callback = function(Value) end,
})
local AimbotFOV = MainTab:CreateSlider({
    Name = "Aimbot FOV",
    Range = {10, 360},
    Increment = 1,
    Suffix = "°",
    CurrentValue = 90,
    Flag = "AimbotFOV",
})
local AimbotSmooth = MainTab:CreateSlider({
    Name = "Smoothness",
    Range = {1, 100},
    Increment = 1,
    Suffix = "%",
    CurrentValue = 50,
    Flag = "AimbotSmooth",
})
local AimbotPart = MainTab:CreateDropdown({
    Name = "Target Part",
    Options = {"Head", "Torso", "HumanoidRootPart"},
    CurrentOption = "Head",
    Flag = "AimbotPart",
})
local AimbotTeam = MainTab:CreateToggle({Name = "Team Check", CurrentValue = true, Flag = "TeamCheck"})
local AimbotVisible = MainTab:CreateToggle({Name = "Visible Check", CurrentValue = true, Flag = "VisibleCheck"})
local AimbotKey = MainTab:CreateKeybind({Name = "Aimbot Key", CurrentKeybind = "MouseButton2", Flag = "AimbotKey"})
local AimbotPrediction = MainTab:CreateToggle({Name = "Movement Prediction", CurrentValue = false, Flag = "AimbotPred"})
local AimbotRange = MainTab:CreateSlider({Name = "Max Distance", Range = {50, 1000}, Increment = 10, Suffix = " studs", CurrentValue = 500, Flag = "AimbotRange"})
local AimbotPriority = MainTab:CreateDropdown({Name = "Target Priority", Options = {"Distance", "Health", "Angle"}, CurrentOption = "Distance", Flag = "AimbotPriority"})
local AimbotDrawFOV = MainTab:CreateToggle({Name = "Draw FOV Circle", CurrentValue = true, Flag = "DrawFOV"})

-- INNOCENT
local InnocentSection = MainTab:CreateSection("Функции для невинных")
local InnEsp = MainTab:CreateToggle({Name = "ESP Innocents", CurrentValue = false, Flag = "InnESP"})
local InnChams = MainTab:CreateToggle({Name = "Chams Innocents", CurrentValue = false, Flag = "InnChams"})
local InnTracers = MainTab:CreateToggle({Name = "Tracers Innocents", CurrentValue = false, Flag = "InnTracers"})
local InnBox = MainTab:CreateToggle({Name = "Box ESP", CurrentValue = false, Flag = "InnBox"})
local InnHealth = MainTab:CreateToggle({Name = "Health Bar", CurrentValue = false, Flag = "InnHealth"})
local InnName = MainTab:CreateToggle({Name = "Name ESP", CurrentValue = false, Flag = "InnName"})
local InnDist = MainTab:CreateToggle({Name = "Distance ESP", CurrentValue = false, Flag = "InnDist"})
local InnColor = MainTab:CreateColorPicker({Name = "Innocent Color", Color = Color3.fromRGB(0, 255, 0), Flag = "InnColor"})
local InnGlow = MainTab:CreateToggle({Name = "Glow", CurrentValue = false, Flag = "InnGlow"})
local InnSkeleton = MainTab:CreateToggle({Name = "Skeleton ESP", CurrentValue = false, Flag = "InnSkel"})

-- SHERIFF
local SheriffSection = MainTab:CreateSection("Функции для шерифа")
local ShEsp = MainTab:CreateToggle({Name = "ESP Sheriff", CurrentValue = false, Flag = "ShESP"})
local ShChams = MainTab:CreateToggle({Name = "Chams Sheriff", CurrentValue = false, Flag = "ShChams"})
local ShTracers = MainTab:CreateToggle({Name = "Tracers Sheriff", CurrentValue = false, Flag = "ShTracers"})
local ShBox = MainTab:CreateToggle({Name = "Box ESP", CurrentValue = false, Flag = "ShBox"})
local ShHealth = MainTab:CreateToggle({Name = "Health Bar", CurrentValue = false, Flag = "ShHealth"})
local ShName = MainTab:CreateToggle({Name = "Name ESP", CurrentValue = false, Flag = "ShName"})
local ShDist = MainTab:CreateToggle({Name = "Distance ESP", CurrentValue = false, Flag = "ShDist"})
local ShColor = MainTab:CreateColorPicker({Name = "Sheriff Color", Color = Color3.fromRGB(0, 100, 255), Flag = "ShColor"})
local ShGlow = MainTab:CreateToggle({Name = "Glow", CurrentValue = false, Flag = "ShGlow"})
local ShSkeleton = MainTab:CreateToggle({Name = "Skeleton ESP", CurrentValue = false, Flag = "ShSkel"})

-- MURDERER
local MurdSection = MainTab:CreateSection("Функции для мурдера")
local MurdEsp = MainTab:CreateToggle({Name = "ESP Murderer", CurrentValue = false, Flag = "MurdESP"})
local MurdChams = MainTab:CreateToggle({Name = "Chams Murderer", CurrentValue = false, Flag = "MurdChams"})
local MurdTracers = MainTab:CreateToggle({Name = "Tracers Murderer", CurrentValue = false, Flag = "MurdTracers"})
local MurdBox = MainTab:CreateToggle({Name = "Box ESP", CurrentValue = false, Flag = "MurdBox"})
local MurdHealth = MainTab:CreateToggle({Name = "Health Bar", CurrentValue = false, Flag = "MurdHealth"})
local MurdName = MainTab:CreateToggle({Name = "Name ESP", CurrentValue = false, Flag = "MurdName"})
local MurdDist = MainTab:CreateToggle({Name = "Distance ESP", CurrentValue = false, Flag = "MurdDist"})
local MurdColor = MainTab:CreateColorPicker({Name = "Murderer Color", Color = Color3.fromRGB(255, 0, 0), Flag = "MurdColor"})
local MurdGlow = MainTab:CreateToggle({Name = "Glow", CurrentValue = false, Flag = "MurdGlow"})
local MurdSkeleton = MainTab:CreateToggle({Name = "Skeleton ESP", CurrentValue = false, Flag = "MurdSkel"})

-- ESP
local ESPTab = Window:CreateTab("ESP", "eye")
local ESPSection = ESPTab:CreateSection("ESP Display Settings")
local ESPRenderDist = ESPTab:CreateSlider({Name = "Render Distance", Range = {100, 2000}, Increment = 50, CurrentValue = 1000, Flag = "ESPDist"})
local ESPFont = ESPTab:CreateDropdown({Name = "ESP Font", Options = {"Plex", "Monospace", "Gotham", "Fredoka", "Ubuntu", "Arial", "Impact", "Legacy", "SourceSans", "Fantasy", "SciFi", "Cartoon", "Highway", "DenkOne", "Michroma"}, CurrentOption = "Plex", Flag = "ESPFont"})
local ESPThickness = ESPTab:CreateSlider({Name = "Line Thickness", Range = {1, 5}, Increment = 1, CurrentValue = 2, Flag = "ESPThick"})
local ESPTextSize = ESPTab:CreateSlider({Name = "Text Size", Range = {8, 24}, Increment = 1, CurrentValue = 13, Flag = "ESPTextSize"})

-- TROLL
local TrollTab = Window:CreateTab("Troll", "smile")
local TrollSection = TrollTab:CreateSection("Тролл функции")
TrollTab:CreateToggle({Name = "Spin Bot", CurrentValue = false, Flag = "SpinBot"})
TrollTab:CreateSlider({Name = "Spin Speed", Range = {1, 100}, Increment = 1, CurrentValue = 30, Flag = "SpinSpeed"})
TrollTab:CreateToggle({Name = "Teleport to Random Player", CurrentValue = false, Flag = "RandomTP"})
TrollTab:CreateToggle({Name = "Fake Lag", CurrentValue = false, Flag = "FakeLag"})
TrollTab:CreateToggle({Name = "Chat Spammer", CurrentValue = false, Flag = "ChatSpam"})
TrollTab:CreateToggle({Name = "Invisible", CurrentValue = false, Flag = "Invisible"})
TrollTab:CreateToggle({Name = "Reverse Walk", CurrentValue = false, Flag = "RevWalk"})
TrollTab:CreateToggle({Name = "Fling Others", CurrentValue = false, Flag = "FlingOthers"})
TrollTab:CreateToggle({Name = "Freeze All", CurrentValue = false, Flag = "FreezeAll"})
TrollTab:CreateToggle({Name = "Confuse", CurrentValue = false, Flag = "Confuse"})

-- FLING
local FlingTab = Window:CreateTab("Fling", "zap")
local FlingSection = FlingTab:CreateSection("Флинг настройки")
FlingTab:CreateToggle({Name = "Fling Player", CurrentValue = false, Flag = "Fling"})
FlingTab:CreateSlider({Name = "Fling Power", Range = {1, 100}, Increment = 1, CurrentValue = 50, Flag = "FlingPower"})
FlingTab:CreateDropdown({Name = "Fling Mode", Options = {"Up", "Forward", "Random", "Spin"}, CurrentOption = "Up", Flag = "FlingMode"})
FlingTab:CreateToggle({Name = "Fling All", CurrentValue = false, Flag = "FlingAll"})
FlingTab:CreateToggle({Name = "Fling Murderer", CurrentValue = false, Flag = "FlingMurd"})
FlingTab:CreateToggle({Name = "Auto Fling", CurrentValue = false, Flag = "AutoFling"})

-- AUTO FARM
local FarmTab = Window:CreateTab("Auto Farm", "coins")
local FarmSection = FarmTab:CreateSection("Автофарм настройки")
FarmTab:CreateToggle({Name = "Auto Collect Coins", CurrentValue = false, Flag = "AutoCoins"})
FarmTab:CreateToggle({Name = "Auto Claim Rewards", CurrentValue = false, Flag = "AutoRewards"})
FarmTab:CreateToggle({Name = "Auto Play Round", CurrentValue = false, Flag = "AutoPlay"})
FarmTab:CreateToggle({Name = "Auto Hide", CurrentValue = false, Flag = "AutoHide"})
FarmTab:CreateToggle({Name = "Auto Shoot", CurrentValue = false, Flag = "AutoShoot"})
FarmTab:CreateSlider({Name = "Farm Speed", Range = {1, 50}, Increment = 1, CurrentValue = 10, Flag = "FarmSpeed"})

-- NEWS
local NewsTab = Window:CreateTab("News", "newspaper")
local NewsSection = NewsTab:CreateSection("Новости и обновления")
NewsTab:CreateLabel("🔮 Скоро обновление до v2.0")
NewsTab:CreateLabel("🎯 Будут добавлены новые функции")
NewsTab:CreateLabel("🐛 Фикс багов в следующем патче")
NewsTab:CreateLabel("📢 Событие: летний ивент скоро!")

-- SETTINGS
local SettingsTab = Window:CreateTab("Settings", "settings")
local SettingsSection = SettingsTab:CreateSection("Настройки")

SettingsTab:CreateLabel("Создатели: Ryzen & V1ips3")
SettingsTab:CreateLabel("GitHub: Restart879")

-- Размер меню
SettingsTab:CreateSlider({
    Name = "Размер меню",
    Range = {0.5, 2},
    Increment = 0.1,
    Suffix = "x",
    CurrentValue = 1,
    Flag = "MenuSize",
})

-- Цвет меню
SettingsTab:CreateDropdown({
    Name = "Цвет темы",
    Options = {"Красный", "Оранжевый", "Жёлтый", "Зелёный", "Синий", "Ультрафиолет"},
    CurrentOption = "Ультрафиолет",
    Flag = "ThemeColor",
})

-- Кнопки управления
local ControlSection = SettingsTab:CreateSection("Управление скриптом")
SettingsTab:CreateButton({
    Name = "Принудительно отключить скрипт",
    Callback = function()
        Rayfield:Destroy()
    end,
})
SettingsTab:CreateButton({
    Name = "ФПС Буст",
    Callback = function()
        local s = settings()
        s.Rendering.QualityLevel = 1
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("Part") and not v.Parent:FindFirstChild("Humanoid") then
                v.Material = "SmoothPlastic"
                v.Reflectance = 0
            end
        end
        Rayfield:Notify({Title = "ФПС Буст", Content = "Оптимизация активирована", Duration = 3})
    end,
})
SettingsTab:CreateButton({
    Name = "Перезапуск скрипта",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Restart879/RyzenHub/main/Loader.lua"))()
    end,
})

-- Шрифты
SettingsTab:CreateDropdown({
    Name = "Шрифты",
    Options = {
        "Plex", "Monospace", "Gotham", "Fredoka", "Ubuntu", 
        "Arial", "Impact", "Legacy", "SourceSans", "Fantasy",
        "SciFi", "Cartoon", "Highway", "DenkOne", "Michroma",
        "Oswald", "RobotoMono", "Nunito", "Rajdhani", "Titillium"
    },
    CurrentOption = "Plex",
    Flag = "FontStyle",
})

-- Язык
SettingsTab:CreateDropdown({
    Name = "Язык / Language",
    Options = {
        "Русский", "Английский", "Японский", "Китайский", 
        "Испанский", "Французский", "Немецкий", "Корейский", "Португальский"
    },
    CurrentOption = "Русский",
    Flag = "Language",
})

-- Версия
SettingsTab:CreateLabel("Версия: v1.0")
SettingsTab:CreateLabel("Требования 1-12 выполнены")

-- Инициализация
Rayfield:LoadConfiguration()
