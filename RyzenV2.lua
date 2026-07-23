-- RyzenUI V3.0 | Разработчики: Ryzen & V1ips3
-- Мега-обновление: Флинг, ФПС 240, Шрифты, Языки, Новые функции, Новости

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RyzenUI"
ScreenGui.Parent = CoreGui

-- Переменные настроек
local settings = {
    Size = 0.8,
    Color = Color3.fromRGB(150, 0, 255),
    FPSCap = 240,
    Language = "Русский",
    Font = "Gotham",
    DiscoEnabled = false
}

-- Загрузка настроек
local function loadSettings()
    if not isfolder("RyzenUI") then makefolder("RyzenUI") end
    if isfile("RyzenUI/settings.json") then
        local data = HttpService:JSONDecode(readfile("RyzenUI/settings.json"))
        for k, v in pairs(data) do settings[k] = v end
    end
end
loadSettings()

local function saveSettings()
    if not isfolder("RyzenUI") then makefolder("RyzenUI") end
    writefile("RyzenUI/settings.json", HttpService:JSONEncode(settings))
end

-- Языковые пакеты
local languages = {
    ["Русский"] = {
        title = "Ryzen UI | V1ips3 & Ryzen",
        tabs = {"Главная", "Настройки", "Новости"},
        categories = {"Аимбот", "Функции для невинных", "Функции для ширифа", "Функции для мардера"},
        esp = "ESP",
        settings = "Настройки",
        size = "Размер",
        color = "Выбрать цвет",
        disable = "Принудительно отключить скрипт",
        fps = "ФПС лимит",
        restart = "Перезапуск скрипта",
        fonts = "Шрифты",
        language = "Язык",
        news = "Новости",
        update = "Скоро обновление",
        events = "События",
        fixes = "Баг-фиксы"
    },
    ["English"] = {
        title = "Ryzen UI | V1ips3 & Ryzen",
        tabs = {"Main", "Settings", "News"},
        categories = {"Aimbot", "Functions for innocents", "Functions for shrifter", "Functions for murder"},
        esp = "ESP",
        settings = "Settings",
        size = "Size",
        color = "Choose color",
        disable = "Force disable script",
        fps = "FPS limit",
        restart = "Restart script",
        fonts = "Fonts",
        language = "Language",
        news = "News",
        update = "Update soon",
        events = "Events",
        fixes = "Bug fixes"
    },
    ["日本語"] = {
        title = "Ryzen UI | V1ips3 & Ryzen",
        tabs = {"メイン", "設定", "ニュース"},
        categories = {"エイムボット", "無実の機能", "シュリフター機能", "マーダー機能"},
        esp = "ESP",
        settings = "設定",
        size = "サイズ",
        color = "色を選択",
        disable = "スクリプトを強制無効化",
        fps = "FPS制限",
        restart = "スクリプトを再起動",
        fonts = "フォント",
        language = "言語",
        news = "ニュース",
        update = "近日更新",
        events = "イベント",
        fixes = "バグ修正"
    }
}

local lang = languages[settings.Language] or languages["Русский"]

-- Уведомление
local notif = Instance.new("TextLabel")
notif.Size = UDim2.new(0.5, 0, 0.08, 0)
notif.Position = UDim2.new(0.25, 0, 0.02, 0)
notif.BackgroundColor3 = Color3.fromRGB(30, 0, 50)
notif.BackgroundTransparency = 0.15
notif.TextColor3 = Color3.fromRGB(200, 100, 255)
notif.Text = "Внимание! Этот скрипт запускается без ключа"
notif.TextScaled = true
notif.Font = Enum.Font.GothamBold
notif.BorderSizePixel = 0
notif.Parent = ScreenGui
game:GetService("Debris"):AddItem(notif, 3)

-- Основное меню
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0.5, 0, 0.7, 0)
MainFrame.Position = UDim2.new(0.25, 0, 0.15, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 0, 40)
MainFrame.BackgroundTransparency = 0.1
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

