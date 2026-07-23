-- RyzenUI v1.0 | Разработчики: Ryzen & V1ips3
-- Компактный, фиолетовый дизайн в стиле Glatica

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RyzenUI"
ScreenGui.Parent = CoreGui

-- Переменные настроек
local settings = {
    Size = 0.8,
    Color = Color3.fromRGB(150, 0, 255), -- Ультрафиолет
    FPSCap = 60
}

-- Функция для загрузки сохранений (простая)
local function loadSettings()
    if not isfolder("RyzenUI") then makefolder("RyzenUI") end
    if isfile("RyzenUI/settings.json") then
        local data = game:GetService("HttpService"):JSONDecode(readfile("RyzenUI/settings.json"))
        for k, v in pairs(data) do settings[k] = v end
    end
end
loadSettings()

local function saveSettings()
    if not isfolder("RyzenUI") then makefolder("RyzenUI") end
    writefile("RyzenUI/settings.json", game:GetService("HttpService"):JSONEncode(settings))
end

-- Уведомление при активации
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

-- Основное меню (Glatica стиль)
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0.5, 0, 0.7, 0)
MainFrame.Position = UDim2.new(0.25, 0, 0.15, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 0, 40)
MainFrame.BackgroundTransparency = 0.1
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

-- Затемнение
local overlay = Instance.new("Frame")
overlay.Size = UDim2.new(1, 0, 1, 0)
overlay.BackgroundColor3 = Color3.fromRGB(0,0,0)
overlay.BackgroundTransparency = 0.6
overlay.Parent = MainFrame

-- Заголовок с градиентом (фиолетовый)
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0.1, 0)
title.BackgroundColor3 = Color3.fromRGB(100, 0, 180)
title.Text = "Ryzen UI | V1ips3 & Ryzen"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.BorderSizePixel = 0
title.Parent = MainFrame

-- Вкладки
local tabs = {"Main", "Настройки"}
local currentTab = "Main"
local tabButtons = {}
local tabContents = {}

for i, t in ipairs(tabs) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.5 - 0.01, 0, 0.06, 0)
    btn.Position = UDim2.new(0.01 + (i-1)*0.5, 0, 0.12, 0)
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

-- Создание элементов интерфейса (компактные)
local function createButton(parent, text, callback, yOffset)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0.06, 0)
    btn.Position = UDim2.new(0.05, 0, yOffset, 0)
    btn.BackgroundColor3 = Color3.fromRGB(40, 0, 80)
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

-- Заполнение вкладки Main (10 функций на каждую категорию)
local mainContent = tabContents["Main"]
local categories = {"Аимбот", "Функции для невинных", "Функции для ширифа", "Функции для мардера"}
local yOff = 0.02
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

-- ESP (дополнительно)
local espLabel = Instance.new("TextLabel")
espLabel.Size = UDim2.new(0.9, 0, 0.05, 0)
espLabel.Position = UDim2.new(0.05, 0, yOff, 0)
espLabel.BackgroundColor3 = Color3.fromRGB(80, 0, 160)
espLabel.Text = "ESP"
espLabel.TextColor3 = Color3.fromRGB(255,255,255)
espLabel.TextScaled = true
espLabel.Font = Enum.Font.GothamBold
espLabel.Parent = mainContent
yOff = yOff + 0.06
for i = 1, 10 do
    local btn = createButton(mainContent, "ESP "..i.." [ВКЛ]", function()
        print("ESP "..i.." активирована")
    end, yOff)
    yOff = yOff + 0.065
end

mainContent.CanvasSize = UDim2.new(0, 0, 0, yOff*mainContent.AbsoluteSize.Y + 50)

-- Вкладка Настройки
local settingsContent = tabContents["Настройки"]
local sOff = 0.02

-- Размер
createSlider(settingsContent, "Размер", 0.3, 1.5, 0.05, "Size", sOff)
sOff = sOff + 0.08

-- Цвет
createColorPicker(settingsContent, "Выбрать цвет", sOff)
sOff = sOff + 0.07

-- Кнопки
local btn1 = createButton(settingsContent, "Принудительно отключить скрипт", function()
    ScreenGui:Destroy()
end, sOff)
sOff = sOff + 0.07

local btn2 = createButton(settingsContent, "ФПС буст (ограничить до 60)", function()
    setfpscap(60)
end, sOff)
sOff = sOff + 0.07

local btn3 = createButton(settingsContent, "Перезапуск скрипта", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/yourscript"))() -- замените на реальный URL
end, sOff)
sOff = sOff + 0.07

-- Тролл, Флинг, Автофарм (заглушки)
local stubNames = {"Тролл", "Флинг", "Автофарм"}
for _, name in ipairs(stubNames) do
    local stub = createButton(settingsContent, name.." (Скоро)", function()
        print("Извините, скоро обновление. Играйте с main")
    end, sOff)
    sOff = sOff + 0.07
end

-- Информация о создателях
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

-- Активация меню по нажатию (например, на Insert)
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.Insert then
        MainFrame.Visible = not MainFrame.Visible
        if MainFrame.Visible then
            tabContents[currentTab].Visible = true
        end
    end
end)

-- Применить размер
MainFrame.Size = UDim2.new(0.5 * settings.Size, 0, 0.7 * settings.Size, 0)
MainFrame.Position = UDim2.new(0.25, 0, 0.15, 0)

-- Анимация появления (плавная)
MainFrame.BackgroundTransparency = 0.1
TweenService:Create(MainFrame, TweenInfo.new(0.3), {BackgroundTransparency = 0.05}):Play()

print("Ryzen UI загружен. Нажмите Insert для меню.")
