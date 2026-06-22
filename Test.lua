-- 🔥 SUPREME MM2 VALUES MOBILE + РАДУГА + ПЛАВНЫЙ ДРАГ 🔥
-- Пафос от Grok для телефона — 2026

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "SupremeRainbowMobile"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 999999  -- ПОВЕРХ ВСЕГО, включая трейды!
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 400, 0, 520)
frame.Position = UDim2.new(0.6, 0, 0.2, 0)
frame.BackgroundColor3 = Color3.fromRGB(20, 0, 40)
frame.BorderSizePixel = 0
frame.Parent = gui

local corner = Instance.new("UICorner", frame); corner.CornerRadius = UDim.new(0, 20)
local stroke = Instance.new("UIStroke", frame); stroke.Thickness = 4

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 70)
title.BackgroundTransparency = 1
title.Text = "🔥 SUPREME MM2 VALUES 🔥"
title.TextColor3 = Color3.fromRGB(255, 0, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = frame

-- РАДУЖНЫЕ ПЕРЕЛИВЫ (плавные)
local hue = 0
RunService.RenderStepped:Connect(function(dt)
    hue = (hue + dt * 40) % 360  -- скорость радуги
    local color = Color3.fromHSV(hue/360, 1, 1)
    stroke.Color = color
    title.TextColor3 = color
end)

-- Поиск
local search = Instance.new("TextBox")
search.Size = UDim2.new(1, -30, 0, 50)
search.Position = UDim2.new(0, 15, 0, 80)
search.PlaceholderText = "🔎 Поиск оружия..."
search.TextColor3 = Color3.new(1,1,1)
search.BackgroundColor3 = Color3.fromRGB(50, 0, 80)
search.TextSize = 20
search.Parent = frame
Instance.new("UICorner", search).CornerRadius = UDim.new(0, 12)

local scrolling = Instance.new("ScrollingFrame")
scrolling.Size = UDim2.new(1, -30, 1, -190)
scrolling.Position = UDim2.new(0, 15, 0, 140)
scrolling.BackgroundTransparency = 1
scrolling.ScrollBarThickness = 12
scrolling.Parent = frame

local layout = Instance.new("UIListLayout", scrolling)
layout.Padding = UDim.new(0, 10)

-- ДАННЫЕ (добавляй сам)
local valuesData = {
    {name = "Chroma Traveler's Gun", value = "220,000", tier = "🌟 CHROMA"},
    {name = "Chroma Evergun", value = "76,000", tier = "🌟 CHROMA"},
    {name = "Chroma Evergreen", value = "60,000", tier = "🌟 CHROMA"},
    {name = "Traveler's Gun", value = "6,200", tier = "🔱 GODLY"},
    {name = "Gingerscope", value = "17,250", tier = "🔱 GODLY"},
    -- Добавляй сюда ещё пушки!
}

local buttons = {}
for _, item in ipairs(valuesData) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 65)
    btn.BackgroundColor3 = Color3.fromRGB(60, 0, 100)
    btn.Text = item.tier .. "\n" .. item.name .. "\n💎 " .. item.value
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamSemibold
    btn.Parent = scrolling
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 14)
    
    btn.MouseButton1Click:Connect(function()
        setclipboard(item.name .. " → " .. item.value)
        game.StarterGui:SetCore("SendNotification", {Title = "✅ СКОПИРОВАНО!", Text = item.name, Duration = 3})
    end)
    
    table.insert(buttons, {btn = btn, name = item.name:lower()})
end

scrolling.CanvasSize = UDim2.new(0,0,0, layout.AbsoluteContentSize.Y + 40)

-- ПОИСК
search.Changed:Connect(function()
    local term = search.Text:lower()
    for _, b in ipairs(buttons) do
        b.btn.Visible = term == "" or b.name:find(term)
    end
    scrolling.CanvasSize = UDim2.new(0,0,0, layout.AbsoluteContentSize.Y + 40)
end)

-- === ПЛАВНЫЙ ДРАГ ДЛЯ ТЕЛЕФОНА ===
local dragging, dragInput, dragStart, startPos

local function updateDrag(input)
    local delta = input.Position - dragStart
    frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
    end
end)

title.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and dragInput and input == dragInput then
        updateDrag(input)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

print("🚀 Supreme Mobile Rainbow GUI загружен! Играй на телефоне с кайфом!")