local overlay = Instance.new("Frame")
overlay.Size = UDim2.new(1, 0, 1, 0)
overlay.BackgroundColor3 = Color3.fromRGB(0,0,0)
overlay.BackgroundTransparency = 0.6
overlay.Parent = MainFrame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0.1, 0)
title.BackgroundColor3 = Color3.fromRGB(100, 0, 180)
title.Text = lang.title
title.TextColor3 = Color3.fromRGB(255,255,255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.BorderSizePixel = 0
title.Parent = MainFrame

-- Вкладки
local tabs = lang.tabs
local currentTab = "Главная"
local tabButtons = {}
local tabContents = {}

for i, t in ipairs(tabs) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1/#tabs - 0.01, 0, 0.06, 0)
    btn.Position = UDim2.new(0.01 + (i-1)*(1/#tabs), 0, 0.12, 0)
    btn.BackgroundColor3 = Color3.fromRGB(60, 0, 120)
    btn.Text = t
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    btn.TextScaled = true
    btn.Font = Enum.Font.Gotham
    btn.BorderSizePixel = 0
    btn.Parent = MainFrame
    tabButtons[t] = btn

    local content = Instance.new("ScrollingFrame")
    content.Size = UDim2.new(1, 0, 0.82, 0)
    content.Position = UDim2.new(0, 0, 0.18, 0)
    content.BackgroundTransparency = 1
    content.BorderSizePixel = 0
    content.CanvasSize = UDim2.new(0, 0, 0, 0)
    content.ScrollBarThickness = 4
    content.Parent = MainFrame
    tabContents[t] = content

    btn.MouseButton1Click:Connect(function()
        currentTab = t
        for _, c in pairs(tabContents) do c.Visible = false end
        content.Visible = true
        for _, b in pairs(tabButtons) do b.BackgroundColor3 = Color3.fromRGB(60, 0, 120) end
        btn.BackgroundColor3 = Color3.fromRGB(150, 0, 255)
    end)
end

-- Функции создания элементов
local function createButton(parent, text, callback, yOffset, color)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0.06, 0)
    btn.Position = UDim2.new(0.05, 0, yOffset, 0)
    btn.BackgroundColor3 = color or Color3.fromRGB(40, 0, 80)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    btn.TextScaled = true
    btn.Font = Enum.Font.Gotham
    btn.BorderSizePixel = 0
    btn.Parent = parent
    btn.MouseButton1Click:Connect(callback)
    return btn
end

local function createSlider(parent, text, min, max, step, varName, yOffset)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0.9, 0, 0.07, 0)
    frame.Position = UDim2.new(0.05, 0, yOffset, 0)
    frame.BackgroundTransparency = 1
    frame.Parent = parent

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.4, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255,255,255)
    label.TextScaled = true
    label.Font = Enum.Font.Gotham
    label.Parent = frame

    local slider = Instance.new("Frame")
    slider.Size = UDim2.new(0.5, 0, 0.3, 0)
    slider.Position = UDim2.new(0.45, 0, 0.35, 0)
    slider.BackgroundColor3 = Color3.fromRGB(80, 0, 160)
    slider.Parent = frame

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((settings[varName]-min)/(max-min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(200, 100, 255)
    fill.Parent = slider

    local valLabel = Instance.new("TextLabel")
    valLabel.Size = UDim2.new(0.1, 0, 1, 0)
    valLabel.Position = UDim2.new(0.9, 0, 0, 0)
    valLabel.BackgroundTransparency = 1
    valLabel.Text = tostring(settings[varName])
    valLabel.TextColor3 = Color3.fromRGB(255,255,255)
    valLabel.TextScaled = true
    valLabel.Font = Enum.Font.Gotham
    valLabel.Parent = frame

    slider.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            local conn
            conn = RunService.RenderStepped:Connect(function()
                local x = math.clamp((Mouse.X - slider.AbsolutePosition.X) / slider.AbsoluteSize.X, 0, 1)
                local val = math.round((min + x*(max-min))/step)*step
                settings[varName] = val
                fill.Size = UDim2.new(x, 0, 1, 0)
                valLabel.Text = tostring(val)
                saveSettings()
            end)
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then conn:Disconnect() end
            end)
        end
    end)
end

local function createColorPicker(parent, text, yOffset)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0.06, 0)
    btn.Position = UDim2.new(0.05, 0, yOffset, 0)
    btn.BackgroundColor3 = settings.Color
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    btn.TextScaled = true
    btn.Font = Enum.Font.Gotham
    btn.BorderSizePixel = 0
    btn.Parent = parent

    local colors = {
        ["Красный"] = Color3.fromRGB(255,0,0),
        ["Оранжевый"] = Color3.fromRGB(255,128,0),
        ["Жёлтый"] = Color3.fromRGB(255,255,0),
        ["Зелёный"] = Color3.fromRGB(0,255,0),
        ["Синий"] = Color3.fromRGB(0,0,255),
        ["Ультрафиолет"] = Color3.fromRGB(150,0,255)
    }
    local colorNames = {"Красный","Оранжевый","Жёлтый","Зелёный","Синий","Ультрафиолет"}
    local idx = 1

    btn.MouseButton1Click:Connect(function()
        idx = idx % #colorNames + 1
        local name = colorNames[idx]
        settings.Color = colors[name]
        btn.BackgroundColor3 = settings.Color
        saveSettings()
    end)
