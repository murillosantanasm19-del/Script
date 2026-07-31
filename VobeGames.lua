-- ╔══════════════════════════════════════════════════════════╗
-- ║        🎮 V O B E   G A M E S  |  E S P  S c r i p t   ║
-- ║              Paleta Roxa • Menu Moderno                  ║
-- ╚══════════════════════════════════════════════════════════╝

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer

-- ═══════════════════════════════════════════════════════════
--  CORES DA PALETA ROXA
-- ═══════════════════════════════════════════════════════════
local Colors = {
    PurpleMain     = Color3.fromRGB(128, 0, 255),
    PurpleLight    = Color3.fromRGB(160, 60, 255),
    PurpleDark     = Color3.fromRGB(80, 0, 180),
    PurpleGlow     = Color3.fromRGB(180, 100, 255),
    Background     = Color3.fromRGB(18, 10, 35),
    Background2    = Color3.fromRGB(25, 15, 45),
    Accent         = Color3.fromRGB(200, 120, 255),
    Text           = Color3.fromRGB(230, 220, 255),
    TextDim        = Color3.fromRGB(180, 170, 210),
    Border         = Color3.fromRGB(100, 40, 180),
    ToggleOn       = Color3.fromRGB(128, 0, 255),
    ToggleOff      = Color3.fromRGB(50, 25, 80),
    SliderBg       = Color3.fromRGB(35, 18, 65),
}

-- ═══════════════════════════════════════════════════════════
--  ESTADO DAS OPÇÕES ESP
-- ═══════════════════════════════════════════════════════════
local ESPSettings = {
    SkeletonEnabled = false,
    TracerEnabled   = false,
    BoxEnabled      = false,
    NameEnabled     = true,
    HealthEnabled   = true,
    DistanceEnabled = true,
    BoxColor        = Color3.fromRGB(160, 60, 255),
    TracerColor     = Color3.fromRGB(200, 120, 255),
    SkeletonColor   = Color3.fromRGB(255, 180, 255),
    BoxThickness    = 1,
    TracerThickness = 1,
}

-- ═══════════════════════════════════════════════════════════
--  TABELA DE ESP POR JOGADOR
-- ═══════════════════════════════════════════════════════════
local ESPObjects = {}

local function cleanupESP(player)
    local esp = ESPObjects[player]
    if esp then
        for _, obj in pairs(esp) do
            if typeof(obj) == "Instance" then
                obj:Destroy()
            end
        end
        ESPObjects[player] = nil
    end
end

-- ═══════════════════════════════════════════════════════════
--  CRIAR UI — MENÚ PRINCIPAL
-- ═══════════════════════════════════════════════════════════
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "VobeGamesESP"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = CoreGui

-- -- Proteção contra CoreGui bloqueado
if CoreGui:FindFirstChild("VobeGamesESP") then
    CoreGui["VobeGamesESP"]:Destroy()
end

-- ── Frame Principal ──
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 320, 0, 440)
MainFrame.Position = UDim2.new(0, 30, 0, 30)
MainFrame.BackgroundColor3 = Colors.Background
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 14)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Colors.Border
MainStroke.Thickness = 1.5
MainStroke.Parent = MainFrame

-- ── Header / Barra Superior ──
local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 50)
Header.BackgroundColor3 = Colors.Background2
Header.BorderSizePixel = 0
Header.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 14)
HeaderCorner.Parent = Header

local HeaderBottomCorner = Instance.new("UICorner")
HeaderBottomCorner.CornerRadius = UDim.new(0, 0)
HeaderBottomCorner.Parent = Header

-- Linha de separação no header
local HeaderLine = Instance.new("Frame")
HeaderLine.Size = UDim2.new(1, 0, 0, 2)
HeaderLine.Position = UDim2.new(0, 0, 1, -2)
HeaderLine.BackgroundColor3 = Colors.PurpleMain
HeaderLine.BorderSizePixel = 0
HeaderLine.Parent = Header

