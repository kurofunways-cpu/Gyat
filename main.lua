-- GYAT HUB v0.93 | Tabbed HUD, scroll controls and editable order
local VERSION = "0.93"
local UPDATE_URL = "https://raw.githubusercontent.com/kurofunways-cpu/Gyat/main/main.lua"
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local previous = playerGui:FindFirstChild("GyatHub")
if previous then previous:Destroy() end

local alive = true
local enabled = false
local AIM_MODES = {"OFF", "Mobs", "Players", "Hybrid"}
local aimModeIndex = 1
local lastAimCharacter
local espEnabled = false
local ESP_MODES = {"OFF", "Mobs", "Players", "Hybrid"}
local espModeIndex = 1
local espEntries = {}
local ESP_LIMIT = 30
local nextEsp = 0
local connections = {}
local ranges = {75, 150, 300, 500, 1000, 1500, 2000}
local rangeIndex = 2
local target
local aimMotion = {manualUntil = 0, motionAt = -math.huge, sticks = {}, touches = {}}
local humanoids = {}
local nextSearch = 0
local nextStatus = 0
local RENDER_KEY = "GyatMobAim"
local ALIGN_KEY = "GyatMobAimFinal"
local WIDTH, HEIGHT, HEADER = 288, 390, 46
local expansionOn = false
local restoreExpansionPreference, clearHeadExpansion
local rearEnabled = false
local rearGui, restoreRearPreference, clearRearAlerts
local npcClipEnabled = false
local restoreNpcClipPreference, clearNpcClip

-- Store only validated UI preferences, never live targets or avatar properties.
-- File APIs are optional (executor-dependent); PlayerGui holds a session fallback.
local SETTINGS_FILE = "GyatHubSettings.json"
local SETTINGS_ATTRIBUTE = "GyatHubSettingsV1"
local settings = {
    schema = 1, range = 150, aimMode = "OFF", espMode = "OFF",
    speedMode = "Motion", speedBonus = 0, padCenter = false, minimized = false,
    headScale = 1, headMode = "Mobs", rearMode = "OFF", npcClip = false, jumpPlatform = false
}
local function finiteNumber(value)
    return type(value) == "number" and value == value and math.abs(value) < math.huge
end
local function decodeSettings(raw)
    if type(raw) ~= "string" or #raw > 8192 then return end
    local ok, value = pcall(function() return HttpService:JSONDecode(raw) end)
    if ok and type(value) == "table" and value.schema == 1 then return value end
end
local function loadSettings()
    local saved
    if type(readfile) == "function" then
        local ok, raw = pcall(readfile, SETTINGS_FILE)
        if ok then saved = decodeSettings(raw) end
    end
    -- Prefer the most recent in-session copy if a disk write failed.
    saved = decodeSettings(playerGui:GetAttribute(SETTINGS_ATTRIBUTE)) or saved
    if not saved then return end
    if type(saved.layout) == "table" then settings.layout = saved.layout end
    if table.find(ranges, saved.range) then settings.range = saved.range end
    if table.find(AIM_MODES, saved.aimMode) then settings.aimMode = saved.aimMode end
    if table.find(ESP_MODES, saved.espMode) then settings.espMode = saved.espMode end
    if table.find(ESP_MODES, saved.rearMode) then settings.rearMode = saved.rearMode end
    if type(saved.npcClip) == "boolean" then settings.npcClip = saved.npcClip end
    if type(saved.jumpPlatform) == "boolean" then settings.jumpPlatform = saved.jumpPlatform end
    if saved.speedMode == "Motion" or saved.speedMode == "WalkSpeed" then settings.speedMode = saved.speedMode end
    if finiteNumber(saved.speedBonus) then
        settings.speedBonus = math.round(math.clamp(saved.speedBonus, 0, 80) / 8) * 8
    end
    if type(saved.padCenter) == "boolean" then settings.padCenter = saved.padCenter end
    if finiteNumber(saved.headScale) then settings.headScale = math.round(math.clamp(saved.headScale, 1, 4) * 4) / 4 end
    if saved.headMode == "Mobs" or saved.headMode == "Players" or saved.headMode == "Hybrid" then settings.headMode = saved.headMode end
    if type(saved.minimized) == "boolean" then settings.minimized = saved.minimized end
    if finiteNumber(saved.x) and finiteNumber(saved.y) then
        settings.x = math.clamp(saved.x, 0, 100000)
        settings.y = math.clamp(saved.y, 0, 100000)
    end
end
local function saveSettings()
    local ok, raw = pcall(function() return HttpService:JSONEncode(settings) end)
    if not ok or #raw > 8192 then return "Falha ao salvar" end
    local session = pcall(function() playerGui:SetAttribute(SETTINGS_ATTRIBUTE, raw) end)
    if type(writefile) == "function" then
        local wrote, result = pcall(writefile, SETTINGS_FILE, raw)
        if wrote and result ~= false then return "Salvo no aparelho" end
    end
    return session and "Salvo só nesta sessão" or "Falha ao salvar"
end
loadSettings()
rangeIndex = table.find(ranges, settings.range) or 2

local gui = Instance.new("ScreenGui")
gui.Name = "GyatHub"
gui.ResetOnSpawn = false
gui.DisplayOrder = 20
gui.Parent = playerGui

-- Separate non-interactive viewport overlay so the FOV matches projection
-- coordinates regardless of the HUD's inset, position or minimized state.
local oldFov = playerGui:FindFirstChild("GyatHubFOV")
if oldFov then oldFov:Destroy() end
local fovGui = Instance.new("ScreenGui")
fovGui.Name = "GyatHubFOV"
fovGui.ResetOnSpawn = false
fovGui.DisplayOrder = 100
fovGui.Enabled = true
fovGui.IgnoreGuiInset = true
fovGui.ScreenInsets = Enum.ScreenInsets.None
fovGui.ClipToDeviceSafeArea = false
fovGui.Parent = playerGui
local fovCircle = Instance.new("Frame")
fovCircle.Name = "AimCircle"
fovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
fovCircle.BackgroundTransparency = 1
fovCircle.BorderSizePixel = 0
fovCircle.Active = false
fovCircle.Visible = false
fovCircle.Parent = fovGui
local fovCorner = Instance.new("UICorner")
fovCorner.CornerRadius = UDim.new(0.5, 0)
fovCorner.Parent = fovCircle
local fovStroke = Instance.new("UIStroke")
fovStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
fovStroke.Color = Color3.new(1, 1, 1)
fovStroke.Thickness = 2.5
fovStroke.Transparency = 0
fovStroke.Parent = fovCircle

local function fovRadius(viewport)
    return math.min(viewport.X, viewport.Y) * 0.15
end

local function updateFovCircle(camera)
    if not alive or not enabled or not camera then
        fovCircle.Visible = false
        return
    end
    local viewport = camera.ViewportSize
    local diameter = fovRadius(viewport) * 2
    fovCircle.Position = UDim2.fromOffset(viewport.X * 0.5, viewport.Y * 0.5)
    fovCircle.Size = UDim2.fromOffset(diameter, diameter)
    fovCircle.Visible = diameter > 0
end

-- Keep the visual overlay independent of rig validation and target scanning.
-- A missing character or rejected head hitbox must not hide the circle.
table.insert(connections, RunService.RenderStepped:Connect(function()
    if alive then updateFovCircle(workspace.CurrentCamera) end
end))

local frame = Instance.new("Frame")
frame.Name = "GyatWindow"
frame.Size = UDim2.fromOffset(WIDTH, HEIGHT)
frame.Position = settings.x and UDim2.fromOffset(settings.x, settings.y) or UDim2.new(1, -WIDTH - 12, 0.1, 0)
frame.BackgroundColor3 = Color3.fromRGB(15, 20, 30)
frame.BorderSizePixel = 0
frame.ClipsDescendants = true
frame.Parent = gui

local function round(item, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius)
    corner.Parent = item
end
round(frame, 15)

local minimized = settings.minimized
local padCenterEnabled = settings.padCenter
local close, status
local toggle, espButton, npcClipButton, rangeButton, speedMinus, speedReset, speedPlus, speedModeButton
local padCenterButton, flipScreenButton, rearButton, headModeButton, headSlider, jumpPlatformButton, update