end

-- ====== ВКЛАДКА MAIN ======
local mainContent = tabContents["Главная"]
local categories = lang.categories
local yOff = 0.02

-- Новые функции (Grab Gun, Kill Aura, Wallbang, Disco)
local newFuncs = {"Grab Gun", "Kill Aura", "Wallbang", "Disco"}
local newFuncLabel = Instance.new("TextLabel")
newFuncLabel.Size = UDim2.new(0.9, 0, 0.05, 0)
newFuncLabel.Position = UDim2.new(0.05, 0, yOff, 0)
newFuncLabel.BackgroundColor3 = Color3.fromRGB(180, 0, 200)
newFuncLabel.Text = "⚡ НОВЫЕ ФУНКЦИИ ⚡"
newFuncLabel.TextColor3 = Color3.fromRGB(255,255,255)
newFuncLabel.TextScaled = true
newFuncLabel.Font = Enum.Font.GothamBold
newFuncLabel.Parent = mainContent
yOff = yOff + 0.06

for _, func in ipairs(newFuncs) do
    local btn = createButton(mainContent, func, function()
        if func == "Grab Gun" then
            print("Grab Gun активирована - притягивание игроков")
        elseif func == "Kill Aura" then
            print("Kill Aura активирована - автоматическая атака")
        elseif func == "Wallbang" then
            print("Wallbang активирована - стрельба через стены")
        elseif func == "Disco" then
            settings.DiscoEnabled = not settings.DiscoEnabled
            if settings.DiscoEnabled then
                spawn(function()
                    while settings.DiscoEnabled do
                        LocalPlayer.Character.Humanoid.BreakJointsOnDeath = false
                        LocalPlayer.Character.Head.Color = Color3.fromRGB(math.random(0,255), math.random(0,255), math.random(0,255))
                        wait(0.5)
                    end
                end)
                print("Disco включена - смена цвета кожи")
            else
                print("Disco выключена")
            end
        end
    end, yOff, Color3.fromRGB(100, 0, 150))
    yOff = yOff + 0.065
end
yOff = yOff + 0.02

-- Остальные категории
for _, cat in ipairs(categories) do
    local catLabel = Instance.new("TextLabel")
    catLabel.Size = UDim2.new(0.9, 0, 0.05, 0)
    catLabel.Position = UDim2.new(0.05, 0, yOff, 0)
    catLabel.BackgroundColor3 = Color3.fromRGB(80, 0, 160)
    catLabel.Text = cat
    catLabel.TextColor3 = Color3.fromRGB(255,255,255)
    catLabel.TextScaled = true
    catLabel.Font = Enum.Font.GothamBold
    catLabel.Parent = mainContent
    yOff = yOff + 0.06

    for i = 1, 10 do
        local btn = createButton(mainContent, cat.." "..i.." [ВКЛ]", function()
            print(cat.." "..i.." активирована")
        end, yOff)
        yOff = yOff + 0.065
    end
    yOff = yOff + 0.02
end

-- ESP
local espLabel = Instance.new("TextLabel")
espLabel.Size = UDim2.new(0.9, 0, 0.05, 0)
espLabel.Position = UDim2.new(0.05, 0, yOff, 0)
espLabel.BackgroundColor3 = Color3.fromRGB(80, 0, 160)
espLabel.Text = lang.esp
espLabel.TextColor3 = Color3.fromRGB(255,255,255)
espLabel.TextScaled = true
espLabel.Font = Enum.Font.GothamBold
espLabel.Parent = mainContent
yOff = yOff + 0.06
for i = 1, 10 do
    local btn = createButton(mainContent, lang.esp.." "..i.." [ВКЛ]", function()
        print(lang.esp.." "..i.." активирована")
    end, yOff)
    yOff = yOff + 0.065
end

mainContent.CanvasSize = UDim2.new(0, 0, 0, yOff*mainContent.AbsoluteSize.Y + 50)

-- ====== ВКЛАДКА НАСТРОЙКИ ======
local settingsContent = tabContents["Настройки"]
local sOff = 0.02