local HeaderLineCorner = Instance.new("UICorner")
HeaderLineCorner.CornerRadius = UDim.new(0, 1)
HeaderLineCorner.Parent = HeaderLine

-- Logo / Título
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -50, 1, 0)
TitleLabel.Position = UDim2.new(0, 15, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "V O B E   G A M E S"
TitleLabel.TextColor3 = Colors.Accent
TitleLabel.TextSize = 16
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = Header

local SubtitleLabel = Instance.new("TextLabel")
SubtitleLabel.Size = UDim2.new(1, -50, 1, 0)
SubtitleLabel.Position = UDim2.new(0, 15, 0, 26)
SubtitleLabel.BackgroundTransparency = 1
SubtitleLabel.Text = "ESP | Menu by Vobe Games"
SubtitleLabel.TextColor3 = Colors.TextDim
SubtitleLabel.TextSize = 10
SubtitleLabel.Font = Enum.Font.Gotham
SubtitleLabel.TextXAlignment = Enum.TextXAlignment.Left
SubtitleLabel.Parent = Header

-- Botão Fechar (X)
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 34, 0, 34)
CloseBtn.Position = UDim2.new(1, -44, 0, 8)
CloseBtn.BackgroundColor3 = Colors.ToggleOff
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Colors.Text
CloseBtn.TextSize = 16
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = Header

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 8)
CloseCorner.Parent = CloseBtn

-- ── Conteúdo Scrollável ──
local ContentFrame = Instance.new("ScrollingFrame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Size = UDim2.new(1, -16, 1, -62)
ContentFrame.Position = UDim2.new(0, 8, 0, 58)
ContentFrame.BackgroundColor3 = Color3.fromRGB(22, 12, 40)
ContentFrame.BorderSizePixel = 0
ContentFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ContentFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ContentFrame.ScrollBarThickness = 4
ContentFrame.ScrollBarImageColor3 = Colors.PurpleMain
ContentFrame.Parent = MainFrame

local ContentCorner = Instance.new("UICorner")
ContentCorner.CornerRadius = UDim.new(0, 10)
ContentCorner.Parent = ContentFrame

local ContentPadding = Instance.new("UIPadding")
ContentPadding.PaddingTop = UDim.new(0, 10)
ContentPadding.PaddingBottom = UDim.new(0, 10)
ContentPadding.PaddingLeft = UDim.new(0, 12)
ContentPadding.PaddingRight = UDim.new(0, 12)
ContentPadding.Parent = ContentFrame

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 8)
Layout.SortOrder = Enum.SortOrder.LayoutOrder
Layout.Parent = ContentFrame

-- ═══════════════════════════════════════════════════════════
--  FUNÇÕES PARA CRIAR ELEMENTOS DE UI
-- ═══════════════════════════════════════════════════════════

local function createSectionLabel(text)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 32)
    frame.BackgroundTransparency = 1
    frame.LayoutOrder = 100
    frame.Parent = ContentFrame

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Colors.PurpleLight
    label.TextSize = 11
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
end

local function createToggle(text, setting, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 38)
    frame.BackgroundColor3 = Colors.Background2
    frame.BorderSizePixel = 0
    frame.LayoutOrder = 100
    frame.Parent = ContentFrame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = frame

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundColor3 = Color3.fromRGB(0,0,0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.Parent = frame

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -50, 1, 0)
    label.Position = UDim2.new(0, 12, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Colors.Text
    label.TextSize = 12
    label.Font = Enum.Font.GothamMedium
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame

    -- Toggle visual
    local toggleBg = Instance.new("Frame")
    toggleBg.Size = UDim2.new(0, 36, 0, 20)
    toggleBg.Position = UDim2.new(1, -44, 0.5, -10)
    toggleBg.BackgroundColor3 = Colors.ToggleOff
    toggleBg.BorderSizePixel = 0
    toggleBg.Parent = frame

    local toggleCorner = Instance.new("UICorner")
    toggleCorner.CornerRadius = UDim.new(0, 10)
    toggleCorner.Parent = toggleBg

    local toggleCircle = Instance.new("Frame")
    toggleCircle.Size = UDim2.new(0, 16, 0, 16)
    toggleCircle.Position = UDim2.new(0, 2, 0.5, -8)
    toggleCircle.BackgroundColor3 = Colors.Text
    toggleCircle.BorderSizePixel = 0
    toggleCircle.Parent = toggleBg

    local circleCorner = Instance.new("UICorner")
    circleCorner.CornerRadius = UDim.new(1, 0)
    circleCorner.Parent = toggleCircle

    -- Atualizar visual do toggle
    local function updateVisual(state)
        if state then
            toggleBg.BackgroundColor3 = Colors.ToggleOn
            toggleCircle.Position = UDim2.new(0, 18, 0.5, -8)
            tweenService(toggleCircle, "Position", toggleCircle.Position, 0.2)
            tweenService(toggleBg, "BackgroundColor3", Colors.ToggleOn, 0.2)
        else
            toggleBg.BackgroundColor3 = Colors.ToggleOff
            toggleCircle.Position = UDim2.new(0, 2, 0.5, -8)
            tweenService(toggleCircle, "Position", toggleCircle.Position, 0.2)
            tweenService(toggleBg, "BackgroundColor3", Colors.ToggleOff, 0.2)
        end
    end

    -- Tween simples
    local TweenService = game:GetService("TweenService")
    function tweenService(obj, prop, value, duration)
        local info = TweenInfo.new(duration or 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        TweenService:Create(obj, info, {[prop] = value}):Play()
    end

    updateVisual(setting)

    btn.MouseButton1Click:Connect(function()
        setting = not setting
        updateVisual(setting)
        callback(setting)
    end)
end

local function createColorPicker(text, currentColor, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 38)
    frame.BackgroundColor3 = Colors.Background2
    frame.BorderSizePixel = 0
    frame.LayoutOrder = 100
    frame.Parent = ContentFrame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = frame

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -50, 1, 0)
    label.Position = UDim2.new(0, 12, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Colors.Text
    label.TextSize = 12
    label.Font = Enum.Font.GothamMedium
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame

    local colorPreview = Instance.new("Frame")
    colorPreview.Size = UDim2.new(0, 24, 0, 24)
    colorPreview.Position = UDim2.new(1, -36, 0.5, -12)
    colorPreview.BackgroundColor3 = currentColor
    colorPreview.BorderSizePixel = 0
    colorPreview.Parent = frame

    local colorCorner = Instance.new("UICorner")
    colorCorner.CornerRadius = UDim.new(0, 6)
    colorCorner.Parent = colorPreview

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundColor3 = Color3.fromRGB(0,0,0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.Parent = frame

    btn.MouseButton1Click:Connect(function()
        local ColorPicker = require(game:GetService("ReplicatedStorage"):WaitForChild("__VobeGames_CP", 0.1))
        -- Fallback: usar a cor padrão cíclica
        local colors = {
            Color3.fromRGB(160, 60, 255),
            Color3.fromRGB(255, 80, 150),
            Color3.fromRGB(80, 200, 255),
            Color3.fromRGB(100, 255, 100),
            Color3.fromRGB(255, 200, 50),
            Color3.fromRGB(255, 255, 255),
        }
        local idx = 1
        for i, c in ipairs(colors) do
            if c == currentColor then idx = (i % #colors) + 1 break end
        end
        currentColor = colors[idx]
        colorPreview.BackgroundColor3 = currentColor
        callback(currentColor)
    end)
end

local function createSlider(text, min, max, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 50)
    frame.BackgroundColor3 = Colors.Background2
    frame.BorderSizePixel = 0
    frame.LayoutOrder = 100
    frame.Parent = ContentFrame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = frame

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -40, 0, 18)
    label.Position = UDim2.new(0, 12, 0, 6)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Colors.Text
    label.TextSize = 12
    label.Font = Enum.Font.GothamMedium
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame

    local valueLabel = Instance.new("TextLabel")
    valueLabel.Size = UDim2.new(0, 36, 0, 18)
    valueLabel.Position = UDim2.new(1, -46, 0, 6)
    valueLabel.BackgroundTransparency = 1
    valueLabel.Text = tostring(default)
    valueLabel.TextColor3 = Colors.Accent
    valueLabel.TextSize = 12
    valueLabel.Font = Enum.Font.GothamBold
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right
    valueLabel.Parent = frame

    -- Slider track
    local track = Instance.new("Frame")
    track.Size = UDim2.new(1, -24, 0, 6)
    track.Position = UDim2.new(0, 12, 0, 32)
    track.BackgroundColor3 = Colors.SliderBg
    track.BorderSizePixel = 0
    track.Parent = frame

    local trackCorner = Instance.new("UICorner")
    trackCorner.CornerRadius = UDim.new(0, 3)
    trackCorner.Parent = track

    -- Slider fill
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Colors.PurpleMain
    fill.BorderSizePixel = 0
    fill.Parent = track

    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(0, 3)
    fillCorner.Parent = fill

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 12)
    btn.Position = UDim2.new(0, 0, 0, 29)
    btn.BackgroundColor3 = Color3.fromRGB(0,0,0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.Parent = frame

    local dragging = false
    btn.MouseButton1Down:Connect(function()
        dragging = true
    end)
    game:GetService("UserInputService").InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)

    btn.MouseButton1Click:Connect(function()
        -- Clique simples para incrementar
        local val = tonumber(valueLabel.Text) or default
        val = math.min(val + 1, max)
        valueLabel.Text = tostring(val)
        fill.Size = UDim2.new((val - min) / (max - min), 0, 1, 0)
        callback(val)
    end)
end

-- ═══════════════════════════════════════════════════════════
--  MONTAR SEÇÕES DO MENU
-- ═══════════════════════════════════════════════════════════

-- Seção: ESP Visual
createSectionLabel("⚡ VISUAL ESP")

createToggle("Skeleton (Esqueleto)", ESPSettings.SkeletonEnabled, function(val)
    ESPSettings.SkeletonEnabled = val
end)

createToggle("Tracer (Linha)", ESPSettings.TracerEnabled, function(val)
    ESPSettings.TracerEnabled = val
end)

createToggle("Box (Quadrado)", ESPSettings.BoxEnabled, function(val)
    ESPSettings.BoxEnabled = val
end)

createToggle("Nome do Jogador", ESPSettings.NameEnabled, function(val)
    ESPSettings.NameEnabled = val
end)

createToggle("Barra de Vida", ESPSettings.HealthEnabled, function(val)
    ESPSettings.HealthEnabled = val
end)

createToggle("Distância", ESPSettings.DistanceEnabled, function(val)
    ESPSettings.DistanceEnabled = val
end)

-- Seção: Cores
createSectionLabel("🎨 CORES")

createColorPicker("Cor do Box", ESPSettings.BoxColor, function(c)
    ESPSettings.BoxColor = c
end)

createColorPicker("Cor do Tracer", ESPSettings.TracerColor, function(c)
    ESPSettings.TracerColor = c
end)

createColorPicker("Cor do Skeleton", ESPSettings.SkeletonColor, function(c)
    ESPSettings.SkeletonColor = c
end)

-- Seção: Espessura
createSectionLabel("📏 ESPESSURA")

createSlider("Box Thickness", 1, 5, 1, function(val)
    ESPSettings.BoxThickness = val
end)

createSlider("Tracer Thickness", 1, 5, 1, function(val)
    ESPSettings.TracerThickness = val
end)

-- ═══════════════════════════════════════════════════════════
--  BOTÃO TOGGLE (ABRIR/FECHAR)
-- ═══════════════════════════════════════════════════════════

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 120, 0, 36)
ToggleBtn.Position = UDim2.new(0, 30, 1, -50)
ToggleBtn.BackgroundColor3 = Colors.PurpleMain
ToggleBtn.Text = "FECHAR  [V]"
ToggleBtn.TextColor3 = Colors.Text
ToggleBtn.TextSize = 11
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.BorderSizePixel = 0
ToggleBtn.Parent = MainFrame

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 8)
ToggleCorner.Parent = ToggleBtn

local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = Colors.PurpleLight
ToggleStroke.Thickness = 1
ToggleStroke.Parent = ToggleBtn

local menuOpen = true

ToggleBtn.MouseButton1Click:Connect(function()
    menuOpen = false
    MainFrame.Visible = false
    ToggleBtn.Text = "ABRIR  [V]"
end)

-- Atalho de teclado V para abrir/fechar
game:GetService("UserInputService").InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.V then
        menuOpen = not menuOpen
        MainFrame.Visible = menuOpen
        ToggleBtn.Text = menuOpen and "FECHAR  [V]" or "ABRIR  [V]"
    end
end)

-- ═══════════════════════════════════════════════════════════
--  FECHAR COM X
-- ═══════════════════════════════════════════════════════════
CloseBtn.MouseButton1Click:Connect(function()
    menuOpen = false
    MainFrame.Visible = false
    ToggleBtn.Text = "ABRIR  [V]"
end)

-- ═══════════════════════════════════════════════════════════
--  BOTÃO MINIMIZAR NO TOGGLE
-- ═══════════════════════════════════════════════════════════
local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 120, 0, 36)
MinimizeBtn.Position = UDim2.new(0, 30, 1, -90)
MinimizeBtn.BackgroundColor3 = Colors.Background2
MinimizeBtn.Text = "⬇ MINIMIZAR"
MinimizeBtn.TextColor3 = Colors.TextDim
MinimizeBtn.TextSize = 10
MinimizeBtn.Font = Enum.Font.GothamMedium
MinimizeBtn.BorderSizePixel = 0
MinimizeBtn.Parent = MainFrame

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 8)
MinCorner.Parent = MinimizeBtn

MinimizeBtn.MouseButton1Click:Connect(function()
    menuOpen = false
    MainFrame.Visible = false
    ToggleBtn.Text = "ABRIR  [V]"
end)

-- ═══════════════════════════════════════════════════════════
--  ESP RENDER LOOP
-- ═══════════════════════════════════════════════════════════

local function getCharacter(player)
    if player and player.Character then
        return player.Character
    end
    return nil
end

local function getRootPart(character)
    if character and character:FindFirstChild("HumanoidRootPart") then
        return character.HumanoidRootPart
    end
    return nil
end

local function worldToScreen(pos)
    local camera = workspace.CurrentCamera
    local screenPos, onScreen = camera:WorldToScreenPoint(pos)
    return screenPos, onScreen
end

local function createBox(player, character)
    if not character or not character:FindFirstChild("HumanoidRootPart") then return end

    local esp = ESPObjects[player] or {}
    if not esp.Box then
        local box = Instance.new("Frame")
        box.Size = UDim2.new(0, 60, 0, 90)
        box.BackgroundTransparency = 1
        box.BorderSizePixel = 0
        box.ZIndex = 9
        box.Parent = ScreenGui

        local stroke = Instance.new("UIStroke")
        stroke.Color = ESPSettings.BoxColor
        stroke.Thickness = ESPSettings.BoxThickness
        stroke.Transparency = 0.2
        stroke.Parent = box

        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 4)
        corner.Parent = box

        esp.Box = box
        esp.BoxStroke = stroke
        ESPObjects[player] = esp
    end

    return esp.Box, esp.BoxStroke
end

local function createTracer(player, character)
    if not character or not character:FindFirstChild("HumanoidRootPart") then return end

    local esp = ESPObjects[player] or {}
    if not esp.Tracer then
        local tracer = Instance.new("Frame")
        tracer.Size = UDim2.new(0, 1, 0, 400)
        tracer.BackgroundColor3 = ESPSettings.TracerColor
        tracer.BackgroundTransparency = 0
        tracer.BorderSizePixel = 0
        tracer.ZIndex = 8
        tracer.Rotation = 0
        tracer.Parent = ScreenGui

        esp.Tracer = tracer
        ESPObjects[player] = esp
    end

    return esp.Tracer
end

local function createNameTag(player, character)
    local esp = ESPObjects[player] or {}
    if not esp.NameTag then
        local tag = Instance.new("TextLabel")
        tag.Size = UDim2.new(0, 120, 0, 16)
        tag.BackgroundTransparency = 1
        tag.Text = player.DisplayName
        tag.TextColor3 = Colors.Text
        tag.TextSize = 12
        tag.Font = Enum.Font.GothamBold
        tag.TextStrokeTransparency = 0.5
        tag.ZIndex = 10
        tag.Parent = ScreenGui

        local outline = Instance.new("TextLabel")
        outline.Size = UDim2.new(0, 120, 0, 16)
        outline.BackgroundTransparency = 1
        outline.Text = player.DisplayName
        outline.TextColor3 = Color3.fromRGB(0, 0, 0)
        outline.TextSize = 12
        outline.Font = Enum.Font.GothamBold
        outline.TextStrokeTransparency = 0
        outline.ZIndex = 9
        outline.Parent = ScreenGui

        esp.NameTag = tag
        esp.NameOutline = outline
        ESPObjects[player] = esp
    end

    return esp.NameTag, esp.NameOutline
end

local function createHealthBar(player, character)
    local esp = ESPObjects[player] or {}
    if not esp.HealthBar then
        local bar = Instance.new("Frame")
        bar.Size = UDim2.new(0, 6, 0, 90)
        bar.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        bar.BorderSizePixel = 0
        bar.ZIndex = 9
        bar.Parent = ScreenGui

        local fill = Instance.new("Frame")
        fill.Size = UDim2.new(1, 0, 1, 0)
        fill.Position = UDim2.new(0, 0, 1, 0)
        fill.BackgroundColor3 = Color3.fromRGB(0, 255, 80)
        fill.BorderSizePixel = 0
        fill.ZIndex = 10
        fill.Parent = bar

        local fillCorner = Instance.new("UICorner")
        fillCorner.CornerRadius = UDim.new(0, 3)
        fillCorner.Parent = fill

        local barCorner = Instance.new("UICorner")
        barCorner.CornerRadius = UDim.new(0, 3)
        barCorner.Parent = bar

        esp.HealthBar = bar
        esp.HealthFill = fill
        ESPObjects[player] = esp
    end

    return esp.HealthBar, esp.HealthFill
end

local function createDistanceTag(player, character)
    local esp = ESPObjects[player] or {}
    if not esp.DistanceTag then
        local tag = Instance.new("TextLabel")
        tag.Size = UDim2.new(0, 60, 0, 14)
        tag.BackgroundTransparency = 1
        tag.Text = "0m"
        tag.TextColor3 = Colors.TextDim
        tag.TextSize = 10
        tag.Font = Enum.Font.Gotham
        tag.TextStrokeTransparency = 0.5
        tag.ZIndex = 10
        tag.Parent = ScreenGui

        esp.DistanceTag = tag
        ESPObjects[player] = esp
    end

    return esp.DistanceTag
end

-- ═══════════════════════════════════════════════════════════
--  SKELETON ESP
-- ═══════════════════════════════════════════════════════════

local BoneConnections = {
    {"Head", "UpperTorso"},
    {"UpperTorso", "LowerTorso"},
    {"UpperTorso", "LeftUpperArm"},
    {"UpperTorso", "RightUpperArm"},
    {"LeftUpperArm", "LeftLowerArm"},
    {"LeftLowerArm", "LeftHand"},
    {"RightUpperArm", "RightLowerArm"},
    {"RightLowerArm", "RightHand"},
    {"LowerTorso", "LeftUpperLeg"},
    {"LowerTorso", "RightUpperLeg"},
    {"LeftUpperLeg", "LeftLowerLeg"},
    {"LeftLowerLeg", "LeftFoot"},
    {"RightUpperLeg", "RightLowerLeg"},
    {"RightLowerLeg", "RightFoot"},
}