-- Navigation and editing only change the presentation of existing controls.
do
    local rgb = Color3.fromRGB
    local accent, ink = rgb(91, 233, 201), rgb(8, 41, 38)
    local textColor, muted = rgb(239, 244, 251), rgb(157, 172, 194)
    local card, soft, selected = rgb(29, 38, 53), rgb(39, 51, 69), rgb(23, 62, 61)
    local width = WIDTH - 26
    local scale = Instance.new("UIScale")
    scale.Parent = frame
    local outline = Instance.new("UIStroke")
    outline.Color = rgb(62, 79, 99)
    outline.Transparency = 0.22
    outline.Parent = frame

    local function box(class, parent, x, y, w, h, color, radius)
        local b = Instance.new(class)
        b.Position = UDim2.fromOffset(x, y)
        b.Size = UDim2.fromOffset(w, h)
        b.BorderSizePixel = 0
        if color then b.BackgroundColor3 = color else b.BackgroundTransparency = 1 end
        if radius then round(b, radius) end
        b.Parent = parent
        return b
    end
    local function label(parent, text, x, y, w, h, size, tint)
        local t = box("TextLabel", parent, x, y, w, h)
        t.Text = text
        t.TextColor3 = tint or textColor
        t.TextSize = size or 12
        t.TextXAlignment = Enum.TextXAlignment.Left
        t.TextTruncate = Enum.TextTruncate.AtEnd
        t.Font = Enum.Font.GothamMedium
        return t
    end
    local function button(parent, text, x, y, w, h, color)
        local b = box("TextButton", parent, x, y, w, h, color or card, 9)
        b.Text = text
        b.Font = Enum.Font.GothamBold
        b.TextSize = 12
        b.TextColor3 = textColor
        b.TextTruncate = Enum.TextTruncate.AtEnd
        return b
    end
    local function line(parent, x, y, length, angle, tint)
        local bar = box("Frame", parent, x, y, length, 2, tint, 1)
        bar.Rotation = angle
        return bar
    end
    local function chevron(parent, direction, tint, double)
        local cx, cy = parent.Size.X.Offset / 2, parent.Size.Y.Offset / 2 - 1
        local strokes = {}
        for _, offset in ipairs(double and {-3, 3} or {0}) do
            table.insert(strokes, line(parent, cx - 7, cy + offset, 9, direction * 42, tint))
            table.insert(strokes, line(parent, cx - 1, cy + offset, 9, -direction * 42, tint))
        end
        return function(color)
            for _, stroke in ipairs(strokes) do stroke.BackgroundColor3 = color end
        end
    end

    local title = box("Frame", frame, 0, 0, 126, HEADER)
    title.Name = "DragHandle"
    title.Active = true
    for i = 0, 2 do
        local mark = box("Frame", title, 13 + 6 * i, 16 - i * 2, 4, 14 + i * 2, accent, 2)
        mark.Rotation = 16
    end
    label(title, "GYAT", 39, 0, 49, HEADER, 16).Font = Enum.Font.GothamBlack
    label(title, "v" .. VERSION, 89, 1, 37, HEADER, 11, muted)
    local organize = button(frame, "Organizar", 128, 8, 78, 30, selected)
    local minimize = button(frame, "", 212, 8, 30, 30)
    line(minimize, 9, 14, 12, 0, textColor)
    local plus = line(minimize, 9, 14, 12, 90, textColor)
    close = button(frame, "", 248, 8, 30, 30)
    close.Name, minimize.Name = "Close", "Minimize"
    line(close, 8, 14, 14, 45, rgb(255, 160, 163))
    line(close, 8, 14, 14, -45, rgb(255, 160, 163))

    local panel = box("Frame", frame, 0, HEADER, WIDTH, HEIGHT - HEADER)
    panel.Name = "Menu"
    local nav = box("Frame", panel, 10, 0, WIDTH - 20, 34)
    local list = box("ScrollingFrame", panel, 10, 42, WIDTH - 20, 0)
    list.Name = "Items"
    list.Active = true
    list.ClipsDescendants = true
    list.ScrollingEnabled = true
    list.ScrollingDirection = Enum.ScrollingDirection.Y
    list.ElasticBehavior = Enum.ElasticBehavior.Never
    list.ScrollBarThickness = 4
    list.ScrollBarImageColor3 = accent
    list.ScrollBarImageTransparency = 0.22
    list.CanvasSize = UDim2.fromOffset(0, 0)
    local function control(text)
        return button(list, text, 0, 0, width, 38)
    end
    toggle = control("Aimbot: OFF")
    espButton = control("ESP: OFF")
    npcClipButton = control("NPC Clip: OFF")
    rangeButton = control(string.format("Range: %d studs", ranges[rangeIndex]))
    speedMinus = control("-")
    speedReset = control("Velocidade normal")
    speedPlus = control("+")
    speedModeButton = control("Speed mode: Motion")
    padCenterButton = control(padCenterEnabled and "Pad Center: ON" or "Pad Center: OFF")
    padCenterButton.TextSize = 11
    padCenterButton.TextWrapped = true
    flipScreenButton = control("Flip Screen")
    rearButton = control("Atrás: OFF")
    headModeButton = control("Head: Mobs 1.00x")
    headSlider = control("")
    headSlider.AutoButtonColor = false
    headSlider.Active = true
    jumpPlatformButton = control("Plataforma: OFF")
    update = control("Update Script")
    update.TextWrapped = true

    -- Stable IDs survive renaming. Related controls always travel as a unit.
    local items = {
        {id = "aim", label = "Aimbot", home = 1, controls = {toggle}},
        {id = "esp", label = "ESP", home = 1, controls = {espButton}},
        {id = "range", label = "Alcance", home = 1, controls = {rangeButton}},
        {id = "rear", label = "Alerta atrás", home = 1, controls = {rearButton}},
        {id = "head", label = "Cabeça", home = 1, controls = {headModeButton, headSlider}},
        {id = "speed", label = "Velocidade", home = 2, controls = {speedMinus, speedReset, speedPlus}},
        {id = "speedMode", label = "Modo de velocidade", home = 2, controls = {speedModeButton}},
        {id = "npcClip", label = "NPC Clip", home = 2, controls = {npcClipButton}},
        {id = "platform", label = "Plataforma", home = 2, controls = {jumpPlatformButton}},
        {id = "pad", label = "Pad Center", home = 3, controls = {padCenterButton}},
        {id = "flip", label = "Inverter tela", home = 3, controls = {flipScreenButton}},
        {id = "update", label = "Update Script", home = 3, controls = {update}},
    }

    local byId = {}
    for _, item in ipairs(items) do byId[item.id] = item end

    local function cleanName(value)
        if type(value) ~= "string" or #value > 80 or value:find("%c") then return end
        local name = value:gsub("%s+", " "):match("^%s*(.-)%s*$")
        local length = utf8.len(name)
        if length and length > 0 and length <= 16 then return name end
    end
    local function restoreLayout(saved)
        local names, used = {}, {}
        if type(saved) ~= "table" then saved = {} end
        if type(saved.names) == "table" and #saved.names >= 1 and #saved.names <= 8 then
            for i = 1, #saved.names do
                local name = cleanName(saved.names[i])
                if not name or used[name:lower()] then names = {} break end
                names[i], used[name:lower()] = name, true
            end
        end
        if #names == 0 then
            names, saved = {"Combate", "Movimento", "Tela"}, {}
        end
        local function valid(i)
            return finiteNumber(i) and i % 1 == 0 and i >= 1 and i <= #names
        end
        local layout = {names = names, active = valid(saved.active) and saved.active or 1, items = {}, order = {}}
        local mapping = type(saved.items) == "table" and saved.items or {}
        for _, item in ipairs(items) do
            local index = mapping[item.id]
            layout.items[item.id] = valid(index) and index or math.min(item.home, #names)
        end
        -- Keep a complete permutation even after an old or partial save.
        local seen = {}
        local function append(id)
            if type(id) == "string" and byId[id] and not seen[id] then
                table.insert(layout.order, id)
                seen[id] = true
            end
        end
        if type(saved.order) == "table" then
            for _, id in ipairs(saved.order) do append(id) end
        end
        for _, item in ipairs(items) do append(item.id) end
        return layout
    end
    local layout = restoreLayout(settings.layout)
    settings.layout = layout

    -- Keep live state separate from the item name. Each original button
    -- remains the tap target, including after a move to a different tab.
    local modes = {OFF = "Desligado", ON = "Ligado", Players = "Jogadores", Mobs = "NPCs", Hybrid = "Todos"}
    local function decorate(item)
        local b = item.controls[1]
        b.Name = item.id
        if item.id == "speed" or item.id == "update" then return end
        b.TextTransparency = 1
        local name = label(b, item.label, 12, 0, 130, 38, 13)
        local value = label(b, "", width - 122, 7, 110, 24, 11)
        value.TextXAlignment = Enum.TextXAlignment.Right
        value.Font = Enum.Font.GothamBold
        local function refresh()
            local raw = b.Text
            local sample = raw:match("^.-: (.*)") or raw
            local off = sample == "OFF"
            local binary = off or sample == "ON"
            local chip = binary or modes[sample] ~= nil
            value.Text = modes[sample] or sample
            value.TextColor3 = off and muted or accent
            value.BackgroundTransparency = chip and 0 or 1
            value.BackgroundColor3 = off and soft or selected
            value.TextXAlignment = chip and Enum.TextXAlignment.Center or Enum.TextXAlignment.Right
            local w = chip and 87 or 117
            if item.id == "head" then
                local mode, amount = sample:match("^(%S+) (.+)$")
                if mode then value.Text = (modes[mode] or mode) .. "  " .. amount end
            elseif item.id == "pad" and sample:find("|", 1, true) then
                w = 166
                value.TextSize = 10
                value.TextWrapped = true
            elseif item.id == "speedMode" then
                name.Text = "Modo"
                w = 170
            elseif item.id == "flip" then
                value.Text = raw == "Flip Screen" and "Girar" or "Falhou"
            elseif item.id == "npcClip" and raw == "Clip error" then
                value.Text = "Erro"
            end
            value.Position = UDim2.fromOffset(width - w - 11, 7)
            value.Size = UDim2.fromOffset(w, 24)
            name.Size = UDim2.fromOffset(width - w - 29, 38)
        end
        round(value, 7)
        b:GetPropertyChangedSignal("Text"):Connect(refresh)
        refresh()
    end
    for _, item in ipairs(items) do decorate(item) end
    speedMinus.TextSize, speedPlus.TextSize = 19, 19
    speedMinus.TextColor3, speedPlus.TextColor3 = accent, accent
    update.BackgroundColor3, update.TextColor3 = selected, accent

    local footer = box("Frame", panel, 10, 0, WIDTH - 20, 36)
    footer.Name = "Footer"
    local indicator = box("Frame", footer, 4, 15, 6, 6, accent, 3)
    status = label(footer, "Pronto", 17, 0, 164, 36, 11, muted)
    status.TextWrapped = true
    local hint = label(footer, "", 3, 0, 181, 36, 11, muted)
    hint.Name, hint.TextWrapped = "Notice", true
    local save = button(footer, "Salvar", 0, 0, 89, 36, accent)
    save.TextColor3 = ink
    local github = button(footer, "GitHub", 95, 0, 89, 36, soft)
    local up = button(footer, "", 192, 0, 36, 36, selected)
    local down = button(footer, "", 232, 0, 36, 36, selected)
    up.Name, down.Name = "ScrollUp", "ScrollDown"
    local paintUp = chevron(up, -1, muted, true)
    local paintDown = chevron(down, 1, muted, true)
    local editing, page, moving = false, "items", nil
    local serial, feedback = 0, 0
    local extent, viewport, windowHeight = 0, 0, HEIGHT
    local positions, viewKey = {}, nil
    local render

    -- Native touch / wheel scrolling and two independent page buttons.
    local function scrollLimit()
        return math.max(0, extent - viewport)
    end
    local function scrollIndicators()
        local limit, y = scrollLimit(), list.CanvasPosition.Y
        up.Visible, down.Visible = limit > 0, limit > 0
        paintUp(y > 0.5 and accent or rgb(78, 93, 113))
        paintDown(y < limit - 0.5 and accent or rgb(78, 93, 113))
        local space = limit > 0 and 180 or WIDTH - 28
        hint.Size = UDim2.fromOffset(space, 36)
        status.Size = UDim2.fromOffset(space - 14, 36)
        local half = limit > 0 and 89 or 131
        save.Size = UDim2.fromOffset(half, 36)
        github.Size = save.Size
        github.Position = UDim2.fromOffset(half + 6, 0)
    end
    local function scrollTo(y)
        list.CanvasPosition = Vector2.new(0, math.clamp(y, 0, scrollLimit()))
        scrollIndicators()
    end
    list:GetPropertyChangedSignal("CanvasPosition"):Connect(scrollIndicators)
    local function step(direction)
        local dy = math.max(38, viewport - 40)
        scrollTo(list.CanvasPosition.Y + direction * dy)
    end
    up.Activated:Connect(function() step(-1) end)
    down.Activated:Connect(function() step(1) end)
    local function showNotice(message)
        feedback = feedback + 1
        local token = feedback
        save.TextSize = 10
        save.Text = message == "Salvo no aparelho" and "Salvo" or (message == "Salvo só nesta sessão" and "Só na sessão" or "Falha ao salvar")
        task.delay(1.6, function()
            if alive and token == feedback then save.Text, save.TextSize = "Salvar", 12 end
        end)
    end

    local function clampPosition(x, y)
        local size = gui.AbsoluteSize
        if size.X <= 0 or size.Y <= 0 then return end
        local w, h = frame.Size.X.Offset * scale.Scale, frame.Size.Y.Offset * scale.Scale
        frame.Position = UDim2.fromOffset(
            math.clamp(x, 0, math.max(0, size.X - w)),
            math.clamp(y, 0, math.max(0, size.Y - h))
        )
    end
    local function resize()
        local size = gui.AbsoluteSize
        local dy = list.CanvasPosition.Y
        scale.Scale = 1
        if size.X > 0 and size.Y > 0 then
            scale.Scale = math.max(0.1, math.min(1, (size.X - 8) / WIDTH, (size.Y - 8) / 224))
            windowHeight = math.clamp(math.floor(size.Y * 0.84 / scale.Scale), 224, HEIGHT)
        end
        windowHeight = math.min(windowHeight, math.max(224, extent + HEADER + 92))
        local w = minimized and 202 or WIDTH
        frame.Size = UDim2.fromOffset(w, minimized and HEADER or windowHeight)
        panel.Size = UDim2.fromOffset(WIDTH, windowHeight - HEADER)
        panel.Visible, organize.Visible = not minimized, not minimized
        minimize.Position = UDim2.fromOffset(w - 76, 8)
        close.Position = UDim2.fromOffset(w - 40, 8)
        plus.Visible = minimized
        viewport = windowHeight - HEADER - 92
        list.Size = UDim2.fromOffset(WIDTH - 20, viewport)
        footer.Position = UDim2.fromOffset(10, windowHeight - HEADER - 44)
        scrollTo(dy)
        local p = frame.AbsolutePosition - gui.AbsolutePosition
        clampPosition(p.X, p.Y)
    end
    local function saveHudPosition()
        local p = frame.Position
        if p.X.Scale == 0 and p.Y.Scale == 0 then
            settings.x, settings.y = p.X.Offset, p.Y.Offset
        end
        settings.minimized = minimized
        return saveSettings()
    end
    minimize.Activated:Connect(function()
        minimized = not minimized
        resize()
        saveHudPosition()
    end)
    local dragInput, dragStart, startPosition
    title.InputBegan:Connect(function(input)
        if dragInput then return end
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragInput = input
            dragStart = input.Position
            startPosition = frame.AbsolutePosition - gui.AbsolutePosition
        end
    end)
    table.insert(connections, UserInputService.InputChanged:Connect(function(input)
        if not dragInput then return end
        if input == dragInput or (dragInput.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement) then
            local delta = input.Position - dragStart
            clampPosition(startPosition.X + delta.X, startPosition.Y + delta.Y)
        end
    end))
    table.insert(connections, UserInputService.InputEnded:Connect(function(input)
        if input == dragInput then
            dragInput = nil
            saveHudPosition()
        end
    end))
    table.insert(connections, UserInputService.WindowFocusReleased:Connect(function()
        if dragInput then
            dragInput = nil
            saveHudPosition()
        end
    end))
    table.insert(connections, gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize))
    resize()

    -- Only temporary editor widgets are recreated. The original buttons keep
    -- their handlers and live text even while another category is displayed.
    local temporary, y, focusTop, focusBottom = {}, 0, nil, nil
    local function place(widget, x, w, h)
        widget.Position = UDim2.fromOffset(x, y)
        widget.Size = UDim2.fromOffset(w, h)
        widget.Visible = true
    end
    local function action(text, run, x, w, keepRow)
        local b = control(text)
        table.insert(temporary, b)
        place(b, x or 0, w or width, 36)
        b.Activated:Connect(run)
        if not keepRow then y = y + 42 end
        return b
    end
    local function note(text, height)
        local label = label(list, text, 0, y, width, height, 12, muted)
        label.TextWrapped = true
        label.TextXAlignment = Enum.TextXAlignment.Center
        table.insert(temporary, label)
        place(label, 0, width, height)
        y = y + height + 6
    end
    local function field(text, placeholder)
        local box = Instance.new("TextBox")
        table.insert(temporary, box)
        box.BackgroundColor3 = soft
        box.TextColor3 = Color3.new(1, 1, 1)
        box.PlaceholderColor3 = Color3.fromRGB(175, 187, 210)
        box.Font = Enum.Font.Gotham
        box.TextSize = 13
        box.ClearTextOnFocus = false
        box.MultiLine = false
        box.Text = text
        box.PlaceholderText = placeholder
        box.ClipsDescendants = true
        box.Parent = list
        round(box, 7)
        place(box, 0, width, 36)
        y = y + 42
        return box
    end
    local function home(focus)
        page, moving = "items", nil
        render(focus)
    end
    local function selectCategory(index)
        layout.active = index
        saveSettings()
        home()
    end
    local function drawTabs()
        local function tab(text, x, w, run)
            local b = button(nav, text, x, 0, w, 34)
            table.insert(temporary, b)
            b.TextSize = 11
            b.Activated:Connect(run)
            return b
        end
        if page ~= "items" then
            local titles = {
                pick = moving and ("Mover " .. moving.label) or "Categorias",
                rename = "Renomear categoria", add = "Nova categoria", github = "Enviar ao GitHub",
            }
            tab("‹  Voltar", 0, 68, function() home() end).TextColor3 = accent
            local heading = label(nav, titles[page], 80, 0, 188, 34, 13)
            heading.Font = Enum.Font.GothamBold
            table.insert(temporary, heading)
            return
        end
        local count = math.min(3, #layout.names)
        local first = math.max(1, math.min(#layout.names - count + 1, 1 + 3 * math.floor((layout.active - 1) / 3)))
        local w = math.floor((230 - (count - 1) * 4) / count)
        for index = first, first + count - 1 do
            local b = tab(layout.names[index], (index - first) * (w + 4), w, function() selectCategory(index) end)
            b.Name = "Tab" .. index
            if index == layout.active then
                b.BackgroundColor3, b.TextColor3 = accent, ink
            else
                b.TextColor3 = muted
            end
        end
        local menu = tab("", 234, 34, function() page = "pick" render() end)
        menu.Name = "AllCategories"
        for i = 0, 2 do
            line(menu, 10, 11 + i * 5, 14, 0, textColor)
        end
    end

    local function orderRow(key, name, onTap, onStep, first, last, focus, isItem)
        local focused = focus == key
        if focused then focusTop, focusBottom = y, y + 36 end
        local target = action(name, onTap, 0, width - 84, true)
        target.Name = "Choose_" .. key
        target.TextTransparency = 1
        if focused then target.BackgroundColor3 = selected end
        label(target, name, 10, 0, isItem and 116 or 157, 36, 12)
        if isItem then
            label(target, "Mover", 128, 0, 46, 36, 11, accent).Font = Enum.Font.GothamBold
        end
        local function arrow(direction, disabled, x)
            local b = action("", function()
                if not disabled then onStep(direction) end
            end, x, 36, true)
            b.Name = (direction < 0 and "Up_" or "Down_") .. key
            b.AutoButtonColor = not disabled
            b.Selectable = not disabled
            chevron(b, direction, disabled and rgb(78, 93, 113) or accent)
        end
        arrow(-1, first, width - 78)
        arrow(1, last, width - 36)
        y = y + 42
    end

    local function swapCategories(index, direction)
        local other = index + direction
        if not layout.names[other] then return end
        local function swap(n)
            if n == index then return other end
            if n == other then return index end
            return n
        end
        layout.names[index], layout.names[other] = layout.names[other], layout.names[index]
        for id, n in pairs(layout.items) do layout.items[id] = swap(n) end
        layout.active = swap(layout.active)
        saveSettings()
        render("Category" .. other)
    end
    local function drawPicker(focus)
        for index, name in ipairs(layout.names) do
            if moving then
                if index ~= layout.active then
                    action(name, function()
                        local id = moving.id
                        table.remove(layout.order, table.find(layout.order, id))
                        table.insert(layout.order, id)
                        layout.items[id], layout.active = index, index
                        saveSettings()
                        home(id)
                    end)
                end
            elseif editing then
                orderRow("Category" .. index, name, function() selectCategory(index) end,
                    function(direction) swapCategories(index, direction) end,
                    index == 1, index == #layout.names, focus, false)
            else
                local b = action(name, function() selectCategory(index) end)
                if index == layout.active then b.BackgroundColor3, b.TextColor3 = selected, accent end
            end
        end
        if moving and #layout.names == 1 then
            note("Crie outra categoria antes de mover este item.", 46)
        end
    end

    local function drawName()
        local adding = page == "add"
        local input = field(adding and "" or layout.names[layout.active], "Nome da categoria")
        local function applyName()
            if not alive or not input.Parent then return end
            local name = cleanName(input.Text)
            if not name then hint.Text = "Use de 1 a 16 caracteres." return end
            for i, existing in ipairs(layout.names) do
                if (adding or i ~= layout.active) and name:lower() == existing:lower() then
                    hint.Text = "Esse nome já está em uso."
                    return
                end
            end
            if adding then layout.active = #layout.names + 1 end
            layout.names[layout.active] = name
            saveSettings()
            home()
        end
        input.FocusLost:Connect(function(enter) if enter then applyName() end end)
        local confirm = action(adding and "Criar categoria" or "Salvar nome", applyName)
        confirm.BackgroundColor3, confirm.TextColor3 = accent, ink
        action("Cancelar", function() home() end)
    end

    local function drawItems(focus)
        if editing then
            local canAdd = #layout.names < 8
            action("Renomear", function() page = "rename" render() end, 0, canAdd and 128 or width, canAdd).TextColor3 = accent
            if canAdd then
                action("+ Categoria", function() page = "add" render() end, 134, 128).TextColor3 = accent
            end
        end
        local visible = {}
        for index, id in ipairs(layout.order) do
            if layout.items[id] == layout.active then table.insert(visible, index) end
        end
        for row, index in ipairs(visible) do
            local item = byId[layout.order[index]]
            local parts = item.controls
            if editing then
                orderRow(item.id, item.label, function()
                    moving, page = item, "pick"
                    render()
                end, function(direction)
                    -- Swap neighbours in this tab, skipping entries from other tabs.
                    local other = visible[row + direction]
                    if not other then return end
                    layout.order[index], layout.order[other] = layout.order[other], layout.order[index]
                    saveSettings()
                    render(item.id)
                end, row == 1, row == #visible, focus, true)
            elseif item.id == "speed" then
                place(parts[1], 0, 41, 38)
                place(parts[2], 47, width - 94, 38)
                place(parts[3], width - 41, 41, 38)
                y = y + 44
            else
                for _, part in ipairs(parts) do
                    local h = part == headSlider and 26 or 38
                    place(part, 0, width, h)
                    y = y + h + 6
                end
            end
        end
        if #visible == 0 then
            note("Categoria vazia. Em Organizar, toque em Mover no item que deseja trazer para cá.", 58)
            if editing and #layout.names > 1 then
                action("Excluir categoria vazia", function()
                    local removed = layout.active
                    table.remove(layout.names, removed)
                    for key, index in pairs(layout.items) do
                        if index > removed then layout.items[key] = index - 1 end
                    end
                    layout.active = math.min(removed, #layout.names)
                    saveSettings()
                    home()
                end).TextColor3 = rgb(255, 160, 163)
            end
        end
    end

    -- Public backups go through GitHub's signed-in file editor. The HUD
    -- never asks for an access token and never executes a backup as code.
    local backup
    local function drawGitHub()
        local snapshot = {}
        for _, key in ipairs({"schema", "layout", "aimMode", "espMode", "range", "rearMode",
            "speedMode", "speedBonus", "padCenter", "headScale", "headMode", "npcClip", "jumpPlatform"}) do
            snapshot[key] = settings[key]
        end
        local raw = HttpService:JSONEncode(snapshot)
        if not backup or raw ~= backup.raw then
            local file = "hud-" .. os.date("!%Y%m%d-%H%M%S") .. "-" .. HttpService:GenerateGUID(false):sub(1, 8) .. ".json"
            local repo = "kurofunways-cpu/Gyat"
            backup = {
                raw = raw,
                url = "https://github.com/" .. repo .. "/new/main/configs?filename=" .. file
                    .. "&value=" .. HttpService:UrlEncode(raw),
                source = "https://raw.githubusercontent.com/" .. repo .. "/main/configs/" .. file,
            }
        end
        local data, view = backup, serial
        note("Arquivo público em Gyat/configs.\nRevise no GitHub e toque em\nCommit changes.", 48)
        local preview
        local function copy(text, message)
            preview.Text = text
            if type(setclipboard) == "function" then
                local ok, result = pcall(setclipboard, text)
                if ok and result ~= false then hint.Text = message return end
            end
            hint.Text = "Selecione e copie o texto do campo."
            preview:CaptureFocus()
            preview.CursorPosition = #text + 1
            preview.SelectionStart = 1
        end
        local open = action("Abrir GitHub", function()
            local opened, result = pcall(function()
                return game:GetService("GuiService"):OpenBrowserWindow(data.url)
            end)
            if not alive or view ~= serial then return end
            if opened and result ~= false then
                hint.Text = "Confirme no GitHub. Se não abrir, copie o link."
            else
                copy(data.url, "Link copiado. Abra no navegador.")
            end
        end)
        open.BackgroundColor3, open.TextColor3 = accent, ink
        action("Copiar link", function()
            copy(data.url, "Link copiado. Abra no navegador.")
        end, 0, 128, true)
        action("Copiar JSON", function()
            copy(data.raw, "Cole no editor se o GitHub abrir em branco.")
        end, 134, width - 134)
        preview = field(data.url, "")
        preview.TextSize = 10
        preview.TextXAlignment = Enum.TextXAlignment.Left
        local checking = false
        action("Verificar envio", function()
            if checking then return end
            checking = true
            hint.Text = "Consultando o GitHub..."
            local ok, response = pcall(function()
                return game:HttpGet(data.source .. "?v=" .. HttpService:GenerateGUID(false), true)
            end)
            checking = false
            if not alive or view ~= serial then return end
            if not ok or type(response) ~= "string" then
                hint.Text = "Envio não confirmado. Confira o commit e tente de novo."
            elseif response:match("^%s*(.-)%s*$") == data.raw then
                hint.Text = "Publicação confirmada no GitHub."
            else
                hint.Text = "O conteúdo publicado difere desta cópia."
            end
        end)
    end

    render = function(focus)
        if viewKey then positions[viewKey] = list.CanvasPosition.Y end
        local main = page == "items"
        if main then
            viewKey = (editing and "edit/" or "tab/") .. layout.names[layout.active]
        else
            viewKey = moving and "destination" or page
        end
        serial, feedback = serial + 1, feedback + 1
        for _, widget in ipairs(temporary) do widget:Destroy() end
        temporary, y, focusTop, focusBottom = {}, 0, nil, nil
        for _, item in ipairs(items) do
            for _, widget in ipairs(item.controls) do widget.Visible = false end
        end
        organize.Text = editing and "Pronto" or "Organizar"
        organize.BackgroundColor3 = editing and accent or selected
        organize.TextColor3 = editing and ink or accent
        status.Visible = main and not editing
        indicator.Visible = status.Visible
        save.Text, save.TextSize = "Salvar", 12
        hint.Visible = not main
        save.Visible, github.Visible = main and editing, main and editing
        drawTabs()
        if page == "pick" then
            hint.Text = moving and "Escolha o destino." or (editing and "Use as setas para ordenar as abas." or "Escolha uma categoria.")
            drawPicker(focus)
        elseif page == "add" or page == "rename" then
            hint.Text = "Use um nome único de até 16 caracteres."
            drawName()
        elseif page == "github" then
            hint.Text = "Editor vazio? Use Copiar JSON."
            drawGitHub()
        else
            drawItems(focus)
        end
        extent = math.max(0, y - 6)
        list.CanvasSize = UDim2.fromOffset(0, extent)
        resize()
        local top = positions[viewKey] or 0
        if focusTop then
            top = math.clamp(top, focusBottom - viewport, focusTop)
        end
        scrollTo(top)
    end

    organize.Activated:Connect(function()
        editing = not editing
        home()
    end)
    save.Activated:Connect(function() showNotice(saveHudPosition()) end)
    github.Activated:Connect(function()
        saveHudPosition()
        page = "github"
        render()
    end)
    render()
    task.defer(function() if alive then resize() end end)
end

-- Mixed-input workaround: request the native centered cursor after switching
-- from touch to a physical gamepad. Do not synthesize touch or fire events.
local padGuiService = game:GetService("GuiService")
local padCursorSession = false
local padPreviousBehavior
local padChangedBehavior = false
local activeTouches = {}

local function isGamepadInput(inputType)
    return inputType.Name:match("^Gamepad%d+$") ~= nil
end

local function releasePadCenter()
    if padChangedBehavior and UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
        UserInputService.MouseBehavior = padPreviousBehavior
    end
    padCursorSession = false
    padChangedBehavior = false
    padPreviousBehavior = nil
end

local function requestPadCenter()
    if not alive or not padCenterEnabled or not UserInputService.TouchEnabled
        or not UserInputService.GamepadEnabled or next(activeTouches) ~= nil
        or padGuiService.MenuIsOpen or padGuiService.SelectedObject
        or UserInputService:GetFocusedTextBox() then
        releasePadCenter()
        return
    end
    -- Apply once per input session. Do not fight the game's camera every frame.
    if padCursorSession then return end
    padCursorSession = true
    padPreviousBehavior = UserInputService.MouseBehavior
    if padPreviousBehavior ~= Enum.MouseBehavior.LockCenter then
        local ok = pcall(function()
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        end)
        padChangedBehavior = ok
    end
end

padCenterButton.Activated:Connect(function()
    padCenterEnabled = not padCenterEnabled
    settings.padCenter = padCenterEnabled
    saveSettings()
    padCenterButton.Text = padCenterEnabled and "Pad Center: ON" or "Pad Center: OFF"
    if not padCenterEnabled then
        releasePadCenter()
    elseif isGamepadInput(UserInputService:GetLastInputType()) then
        requestPadCenter()
    end
end)

table.insert(connections, UserInputService.InputBegan:Connect(function(input)
    local kind = input.UserInputType
    if kind == Enum.UserInputType.Touch then
        activeTouches[input] = true
        releasePadCenter()
    elseif isGamepadInput(kind) then
        requestPadCenter()
    elseif kind == Enum.UserInputType.Keyboard or kind == Enum.UserInputType.MouseButton1
        or kind == Enum.UserInputType.MouseButton2 or kind == Enum.UserInputType.MouseButton3 then
        releasePadCenter()
    end
end))
table.insert(connections, UserInputService.InputChanged:Connect(function(input)
    if isGamepadInput(input.UserInputType) and input.Position.Magnitude > 0.25 then
        requestPadCenter()
    end
end))
table.insert(connections, UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then activeTouches[input] = nil end
end))
table.insert(connections, UserInputService.GamepadDisconnected:Connect(releasePadCenter))
table.insert(connections, UserInputService.TextBoxFocused:Connect(releasePadCenter))
table.insert(connections, padGuiService.MenuOpened:Connect(releasePadCenter))
table.insert(connections, padGuiService:GetPropertyChangedSignal("SelectedObject"):Connect(function()
    if padGuiService.SelectedObject then releasePadCenter() end
end))
table.insert(connections, UserInputService.WindowFocusReleased:Connect(function()
    table.clear(activeTouches)
    releasePadCenter()
end))
table.insert(connections, player.CharacterRemoving:Connect(function()
    table.clear(activeTouches)
    releasePadCenter()
end))

-- Keep manual camera input distinct from locomotion. A left-side touch or
-- Thumbstick1 is not treated as an intentional camera turn.
do
    local function markManual()
        aimMotion.manualUntil = os.clock() + 0.25
    end
    table.insert(connections, UserInputService.InputBegan:Connect(function(input, processed)
        if input.UserInputType == Enum.UserInputType.Touch and not processed then
            local camera = workspace.CurrentCamera
            if camera and input.Position.X > camera.ViewportSize.X * 0.5 then
                aimMotion.touches[input] = true
            end
        end
    end))
    table.insert(connections, UserInputService.InputChanged:Connect(function(input, processed)
        local kind = input.UserInputType
        if input.KeyCode == Enum.KeyCode.Thumbstick2 and isGamepadInput(kind) then
            local magnitude = Vector2.new(input.Position.X, input.Position.Y).Magnitude
            if magnitude > 0.28 then
                aimMotion.sticks[kind] = true
                markManual()
            else
                aimMotion.sticks[kind] = nil
            end
        elseif kind == Enum.UserInputType.Touch and aimMotion.touches[input] then
            if Vector2.new(input.Delta.X, input.Delta.Y).Magnitude > 2 then markManual() end
        elseif kind == Enum.UserInputType.MouseMovement and not processed
            and (UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
                or (not UserInputService.TouchEnabled and UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter)) then
            if Vector2.new(input.Delta.X, input.Delta.Y).Magnitude > 2 then markManual() end
        end
    end))
    table.insert(connections, UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then aimMotion.touches[input] = nil end
        if input.KeyCode == Enum.KeyCode.Thumbstick2 then aimMotion.sticks[input.UserInputType] = nil end
    end))
    table.insert(connections, UserInputService.GamepadDisconnected:Connect(function(kind)
        aimMotion.sticks[kind] = nil
    end))
    table.insert(connections, UserInputService.WindowFocusReleased:Connect(function()
        table.clear(aimMotion.sticks)
        table.clear(aimMotion.touches)
        aimMotion.manualUntil = os.clock() + 0.25
    end))
end

-- Read-only diagnostic: compare the legacy mouse ray with the camera center.
-- On touch hardware GetMouseLocation may be undefined, so show the ray
-- deviation separately. Neither measurement proves how the weapon fires.
local diagnosticMouse = player:GetMouse()
local nextPadSample = 0
table.insert(connections, RunService.Heartbeat:Connect(function()
    if not alive or os.clock() < nextPadSample then return end
    nextPadSample = os.clock() + 0.25
    local prefix = padCenterEnabled and "Pad Center: ON" or "Pad Center: OFF"
    local camera = workspace.CurrentCamera
    if not camera or not UserInputService.GamepadEnabled or next(activeTouches) ~= nil
        or not isGamepadInput(UserInputService:GetLastInputType()) then
        padCenterButton.Text = prefix
        return
    end
    local lock = UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter and "Lock" or "Free"
    local ok, angle, pixels = pcall(function()
        local direction = diagnosticMouse.UnitRay.Direction
        local deviation = math.deg(math.acos(math.clamp(direction.Unit:Dot(camera.CFrame.LookVector), -1, 1)))
        local offset = (UserInputService:GetMouseLocation() - camera.ViewportSize * 0.5).Magnitude
        return deviation, offset
    end)
    if ok then
        padCenterButton.Text = string.format("%s | %s\nRay: %.1f° | Pos: %.0fpx", prefix, lock, angle, pixels)
    else
        padCenterButton.Text = prefix .. " | " .. lock .. "\nRay unavailable"
    end
end))

-- WalkSpeed controls: add steps to the character's original speed.
-- Retry transient resets a few times, but do not continuously override the game.
local speedBonus = settings.speedBonus
local speedMode = settings.speedMode
local removingCharacter
local measuredSpeed = 0
local measuredRoot, measuredPosition, measuredAt
local SPEED_STEP = 8
local MAX_SPEED_BONUS = 80
local SPEED_RETRIES = 3
local speedHumanoid
local originalSpeed
local appliedSpeed
local retriesLeft = SPEED_RETRIES

local function restoreSpeed()
    if speedHumanoid and speedHumanoid.Parent and originalSpeed ~= nil
        and appliedSpeed ~= nil and speedHumanoid.WalkSpeed == appliedSpeed then
        speedHumanoid.WalkSpeed = originalSpeed
    end
    speedHumanoid = nil
    originalSpeed = nil
    appliedSpeed = nil
    retriesLeft = SPEED_RETRIES
    measuredRoot, measuredPosition, measuredAt = nil, nil, nil
    measuredSpeed = 0
end

local function currentHumanoid()
    local character = player.Character
    if not character or character == removingCharacter or not character:IsDescendantOf(workspace) then return end
    local root = character:FindFirstChild("HumanoidRootPart")
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if root and root:IsA("BasePart") and humanoid and humanoid.Health > 0 then return humanoid end
end

local function showSpeed(humanoid)
    speedModeButton.Text = speedBonus > 0 and humanoid
        and string.format("%s | Move: %.0f", speedMode, measuredSpeed)
        or "Speed mode: " .. speedMode
    local color = Color3.fromRGB(29, 38, 53)
    if speedBonus == 0 then
        speedReset.Text = "Velocidade normal"
    elseif not humanoid then
        speedReset.Text = string.format("Aguardando +%d", speedBonus)
        color = Color3.fromRGB(66, 49, 34)
    elseif speedMode == "Motion" and humanoid.WalkSpeed > 0 then
        speedReset.Text = string.format("Motion: %.0f/+%d", measuredSpeed, speedBonus)
        color = measuredSpeed > humanoid.WalkSpeed + 1 and Color3.fromRGB(23, 55, 55) or Color3.fromRGB(66, 49, 34)
    elseif humanoid.WalkSpeed <= 0 then
        speedReset.Text = "Velocidade pausada"
        color = Color3.fromRGB(66, 49, 34)
    elseif appliedSpeed and math.abs(humanoid.WalkSpeed - appliedSpeed) < 0.01 then
        speedReset.Text = string.format("Speed: %.0f", humanoid.WalkSpeed)
        color = Color3.fromRGB(23, 55, 55)
    else
        local desired = originalSpeed and originalSpeed + speedBonus or humanoid.WalkSpeed + speedBonus
        speedReset.Text = string.format("Speed: %.0f/%.0f", humanoid.WalkSpeed, desired)
        color = Color3.fromRGB(66, 49, 34)
    end
    speedReset.BackgroundColor3 = color
end

local function applySpeed(humanoid)
    if speedHumanoid ~= humanoid then
        restoreSpeed()
        speedHumanoid = humanoid
    end
    if not humanoid then showSpeed(nil); return end
    if speedBonus == 0 then
        restoreSpeed()
        showSpeed(humanoid)
        return
    end
    if speedMode == "Motion" then
        showSpeed(humanoid)
        return
    end
    local actual = humanoid.WalkSpeed
    if actual <= 0 then
        -- A zero speed at spawn or during a lock is not a usable baseline.
        originalSpeed = nil
        appliedSpeed = nil
        showSpeed(humanoid)
        return
    end
    if originalSpeed == nil or (appliedSpeed ~= nil and math.abs(actual - appliedSpeed) >= 0.01) then
        originalSpeed = actual
    end
    appliedSpeed = originalSpeed + speedBonus
    humanoid.WalkSpeed = appliedSpeed
    showSpeed(humanoid)
end

local function changeSpeed(delta)
    speedBonus = math.clamp(speedBonus + delta, 0, MAX_SPEED_BONUS)
    settings.speedBonus = speedBonus
    saveSettings()
    retriesLeft = SPEED_RETRIES
    applySpeed(currentHumanoid())
end
speedMinus.Activated:Connect(function() changeSpeed(-SPEED_STEP) end)
speedPlus.Activated:Connect(function() changeSpeed(SPEED_STEP) end)
speedReset.Activated:Connect(function()
    speedBonus = 0
    settings.speedBonus = speedBonus
    saveSettings()
    restoreSpeed()
    showSpeed(currentHumanoid())
end)

speedModeButton.Activated:Connect(function()
    restoreSpeed()
    speedMode = speedMode == "Motion" and "WalkSpeed" or "Motion"
    settings.speedMode = speedMode
    saveSettings()
    speedModeButton.Text = "Speed mode: " .. speedMode
    applySpeed(currentHumanoid())
end)

local nextSpeedCheck = 0
table.insert(connections, player.CharacterAdded:Connect(function(character)
    restoreSpeed()
    removingCharacter = nil
    nextSpeedCheck = 0
    if speedBonus > 0 then applySpeed(currentHumanoid()) end
end))

local function sampleSpeed(humanoid)
    local root = humanoid and humanoid.Parent:FindFirstChild("HumanoidRootPart")
    local now = os.clock()
    if root and root:IsA("BasePart") then
        if measuredRoot == root and measuredPosition and measuredAt and now > measuredAt then
            local delta = root.Position - measuredPosition
            measuredSpeed = Vector3.new(delta.X, 0, delta.Z).Magnitude / (now - measuredAt)
        else
            measuredSpeed = 0
        end
        measuredRoot, measuredPosition, measuredAt = root, root.Position, now
    else
        measuredRoot, measuredPosition, measuredAt = nil, nil, nil
        measuredSpeed = 0
    end
end

table.insert(connections, RunService.Heartbeat:Connect(function()
    if not alive or speedBonus == 0 or os.clock() < nextSpeedCheck then return end
    nextSpeedCheck = os.clock() + 0.25
    local humanoid = currentHumanoid()
    if humanoid ~= speedHumanoid then
        applySpeed(humanoid)
    end
    sampleSpeed(humanoid)
    if humanoid and speedMode == "Motion" then
        showSpeed(humanoid)
    elseif humanoid then
        local actual = humanoid.WalkSpeed
        if actual <= 0 then
            originalSpeed = nil
            appliedSpeed = nil
            showSpeed(humanoid)
        elseif appliedSpeed == nil then
            applySpeed(humanoid)
        elseif math.abs(actual - appliedSpeed) >= 0.01 and retriesLeft > 0 then
            -- Keep the requested bonus relative to the original baseline
            -- rather than adding it repeatedly to a partially changed value.
            retriesLeft -= 1
            humanoid.WalkSpeed = appliedSpeed
            showSpeed(humanoid)
        else
            showSpeed(humanoid)
        end
    else
        showSpeed(nil)
    end
end))

-- Motion: apply a bounded target speed after the physics step.
-- Do not teleport, alter collisions, or alter vertical velocity.
table.insert(connections, RunService.PostSimulation:Connect(function()
    if not alive or speedMode ~= "Motion" or speedBonus <= 0 then return end
    local humanoid = currentHumanoid()
    if not humanoid or humanoid.WalkSpeed <= 0 or humanoid.SeatPart
        or humanoid.PlatformStand or humanoid.FloorMaterial == Enum.Material.Air
        or humanoid:GetState() ~= Enum.HumanoidStateType.Running then return end
    local root = humanoid.Parent:FindFirstChild("HumanoidRootPart")
    if not root or not root:IsA("BasePart") or root.Anchored then return end
    local input = humanoid.MoveDirection
    local direction = Vector3.new(input.X, 0, input.Z)
    local magnitude = direction.Magnitude
    if magnitude < 0.05 then return end
    direction = direction.Unit
    local velocity = root.AssemblyLinearVelocity
    local horizontal = Vector3.new(velocity.X, 0, velocity.Z)
    local forward = horizontal:Dot(direction)
    -- Avoid pushing a stationary avatar into a wall or amplifying knockback.
    if forward < 0.5 then return end
    local desired = (humanoid.WalkSpeed + speedBonus) * math.min(magnitude, 1)
    if forward >= desired then return end
    local nextVelocity = horizontal + direction * (desired - forward)
    root.AssemblyLinearVelocity = Vector3.new(nextVelocity.X, velocity.Y, nextVelocity.Z)
end))

local highlight = Instance.new("Highlight")
highlight.Name = "GyatMobTarget"
highlight.DepthMode = Enum.HighlightDepthMode.Occluded
highlight.FillColor = Color3.fromRGB(60, 220, 100)
highlight.FillTransparency = 0.8
highlight.OutlineColor = Color3.fromRGB(60, 220, 100)
highlight.Enabled = false
highlight.Parent = gui

-- Ordinary rigs keep their Humanoid as the key. Explicit custom actors
-- may instead be indexed by their Model, with no fabricated Humanoid.
local function entityModel(entity)
    if not entity then return end
    if entity:IsA("Model") then return entity end
    local node = entity.Parent
    while node and node ~= workspace do
        if node:IsA("Accessory") or node:IsA("Tool") then return end
        if node:IsA("Model") then return node end
        node = node.Parent
    end
end

local function rigHumanoid(model)
    if not model then return end
    local direct = model:FindFirstChildOfClass("Humanoid")
    if direct then return direct end
    local nested = model:FindFirstChildWhichIsA("Humanoid", true)
    if nested and entityModel(nested) == model then return nested end
end

local ACTOR_HEALTH_KEYS = {"CurrentHealth", "CurrentHP", "RemainingHealth", "CurrentHitPoints", "Health", "HP", "HitPoints", "NPCHealth", "MobHealth", "Life"}
local function actorHealth(model)
    local function read(node)
        for _, key in ipairs(ACTOR_HEALTH_KEYS) do
            local value = node:GetAttribute(key)
            local child = node:FindFirstChild(key)
            if value == nil and child and (child:IsA("NumberValue") or child:IsA("IntValue") or child:IsA("StringValue")) then
                value = child.Value
            end
            if type(value) == "string" then value = tonumber(value) end
            if finiteNumber(value) and value >= 0 then return value end
        end
    end
    local hp = read(model)
    if hp ~= nil then return hp end
    for _, name in ipairs({"Stats", "Attributes", "Config", "HealthData"}) do
        local node = model:FindFirstChild(name)
        if node then
            hp = read(node)
            if hp ~= nil then return hp end
        end
    end
end

local function entityAlive(entity, model)
    if not entity or not model then return false end
    local humanoid = entity:IsA("Humanoid") and entity or rigHumanoid(model)
    if humanoid then return humanoid.Health > 0 end
    if model:GetAttribute("Dead") == true or model:GetAttribute("IsDead") == true
        or model:GetAttribute("Alive") == false or model:GetAttribute("IsAlive") == false then return false end
    local health = actorHealth(model)
    -- Unknown health is not a fabricated health value. The custom model
    -- must already have been recognized by discovery or explicit ownership.
    return health == nil or health > 0
end

local function setTarget(humanoid)
    target = humanoid
    aimMotion.view, aimMotion.camera, aimMotion.character = nil, nil, nil
    highlight.Adornee = entityModel(humanoid)
    highlight.Enabled = humanoid ~= nil
    fovStroke.Color = humanoid and Color3.fromRGB(60, 220, 100) or Color3.new(1, 1, 1)
end

-- Player.Character is authoritative for the standard rig. Custom games may
-- also replicate explicit references to an independently controlled rig.
-- Do not infer identity from display names, nearby movement or network ownership.
local proxyOwners, proxyAmbiguous, activeProxy = {}, {}, {}
local nextProxyScan = 0
local OWNER_IDS = {"PlayerUserId", "ControllerUserId", "ControllingUserId", "ControlledByUserId", "CharacterOwnerUserId", "OwnerUserId"}
local OWNER_LINKS = {"Player", "Controller", "ControllingPlayer", "ControlledBy", "CharacterOwner", "Owner"}
local CHARACTER_LINKS = {"ControlledCharacter", "CurrentCharacter", "ActiveCharacter", "CharacterModel", "ProxyCharacter", "ControlledModel"}

local function modelFromReference(value)
    if not value then return end
    if value:IsA("Model") then return value end
    if value:IsA("Humanoid") or value:IsA("AnimationController") or value:IsA("BasePart") then
        local nearest = entityModel(value)
        local node = nearest
        while node and node ~= workspace do
            if node:IsA("Model") and (rigHumanoid(node) or humanoids[node]) then return node end
            node = node.Parent
        end
        return nearest
    end
end

local function isRenderedRig(model)
    local checked = 0
    for _, node in ipairs(model:GetDescendants()) do
        if node:IsA("BasePart") and node.Name ~= "HumanoidRootPart" then
            checked += 1
            if node.Transparency < 0.98 then return true end
            if checked >= 96 then break end
        end
    end
    return false
end

local function refreshProxyOwners()
    local now = os.clock()
    if now < nextProxyScan then return end
    nextProxyScan = now + 0.2
    table.clear(proxyOwners)
    table.clear(proxyAmbiguous)
    table.clear(activeProxy)
    local users, explicit = {}, {}
    local roster = Players:GetPlayers()
    for _, member in ipairs(roster) do users[member.UserId] = member end
    local function associate(model, owner)
        if not model or not owner or not model:IsDescendantOf(workspace) then return end
        local direct = Players:GetPlayerFromCharacter(model)
        if direct then return end
        if not rigHumanoid(model) and not humanoids[model] then
            if not model:FindFirstChildWhichIsA("BasePart", true) then return end
            humanoids[model] = "linked"
        end
        if proxyOwners[model] and proxyOwners[model] ~= owner then
            proxyAmbiguous[model] = true
        else
            proxyOwners[model] = owner
        end
    end
    for _, member in ipairs(roster) do
        for _, container in ipairs({member, member.Character or member}) do
            for _, name in ipairs(CHARACTER_LINKS) do
                local link = container:FindFirstChild(name)
                local model = link and link:IsA("ObjectValue") and modelFromReference(link.Value)
                if model and model ~= member.Character then
                    associate(model, member)
                    if proxyOwners[model] == member then
                        if explicit[member] and explicit[member] ~= model then
                            explicit[member] = false
                        elseif explicit[member] == nil then
                            explicit[member] = model
                        end
                    end
                end
            end
        end
    end
    local visibleCount, visibleModel = {}, {}
    local seen = {}
    for humanoid in pairs(humanoids) do
        local model = entityModel(humanoid)
        if model and not seen[model] then
            seen[model] = true
            if not Players:GetPlayerFromCharacter(model) then
                for _, node in ipairs({model, humanoid}) do
                    for _, name in ipairs(OWNER_IDS) do
                        local id = node:GetAttribute(name)
                        local child = node:FindFirstChild(name)
                        if id == nil and child and (child:IsA("IntValue") or child:IsA("NumberValue") or child:IsA("StringValue")) then
                            id = child.Value
                        end
                        if type(id) == "string" then id = tonumber(id) end
                        if type(id) == "number" then associate(model, users[id]) end
                    end
                    for _, name in ipairs(OWNER_LINKS) do
                        local link = node:FindFirstChild(name)
                        local value = link and link:IsA("ObjectValue") and link.Value
                        if value then
                            local owner = value:IsA("Player") and value.Parent == Players and value
                                or (value:IsA("Model") and Players:GetPlayerFromCharacter(value))
                            associate(model, owner)
                        end
                    end
                end
                local owner = proxyOwners[model]
                if owner and not proxyAmbiguous[model] and entityAlive(humanoid, model) and isRenderedRig(model) then
                    visibleCount[owner] = (visibleCount[owner] or 0) + 1
                    visibleModel[owner] = model
                end
            end
        end
    end
    for _, member in ipairs(roster) do
        local preferred = explicit[member]
        if preferred and proxyOwners[preferred] == member and not proxyAmbiguous[preferred]
            and entityAlive(preferred, preferred) and isRenderedRig(preferred) then
            activeProxy[member] = preferred
        elseif visibleCount[member] == 1 and (not member.Character or not isRenderedRig(member.Character)) then
            activeProxy[member] = visibleModel[member]
        end
    end
end

local function isPlayerModel(model)
    local node = model
    while node and node ~= workspace do
        if node:IsA("Model") and (Players:GetPlayerFromCharacter(node) or proxyOwners[node] or proxyAmbiguous[node]) then
            return true
        end
        node = node.Parent
    end
    return false
end

local anchorCache = setmetatable({}, {__mode = "k"})
local function aimPart(model)
    for _, name in ipairs({"UpperTorso", "Torso", "HumanoidRootPart", "Head", "RootPart", "Root", "Body", "Hitbox", "MainPart"}) do
        local part = model:FindFirstChild(name)
        if part and part:IsA("BasePart") then return part end
    end
    if model.PrimaryPart and model.PrimaryPart:IsDescendantOf(model) then return model.PrimaryPart end
    local now = os.clock()
    local cached = anchorCache[model]
    if cached and now < cached.expires and (not cached.part or cached.part:IsDescendantOf(model)) then
        return cached.part
    end
    -- An anchor is used only for distance/ESP labels, never as a head target.
    -- Prefer recognized nested rig anchors, then a rendered body part.
    local best, score = nil, -1
    for _, node in ipairs(model:GetDescendants()) do
        if node:IsA("BasePart") then
            local ancestor, allowed = node.Parent, true
            while ancestor and ancestor ~= model do
                if ancestor:IsA("Accessory") or ancestor:IsA("Tool")
                    or (ancestor:IsA("Model") and (ancestor:FindFirstChildOfClass("Humanoid") or humanoids[ancestor])) then
                    allowed = false
                    break
                end
                ancestor = ancestor.Parent
            end
            if allowed and ancestor == model then
                local name = node.Name:lower():gsub("[^%w]", "")
                local rank = (name == "humanoidrootpart" or name == "rootpart" or name == "root") and 3
                    or (name == "torso" or name == "uppertorso" or name == "body" or name == "head") and 2
                    or node.Transparency < 0.98 and 1 or 0
                local size = node.Size
                local value = rank * 1000000 + math.min(size.X * size.Y * size.Z, 999999)
                if value > score then best, score = node, value end
            end
        end
    end
    anchorCache[model] = {part = best, expires = now + 1}
    return best
end

local function mobInfo(humanoid, character, root, mode)
    if not humanoid or not humanoid:IsDescendantOf(workspace) then return end
    local model = entityModel(humanoid)
    if not model or model == character or model:IsDescendantOf(character) or character:IsDescendantOf(model) then return end
    if humanoid:IsA("Model") and rigHumanoid(model) then return end
    if not entityAlive(humanoid, model) then return end
    local directOwner = Players:GetPlayerFromCharacter(model)
    if proxyAmbiguous[model] then return end
    local owner = directOwner or proxyOwners[model]
    if owner == player or (humanoids[humanoid] == "linked" and not owner) then return end
    -- Suppress the original rig when an explicitly associated alternate is active.
    if owner and activeProxy[owner] and activeProxy[owner] ~= model then return end
    -- Do not classify nested humanoids inside a player character as NPCs.
    if not owner and isPlayerModel(model) then return end
    mode = mode or "Mobs"
    if mode == "OFF" or (mode == "Mobs" and owner) or (mode == "Players" and not owner) then return end
    local part = aimPart(model)
    if not part or not part:IsDescendantOf(model) then return end
    local distance = (root.Position - part.Position).Magnitude
    if distance > ranges[rangeIndex] then return end
    return model, part, distance, owner
end

-- Custom animal rigs may have a nested head part or an animated head bone.
-- Do not estimate a head from the torso or the bounding box.
local headCache = {}
local function headNameRank(node, model)
    local name = node.Name:lower():gsub("[^%w]", "")
    if node:IsA("BasePart") and (name == "headhitbox" or name == "hitboxhead"
        or name == "skullhitbox" or name == "hitboxskull") then return 5 end
    if name == "headcenter" or name == "skullcenter" or name == "headcentre" then return 4 end
    if name == "head" then return 3 end
    if name == "skull" or name == "cranium" or name == "headhitbox"
        or name == "hitboxhead" or name == "headbone" or name == "bonehead"
        or name == "mixamorighead" or name == "bip001head" or name == "bip01head"
        or name == model.Name:lower():gsub("[^%w]", "") .. "head" then return 2 end
    local raw = node.Name:lower()
    if raw:match("[_%.:%- ]head$") or raw:match("^head[_%.:%- ]bone$") then return 1 end
end

local function validHeadNode(node, model)
    if not node or not (node:IsA("BasePart") or node:IsA("Attachment")) then return false end
    if node:IsA("Attachment") and not node:IsA("Bone") and headNameRank(node, model) ~= 4 then return false end
    if not node:IsDescendantOf(model) or not headNameRank(node, model) then return false end
    local ancestor = node.Parent
    while ancestor and ancestor ~= model do
        if ancestor:IsA("Accessory") or ancestor:IsA("Tool")
            or (ancestor:IsA("Model") and (ancestor:FindFirstChildOfClass("Humanoid") or humanoids[ancestor])) then return false end
        ancestor = ancestor.Parent
    end
    return ancestor == model
end

local function headPoint(model, strict)
    local direct = model:FindFirstChild("Head")
    if direct and direct:IsA("BasePart") and (not strict or direct.Transparency < 0.98) then
        return direct.Position, "Head part", direct
    end
    local now = os.clock()
    local cached = headCache[model]
    if not cached or cached.strict ~= strict or now >= cached.expires
        or (cached.node and not validHeadNode(cached.node, model)) then
        local best, score, ambiguous = nil, 0, false
        for _, node in ipairs(model:GetDescendants()) do
            if (node:IsA("BasePart") or node:IsA("Attachment")) and validHeadNode(node, model) then
                local nameRank = headNameRank(node, model)
                -- Explicit center markers and physical head parts outrank raw joint pivots.
                local rank = nameRank * 2
                if strict and node:IsA("BasePart") and node.CanQuery then
                    -- Prefer queryable, explicitly named head hitboxes for NPCs.
                    rank += 100 + (node.Transparency < 0.98 and 1 or 0)
                elseif nameRank == 4 then rank += 40
                elseif node:IsA("BasePart") then rank += node.Transparency < 0.98 and 30 or 20 end
                if rank > score then
                    best, score, ambiguous = node, rank, false
                elseif rank == score then
                    ambiguous = true
                end
            end
        end
        cached = {node = not ambiguous and best or nil, expires = now + 1, strict = strict}
        headCache[model] = cached
    end
    local head = cached.node
    -- Preserve compatibility with a named direct head when custom references tie.
    if not head and direct and direct:IsA("BasePart") then head = direct end
    if not head then return end
    if head:IsA("Bone") then
        local point = head.TransformedWorldCFrame.Position
        -- A bone is a joint pivot. Use the middle of an explicitly named head
        -- endpoint if present; never infer a head from arbitrary child bones.
        local tip, ambiguous = nil, false
        for _, child in ipairs(head:GetChildren()) do
            if child:IsA("Bone") then
                local name = child.Name:lower():gsub("[^%w]", "")
                if name == "headend" or name == "headtip" or name == "skullend" or name == "skulltip" then
                    if tip then ambiguous = true else tip = child end
                end
            end
        end
        if tip and not ambiguous then
            return (point + tip.TransformedWorldCFrame.Position) * 0.5, "Head bone midpoint", head
        end
        return point, "Head bone pivot", head
    end
    if head:IsA("Attachment") then
        -- Attachments under bones need the animated parent transform.
        if head.Parent and head.Parent:IsA("Bone") then
            return (head.Parent.TransformedWorldCFrame * head.CFrame).Position, "Head center", head
        end
        return head.WorldPosition, "Head center", head
    end
    return head.Position, "Head part", head
end

-- Project the head relative to the previous successful alignment using
-- the current eye position. Only an already-selected target that still
-- lies near that direction may recover from an automatic camera swing.
local function nearPreviousAim(point, camera, previousView)
    local direction = point - camera.CFrame.Position
    local depth = direction:Dot(previousView.LookVector)
    if depth <= 0.1 then return false end
    local viewport = camera.ViewportSize
    if viewport.Y <= 0 then return false end
    local focal = viewport.Y / (2 * math.tan(math.rad(camera.FieldOfView) * 0.5))
    local x = direction:Dot(previousView.RightVector)
    local y = direction:Dot(previousView.UpVector)
    local offset = focal * math.sqrt(x * x + y * y) / depth
    return offset <= fovRadius(viewport) * 2
end

local function candidate(humanoid, camera, character, root, params, previousView)
    local model, _, distance, owner = mobInfo(humanoid, character, root, AIM_MODES[aimModeIndex])
    if not model then return nil, nil, nil, "Mode/range" end
    local point, source, headNode = headPoint(model, owner == nil)
    if not point then return nil, nil, nil, "No head" end
    local screen, onScreen = camera:WorldToViewportPoint(point)
    if screen.Z <= 0 then return nil, nil, nil, "Offscreen" end
    local center = camera.ViewportSize * 0.5
    local offset = (Vector2.new(screen.X, screen.Y) - center).Magnitude
    local recovered = false
    if not onScreen or offset > fovRadius(camera.ViewportSize) then
        if not previousView or not nearPreviousAim(point, camera, previousView) then
            return nil, nil, nil, onScreen and "Outside FOV" or "Offscreen"
        end
        recovered = true
    end
    local direction = point - camera.CFrame.Position
    if direction.Magnitude < 0.1 then return nil, nil, nil, "Too close" end
    local hit = workspace:Raycast(camera.CFrame.Position, direction, params)
    if hit and not hit.Instance:IsDescendantOf(model) then return nil, nil, nil, "Blocked" end
    -- Restore the original shared visibility rule. Aim at the explicit
    -- head reference only; collision with the model does not prove a headshot.
    if hit and hit.Instance:IsA("BasePart") and validHeadNode(hit.Instance, model) then
        source = "Head verified"
    end
    if recovered then source = "Head | Move lock" end
    return point, distance, offset, source, headNode
end

local function removeEsp(humanoid)
    local entry = espEntries[humanoid]
    if not entry then return end
    entry.outline:Destroy()
    entry.billboard:Destroy()
    espEntries[humanoid] = nil
end

local function clearEsp()
    for humanoid in pairs(espEntries) do removeEsp(humanoid) end
end

-- Games may keep real NPC health in replicated attributes or Value objects
-- instead of updating the default Humanoid.Health. Never estimate lost HP.
local HEALTH_KEYS = {"CurrentHealth", "CurrentHP", "Health", "HP", "HitPoints", "CurrentHitPoints", "MobHealth", "NPCHealth", "HealthCurrent", "HPCurrent", "RemainingHealth", "RemainingHP", "CurrentLife", "LifeCurrent", "CurrentHealthPoints", "HealthPoints", "HealthRemaining", "HPRemaining"}
local MAX_HEALTH_KEYS = {"MaxHealth", "MaximumHealth", "MaxHP", "MaximumHP", "MaxHitPoints", "MaxMobHealth", "MaxNPCHealth", "MaxLife", "MaximumLife", "MaxHealthPoints", "HealthMax", "HPMax"}
local function normalizedHealthName(name)
    return name:lower():gsub("[^%w]", "")
end
local healthNames, maxHealthNames = {}, {}
for _, name in ipairs(HEALTH_KEYS) do healthNames[normalizedHealthName(name)] = true end
for _, name in ipairs(MAX_HEALTH_KEYS) do maxHealthNames[normalizedHealthName(name)] = true end

local function validHealth(value)
    return type(value) == "number" and value == value and value >= 0 and value < math.huge
end
local function numericHealth(value)
    if type(value) == "string" then value = tonumber(value) end
    if validHealth(value) then return value end
end
local function readHealthField(node, key, kind)
    if kind == "attribute" then return numericHealth(node:GetAttribute(key)) end
    local child = node:FindFirstChild(key)
    if child and (child:IsA("NumberValue") or child:IsA("IntValue") or child:IsA("StringValue")) then
        return numericHealth(child.Value)
    end
end
local function readMaxHealth(node, kind)
    for _, key in ipairs(MAX_HEALTH_KEYS) do
        local value = readHealthField(node, key, kind)
        if validHealth(value) and value > 0 then return value end
    end
    if kind == "attribute" then
        for key, value in pairs(node:GetAttributes()) do
            if maxHealthNames[normalizedHealthName(key)] and numericHealth(value) and numericHealth(value) > 0 then return numericHealth(value) end
        end
    else
        for _, child in ipairs(node:GetChildren()) do
            if maxHealthNames[normalizedHealthName(child.Name)] and (child:IsA("NumberValue") or child:IsA("IntValue") or child:IsA("StringValue"))
                and numericHealth(child.Value) and numericHealth(child.Value) > 0 then return numericHealth(child.Value) end
        end
    end
end

-- Read explicit, replicated health text from the game's own NPC billboard.
-- Percentages remain percentages; do not infer an absolute HP value.
local function readGuiHealth(label, model)
    if not label.Visible or label:IsDescendantOf(gui) then return end
    local textValue = label.Text:gsub("<[^>]*>", ""):lower()
    local explicit = false
    for _, prefix in ipairs({"health", "hp", "vida"}) do
        local stripped, count = textValue:gsub("^%s*" .. prefix .. "%s*[:=]?%s*", "", 1)
        if count > 0 then textValue = stripped; explicit = true; break end
    end
    local node, billboard = label, nil
    while node and node ~= model do
        local name = node.Name:lower():gsub("[^%w]", "")
        if name:find("damage", 1, true) or name:find("maxhealth", 1, true)
            or name:find("maxhp", 1, true) or name:find("level", 1, true) then return end
        if name:find("health", 1, true) or name:find("hitpoints", 1, true)
            or name == "hp" or name:find("hptext", 1, true) or name:find("hpbar", 1, true)
            or name == "vida" then explicit = true end
        if node:IsA("GuiObject") and not node.Visible then return end
        if node:IsA("BillboardGui") then billboard = node; break end
        node = node.Parent
    end
    if not explicit or not billboard or not billboard.Enabled then return end
    local adornee = billboard.Adornee
    if adornee then
        if adornee ~= model and not adornee:IsDescendantOf(model) then return end
    elseif not billboard:IsDescendantOf(model) then return end
    local hp, maxHP = textValue:match("^%s*([%d%.]+)%s*/%s*([%d%.]+)%s*$")
    if hp then
        hp, maxHP = tonumber(hp), tonumber(maxHP)
        if validHealth(hp) and validHealth(maxHP) and maxHP > 0 and hp <= maxHP then
            return hp, maxHP, false
        end
        return
    end
    local percent = tonumber(textValue:match("^%s*([%d%.]+)%s*%%%s*$"))
    if validHealth(percent) and percent <= 100 then return percent, nil, true end
    hp = tonumber(textValue:match("^%s*([%d%.]+)%s*$"))
    if validHealth(hp) then return hp, nil, false end
end

-- Associate external billboards by Adornee, never by mob name alone.
local externalHealthBillboards = {}
local indexedBillboards = {}
local nextBillboardScan = 0

local function refreshHealthBillboards()
    if os.clock() < nextBillboardScan then return end
    nextBillboardScan = os.clock() + 1
    table.clear(externalHealthBillboards)
    local function add(billboard)
        if billboard:IsDescendantOf(gui) or not billboard.Adornee then return end
        local node = billboard.Adornee
        while node and node ~= workspace do
            if node:IsA("Model") and (rigHumanoid(node) or humanoids[node]) then
                if not billboard:IsDescendantOf(node) then
                    local list = externalHealthBillboards[node] or {}
                    externalHealthBillboards[node] = list
                    if #list < 8 then table.insert(list, billboard) end
                end
                return
            end
            node = node.Parent
        end
    end
    for billboard in pairs(indexedBillboards) do add(billboard) end
    for _, node in ipairs(playerGui:GetDescendants()) do
        if node:IsA("BillboardGui") then add(node) end
    end
end

-- A graphical bar is an approximate percentage, not an absolute HP value.
local function readBarHealth(fill, model)
    if not fill:IsA("GuiObject") or not fill.Visible or fill:IsDescendantOf(gui) then return end
    local name = normalizedHealthName(fill.Name)
    if name ~= "fill" and name ~= "bar" and name ~= "healthfill" and name ~= "hpfill"
        and name ~= "healthbar" and name ~= "hpbar" and name ~= "currenthealth" then return end
    local track = fill.Parent
    if not track or not track:IsA("GuiObject") then return end
    local explicit = false
    local node, billboard = track, nil
    while node and node ~= model do
        local key = normalizedHealthName(node.Name)
        if key:find("damage", 1, true) or key:find("shield", 1, true)
            or key:find("stamina", 1, true) or key:find("mana", 1, true) then return end
        if key:find("health", 1, true) or key:find("hitpoints", 1, true)
            or key == "hp" or key:find("hpbar", 1, true) or key == "vida" then explicit = true end
        if node:IsA("GuiObject") and not node.Visible then return end
        if node:IsA("BillboardGui") then billboard = node; break end
        node = node.Parent
    end
    if not explicit or not billboard or not billboard.Enabled then return end
    local adornee = billboard.Adornee
    if adornee then
        if adornee ~= model and not adornee:IsDescendantOf(model) then return end
    elseif not billboard:IsDescendantOf(model) then return end
    local size, full = fill.AbsoluteSize, track.AbsoluteSize
    if full.X <= 1 or full.Y <= 1 or full.X < full.Y or size.Y < full.Y * 0.3 then return end
    local ratio = size.X / full.X
    if ratio < 0 or ratio > 1.02 then return end
    return math.round(math.clamp(ratio, 0, 1) * 100), nil, true
end

local function healthLabel(entry, model, humanoid, part, owner)
    local now = os.clock()
    if not entry.healthSources or entry.healthModel ~= model or now >= (entry.nextHealthScan or 0) then
        if entry.healthModel ~= model then entry.healthHistory = {} end
        entry.healthModel = model
        entry.nextHealthScan = now + 1
        local nodes, seen = {}, {}
        local function add(node)
            if node and not seen[node] then
                seen[node] = true
                table.insert(nodes, node)
            end
        end
        add(model)
        add(humanoid)
        add(part)
        local descendants = model:GetDescendants()
        -- Include attributes on other replicated instance classes as well.
        for _, child in ipairs(descendants) do
            if not child:IsA("GuiObject") and not child:IsA("LuaSourceContainer") then
                add(child)
                if #nodes >= 256 then break end
            end
        end
        local sources = {}
        for _, node in ipairs(nodes) do
            for key, value in pairs(node:GetAttributes()) do
                if healthNames[normalizedHealthName(key)] and numericHealth(value) ~= nil then
                    table.insert(sources, {node = node, key = key, kind = "attribute"})
                end
            end
            for _, child in ipairs(node:GetChildren()) do
                if healthNames[normalizedHealthName(child.Name)] and (child:IsA("NumberValue") or child:IsA("IntValue") or child:IsA("StringValue"))
                    and numericHealth(child.Value) ~= nil then
                    table.insert(sources, {node = node, key = child.Name, kind = "value"})
                end
            end
        end
        local guiCount, guiSeen = 0, {}
        local function discover(list)
            for _, node in ipairs(list) do
                if guiCount >= 12 then break end
                if not guiSeen[node] then
                    guiSeen[node] = true
                    if node:IsA("TextLabel") and readGuiHealth(node, model) ~= nil then
                        table.insert(sources, {node = node, key = "text", kind = "gui"})
                        guiCount += 1
                    elseif readBarHealth(node, model) ~= nil then
                        table.insert(sources, {node = node, key = "fill", kind = "bar"})
                        guiCount += 1
                    end
                end
            end
        end
        discover(descendants)
        for _, billboard in ipairs(externalHealthBillboards[model] or {}) do
            discover(billboard:GetDescendants())
        end
        entry.healthSources = sources
        -- Prune sources that vanished, while retaining change evidence for live ones.
        local old = entry.healthHistory or {}
        local history = {}
        for _, source in ipairs(sources) do
            local node, id = source.node, source.kind .. ":" .. source.key
            history[node] = history[node] or {}
            history[node][id] = old[node] and old[node][id] or {}
        end
        history[humanoid] = history[humanoid] or {}
        history[humanoid].native = old[humanoid] and old[humanoid].native or {}
        entry.healthHistory = history
    end

    local best, bestRank
    local function consider(node, id, hp, maxHP, custom, percent, fromGui, approximate)
        if not validHealth(hp) then return end
        if not validHealth(maxHP) or maxHP <= 0 or hp > maxHP then maxHP = nil end
        local record = entry.healthHistory[node][id]
        if record.last ~= nil and record.last ~= hp then record.changed = true end
        record.last = hp
        -- Prefer a field that actually changes over a constant default.
        local rank = (record.changed and 10 or 0) + (fromGui and 3 or custom and 2 or 0) + (maxHP and 1 or 0)
        if not bestRank or rank > bestRank then
            bestRank = rank
            best = {hp = hp, maxHP = maxHP, changed = record.changed, custom = custom, percent = percent, approximate = approximate}
        end
    end
    for _, source in ipairs(entry.healthSources) do
        local node, kind, key = source.node, source.kind, source.key
        if kind == "gui" then
            local hp, maxHP, percent = readGuiHealth(node, model)
            consider(node, kind .. ":" .. key, hp, maxHP, true, percent, true)
        elseif kind == "bar" then
            local hp, maxHP, percent = readBarHealth(node, model)
            consider(node, kind .. ":" .. key, hp, maxHP, true, percent, false, true)
        elseif node == model or node:IsDescendantOf(model) then
            local hp = readHealthField(node, key, kind)
            local maxHP = readMaxHealth(node, kind)
                or readMaxHealth(node, kind == "attribute" and "value" or "attribute")
            if not maxHP and node ~= model then
                maxHP = readMaxHealth(model, kind)
                    or readMaxHealth(model, kind == "attribute" and "value" or "attribute")
            end
            consider(node, kind .. ":" .. key, hp, maxHP, true)
        end
    end
    if humanoid:IsA("Humanoid") then consider(humanoid, "native", humanoid.Health, humanoid.MaxHealth, false) end
    entry.hpObserved = best and best.changed or false
    if not best then return "HP: unavailable" end
    -- A replicated CorpseLoot child is evidence of loot status, not a numeric HP source.
    if game.PlaceId == 107065386554237 and not owner
        and model:FindFirstChild("CorpseLoot") then
        return "Corpse loot detected"
    end
    -- RoZomboid has been observed to leave the native Humanoid at 100/100
    -- even on downed zombies. Never display that placeholder as real HP.
    if game.PlaceId == 107065386554237 and not owner
        and not best.changed and not best.custom then
        return "HP: unavailable"
    end
    local prefix = best.changed and "HP" or "HP?"
    if best.approximate then prefix = best.changed and "HP~" or "HP~?" end
    if best.percent then return string.format("%s: %g%%", prefix, best.hp) end
    if best.maxHP then
        return string.format("%s: %g / %g", prefix, best.hp, best.maxHP)
    end
    return string.format("%s: %g", prefix, best.hp)
end

local function updateEsp(character, root)
    refreshHealthBillboards()
    local nearby = {}
    local seenModels = {}
    for humanoid in pairs(humanoids) do
        local model, part, distance, owner = mobInfo(humanoid, character, root, ESP_MODES[espModeIndex])
        if model and not seenModels[model] then
            seenModels[model] = true
            table.insert(nearby, {humanoid = humanoid, model = model, part = part, distance = distance, owner = owner})
        end
    end
    table.sort(nearby, function(a, b) return a.distance < b.distance end)
    local keep = {}
    for i = 1, math.min(ESP_LIMIT, #nearby) do
        keep[nearby[i].humanoid] = true
    end
    -- Remove stale highlights before allocating new ones.
    for humanoid in pairs(espEntries) do
        if not keep[humanoid] then removeEsp(humanoid) end
    end
    for i = 1, math.min(ESP_LIMIT, #nearby) do
        local mob = nearby[i]
        local humanoid, model = mob.humanoid, mob.model
        local entry = espEntries[humanoid]
        if not entry then
            local outline = Instance.new("Highlight")
            outline.Name = "GyatMobESP"
            outline.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            outline.FillTransparency = 0.85
            outline.OutlineTransparency = 0
            outline.FillColor = Color3.fromRGB(255, 75, 75)
            outline.OutlineColor = Color3.fromRGB(255, 75, 75)
            outline.Adornee = model
            outline.Parent = gui

            local billboard = Instance.new("BillboardGui")
            billboard.Name = "GyatMobESPLabel"
            billboard.Size = UDim2.fromOffset(155, 40)
            billboard.StudsOffsetWorldSpace = Vector3.new(0, 3, 0)
            billboard.AlwaysOnTop = true
            billboard.Parent = gui
            local label = Instance.new("TextLabel")
            label.Size = UDim2.fromScale(1, 1)
            label.BackgroundTransparency = 1
            label.Font = Enum.Font.GothamBold
            label.TextSize = 11
            label.TextWrapped = true
            label.TextStrokeTransparency = 0.25
            label.Parent = billboard
            entry = {outline = outline, billboard = billboard, label = label}
            espEntries[humanoid] = entry
        end
        local color = humanoid == target and Color3.fromRGB(60, 220, 100)
            or mob.owner and Color3.fromRGB(80, 175, 255)
            or Color3.fromRGB(255, 75, 75)
        entry.outline.Adornee = model
        entry.outline.FillColor = color
        entry.outline.OutlineColor = color
        entry.outline.Enabled = humanoid ~= target
        entry.billboard.Adornee = mob.part
        entry.label.TextColor3 = color
        local displayName = mob.owner and mob.owner.Name or model.Name
        entry.label.Text = string.format("%s | %.0f studs\n%s", displayName, mob.distance, healthLabel(entry, model, humanoid, mob.part, mob.owner))
    end
end

-- Conservative compatibility discovery: explicit NPC/enemy metadata, a
-- custom animated rig with a head or health, or a head with an independent
-- humanoid-style anchor/health. Do not select every Model in the map.
local collectionService = game:GetService("CollectionService")
local animationControllers = setmetatable({}, {__mode = "k"})
local ACTOR_TAGS = {
    npc = true, enemy = true, mob = true,
    monster = true, zombie = true, boss = true, hostile = true,
    enemynpc = true, npccharacter = true, aicharacter = true
}
local function actorMetadata(model)
    local function tagged(node)
        if not node then return false end
        for _, tag in ipairs(collectionService:GetTags(node)) do
            if ACTOR_TAGS[tag:lower():gsub("[^%w]", "")] then return true end
        end
        return false
    end
    if tagged(model) or tagged(model.PrimaryPart)
        or tagged(model:FindFirstChild("HumanoidRootPart"))
        or tagged(model:FindFirstChild("RootPart")) then return true end
    for _, key in ipairs({"IsNPC", "IsEnemy", "IsMob", "NPC", "Enemy", "Mob", "Hostile"}) do
        local value = model:GetAttribute(key)
        local child = model:FindFirstChild(key)
        if value == true or (child and child:IsA("BoolValue") and child.Value) then return true end
    end
    for _, key in ipairs({"EntityType", "ActorType", "NPCType", "CharacterType", "FactionType"}) do
        local value = model:GetAttribute(key)
        if type(value) == "string" and ACTOR_TAGS[value:lower():gsub("[^%w]", "")] then return true end
    end
    return false
end

local function registerModel(model)
    local function removeModelKey()
        if not humanoids[model] then return end
        humanoids[model] = nil
        removeEsp(model)
        if target == model then setTarget(nil) end
    end
    if model:FindFirstChildOfClass("Humanoid") then
        removeModelKey()
        return
    end
    local parent = model.Parent
    while parent and parent ~= workspace do
        if parent:IsA("Accessory") or parent:IsA("Tool") or (parent:IsA("Model") and humanoids[parent]) then
            removeModelKey()
            return
        end
        parent = parent.Parent
    end
    local owned = Players:GetPlayerFromCharacter(model) ~= nil
    local custom = owned or actorMetadata(model)
    if not custom then
        local animation = model:FindFirstChildOfClass("AnimationController") or animationControllers[model]
        if animation and (not animation:IsDescendantOf(model) or entityModel(animation) ~= model) then animation = nil end
        local health = actorHealth(model)
        local anchor = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("RootPart")
            or model:FindFirstChild("Torso") or model:FindFirstChild("UpperTorso")
        if animation and health ~= nil then
            custom = true
        elseif animation or health ~= nil or (anchor and anchor:IsA("BasePart")) then
            custom = headPoint(model, true) ~= nil
        end
    end
    if custom and not model:FindFirstChildWhichIsA("Humanoid", true) and aimPart(model) then
        humanoids[model] = "custom"
    elseif humanoids[model] == "custom" then
        removeModelKey()
    end
end

local function register(object)
    if object:IsA("Humanoid") then
        humanoids[object] = true
    elseif object:IsA("Model") then
        registerModel(object)
    elseif object:IsA("AnimationController") then
        local model = entityModel(object)
        if model then animationControllers[model] = object; registerModel(model) end
    elseif object:IsA("BillboardGui") then
        indexedBillboards[object] = true
    end
end
local nextEntityReconcile = 0
local function reconcileEntities()
    nextEntityReconcile = os.clock() + 3
    for _, object in ipairs(workspace:GetDescendants()) do register(object) end
    for entity in pairs(humanoids) do
        if not entity:IsDescendantOf(workspace) then
            humanoids[entity] = nil
            removeEsp(entity)
            if target == entity then setTarget(nil) end
        end
    end
    nextProxyScan = 0
end
local function syncIndex(wasActive)
    local active = enabled or espEnabled or expansionOn or rearEnabled or npcClipEnabled
    if active and not wasActive then
        reconcileEntities()
        refreshProxyOwners()
    elseif not active then
        table.clear(humanoids)
        table.clear(headCache)
        table.clear(anchorCache)
        table.clear(animationControllers)
        nextEntityReconcile = 0
        table.clear(proxyOwners)
        table.clear(proxyAmbiguous)
        table.clear(activeProxy)
        nextProxyScan = 0
        table.clear(indexedBillboards)
        table.clear(externalHealthBillboards)
        nextBillboardScan = 0
    end
end
table.insert(connections, workspace.DescendantAdded:Connect(function(object)
    if enabled or espEnabled or expansionOn or rearEnabled or npcClipEnabled then register(object) end
end))
table.insert(connections, workspace.DescendantRemoving:Connect(function(object)
    if object:IsA("BillboardGui") then indexedBillboards[object] = nil end
    if object:IsA("AnimationController") then
        local model = entityModel(object)
        if model and animationControllers[model] == object then animationControllers[model] = nil end
    end
    if humanoids[object] then
        humanoids[object] = nil
        local model = entityModel(object)
        if model then headCache[model], anchorCache[model] = nil, nil end
        removeEsp(object)
        if object == target then setTarget(nil) end
    end
end))
table.insert(connections, RunService.Heartbeat:Connect(function()
    if alive and (enabled or espEnabled or expansionOn or rearEnabled or npcClipEnabled) and os.clock() >= nextEntityReconcile then
        reconcileEntities()
    end
end))

local function setEnabled(value)
    local wasActive = enabled or espEnabled or expansionOn or rearEnabled or npcClipEnabled
    enabled = value
    if not enabled then
        aimModeIndex = 1
    elseif aimModeIndex == 1 then
        aimModeIndex = 2
    end
    setTarget(nil)
    nextEsp = 0
    nextSearch = 0
    nextStatus = 0
    updateFovCircle(workspace.CurrentCamera)
    toggle.Text = "Aimbot: " .. AIM_MODES[aimModeIndex]
    toggle.BackgroundColor3 = enabled and Color3.fromRGB(23, 55, 55) or Color3.fromRGB(29, 38, 53)
    status.Text = enabled and ("Searching | " .. AIM_MODES[aimModeIndex]) or "Pronto"
    syncIndex(wasActive)
end
toggle.Activated:Connect(function()
    aimModeIndex = aimModeIndex % #AIM_MODES + 1
    settings.aimMode = AIM_MODES[aimModeIndex]
    saveSettings()
    setEnabled(aimModeIndex ~= 1)
end)
espButton.Activated:Connect(function()
    local wasActive = enabled or espEnabled or expansionOn or rearEnabled or npcClipEnabled
    espModeIndex = espModeIndex % #ESP_MODES + 1
    settings.espMode = ESP_MODES[espModeIndex]
    saveSettings()
    espEnabled = espModeIndex ~= 1
    espButton.Text = "ESP: " .. ESP_MODES[espModeIndex]
    espButton.BackgroundColor3 = espEnabled and Color3.fromRGB(23, 55, 55) or Color3.fromRGB(29, 38, 53)
    nextEsp = 0
    nextBillboardScan = 0
    table.clear(externalHealthBillboards)
    clearEsp()
    syncIndex(wasActive)
end)
-- Resolve the current live rig each time; never reuse an avatar being removed.
local function currentAimRig()
    local nativeCharacter = player.Character
    if removingCharacter and nativeCharacter == removingCharacter then return end
    refreshProxyOwners()
    local character = activeProxy[player] or nativeCharacter
    if not character or character == removingCharacter or not character:IsDescendantOf(workspace) then return end
    local root = character:FindFirstChild("HumanoidRootPart")
    if not root or not root:IsA("BasePart") then root = character.PrimaryPart or aimPart(character) end
    local ownHumanoid = rigHumanoid(character)
    if not root or not root:IsA("BasePart") or not entityAlive(ownHumanoid or character, character) then return end
    return character, root
end

-- Selective local collision constraints. Only local-rig/NPC part pairs
-- are affected; walls, floors, other players and NPC/world collisions
-- retain their original collision properties.
do
    local container, activeRig
    local pairsByLocal = {}
    local nextClip = 0
    local MAX_PAIRS, MAX_NPCS, MAX_PARTS, CLIP_RANGE = 384, 16, 12, 24

    local leftover = workspace:FindFirstChild("GyatLocalNpcClip")
    if leftover and leftover:IsA("Folder") and leftover:GetAttribute("GyatNpcClip") == true then
        leftover:Destroy()
    end

    clearNpcClip = function()
        if container then container:Destroy(); container = nil end
        table.clear(pairsByLocal)
        activeRig = nil
        nextClip = 0
        if alive then
            npcClipButton.Text = npcClipEnabled and "NPC Clip: ON" or "NPC Clip: OFF"
        end
    end

    local function collectParts(model, origin)
        local parts = {}
        for _, part in ipairs(model:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then
                local node, belongs = part.Parent, true
                while node and node ~= model do
                    if node:IsA("Accessory") or node:IsA("Tool")
                        or (node:IsA("Model") and (Players:GetPlayerFromCharacter(node)
                            or proxyOwners[node] or proxyAmbiguous[node] or humanoids[node])) then
                        belongs = false
                        break
                    end
                    node = node.Parent
                end
                if belongs and node == model then
                    table.insert(parts, {part = part, distance = (part.Position - origin).Magnitude})
                end
            end
        end
        table.sort(parts, function(a, b) return a.distance < b.distance end)
        return parts
    end

    local function setNpcClip(value)
        local wasActive = enabled or espEnabled or expansionOn or rearEnabled or npcClipEnabled
        npcClipEnabled = value == true
        settings.npcClip = npcClipEnabled
        clearNpcClip()
        npcClipButton.Text = npcClipEnabled and "NPC Clip: ON" or "NPC Clip: OFF"
        npcClipButton.BackgroundColor3 = npcClipEnabled and Color3.fromRGB(23, 55, 55) or Color3.fromRGB(29, 38, 53)
        syncIndex(wasActive)
    end
    restoreNpcClipPreference = function() setNpcClip(settings.npcClip) end
    npcClipButton.Activated:Connect(function()
        if not alive then return end
        setNpcClip(not npcClipEnabled)
        saveSettings()
    end)

    table.insert(connections, RunService.Heartbeat:Connect(function()
        if not alive or not npcClipEnabled or os.clock() < nextClip then return end
        nextClip = os.clock() + 0.1
        local character, root = currentAimRig()
        if not character then clearNpcClip(); nextClip = os.clock() + 0.1; return end
        if activeRig ~= character then
            clearNpcClip()
            activeRig = character
            nextClip = os.clock() + 0.1
        end

        local localParts = collectParts(character, root.Position)
        local nearby, seen = {}, {}
        if #localParts > 0 then
            for entity in pairs(humanoids) do
                local model, _, distance, owner = mobInfo(entity, character, root, "Mobs")
                if model and not owner and distance <= CLIP_RANGE and not seen[model] then
                    seen[model] = true
                    table.insert(nearby, {model = model, distance = distance})
                end
            end
            table.sort(nearby, function(a, b) return a.distance < b.distance end)
        end
        local desired, pairCount = {}, 0
        for i = 1, math.min(MAX_NPCS, #nearby) do
            if pairCount >= MAX_PAIRS then break end
            local item = nearby[i]
            local npcParts = collectParts(item.model, root.Position)
            for j = 1, math.min(MAX_PARTS, #npcParts) do
                if pairCount >= MAX_PAIRS then break end
                local npcPart = npcParts[j].part
                for k = 1, math.min(MAX_PARTS, #localParts) do
                    if pairCount >= MAX_PAIRS then break end
                    local ownPart = localParts[k].part
                    if ownPart ~= npcPart then
                        local list = desired[ownPart] or {}
                        desired[ownPart] = list
                        if not list[npcPart] then
                            list[npcPart] = item.model
                            pairCount += 1
                        end
                    end
                end
            end
        end
        for ownPart, list in pairs(pairsByLocal) do
            for npcPart, constraint in pairs(list) do
                if not (desired[ownPart] and desired[ownPart][npcPart])
                    or not constraint.Parent then
                    constraint:Destroy()
                    list[npcPart] = nil
                end
            end
            if next(list) == nil then pairsByLocal[ownPart] = nil end
        end
        if pairCount == 0 then
            if container then container:Destroy(); container = nil end
            npcClipButton.Text = "NPC Clip: ON"
            return
        end
        if not container or container.Parent ~= workspace then
            if container then container:Destroy() end
            table.clear(pairsByLocal)
            container = Instance.new("Folder")
            container.Name = "GyatLocalNpcClip"
            container:SetAttribute("GyatNpcClip", true)
            container.Parent = workspace
        end

        local applied, failed = {}, false
        for ownPart, list in pairs(desired) do
            local existing = pairsByLocal[ownPart] or {}
            pairsByLocal[ownPart] = existing
            for npcPart, model in pairs(list) do
                local constraint = existing[npcPart]
                if not constraint then
                    local created
                    local ok = pcall(function()
                        created = Instance.new("NoCollisionConstraint")
                        created.Name = "GyatNpcPair"
                        created.Part0 = ownPart
                        created.Part1 = npcPart
                        created.Enabled = true
                        created.Parent = container
                    end)
                    if ok then
                        constraint = created
                        existing[npcPart] = created
                    else
                        if created then created:Destroy() end
                        failed = true
                    end
                end
                if constraint and constraint.Parent then applied[model] = true end
            end
        end
        local count = 0
        for _ in pairs(applied) do count += 1 end
        -- Count of NPCs with local constraint pairs, not proof that the
        -- game's authoritative movement/damage controller respects them.
        npcClipButton.Text = count > 0 and string.format("Clip: %d NPC", count)
            or failed and "Clip error" or "NPC Clip: ON"
    end))
end

-- Directional warning overlay. Shared actor recognition, independent mode,
-- short range, and three sectors prevent a crowd of zombies filling the view.
do
    local oldRear = playerGui:FindFirstChild("GyatHubRear")
    if oldRear then oldRear:Destroy() end
    rearGui = Instance.new("ScreenGui")
    rearGui.Name = "GyatHubRear"
    rearGui.ResetOnSpawn = false
    rearGui.IgnoreGuiInset = true
    rearGui.ScreenInsets = Enum.ScreenInsets.None
    rearGui.ClipToDeviceSafeArea = false
    rearGui.DisplayOrder = 90
    rearGui.Enabled = false
    rearGui.Parent = playerGui
    local indicators = {}
    local modeNames = {OFF = "OFF", Mobs = "NPCs", Players = "Jog.", Hybrid = "Todos"}
    for i = 1, 3 do
        local panel = Instance.new("Frame")
        panel.Name = ({"RearLeft", "RearCenter", "RearRight"})[i]
        panel.Size = UDim2.fromOffset(60, 46)
        panel.AnchorPoint = Vector2.new(0.5, 0.5)
        panel.Position = UDim2.fromScale(0.5, 0.76)
        panel.BackgroundColor3 = Color3.fromRGB(20, 21, 28)
        panel.BackgroundTransparency = 0.40
        panel.BorderSizePixel = 0
        panel.Active = false
        panel.Visible = false
        panel.Parent = rearGui
        round(panel, 8)
        local outline = Instance.new("UIStroke")
        outline.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        outline.Thickness = 1.25
        outline.Transparency = 0.2
        outline.Parent = panel
        local scale = Instance.new("UIScale")
        scale.Scale = 1
        scale.Parent = panel
        local arrow = Instance.new("TextLabel")
        arrow.Size = UDim2.fromOffset(34, 30)
        arrow.Position = UDim2.new(0.5, -17, 0, 1)
        arrow.BackgroundTransparency = 1
        arrow.Text = "▼"
        arrow.Font = Enum.Font.GothamBold
        arrow.TextSize = 27
        arrow.TextColor3 = Color3.fromRGB(255, 195, 65)
        arrow.TextStrokeTransparency = 0.6
        arrow.Rotation = 0
        arrow.Active = false
        arrow.Parent = panel
        local detail = Instance.new("TextLabel")
        detail.Size = UDim2.new(1, -4, 0, 16)
        detail.Position = UDim2.fromOffset(2, 28)
        detail.BackgroundTransparency = 1
        detail.TextColor3 = Color3.new(1, 1, 1)
        detail.Font = Enum.Font.GothamBold
        detail.TextSize = 10
        detail.Active = false
        detail.Parent = panel
        indicators[i] = {panel = panel, arrow = arrow, detail = detail, outline = outline, scale = scale}
    end
    local nextRear = 0
    local rearRay = RaycastParams.new()
    rearRay.FilterType = Enum.RaycastFilterType.Exclude
    local function clearPath(origin, point, model)
        local direction = point - origin
        if direction.Magnitude < 0.1 then return true end
        local hit = workspace:Raycast(origin, direction, rearRay)
        return not hit or hit.Instance:IsDescendantOf(model)
    end
    clearRearAlerts = function()
        for _, indicator in ipairs(indicators) do
            indicator.panel.Visible = false
            indicator.position, indicator.goal, indicator.angle, indicator.goalAngle = nil, nil, nil, nil
            indicator.urgent = false
            indicator.scale.Scale = 1
        end
    end

    local function setRearMode(mode)
        local wasActive = enabled or espEnabled or expansionOn or rearEnabled or npcClipEnabled
        settings.rearMode = mode
        rearEnabled = mode ~= "OFF"
        rearButton.Text = "Atrás: " .. (modeNames[mode] or "OFF")
        rearButton.BackgroundColor3 = rearEnabled and Color3.fromRGB(66, 49, 34) or Color3.fromRGB(29, 38, 53)
        rearGui.Enabled = rearEnabled
        clearRearAlerts()
        nextRear = 0
        syncIndex(wasActive)
    end
    restoreRearPreference = function() setRearMode(settings.rearMode) end
    rearButton.Activated:Connect(function()
        if not alive then return end
        local index = table.find(ESP_MODES, settings.rearMode) or 1
        setRearMode(ESP_MODES[index % #ESP_MODES + 1])
        saveSettings()
    end)

    table.insert(connections, RunService.Heartbeat:Connect(function()
        if not alive or not rearEnabled or os.clock() < nextRear then return end
        nextRear = os.clock() + 0.1
        local character, root = currentAimRig()
        local camera = workspace.CurrentCamera
        if not character or not camera then clearRearAlerts(); return end
        local viewport = camera.ViewportSize
        local shortSide = math.min(viewport.X, viewport.Y)
        local radius = math.min(math.max(fovRadius(viewport) + 35, shortSide * 0.27),
            viewport.X * 0.5 - 40, viewport.Y * 0.5 - 36)
        if radius <= 0 then clearRearAlerts(); return end
        local center = viewport * 0.5
        local view = camera.CFrame.LookVector
        local forward = Vector3.new(view.X, 0, view.Z)
        if forward.Magnitude < 0.05 then
            local look = root.CFrame.LookVector
            forward = Vector3.new(look.X, 0, look.Z)
        end
        if forward.Magnitude < 0.05 then clearRearAlerts(); return end
        forward = forward.Unit
        local right = Vector3.new(-forward.Z, 0, forward.X)
        local groups = {{count = 0, nearest = math.huge}, {count = 0, nearest = math.huge}, {count = 0, nearest = math.huge}}
        local seen = {}
        local range = math.min(ranges[rangeIndex], 75)
        -- Rear threats are outside the camera view, so test sight from
        -- the player's head/root instead of a third-person camera offset.
        local nativeCharacter = player.Character
        rearRay.FilterDescendantsInstances = nativeCharacter and nativeCharacter ~= character
            and {character, nativeCharacter} or {character}
        local origin = headPoint(character, false) or root.Position
        for entity in pairs(humanoids) do
            local model, part, distance, owner = mobInfo(entity, character, root, settings.rearMode)
            if model and distance <= range and not seen[model] then
                seen[model] = true
                local delta = part.Position - root.Position
                local back = -delta:Dot(forward)
                local visible = false
                if back > 0 then
                    visible = clearPath(origin, part.Position, model)
                    if not visible then
                        -- A partially exposed head is sufficient, but a
                        -- completely obstructed actor must not contribute.
                        local head = headPoint(model, owner == nil)
                        if head then visible = clearPath(origin, head, model) end
                    end
                end
                if back > 0 and visible then
                    local side = delta:Dot(right)
                    local sector = side < -back * 0.58 and 1 or side > back * 0.58 and 3 or 2
                    local group = groups[sector]
                    group.count += 1
                    if distance < group.nearest then
                        group.nearest, group.side, group.back = distance, side, back
                    end
                end
            end
        end
        for i, indicator in ipairs(indicators) do
            local group = groups[i]
            if group.count > 0 then
                local distance = group.nearest
                -- Actual bearing drives the arrow. A small sector spacing
                -- adjustment to its position keeps adjacent labels apart.
                local angle = math.deg(math.atan2(-group.side, group.back))
                local slot = i == 1 and math.clamp(angle, 44, 88)
                    or i == 3 and math.clamp(angle, -88, -44) or math.clamp(angle, -8, 8)
                local theta = math.rad(slot)
                local goal = center + Vector2.new(-math.sin(theta), math.cos(theta)) * radius
                indicator.goal, indicator.goalAngle = goal, angle
                indicator.urgent = distance <= 20
                local color = indicator.urgent and Color3.fromRGB(255, 75, 75)
                    or distance <= 40 and Color3.fromRGB(255, 145, 55) or Color3.fromRGB(255, 216, 85)
                indicator.arrow.TextColor3 = color
                indicator.outline.Color = color
                indicator.detail.Text = group.count == 1 and string.format("%.0f st", distance)
                    or string.format("x%d · %.0f st", group.count, distance)
                if not indicator.panel.Visible then
                    indicator.position, indicator.angle = goal, angle
                    indicator.panel.Position = UDim2.fromOffset(goal.X, goal.Y)
                    indicator.arrow.Rotation = angle
                end
                indicator.panel.Visible = true
            else
                indicator.panel.Visible = false
                indicator.position, indicator.goal, indicator.angle, indicator.goalAngle = nil, nil, nil, nil
                indicator.urgent = false
                indicator.scale.Scale = 1
            end
        end
    end))
    -- Smooth presentation between the lightweight 10 Hz actor scans.
    table.insert(connections, RunService.RenderStepped:Connect(function(dt)
        if not alive or not rearEnabled then return end
        local blend = 1 - math.exp(-math.clamp(dt, 0, 0.1) * 22)
        local pulse = (math.sin(os.clock() * math.pi * 2 * 1.5) + 1) * 0.5
        for _, indicator in ipairs(indicators) do
            if indicator.panel.Visible and indicator.goal and indicator.position then
                indicator.position = indicator.position:Lerp(indicator.goal, blend)
                indicator.angle += (indicator.goalAngle - indicator.angle) * blend
                indicator.panel.Position = UDim2.fromOffset(indicator.position.X, indicator.position.Y)
                indicator.arrow.Rotation = indicator.angle
                indicator.scale.Scale = indicator.urgent and (1.08 + 0.12 * pulse) or 1
            end
        end
    end))
end

local function pauseAim()
    lastAimCharacter = nil
    setTarget(nil)
    nextSearch = 0
    nextStatus = 0
    if enabled then status.Text = "Waiting for respawn | " .. AIM_MODES[aimModeIndex] end
end

table.insert(connections, RunService.Heartbeat:Connect(function()
    if not alive or not espEnabled or os.clock() < nextEsp then return end
    nextEsp = os.clock() + 0.2
    local character, root = currentAimRig()
    if not character then
        clearEsp()
        return
    end
    updateEsp(character, root)
end))
rangeButton.Activated:Connect(function()
    rangeIndex = rangeIndex % #ranges + 1
    settings.range = ranges[rangeIndex]
    saveSettings()
    rangeButton.Text = string.format("Range: %d studs", ranges[rangeIndex])
    setTarget(nil)
    nextSearch = 0
    nextEsp = 0
    clearEsp()
end)

table.insert(connections, player.CharacterRemoving:Connect(function(character)
    removingCharacter = character
    restoreSpeed()
    if clearHeadExpansion then clearHeadExpansion() end
    if clearRearAlerts then clearRearAlerts() end
    if clearNpcClip then clearNpcClip() end
    if speedBonus > 0 then showSpeed(nil) end
    pauseAim()
    clearEsp()
    nextEsp = 0
    nextProxyScan = 0
end))
table.insert(connections, player.CharacterAdded:Connect(function()
    pauseAim()
    clearEsp()
    nextEsp = 0
    nextProxyScan = 0
end))

-- Independent, reversible head enlargement. Native named physical parts
-- are preferred; a FileMesh needs separate visual scaling because its
-- scale is independent of the parent Part's Size. Never resize a whole
-- skinned body to simulate a head, or invent a server-recognized hitbox.
do
    local MODES = {"Mobs", "Players", "Hybrid"}
    local entries = {}
    local nextUpdate = 0
    local drag
    local track = Instance.new("Frame")
    track.Size = UDim2.new(1, -20, 0, 4)
    track.Position = UDim2.new(0, 10, 0.5, -2)
    track.BackgroundColor3 = Color3.fromRGB(56, 71, 92)
    track.BorderSizePixel = 0
    track.Parent = headSlider
    round(track, 2)
    local fill = Instance.new("Frame")
    fill.Size = UDim2.fromScale(0, 1)
    fill.BackgroundColor3 = Color3.fromRGB(91, 233, 201)
    fill.BorderSizePixel = 0
    fill.Parent = track
    round(fill, 2)
    local thumb = Instance.new("Frame")
    thumb.AnchorPoint = Vector2.new(0.5, 0.5)
    thumb.Size = UDim2.fromOffset(16, 16)
    thumb.BackgroundColor3 = Color3.fromRGB(91, 233, 201)
    thumb.BorderSizePixel = 0
    thumb.ZIndex = track.ZIndex + 1
    thumb.Parent = track
    round(thumb, 8)

    local function paintSlider()
        local fraction = (settings.headScale - 1) / 3
        fill.Size = UDim2.fromScale(fraction, 1)
        thumb.Position = UDim2.fromScale(fraction, 0.5)
        headModeButton.Text = string.format("Head: %s %.2fx", settings.headMode, settings.headScale)
        headModeButton.BackgroundColor3 = expansionOn and Color3.fromRGB(23, 55, 55) or Color3.fromRGB(29, 38, 53)
    end

    local function restoreProperty(object, state)
        pcall(function()
            if object.Parent and object[state.property] == state.applied then
                object[state.property] = state.base
            end
        end)
    end

    local function clearEntry(entry)
        for object, state in pairs(entry.properties) do restoreProperty(object, state) end
        if entry.marker then entry.marker:Destroy() end
    end

    clearHeadExpansion = function()
        for model, entry in pairs(entries) do
            clearEntry(entry)
            entries[model] = nil
        end
        nextUpdate = 0
    end

    local function applyProperty(entry, seen, object, property, factor)
        seen[object] = true
        local state = entry.properties[object]
        local success, applied = pcall(function()
            local value = object[property]
            -- Do not repeatedly fight changes imposed by the game. A new
            -- slider value may try again using the latest unmodified value.
            if state and state.factor == factor then
                return value == state.applied
            end
            local base = state and value == state.applied and state.base or value
            object[property] = base * factor
            entry.properties[object] = {
                property = property, base = base, applied = object[property], factor = factor
            }
            return true
        end)
        return success and applied
    end

    local function updateModel(model, entry, owner, now)
        if not entry.nodes or now >= entry.nextDiscovery then
            local nodes = {}
            for _, node in ipairs(model:GetDescendants()) do
                if node:IsA("BasePart") and validHeadNode(node, model)
                    and headNameRank(node, model) ~= 4 then
                    table.insert(nodes, node)
                end
            end
            entry.nodes, entry.nextDiscovery = nodes, now + 1
        end
        local seen, physical = {}, false
        for _, part in ipairs(entry.nodes) do
            if validHeadNode(part, model) then
                if applyProperty(entry, seen, part, "Size", settings.headScale) then
                    physical = true
                end
                for _, child in ipairs(part:GetChildren()) do
                    if child:IsA("SpecialMesh") and child.MeshType == Enum.MeshType.FileMesh then
                        applyProperty(entry, seen, child, "Scale", settings.headScale)
                    end
                end
            end
        end
        for object, state in pairs(entry.properties) do
            if not seen[object] then
                restoreProperty(object, state)
                entry.properties[object] = nil
            end
        end
        -- Bone/attachment only rigs cannot resize a head independently with
        -- BasePart.Size. Show a clearly visual, non-queryable local marker.
        -- It will not intercept either weapon or aimbot rays.
        local point = not physical and headPoint(model, owner == nil)
        if point then
            if not entry.marker then
                local marker = Instance.new("Part")
                marker.Name = "GyatHeadVisual"
                marker.Shape = Enum.PartType.Ball
                marker.Anchored = true
                marker.CanCollide = false
                marker.CanTouch = false
                marker.CanQuery = false
                marker.CastShadow = false
                marker.Transparency = 0.75
                marker.Color = Color3.fromRGB(80, 190, 135)
                marker.Size = Vector3.one * settings.headScale
                marker.CFrame = CFrame.new(point)
                marker.Parent = workspace
                entry.marker = marker
            end
            entry.marker.Size = Vector3.one * settings.headScale
            entry.marker.Position = point
            entry.npc = owner == nil
        elseif entry.marker then
            entry.marker:Destroy()
            entry.marker = nil
        end
    end

    local function setScale(value)
        local multiplier = math.round(math.clamp(value, 1, 4) * 4) / 4
        local wasActive = enabled or espEnabled or expansionOn or rearEnabled or npcClipEnabled
        if multiplier == settings.headScale and expansionOn == (multiplier > 1) then
            paintSlider()
            return
        end
        settings.headScale = multiplier
        expansionOn = multiplier > 1
        if not expansionOn then clearHeadExpansion() end
        syncIndex(wasActive)
        nextUpdate = 0
        paintSlider()
    end
    restoreExpansionPreference = function() setScale(settings.headScale) end

    local function updateFromX(x)
        if track.AbsoluteSize.X <= 0 then return end
        setScale(1 + math.clamp((x - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1) * 3)
    end
    -- Let the scrolling frame own a vertical swipe that starts on the slider.
    -- A tap still sets the value, and a horizontal drag keeps live feedback.
    local startPoint, startScroll, sliding
    local function verticalSwipe(input)
        if sliding then return false end
        local dx = math.abs(input.Position.X - startPoint.X)
        local dy = math.abs(input.Position.Y - startPoint.Y)
        if math.abs(headSlider.Parent.CanvasPosition.Y - startScroll) > 5 or (dy > 5 and dy >= dx) then
            return true
        end
        sliding = dx > 5
        return false
    end
    headSlider.InputBegan:Connect(function(input)
        if drag or minimized or not headSlider.Visible or not alive then return end
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            drag = input
            startPoint, startScroll = input.Position, headSlider.Parent.CanvasPosition.Y
            sliding = input.UserInputType == Enum.UserInputType.MouseButton1
            if sliding then updateFromX(input.Position.X) end
        end
    end)
    table.insert(connections, UserInputService.InputChanged:Connect(function(input)
        if not drag or not alive then return end
        if minimized or not headSlider.Visible then drag = nil; saveSettings(); return end
        if input == drag or (drag.UserInputType == Enum.UserInputType.MouseButton1
            and input.UserInputType == Enum.UserInputType.MouseMovement) then
            if verticalSwipe(input) then drag = nil return end
            if sliding then updateFromX(input.Position.X) end
        end
    end))
    table.insert(connections, UserInputService.InputEnded:Connect(function(input)
        if input == drag then
            if not minimized and headSlider.Visible and not verticalSwipe(input) then
                updateFromX(input.Position.X)
                saveSettings()
            end
            drag = nil
        end
    end))
    headModeButton.Activated:Connect(function()
        if not alive then return end
        local i = table.find(MODES, settings.headMode) or 1
        settings.headMode = MODES[i % #MODES + 1]
        clearHeadExpansion()
        saveSettings()
        paintSlider()
    end)

    paintSlider()
    table.insert(connections, RunService.Heartbeat:Connect(function()
        if not alive or not expansionOn then return end
        local now = os.clock()
        if now >= nextUpdate then
            nextUpdate = now + 0.25
            local character, root = currentAimRig()
            if not character then clearHeadExpansion(); nextUpdate = now + 0.25; return end
            local nearby, seen, keep = {}, {}, {}
            for humanoid in pairs(humanoids) do
                local model, _, distance, owner = mobInfo(humanoid, character, root, settings.headMode)
                if model and not seen[model] then
                    seen[model] = true
                    table.insert(nearby, {model = model, distance = distance, owner = owner})
                end
            end
            table.sort(nearby, function(a, b) return a.distance < b.distance end)
            for i = 1, math.min(30, #nearby) do
                local item = nearby[i]
                keep[item.model] = true
                local entry = entries[item.model]
                if not entry then
                    entry = {properties = {}, nextDiscovery = 0}
                    entries[item.model] = entry
                end
                updateModel(item.model, entry, item.owner, now)
            end
            for model, entry in pairs(entries) do
                if not keep[model] then
                    clearEntry(entry)
                    entries[model] = nil
                end
            end
        end
        for model, entry in pairs(entries) do
            if entry.marker then
                local point = model:IsDescendantOf(workspace) and headPoint(model, entry.npc)
                if point then
                    entry.marker.Position = point
                else
                    entry.marker:Destroy()
                    entry.marker = nil
                end
            end
        end
    end))
end

local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
local aimScanStatus = "Searching"
local nextAimWarning = 0
local finalAimTarget, finalAimCamera
local finalCorrection = 0
-- Evidence from the local character, not elapsed time outside the FOV.
-- Root motion also handles rigs that expose no useful MoveDirection.
local function movementReference(character, root, camera)
    local now = os.clock()
    local position, look = root.Position, root.CFrame.LookVector
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    local velocity = root.AssemblyLinearVelocity
    local moving = (humanoid and humanoid.MoveDirection.Magnitude > 0.05)
        or Vector2.new(velocity.X, velocity.Z).Magnitude > 1
    if aimMotion.sampleRoot == root and aimMotion.samplePosition and aimMotion.sampleLook then
        local delta = position - aimMotion.samplePosition
        if Vector2.new(delta.X, delta.Z).Magnitude > 0.04
            or look:Dot(aimMotion.sampleLook) < 0.995 then
            moving = true
        end
    else
        aimMotion.motionAt = -math.huge
    end
    aimMotion.sampleRoot, aimMotion.samplePosition, aimMotion.sampleLook = root, position, look
    if moving then aimMotion.motionAt = now end

    if not target or aimMotion.camera ~= camera or aimMotion.character ~= character
        or not aimMotion.view or padGuiService.MenuIsOpen or UserInputService:GetFocusedTextBox()
        or next(aimMotion.sticks) ~= nil or now < aimMotion.manualUntil
        or now - aimMotion.motionAt > 0.18 then
        return nil
    end
    return aimMotion.view
end

local function rememberAim(view, camera, character)
    aimMotion.view, aimMotion.camera, aimMotion.character = view, camera, character
end

local function stepAim()
    finalAimTarget, finalAimCamera = nil, nil
    if not alive or not enabled then return end
    local character, root = currentAimRig()
    local camera = workspace.CurrentCamera
    if not character then
        pauseAim()
        return
    end
    if not camera then
        pauseAim()
        status.Text = "Waiting for camera | " .. AIM_MODES[aimModeIndex]
        return
    end
    if lastAimCharacter ~= character then
        setTarget(nil)
        lastAimCharacter = character
        nextSearch = 0
        nextStatus = 0
    end
    local nativeCharacter = player.Character
    rayParams.FilterDescendantsInstances = nativeCharacter and nativeCharacter ~= character and {character, nativeCharacter} or {character}
    local now = os.clock()
    local previousView = movementReference(character, root, camera)
    local point, distance, _, source = candidate(target, camera, character, root, rayParams, previousView)
    if not point and target then setTarget(nil); nextSearch = 0 end
    if not point and now >= nextSearch then
        nextSearch = now + 0.15
        local best, bestOffset, bestDistance = nil, math.huge, math.huge
        local total, eligible = 0, 0
        local rejected = {}
        for humanoid in pairs(humanoids) do
            total += 1
            local p, d, offset, kind = candidate(humanoid, camera, character, root, rayParams)
            if kind ~= "Mode/range" then eligible += 1 end
            if not p and kind then rejected[kind] = (rejected[kind] or 0) + 1 end
            if p and (offset < bestOffset or (offset == bestOffset and d < bestDistance)) then
                best, bestOffset, bestDistance = humanoid, offset, d
                point, distance, source = p, d, kind
            end
        end
        local reason = "Mode/range"
        local count = 0
        for _, name in ipairs({"No head", "Offscreen", "Outside FOV", "Blocked", "Too close"}) do
            if (rejected[name] or 0) > count then reason, count = name, rejected[name] end
        end
        aimScanStatus = string.format("Scan: %d | Eligible: %d\n%s", total, eligible, total == 0 and "No entities" or reason)
        if best then setTarget(best) end
    end
    if point and target then
        finalAimTarget, finalAimCamera = target, camera
        local eye = camera.CFrame.Position
        -- Keep the camera aligned with the current head position each frame.
        -- No interpolation delay; preserve the camera origin.
        local desired = CFrame.lookAt(eye, point)
        camera.CFrame = desired
        rememberAim(desired, camera, character)
        if now >= nextStatus then
            status.Text = string.format("%s | %.0f studs\n%s | %.1f°", (entityModel(target) or target).Name, distance, source or "Head", finalCorrection)
            nextStatus = now + 0.15
        end
    elseif now >= nextStatus then
        status.Text = aimScanStatus
        nextStatus = now + 0.15
    end
end
-- Restore the ordinary post-camera ordering used before v0.71. Isolate
-- unexpected runtime errors so the HUD can report them instead of failing silently.
RunService:BindToRenderStep(RENDER_KEY, Enum.RenderPriority.Camera.Value + 1, function()
    if not alive or not enabled then return end
    local ok, err = pcall(stepAim)
    if not ok then
        finalAimTarget, finalAimCamera = nil, nil
        setTarget(nil)
        status.Text = "Aim error | See console"
        local now = os.clock()
        if now >= nextAimWarning then
            nextAimWarning = now + 3
            warn("GYAT aim: " .. tostring(err))
        end
    end
end)

-- Keep acquisition at Camera+1, but revalidate the same target after other
-- ordinary camera updates. Never acquire a second target in this pass.
RunService:BindToRenderStep(ALIGN_KEY, Enum.RenderPriority.Last.Value + 1, function()
    local selected, selectedCamera = finalAimTarget, finalAimCamera
    finalAimTarget, finalAimCamera = nil, nil
    if not alive or not enabled or not selected or selected ~= target then return end
    local camera = workspace.CurrentCamera
    if not camera or camera ~= selectedCamera then return end
    local ok, err = pcall(function()
        local character, root = currentAimRig()
        if not character or character ~= lastAimCharacter then return end
        local nativeCharacter = player.Character
        rayParams.FilterDescendantsInstances = nativeCharacter and nativeCharacter ~= character
            and {character, nativeCharacter} or {character}
        local previousView = movementReference(character, root, camera)
        local point = candidate(selected, camera, character, root, rayParams, previousView)
        if not point then return end
        local eye = camera.CFrame.Position
        local desired = CFrame.lookAt(eye, point)
        finalCorrection = math.deg(math.acos(math.clamp(camera.CFrame.LookVector:Dot(desired.LookVector), -1, 1)))
        camera.CFrame = desired
        rememberAim(desired, camera, character)
    end)
    if not ok and os.clock() >= nextAimWarning then
        nextAimWarning = os.clock() + 3
        warn("GYAT final aim: " .. tostring(err))
    end
end)

-- Reverse the whole mobile display, not the camera. CurrentScreenOrientation
-- reports the actual orientation; ScreenOrientation requests the preferred one.
local previousScreenOrientation, appliedScreenOrientation
flipScreenButton.Activated:Connect(function()
    if not alive then return end
    local ok, err = pcall(function()
        local orientation = Enum.ScreenOrientation
        local preferred = playerGui.ScreenOrientation
        local current = playerGui.CurrentScreenOrientation
        -- A second tap can arrive before the display finishes rotating.
        if appliedScreenOrientation and preferred == appliedScreenOrientation then
            current = preferred
        end
        local desired = current == orientation.LandscapeRight and orientation.LandscapeLeft
            or orientation.LandscapeRight
        if not appliedScreenOrientation or preferred ~= appliedScreenOrientation then
            previousScreenOrientation = preferred
        end
        playerGui.ScreenOrientation = desired
        appliedScreenOrientation = desired
    end)
    if not ok then
        warn("GYAT screen orientation: " .. tostring(err))
        flipScreenButton.Text = "Flip failed"
        task.delay(2, function()
            if alive then flipScreenButton.Text = "Flip Screen" end
        end)
    end
end)

-- Both the landing pad and the ground check use the standing height of the rig.
local function rootToFeet(character, root, humanoid)
    local height = root.Size.Y * 0.5 + humanoid.HipHeight
    if humanoid.RigType == Enum.HumanoidRigType.R6 then
        local leg = character:FindFirstChild("Left Leg")
        height = height + (leg and leg:IsA("BasePart") and leg.Size.Y or 2)
    end
    return height
end

-- Arm only on a real jump. At the apex, place one fixed support for landing.
do
    local owner, platform
    local rising = false

    local function clearPlatform()
        owner, rising = nil, false
        if platform then
            platform:Destroy()
            platform = nil
        end
    end

    local function showPreference()
        jumpPlatformButton.Text = settings.jumpPlatform and "Plataforma: ON" or "Plataforma: OFF"
        jumpPlatformButton.BackgroundColor3 = settings.jumpPlatform and Color3.fromRGB(23, 55, 55) or Color3.fromRGB(29, 38, 53)
    end
    showPreference()
    jumpPlatformButton.Activated:Connect(function()
        if not alive then return end
        settings.jumpPlatform = not settings.jumpPlatform
        if not settings.jumpPlatform then clearPlatform() end
        showPreference()
        saveSettings()
    end)
    gui.Destroying:Connect(clearPlatform)
    table.insert(connections, player.CharacterRemoving:Connect(clearPlatform))

    table.insert(connections, RunService.PostSimulation:Connect(function()
        if not alive or not settings.jumpPlatform then return end
        local humanoid = currentHumanoid()
        if owner ~= humanoid then
            clearPlatform()
            owner = humanoid
        end
        if not humanoid then return end
        local character = humanoid.Parent
        local root = character:FindFirstChild("HumanoidRootPart")
        local state = humanoid:GetState()
        if root.Anchored or humanoid.SeatPart or humanoid.PlatformStand
            or (state ~= Enum.HumanoidStateType.Jumping and state ~= Enum.HumanoidStateType.Freefall) then
            rising = false
            return
        end
        if root.AssemblyLinearVelocity.Y > 0 then
            if state == Enum.HumanoidStateType.Jumping then rising = true end
            return
        end
        if not rising then return end
        rising = false
        if humanoid.FloorMaterial ~= Enum.Material.Air then return end

        local position = root.Position
        local top = position.Y - rootToFeet(character, root, humanoid) - 0.1
        if not platform or not platform.Parent then
            platform = Instance.new("Part")
            platform.Name = "GyatJumpPlatform"
            platform.Size = Vector3.new(8, 0.5, 8)
            platform.Anchored = true
            platform.CanCollide = true
            platform.CanTouch = false
            platform.CastShadow = false
            platform.Color = Color3.fromRGB(72, 196, 235)
            platform.Transparency = 0.45
        end
        platform.Position = Vector3.new(position.X, top - platform.Size.Y * 0.5, position.Z)
        if not platform.Parent then platform.Parent = workspace end
    end))
end

-- Always-on Anti-Fall: brake rapid descent just before predicted ground contact.
-- No HUD toggle, no platform, no teleport, and no server damage hooks.
local fallParams = RaycastParams.new()
fallParams.FilterType = Enum.RaycastFilterType.Exclude
fallParams.RespectCanCollide = true
local MIN_FALL_SPEED = 38
local SAFE_FALL_SPEED = 12

table.insert(connections, RunService.PreSimulation:Connect(function(dt)
    if not alive then return end
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not character or character == removingCharacter or not character:IsDescendantOf(workspace)
        or not root or not root:IsA("BasePart") or root.Anchored or not humanoid
        or humanoid.Health <= 0 or humanoid.SeatPart then return end
    local velocity = root.AssemblyLinearVelocity
    local speed = -velocity.Y
    if speed < MIN_FALL_SPEED or humanoid.FloorMaterial ~= Enum.Material.Air then return end
    local state = humanoid:GetState()
    if state == Enum.HumanoidStateType.Swimming or state == Enum.HumanoidStateType.Climbing then return end

    local footOffset = rootToFeet(character, root, humanoid)
    local horizon = math.clamp(dt * 2 + 0.06, 0.12, 0.30)
    local reach = math.max(3, speed * horizon + 0.5 * workspace.Gravity * horizon * horizon)
    local horizontal = Vector3.new(velocity.X, 0, velocity.Z)
    fallParams.FilterDescendantsInstances = {character}
    fallParams.CollisionGroup = root.CollisionGroup

    -- Check beneath the avatar and its predicted horizontal position.
    for _, lead in ipairs({0, horizon * 0.5, horizon}) do
        local origin = root.Position + horizontal * lead
        local ground = workspace:Raycast(origin, Vector3.new(0, -(footOffset + reach), 0), fallParams)
        if ground and ground.Normal.Y > 0.35 and ground.Position.Y <= root.Position.Y then
            root.AssemblyLinearVelocity = Vector3.new(velocity.X, -SAFE_FALL_SPEED, velocity.Z)
            return
        end
    end
end))

-- Restore explicit user preferences only after all runtime handlers exist.
-- Missing/dead characters pause targeting, never overwrite selected modes.
aimModeIndex = table.find(AIM_MODES, settings.aimMode) or 1
setEnabled(aimModeIndex ~= 1)
local wasActiveAtRestore = enabled or espEnabled or expansionOn or rearEnabled or npcClipEnabled
espModeIndex = table.find(ESP_MODES, settings.espMode) or 1
espEnabled = espModeIndex ~= 1
espButton.Text = "ESP: " .. ESP_MODES[espModeIndex]
espButton.BackgroundColor3 = espEnabled and Color3.fromRGB(23, 55, 55) or Color3.fromRGB(29, 38, 53)
syncIndex(wasActiveAtRestore)
restoreExpansionPreference()
restoreRearPreference()
restoreNpcClipPreference()
applySpeed(currentHumanoid())
saveSettings()

local updating = false

local function versionOrder(a, b)
    local aa, bb = {}, {}
    for n in a:gmatch("%d+") do table.insert(aa, tonumber(n)) end
    for n in b:gmatch("%d+") do table.insert(bb, tonumber(n)) end
    for i = 1, math.max(#aa, #bb) do
        local x, y = aa[i] or 0, bb[i] or 0
        if x ~= y then return x > y and 1 or -1 end
    end
    return 0
end

local function freshGet(url)
    local separator = url:find("?", 1, true) and "&" or "?"
    return game:HttpGet(url .. separator .. "gyat=" .. HttpService:GenerateGUID(false), true)
end

local function validateSource(source)
    assert(type(source) == "string" and #source > 0, "Empty response")
    local version = source:match('local VERSION%s*=%s*"([%d%.]+)"')
    assert(version and source:find("GYAT HUB", 1, true), "Invalid Gyat script")
    return version
end

local function fetchLatest()
    local ok, source = pcall(function()
        local info = HttpService:JSONDecode(freshGet("https://api.github.com/repos/kurofunways-cpu/Gyat/commits/main"))
        local sha = info.sha
        assert(type(sha) == "string" and #sha == 40 and sha:match("^%x+$"), "Invalid commit SHA")
        local body = freshGet("https://raw.githubusercontent.com/kurofunways-cpu/Gyat/" .. sha .. "/main.lua")
        validateSource(body)
        return body
    end)
    if ok then return source, true end
    local fallback = freshGet(UPDATE_URL)
    validateSource(fallback)
    return fallback, false
end

update.Activated:Connect(function()
    if updating or not alive then return end
    updating = true
    update.Text = "Checking..."
    local ok, result = pcall(function()
        local source, verifiedCommit = fetchLatest()
        local remoteVersion = validateSource(source)
        if not alive then return end
        if versionOrder(remoteVersion, VERSION) <= 0 then
            return verifiedCommit and "Already up to date" or "No newer version found"
        end
        local run, compileError = loadstring(source)
        assert(run, compileError or "Invalid script")
        update.Text = "Installing " .. remoteVersion
        run()
        return "Updated"
    end)
    if alive then
        updating = false
        update.Text = ok and (result or "Update Script") or "Update failed - Retry"
        if not ok then warn("GYAT update: " .. tostring(result)) end
        task.delay(3, function()
            if alive and not updating then update.Text = "Update Script" end
        end)
    end
end)
close.Activated:Connect(function()
    gui:Destroy()
end)
gui.Destroying:Connect(function()
    alive = false
    releasePadCenter()
    restoreSpeed()
    if clearHeadExpansion then clearHeadExpansion() end
    if clearNpcClip then clearNpcClip() end
    expansionOn = false
    rearEnabled = false
    npcClipEnabled = false
    enabled = false
    espEnabled = false
    clearEsp()
    RunService:UnbindFromRenderStep(RENDER_KEY)
    RunService:UnbindFromRenderStep(ALIGN_KEY)
    -- Restore only a preference still owned by this HUD.
    if previousScreenOrientation and appliedScreenOrientation then
        pcall(function()
            if playerGui.ScreenOrientation == appliedScreenOrientation then
                playerGui.ScreenOrientation = previousScreenOrientation
            end
        end)
    end
    finalAimTarget, finalAimCamera = nil, nil
    table.clear(aimMotion.sticks)
    table.clear(aimMotion.touches)
    aimMotion.view, aimMotion.camera, aimMotion.character, aimMotion.sampleRoot = nil, nil, nil, nil
    fovGui:Destroy()
    if rearGui then rearGui:Destroy() end
    table.clear(headCache)
    table.clear(anchorCache)
    table.clear(animationControllers)
    table.clear(humanoids)
    table.clear(indexedBillboards)
    table.clear(externalHealthBillboards)
    for _, connection in ipairs(connections) do connection:Disconnect() end
    target = nil
end)