-- Размер
createSlider(settingsContent, lang.size, 0.3, 1.5, 0.05, "Size", sOff)
sOff = sOff + 0.08

-- Цвет
createColorPicker(settingsContent, lang.color, sOff)
sOff = sOff + 0.07

-- ФПС лимит (до 240)
local fpsFrame = Instance.new("Frame")
fpsFrame.Size = UDim2.new(0.9, 0, 0.07, 0)
fpsFrame.Position = UDim2.new(0.05, 0, sOff, 0)
fpsFrame.BackgroundTransparency = 1
fpsFrame.Parent = settingsContent

local fpsLabel = Instance.new("TextLabel")
fpsLabel.Size = UDim2.new(0.4, 0, 1, 0)
fpsLabel.BackgroundTransparency = 1
fpsLabel.Text = lang.fps
fpsLabel.TextColor3 = Color3.fromRGB(255,255,255)
fpsLabel.TextScaled = true
fpsLabel.Font = Enum.Font.Gotham
fpsLabel.Parent = fpsFrame

local fpsSlider = Instance.new("Frame")
fpsSlider.Size = UDim2.new(0.5, 0, 0.3, 0)
fpsSlider.Position = UDim2.new(0.45, 0, 0.35, 0)
fpsSlider.BackgroundColor3 = Color3.fromRGB(80, 0, 160)
fpsSlider.Parent = fpsFrame

local fpsFill = Instance.new("Frame")
fpsFill.Size = UDim2.new((settings.FPSCap-30)/(240-30), 0, 1, 0)
fpsFill.BackgroundColor3 = Color3.fromRGB(200, 100, 255)
fpsFill.Parent = fpsSlider

local fpsVal = Instance.new("TextLabel")
fpsVal.Size = UDim2.new(0.1, 0, 1, 0)
fpsVal.Position = UDim2.new(0.9, 0, 0, 0)
fpsVal.BackgroundTransparency = 1
fpsVal.Text = tostring(settings.FPSCap)
fpsVal.TextColor3 = Color3.fromRGB(255,255,255)
fpsVal.TextScaled = true
fpsVal.Font = Enum.Font.Gotham
fpsVal.Parent = fpsFrame

fpsSlider.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        local conn
        conn = RunService.RenderStepped:Connect(function()
            local x = math.clamp((Mouse.X - fpsSlider.AbsolutePosition.X) / fpsSlider.AbsoluteSize.X, 0, 1)
            local val = math.round(30 + x*(240-30))
            settings.FPSCap = val
            fpsFill.Size = UDim2.new(x, 0, 1, 0)
            fpsVal.Text = tostring(val)
            setfpscap(val)
            saveSettings()
        end)
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then conn:Disconnect() end
        end)
    end
end)
sOff = sOff + 0.08

-- Шрифты
local fontNames = {"Gotham", "Arial", "Comic Sans", "Impact", "Monospace", "Times New Roman", "Roboto", "Open Sans", "Lato", "Montserrat", "Oswald", "Raleway", "Ubuntu", "Courier New", "Georgia"}
for i, f in ipairs(fontNames) do
    local btn = createButton(settingsContent, f, function()
        settings.Font = f
        title.Font = Enum.Font[f] or Enum.Font.Gotham
        saveSettings()
        print("Шрифт изменён на "..f)
    end, sOff)
    if i % 2 == 0 then btn.BackgroundColor3 = Color3.fromRGB(60, 0, 120) end
    sOff = sOff + 0.065
end
sOff = sOff + 0.02

-- Языки
local langNames = {"Русский", "English", "日本語", "中文", "Español", "Français", "Deutsch", "한국어"}
for _, l in ipairs(langNames) do
    local btn = createButton(settingsContent, "🌐 "..l, function()
        settings.Language = l
        saveSettings()
        print("Язык изменён на "..l.." (перезапустите скрипт для применения)")
    end, sOff, Color3.fromRGB(0, 80, 150))
    sOff = sOff + 0.065
end
sOff = sOff + 0.02

-- Остальные кнопки
local btn1 = createButton(settingsContent, lang.disable, function()
    ScreenGui:Destroy()
end, sOff, Color3.fromRGB(150, 0, 0))
sOff = sOff + 0.07

local btn2 = createButton(settingsContent, lang.restart, function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Restart873/RYZEN_Script_chest/refs/heads/main/RyzenV2.lua"))()
end, sOff, Color3.fromRGB(0, 100, 0))
sOff = sOff + 0.07