local function createSkeleton(player, character)
    if not character then return end
    local esp = ESPObjects[player] or {}

    if not esp.Skeleton then
        esp.Skeleton = {}
        esp.SkeletonLines = {}

        for i, bonePair in ipairs(BoneConnections) do
            local line = Instance.new("Frame")
            line.Size = UDim2.new(0, 1, 0, 1)
            line.BackgroundColor3 = ESPSettings.SkeletonColor
            line.BorderSizePixel = 0
            line.ZIndex = 7
            line.Parent = ScreenGui

            table.insert(esp.SkeletonLines, {
                Line = line,
                Bone1 = bonePair[1],
                Bone2 = bonePair[2],
            })
        end

        esp.Skeleton = true
        ESPObjects[player] = esp
    end

    return ESPObjects[player].SkeletonLines
end

local function updateSkeleton(player, character)
    local esp = ESPObjects[player]
    if not esp or not esp.SkeletonLines then return end

    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
    if not humanoidRootPart then return end

    for _, boneData in ipairs(esp.SkeletonLines) do
        local bone1 = character:FindFirstChild(boneData.Bone1)
        local bone2 = character:FindFirstChild(boneData.Bone2)

        if bone1 and bone2 then
            local pos1, onScreen1 = worldToScreen(bone1.Position)
            local pos2, onScreen2 = worldToScreen(bone2.Position)

            if onScreen1 and onScreen2 then
                local length = (pos1 - pos2).Magnitude
                local angle = math.deg(math.atan2(pos2.Y - pos1.Y, pos2.X - pos1.X))

                boneData.Line.Position = UDim2.new(0, pos1.X, 0, pos1.Y)
                boneData.Line.Size = UDim2.new(0, length, 0, ESPSettings.BoxThickness)
                boneData.Line.Rotation = angle
                boneData.Line.Visible = true
            else
                boneData.Line.Visible = false
            end
        end
    end
end

-- ═══════════════════════════════════════════════════════════
--  MAIN LOOP
-- ═══════════════════════════════════════════════════════════

RunService.RenderStepped:Connect(function()
    for _, player in ipairs(Players:GetPlayers()) do
        if player == LocalPlayer then continue end

        local character = getCharacter(player)
        if not character then
            cleanupESP(player)
            continue
        end

        local rootPart = getRootPart(character)
        if not rootPart then
            cleanupESP(player)
            continue
        end

        local screenPos, onScreen = worldToScreen(rootPart.Position)

        if onScreen then
            -- ── BOX ──
            if ESPSettings.BoxEnabled then
                local box, boxStroke = createBox(player, character)
                if box and boxStroke then
                    local humanoid = character:FindFirstChild("Humanoid")
                    local height = humanoid and humanoid.HipHeight or 3
                    local boxH = math.max(60, height * 22)
                    local boxW = boxH * 0.66

                    box.Position = UDim2.new(0, screenPos.X - boxW / 2, 0, screenPos.Y - boxH / 2)
                    box.Size = UDim2.new(0, boxW, 0, boxH)
                    box.Visible = true
                    boxStroke.Color = ESPSettings.BoxColor
                    boxStroke.Thickness = ESPSettings.BoxThickness
                end
            end

            -- ── TRACER ──
            if ESPSettings.TracerEnabled then
                local tracer = createTracer(player, character)
                if tracer then
                    local camera = workspace.CurrentCamera
                    local viewport = camera.ViewportSize
                    local origin = Vector2.new(viewport.X / 2, viewport.Y)

                    local dx = screenPos.X - origin.X
                    local dy = screenPos.Y - origin.Y
                    local length = math.sqrt(dx * dx + dy * dy)
                    local angle = math.deg(math.atan2(dy, dx))

                    tracer.Position = UDim2.new(0, origin.X, 0, origin.Y)
                    tracer.Size = UDim2.new(0, math.min(length, 500), 0, ESPSettings.TracerThickness)
                    tracer.Rotation = angle
                    tracer.BackgroundColor3 = ESPSettings.TracerColor
                    tracer.Visible = true
                end
            end

            -- ── NAME TAG ──
            if ESPSettings.NameEnabled then
                local nameTag, nameOutline = createNameTag(player, character)
                if nameTag and nameOutline then
                    nameTag.Position = UDim2.new(0, screenPos.X - 60, 0, screenPos.Y - 55)
                    nameTag.Text = player.DisplayName
                    nameTag.Visible = true
                    nameOutline.Position = UDim2.new(0, screenPos.X - 60, 0, screenPos.Y - 55)
                    nameOutline.Text = player.DisplayName
                    nameOutline.Visible = true
                end
            end

            -- ── HEALTH BAR ──
            if ESPSettings.HealthEnabled then
                local healthBar, healthFill = createHealthBar(player, character)
                if healthBar and healthFill then
                    local humanoid = character:FindFirstChild("Humanoid")
                    if humanoid then
                        local healthPercent = humanoid.Health / humanoid.MaxHealth
                        local humanoid = character:FindFirstChild("Humanoid")
                        local height = humanoid and humanoid.HipHeight or 3
                        local barH = math.max(60, height * 22)

                        healthBar.Position = UDim2.new(0, screenPos.X - 36, 0, screenPos.Y - barH / 2)
                        healthBar.Size = UDim2.new(0, 5, 0, barH)
                        healthBar.Visible = true

                        healthFill.Size = UDim2.new(1, 0, healthPercent, 0)
                        healthFill.Position = UDim2.new(0, 0, 1 - healthPercent, 0)

                        -- Cor baseada na vida
                        if healthPercent > 0.5 then
                            healthFill.BackgroundColor3 = Color3.fromRGB(0, 255, 80)
                        elseif healthPercent > 0.25 then
                            healthFill.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
                        else
                            healthFill.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
                        end
                    end
                end
            end

            -- ── DISTANCE ──
            if ESPSettings.DistanceEnabled then
                local distTag = createDistanceTag(player, character)
                if distTag then
                    local dist = (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                        and (LocalPlayer.Character.HumanoidRootPart.Position - rootPart.Position).Magnitude / 3) or 0
                    distTag.Position = UDim2.new(0, screenPos.X - 30, 0, screenPos.Y + 45)
                    distTag.Text = string.format("%.0fm", dist)
                    distTag.Visible = true
                end
            end

            -- ── SKELETON ──
            if ESPSettings.SkeletonEnabled then
                local skeletonLines = createSkeleton(player, character)
                if skeletonLines then
                    updateSkeleton(player, character)
                end
            end
        else
            -- Esconder quando fora da tela
            local esp = ESPObjects[player]
            if esp then
                if esp.Box then esp.Box.Visible = false end
                if esp.Tracer then esp.Tracer.Visible = false end
                if esp.NameTag then esp.NameTag.Visible = false end
                if esp.NameOutline then esp.NameOutline.Visible = false end
                if esp.HealthBar then esp.HealthBar.Visible = false end
                if esp.DistanceTag then esp.DistanceTag.Visible = false end
                if esp.SkeletonLines then
                    for _, lineData in ipairs(esp.SkeletonLines) do
                        lineData.Line.Visible = false
                    end
                end
            end
        end
    end
end)

-- ═══════════════════════════════════════════════════════════
--  LIMPEZA AO REMOVER JOGADORES
-- ═══════════════════════════════════════════════════════════
Players.PlayerRemoving:Connect(function(player)
    cleanupESP(player)
end)

-- ═══════════════════════════════════════════════════════════
--  MENSAGEM DE CONFIRMAÇÃO
-- ═══════════════════════════════════════════════════════════
print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
print("  🎮 Vobe Games ESP - Carregado com sucesso!")
print("  📌 Pressione [V] para abrir/fechar o menu")
print("  🎨 Paleta: Roxa moderna")
print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