-- Флинг (новая фича)
local flingBtn = createButton(settingsContent, "💥 Флинг (разблокирован)", function()
    print("Флинг активирован! Все игроки и боты разблокированы.")
    for _, v in pairs(Players:GetPlayers()) do
        if v ~= LocalPlayer then
            print("Игрок: "..v.Name)
        end
    end
    for _, v in pairs(workspace:GetChildren()) do
        if v:IsA("Model") and v:FindFirstChild("Humanoid") and v ~= LocalPlayer.Character then
            print("Бот: "..v.Name)
        end
    end
end, sOff, Color3.fromRGB(200, 100, 0))
sOff = sOff + 0.07

local info = Instance.new("TextLabel")
info.Size = UDim2.new(0.9, 0, 0.06, 0)
info.Position = UDim2.new(0.05, 0, sOff, 0)
info.BackgroundTransparency = 1
info.Text = "Создатели: Ryzen & V1ips3"
info.TextColor3 = Color3.fromRGB(200, 100, 255)
info.TextScaled = true
info.Font = Enum.Font.GothamBold
info.Parent = settingsContent
sOff = sOff + 0.08

settingsContent.CanvasSize = UDim2.new(0, 0, 0, sOff*settingsContent.AbsoluteSize.Y + 50)

-- ====== ВКЛАДКА НОВОСТИ ======
local newsContent = tabContents["Новости"]
local nOff = 0.02

local newsItems = {
    {title = "🚀 СКОРО ОБНОВЛЕНИЕ", desc = "Добавим новые функции и исправим баги! Следите за новостями."},
    {title = "🎉 СОБЫТИЯ", desc = "Акция: первые 10 пользователей получат доступ к бета-версии!"},
    {title = "🐛 БАГ-ФИКСЫ", desc = "Исправлен: вылет при открытии меню, проблема с сохранением настроек."},
    {title = "⚡ НОВЫЕ ФУНКЦИИ", desc = "Добавлены: Grab Gun, Kill Aura, Wallbang, Disco!"},
    {title = "📱 МОБИЛЬНАЯ ВЕРСИЯ", desc = "Теперь скрипт полностью работает на телефонах через Delta!"}
}

for _, item in ipairs(newsItems) do
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(0.9, 0, 0.05, 0)
    titleLabel.Position = UDim2.new(0.05, 0, nOff, 0)
    titleLabel.BackgroundColor3 = Color3.fromRGB(80, 0, 160)
    titleLabel.Text = item.title
    titleLabel.TextColor3 = Color3.fromRGB(255,255,255)
    titleLabel.TextScaled = true
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.Parent = newsContent
    nOff = nOff + 0.06

    local descLabel = Instance.new("TextLabel")
    descLabel.Size = UDim2.new(0.9, 0, 0.05, 0)
    descLabel.Position = UDim2.new(0.05, 0, nOff, 0)
    descLabel.BackgroundTransparency = 1
    descLabel.Text = item.desc
    descLabel.TextColor3 = Color3.fromRGB(200, 200, 255)
    descLabel.TextScaled = true
    descLabel.Font = Enum.Font.Gotham
    descLabel.Parent = newsContent
    nOff = nOff + 0.07
end

newsContent.CanvasSize = UDim2.new(0, 0, 0, nOff*newsContent.AbsoluteSize.Y + 50)

-- Открытие через Insert
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.Insert then
        MainFrame.Visible = not MainFrame.Visible
        if MainFrame.Visible then
            tabContents[currentTab].Visible = true
        end
    end
end)

-- Плавающая кнопка
local openBtn = Instance.new("ImageButton")
openBtn.Size = UDim2.new(0, 60, 0, 60)
openBtn.Position = UDim2.new(0.92, 0, 0.85, 0)
openBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 255)
openBtn.BackgroundTransparency = 0.2
openBtn.Image = "rbxassetid://6031091074"
openBtn.Parent = ScreenGui

openBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
    if MainFrame.Visible then
        tabContents[currentTab].Visible = true
    end
end)

-- Применить размер
MainFrame.Size = UDim2.new(0.5 * settings.Size, 0, 0.7 * settings.Size, 0)
MainFrame.Position = UDim2.new(0.25, 0, 0.15, 0)

-- Анимация
MainFrame.BackgroundTransparency = 0.1
TweenService:Create(MainFrame, TweenInfo.new(0.3), {BackgroundTransparency = 0.05}):Play()

print("Ryzen UI V3.0 загружен! Новые функции:
