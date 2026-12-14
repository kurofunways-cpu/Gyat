-- GYAT HUB v0.61 | Mob aim and neutral-state camera reset
local VERSION = "0.61"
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
local espEnabled = false
local ESP_MODES = {"OFF", "Mobs", "Players", "Hybrid"}
local espModeIndex = 1
local espEntries = {}
local ESP_LIMIT = 30
local nextEsp = 0
local connections = {}
local ranges = {75, 150, 300, 500}
local rangeIndex = 2
local target
local humanoids = {}
local nextSearch = 0
local nextStatus = 0
local RENDER_KEY = "GyatMobAim"
local WIDTH, HEIGHT, HEADER = 190, 306, 30

local gui = Instance.new("ScreenGui")
gui.Name = "GyatHub"
gui.ResetOnSpawn = false
gui.DisplayOrder = 20
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(WIDTH, HEIGHT)
frame.Position = UDim2.new(1, -WIDTH - 8, 0.2, 0)
frame.BackgroundColor3 = Color3.fromRGB(23, 24, 30)
frame.BorderSizePixel = 0
frame.ClipsDescendants = true
frame.Parent = gui

local function round(item, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius)
    corner.Parent = item
end
round(frame, 10)

local function button(name, x, y, w, h)
    local item = Instance.new("TextButton")
    item.Size = UDim2.fromOffset(w, h)
    item.Position = UDim2.fromOffset(x, y)
    item.BackgroundColor3 = Color3.fromRGB(49, 51, 61)
    item.TextColor3 = Color3.new(1, 1, 1)
    item.TextSize = 12
    item.Font = Enum.Font.GothamBold
    item.Text = name
    item.Parent = frame
    round(item, 7)
    return item
end

local title = Instance.new("TextLabel")
title.Size = UDim2.fromOffset(128, HEADER)
title.Position = UDim2.fromOffset(6, 0)
title.BackgroundTransparency = 1
title.Text = "GYAT MOBS v" .. VERSION
title.TextColor3 = Color3.fromRGB(240, 240, 245)
title.TextSize = 12
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Active = true
title.Parent = frame

local minimize = button("-", 138, 4, 22, 22)
local close = button("X", 164, 4, 22, 22)
local toggle = button("Aimbot: OFF", 6, 32, 178, 28)
local espButton = button("ESP: OFF", 6, 64, 178, 26)
local rangeButton = button("Range: 150 studs", 6, 94, 178, 26)
local speedMinus = button("-", 6, 124, 32, 26)
local speedReset = button("Speed: Normal", 42, 124, 106, 26)
local speedPlus = button("+", 152, 124, 32, 26)
local speedModeButton = button("Speed mode: Motion", 6, 154, 178, 26)
local driftButton = button(game.PlaceId == 107065386554237 and "Anti-Drift: Reset" or "Anti-Drift: 35%", 6, 184, 178, 26)
local hpDebugButton = button("HP: Diagnostic", 6, 214, 178, 26)
local update = button("Update Script", 6, 244, 178, 26)
local status = Instance.new("TextLabel")
status.Size = UDim2.fromOffset(178, 28)
status.Position = UDim2.fromOffset(6, 273)
status.BackgroundTransparency = 1
status.TextColor3 = Color3.fromRGB(190, 196, 209)
status.Font = Enum.Font.Gotham
status.TextSize = 11
status.TextWrapped = true
status.Text = "NPCs only | Ready"
status.Parent = frame

local minimized = false
local body = {toggle, espButton, rangeButton, speedMinus, speedReset, speedPlus, speedModeButton, driftButton, hpDebugButton, update, status}
local function clampPosition(x, y)
    local size = gui.AbsoluteSize
    if size.X <= 0 or size.Y <= 0 then return end
    frame.Position = UDim2.fromOffset(
        math.clamp(x, 0, math.max(0, size.X - WIDTH)),
        math.clamp(y, 0, math.max(0, size.Y - (minimized and HEADER or HEIGHT)))
    )
end
local function clampCurrent()
    local p = frame.AbsolutePosition - gui.AbsolutePosition
    clampPosition(p.X, p.Y)
end
minimize.Activated:Connect(function()
    minimized = not minimized
    for _, item in ipairs(body) do item.Visible = not minimized end
    frame.Size = UDim2.fromOffset(WIDTH, minimized and HEADER or HEIGHT)
    minimize.Text = minimized and "+" or "-"
    clampCurrent()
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
    if input == dragInput then dragInput = nil end
end))
table.insert(connections, gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(clampCurrent))
task.defer(function() if alive then clampCurrent() end end)

-- WalkSpeed controls: add steps to the character's original speed.
-- Retry transient resets a few times, but do not continuously override the game.
local speedBonus = 0
local speedMode = "Motion"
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
    local color = Color3.fromRGB(49, 51, 61)
    if speedBonus == 0 then
        speedReset.Text = "Speed: Normal"
    elseif not humanoid then
        speedReset.Text = string.format("Wait: +%d", speedBonus)
        color = Color3.fromRGB(145, 95, 40)
    elseif speedMode == "Motion" and humanoid.WalkSpeed > 0 then
        speedReset.Text = string.format("Motion: %.0f/+%d", measuredSpeed, speedBonus)
        color = measuredSpeed > humanoid.WalkSpeed + 1 and Color3.fromRGB(30, 116, 63) or Color3.fromRGB(145, 95, 40)
    elseif humanoid.WalkSpeed <= 0 then
        speedReset.Text = "Speed: Paused"
        color = Color3.fromRGB(145, 95, 40)
    elseif appliedSpeed and math.abs(humanoid.WalkSpeed - appliedSpeed) < 0.01 then
        speedReset.Text = string.format("Speed: %.0f", humanoid.WalkSpeed)
        color = Color3.fromRGB(30, 116, 63)
    else
        local desired = originalSpeed and originalSpeed + speedBonus or humanoid.WalkSpeed + speedBonus
        speedReset.Text = string.format("Speed: %.0f/%.0f", humanoid.WalkSpeed, desired)
        color = Color3.fromRGB(145, 95, 40)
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
    retriesLeft = SPEED_RETRIES
    applySpeed(currentHumanoid())
end
speedMinus.Activated:Connect(function() changeSpeed(-SPEED_STEP) end)
speedPlus.Activated:Connect(function() changeSpeed(SPEED_STEP) end)
speedReset.Activated:Connect(function()
    speedBonus = 0
    restoreSpeed()
    showSpeed(currentHumanoid())
end)

speedModeButton.Activated:Connect(function()
    restoreSpeed()
    speedMode = speedMode == "Motion" and "WalkSpeed" or "Motion"
    speedModeButton.Text = "Speed mode: " .. speedMode
    applySpeed(currentHumanoid())
end)

local nextSpeedCheck = 0
table.insert(connections, player.CharacterAdded:Connect(function(character)
    restoreSpeed()
    removingCharacter = nil
    nextSpeedCheck = 0
    if speedBonus > 0 then showSpeed(nil) end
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

local function setTarget(humanoid)
    target = humanoid
    highlight.Adornee = humanoid and humanoid.Parent or nil
    highlight.Enabled = humanoid ~= nil
end

local function isPlayerModel(model)
    local node = model
    while node and node ~= workspace do
        if node:IsA("Model") and Players:GetPlayerFromCharacter(node) then
            return true
        end
        node = node.Parent
    end
    return false
end

local function aimPart(model)
    for _, name in ipairs({"UpperTorso", "Torso", "HumanoidRootPart", "Head"}) do
        local part = model:FindFirstChild(name)
        if part and part:IsA("BasePart") then return part end
    end
    if model.PrimaryPart then return model.PrimaryPart end
end

local function mobInfo(humanoid, character, root, mode)
    if not humanoid or not humanoid:IsDescendantOf(workspace) or humanoid.Health <= 0 then return end
    local model = humanoid.Parent
    if not model or not model:IsA("Model") or model == character or model:IsDescendantOf(character) then return end
    local owner = Players:GetPlayerFromCharacter(model)
    if owner == player then return end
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

local function candidate(humanoid, camera, character, root, params, acquiring)
    local model, part, distance = mobInfo(humanoid, character, root)
    if not model then return end
    local point = part.Position
    local screen, onScreen = camera:WorldToViewportPoint(point)
    if not onScreen or screen.Z <= 0 then return end
    local center = camera.ViewportSize * 0.5
    local offset = (Vector2.new(screen.X, screen.Y) - center).Magnitude
    -- Acquire only inside a radius equal to 35% of the shorter viewport side.
    if acquiring and offset > math.min(center.X, center.Y) * 0.7 then return end
    local direction = point - camera.CFrame.Position
    if direction.Magnitude < 0.1 then return end
    local hit = workspace:Raycast(camera.CFrame.Position, direction, params)
    if hit and not hit.Instance:IsDescendantOf(model) then return end
    return point, distance, offset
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
            if node:IsA("Model") and node:FindFirstChildOfClass("Humanoid") then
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

local function healthLabel(entry, model, humanoid, part)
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
    consider(humanoid, "native", humanoid.Health, humanoid.MaxHealth, false)
    entry.hpObserved = best and best.changed or false
    if not best then return "HP: unavailable" end
    -- A replicated CorpseLoot child is evidence of loot status, not a numeric HP source.
    if game.PlaceId == 107065386554237 and not Players:GetPlayerFromCharacter(model)
        and model:FindFirstChild("CorpseLoot") then
        return "Corpse loot detected"
    end
    -- RoZomboid has been observed to leave the native Humanoid at 100/100
    -- even on downed zombies. Never display that placeholder as real HP.
    if game.PlaceId == 107065386554237 and not Players:GetPlayerFromCharacter(model)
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
        entry.label.Text = string.format("%s | %.0f studs\n%s", displayName, mob.distance, healthLabel(entry, model, humanoid, mob.part))
    end
end

-- Snapshot numeric fields on a single mob for comparison after damage.
-- Unknown numeric fields are diagnostic candidates only, never automatic HP.
local function probeMobFields(model)
    local fields, count = {}, 0
    local nodes = model:GetDescendants()
    table.insert(nodes, 1, model)
    local function add(node, key, value)
        value = numericHealth(value)
        if value == nil or count >= 256 then return end
        fields[node] = fields[node] or {}
        if fields[node][key] == nil then count += 1 end
        fields[node][key] = value
    end
    for i, node in ipairs(nodes) do
        if i > 512 or count >= 256 then break end
        if not node:IsA("LuaSourceContainer") and not node:IsA("GuiObject") then
            for key, value in pairs(node:GetAttributes()) do
                add(node, "attr:" .. key, value)
            end
            if node:IsA("NumberValue") or node:IsA("IntValue") or node:IsA("StringValue") then
                add(node, "Value", node.Value)
            end
        end
    end
    return fields, count
end

-- On-demand local diagnostic of the nearest ESP mob; no uploads.
hpDebugButton.Activated:Connect(function()
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local closest, closestEntry, distance
    if root then
        for humanoid, entry in pairs(espEntries) do
            local model, _, dist = mobInfo(humanoid, character, root, "Mobs")
            if model and (not distance or dist < distance) then
                closest, closestEntry, distance = humanoid, entry, dist
            end
        end
    end
    if not closest then
        hpDebugButton.Text = "HP: enable Mobs ESP"
        task.delay(3, function()
            if alive then hpDebugButton.Text = "HP: Diagnostic" end
        end)
        return
    end
    local sources = closestEntry.healthSources or {}
    local changed = 0
    local report = {string.format("[GYAT HP] PlaceId=%s Mob=%s Humanoid=%g/%g",
        tostring(game.PlaceId), closest.Parent.Name, closest.Health, closest.MaxHealth)}
    for _, source in ipairs(sources) do
        local id = source.kind .. ":" .. source.key
        local history = closestEntry.healthHistory and closestEntry.healthHistory[source.node]
        local record = history and history[id]
        if record and record.changed then changed += 1 end
        if #report < 25 then
            table.insert(report, string.format("%s %s.%s = %s | changed=%s",
                source.kind, source.node.Name, source.key,
                tostring(record and record.last), tostring(record and record.changed == true)))
        end
    end
    local nativeHistory = closestEntry.healthHistory and closestEntry.healthHistory[closest]
    if nativeHistory and nativeHistory.native and nativeHistory.native.changed then changed += 1 end
    local fields, fieldCount = probeMobFields(closest.Parent)
    local previousFields = closestEntry.hpProbe
    local differences, firstChange = 0, nil
    if previousFields then
        for node, values in pairs(fields) do
            local old = previousFields[node]
            if old then
                for key, value in pairs(values) do
                    if old[key] ~= nil and old[key] ~= value then
                        differences += 1
                        firstChange = firstChange or (node.Name .. "." .. key)
                        if differences <= 24 then
                            table.insert(report, string.format("Candidate %s.%s: %g -> %g", node.Name, key, old[key], value))
                        end
                    end
                end
            end
        end
    end
    local fieldLines = {}
    local function fieldPath(node, key)
        local names = {}
        local current = node
        while current and current ~= closest.Parent do
            table.insert(names, 1, current.Name)
            current = current.Parent
        end
        table.insert(names, 1, closest.Parent.Name)
        return table.concat(names, ".") .. "." .. key
    end
    for node, values in pairs(fields) do
        local old = previousFields and previousFields[node]
        for key, value in pairs(values) do
            local before = old and old[key]
            local line = fieldPath(node, key) .. ": "
            if before ~= nil then
                line ..= string.format("%g -> %g%s", before, value, before == value and " (unchanged)" or " (changed)")
            else
                line ..= string.format("%g%s", value, previousFields and " (new)" or "")
            end
            table.insert(fieldLines, line)
        end
    end
    if previousFields then
        for node, values in pairs(previousFields) do
            for key, value in pairs(values) do
                if not fields[node] or fields[node][key] == nil then
                    table.insert(fieldLines, string.format("%s.%s: %g -> unavailable (removed)", node.Name, key, value))
                end
            end
        end
    end
    table.sort(fieldLines)
    table.insert(report, string.format("Numeric probe: %d fields, %d changed since previous sample on this mob", fieldCount, differences))
    table.insert(report, "All sampled numeric fields (not verified HP):")
    for _, line in ipairs(fieldLines) do table.insert(report, line) end
    closestEntry.hpProbe = fields
    local reportText = table.concat(report, "\n")
    print(reportText)
    -- Use the local clipboard only when the runtime exposes it.
    local copied = false
    if type(setclipboard) == "function" then
        copied = pcall(setclipboard, reportText)
    elseif type(toclipboard) == "function" then
        copied = pcall(toclipboard, reportText)
    end
    hpDebugButton.TextSize = 10
    hpDebugButton.Text = previousFields
        and string.format("HP: %d/%d | Fields: %d changed", changed, #sources + 1, differences)
        or string.format("HP: %d/%d | Sample saved", changed, #sources + 1)
    hpDebugButton.Text = hpDebugButton.Text .. (copied and "\nCopied!" or "\nSee report")
    if not copied then
        -- Fallback: selectable local text, without a network request.
        local existing = gui:FindFirstChild("HPReport")
        if existing then existing:Destroy() end
        local panel = Instance.new("Frame")
        panel.Name = "HPReport"
        panel.Size = UDim2.fromScale(0.8, 0.7)
        panel.Position = UDim2.fromScale(0.1, 0.15)
        panel.BackgroundColor3 = Color3.fromRGB(25, 26, 32)
        panel.ZIndex = 20
        panel.Parent = gui
        local closeReport = Instance.new("TextButton")
        closeReport.Size = UDim2.new(1, -12, 0, 30)
        closeReport.Position = UDim2.fromOffset(6, 6)
        closeReport.Text = "Close | Copy report below"
        closeReport.TextColor3 = Color3.new(1, 1, 1)
        closeReport.BackgroundColor3 = Color3.fromRGB(50, 51, 60)
        closeReport.ZIndex = 21
        closeReport.Parent = panel
        closeReport.Activated:Connect(function() panel:Destroy() end)
        local box = Instance.new("TextBox")
        box.Size = UDim2.new(1, -12, 1, -48)
        box.Position = UDim2.fromOffset(6, 42)
        box.BackgroundColor3 = Color3.fromRGB(35, 36, 42)
        box.TextColor3 = Color3.new(1, 1, 1)
        box.TextSize = 13
        box.TextWrapped = true
        box.MultiLine = true
        box.ClearTextOnFocus = false
        box.TextXAlignment = Enum.TextXAlignment.Left
        box.TextYAlignment = Enum.TextYAlignment.Top
        box.Text = reportText
        box.ZIndex = 21
        box.Parent = panel
    end
    if not enabled then
        status.Text = previousFields
            and (firstChange and ("Changed: " .. firstChange) or "No numeric field changed")
            or string.format("%s | Hit, then tap HP again", closest.Parent.Name)
    end
end)

local function register(object)
    if object:IsA("Humanoid") then humanoids[object] = true end
    if object:IsA("BillboardGui") then indexedBillboards[object] = true end
end
local function syncIndex(wasActive)
    local active = enabled or espEnabled
    if active and not wasActive then
        for _, object in ipairs(workspace:GetDescendants()) do register(object) end
    elseif not active then
        table.clear(humanoids)
        table.clear(indexedBillboards)
        table.clear(externalHealthBillboards)
        nextBillboardScan = 0
    end
end
table.insert(connections, workspace.DescendantAdded:Connect(function(object)
    if enabled or espEnabled then register(object) end
end))
table.insert(connections, workspace.DescendantRemoving:Connect(function(object)
    if object:IsA("BillboardGui") then indexedBillboards[object] = nil end
    if object:IsA("Humanoid") then
        humanoids[object] = nil
        removeEsp(object)
        if object == target then setTarget(nil) end
    end
end))

local function setEnabled(value)
    local wasActive = enabled or espEnabled
    enabled = value
    setTarget(nil)
    nextEsp = 0
    nextSearch = 0
    nextStatus = 0
    toggle.Text = enabled and "Aimbot: ON" or "Aimbot: OFF"
    toggle.BackgroundColor3 = enabled and Color3.fromRGB(30, 116, 63) or Color3.fromRGB(49, 51, 61)
    status.Text = enabled and "Searching for visible NPCs..." or "NPCs only | Ready"
    syncIndex(wasActive)
end
toggle.Activated:Connect(function() setEnabled(not enabled) end)
espButton.Activated:Connect(function()
    local wasActive = enabled or espEnabled
    espModeIndex = espModeIndex % #ESP_MODES + 1
    espEnabled = espModeIndex ~= 1
    espButton.Text = "ESP: " .. ESP_MODES[espModeIndex]
    espButton.BackgroundColor3 = espEnabled and Color3.fromRGB(30, 116, 63) or Color3.fromRGB(49, 51, 61)
    nextEsp = 0
    nextBillboardScan = 0
    table.clear(externalHealthBillboards)
    clearEsp()
    syncIndex(wasActive)
end)
table.insert(connections, RunService.Heartbeat:Connect(function()
    if not alive or not espEnabled or os.clock() < nextEsp then return end
    nextEsp = os.clock() + 0.2
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local ownHumanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not root or not root:IsA("BasePart") or not ownHumanoid or ownHumanoid.Health <= 0 then
        clearEsp()
        return
    end
    updateEsp(character, root)
end))
rangeButton.Activated:Connect(function()
    rangeIndex = rangeIndex % #ranges + 1
    rangeButton.Text = string.format("Range: %d studs", ranges[rangeIndex])
    setTarget(nil)
    nextSearch = 0
    nextEsp = 0
    clearEsp()
end)

table.insert(connections, player.CharacterRemoving:Connect(function(character)
    removingCharacter = character
    restoreSpeed()
    if speedBonus > 0 then showSpeed(nil) end
    if enabled then setEnabled(false) end
    clearEsp()
end))

local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
RunService:BindToRenderStep(RENDER_KEY, Enum.RenderPriority.Camera.Value + 1, function(dt)
    if not alive or not enabled then return end
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local ownHumanoid = character and character:FindFirstChildOfClass("Humanoid")
    local camera = workspace.CurrentCamera
    if not root or not root:IsA("BasePart") or not ownHumanoid or ownHumanoid.Health <= 0 then
        setEnabled(false)
        status.Text = "Character unavailable"
        return
    end
    if not camera then setTarget(nil); return end
    rayParams.FilterDescendantsInstances = {character}
    local now = os.clock()
    local point, distance = candidate(target, camera, character, root, rayParams, false)
    if not point and target then setTarget(nil); nextSearch = 0 end
    if not point and now >= nextSearch then
        nextSearch = now + 0.15
        local best, bestOffset, bestDistance = nil, math.huge, math.huge
        for humanoid in pairs(humanoids) do
            local p, d, offset = candidate(humanoid, camera, character, root, rayParams, true)
            if p and (offset < bestOffset or (offset == bestOffset and d < bestDistance)) then
                best, bestOffset, bestDistance = humanoid, offset, d
                point, distance = p, d
            end
        end
        if best then setTarget(best) end
    end
    if point and target then
        local eye = camera.CFrame.Position
        local desired = CFrame.lookAt(eye, point)
        camera.CFrame = camera.CFrame:Lerp(desired, 1 - math.exp(-18 * math.clamp(dt, 0, 0.1)))
        if now >= nextStatus then
            status.Text = string.format("%s | %.0f studs", target.Parent.Name, distance)
            nextStatus = now + 0.15
        end
    elseif now >= nextStatus then
        status.Text = "No visible NPC in range"
        nextStatus = now + 0.15
    end
end)

-- Camera anti-drift: preserve orientation AND orbit around the current focus.
-- Read connected gamepads even if the last-input device changed briefly.
local DRIFT_KEY = "GyatCameraAntiDrift"
local driftLevels = {0, 0.25, 0.35, 0.45, 0.60, 0.75, 0.90, 1, "Direct", "Stable", "Reset"}
local resetMode = game.PlaceId == 107065386554237
local neutralCamera, neutralRoot, neutralPad, neutralRotation, neutralOffset
local neutralTurning = false
local neutralResetTried = false
local neutralPauseUntil = 0
local nativeCameraInput, nativeModuleChecked
local directMode = false
local stableMode = false
local stableCamera, stableType, stableAnchor, stableDistance
local lastStickEvent = -math.huge
local eventStick = Vector2.zero
local DIRECT_TURN_RATE = math.rad(120)
local driftLevel = resetMode and #driftLevels or 3
local STICK_RELEASE = resetMode and 0.15 or 0.30
local STICK_RESUME = resetMode and 0.20 or 0.35
local driftCamera, driftSubject, driftPad, driftRotation, driftOrbit
local stickTurning = false
local lastStickPad
local lastManualCamera = -math.huge
local driftParams = RaycastParams.new()
driftParams.FilterType = Enum.RaycastFilterType.Exclude
driftParams.RespectCanCollide = true

local function resetDrift()
    neutralCamera, neutralRoot, neutralPad, neutralRotation, neutralOffset = nil, nil, nil, nil, nil
    neutralTurning, neutralResetTried = false, false
    if stableCamera and stableCamera.Parent and stableCamera.CameraType == Enum.CameraType.Scriptable and stableType then
        stableCamera.CameraType = stableType
    end
    stableCamera, stableType, stableAnchor, stableDistance = nil, nil, nil, nil
    driftCamera, driftSubject, driftPad, driftRotation, driftOrbit = nil, nil, nil, nil, nil
    stickTurning = false
end

driftButton.Activated:Connect(function()
    driftLevel = driftLevel % #driftLevels + 1
    local level = driftLevels[driftLevel]
    stableMode = level == "Stable"
    resetMode = level == "Reset"
    directMode = level == "Direct" or stableMode
    -- Direct integrates only intentional right-stick input, independently
    -- of the native camera's residual rotation.
    STICK_RESUME = resetMode and 0.20 or (stableMode and 0.98 or (directMode and 0.90 or (level == 1 and 0.98 or level)))
    STICK_RELEASE = math.max(0, STICK_RESUME - 0.05)
    if resetMode then
        driftButton.Text = "Anti-Drift: Reset"
    elseif stableMode then
        driftButton.Text = "Anti-Drift: Stable"
    elseif directMode then
        driftButton.Text = "Anti-Drift: Direct"
    else
        driftButton.Text = level == 0 and "Anti-Drift: OFF" or string.format("Anti-Drift: %d%%", math.round(level * 100))
    end
    resetDrift()
end)

table.insert(connections, UserInputService.InputChanged:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Thumbstick2 then
        lastStickPad = input.UserInputType
        eventStick = Vector2.new(input.Position.X, input.Position.Y)
        lastStickEvent = os.clock()
        lastManualCamera = -math.huge
    elseif input.UserInputType == Enum.UserInputType.MouseMovement then
        if input.Delta.Magnitude > 2 and (not directMode or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)) then
            lastManualCamera = os.clock(); lastStickPad = nil
        end
    elseif input.UserInputType == Enum.UserInputType.Touch then
        if not stableMode and input.Delta.Magnitude > 0 then lastManualCamera = os.clock(); lastStickPad = nil end
    end
end))
table.insert(connections, UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Thumbstick2 then
        lastStickPad = input.UserInputType
        eventStick = Vector2.new(input.Position.X, input.Position.Y)
        lastStickEvent = os.clock()
    elseif resetMode and (input.KeyCode == Enum.KeyCode.ButtonR3 or input.KeyCode == Enum.KeyCode.B) then
        neutralPauseUntil = os.clock() + 0.4
        resetDrift()
    elseif stableMode and stableCamera and input.KeyCode == Enum.KeyCode.ButtonR3 then
        -- Cycle distance without requiring the native camera controller.
        stableDistance = stableDistance > 16 and 6 or math.min(stableDistance + 6, 24)
    elseif (not stableMode and input.UserInputType == Enum.UserInputType.Touch)
        or input.KeyCode == Enum.KeyCode.Left or input.KeyCode == Enum.KeyCode.Right then
        lastManualCamera = os.clock()
        lastStickPad = nil
    end
end))

table.insert(connections, UserInputService.InputEnded:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Thumbstick2 then
        eventStick = Vector2.zero
        lastStickEvent = os.clock()
    end
end))

local function readStick()
    local last = UserInputService:GetLastInputType()
    local pads = UserInputService:GetConnectedGamepads()
    local chosen, magnitude, stick
    for _, pad in ipairs(pads) do
        for _, input in ipairs(UserInputService:GetGamepadState(pad)) do
            if input.KeyCode == Enum.KeyCode.Thumbstick2 then
                local vector = Vector2.new(input.Position.X, input.Position.Y)
                local value = vector.Magnitude
                if pad == lastStickPad or pad == last or value >= STICK_RESUME
                    or (#pads == 1 and os.clock() - lastManualCamera > 0.5) then
                    if not chosen or value > magnitude then chosen, magnitude, stick = pad, value, vector end
                end
                break
            end
        end
    end
    return chosen, magnitude, stick
end

-- Reset residual camera state on focus changes, disconnection and menu transitions.
local function clearResidualInput()
    eventStick = Vector2.zero
    lastStickEvent = -math.huge
    lastStickPad = nil
    resetDrift()
    neutralPauseUntil = os.clock() + 0.15
end
table.insert(connections, UserInputService.WindowFocusReleased:Connect(clearResidualInput))
table.insert(connections, UserInputService.WindowFocused:Connect(clearResidualInput))
table.insert(connections, UserInputService.GamepadDisconnected:Connect(clearResidualInput))
table.insert(connections, UserInputService.TextBoxFocusReleased:Connect(clearResidualInput))
local guiService = game:GetService("GuiService")
table.insert(connections, guiService.MenuOpened:Connect(clearResidualInput))
table.insert(connections, guiService.MenuClosed:Connect(clearResidualInput))

-- The stock Roblox CameraInput module resets device state on input-enable changes.
-- Use its exposed functions only when present and only once per neutral interval.
local function resetNativeCameraInput()
    if not nativeModuleChecked then
        nativeModuleChecked = true
        local scripts = player:FindFirstChild("PlayerScripts")
        local module = scripts and scripts:FindFirstChild("PlayerModule")
        local cameras = module and module:FindFirstChild("CameraModule")
        local input = cameras and cameras:FindFirstChild("CameraInput")
        if input and input:IsA("ModuleScript") then
            local ok, api = pcall(require, input)
            if ok and type(api) == "table" and type(api.getInputEnabled) == "function"
                and type(api.setInputEnabled) == "function" then nativeCameraInput = api end
        end
    end
    local api = nativeCameraInput
    if not alive or not resetMode or enabled or neutralTurning or not api then return end
    local ok, active = pcall(api.getInputEnabled)
    if ok and active then
        local disabled = pcall(api.setInputEnabled, false)
        if disabled then pcall(api.setInputEnabled, true) end
    end
end

-- Preserve the game's native camera while the stick is moving; when neutral,
-- retain the last intentional pose relative to the avatar, not the world.
-- No CameraType takeover and no forced turn-rate or 100% deadzone.
local function applyNeutralReset(camera, character, root, pad, magnitude)
    if os.clock() < neutralPauseUntil then resetDrift(); return end
    local current = camera.CFrame
    local function remember()
        neutralRotation = current.Rotation
        neutralOffset = current.Position - root.Position
    end
    if neutralCamera ~= camera or neutralRoot ~= root or neutralPad ~= pad then
        resetDrift()
        neutralCamera, neutralRoot, neutralPad = camera, root, pad
        remember()
    end
    local wasTurning = neutralTurning
    neutralTurning = magnitude > (wasTurning and STICK_RELEASE or STICK_RESUME)
    if neutralTurning then
        neutralResetTried = false
        remember()
        driftButton.Text = "Reset | Turning"
        return
    end
    if wasTurning then
        eventStick = Vector2.zero
        lastStickEvent = -math.huge
    end
    local deviation = math.acos(math.clamp(current.LookVector:Dot(neutralRotation.LookVector), -1, 1))
    if deviation > math.rad(0.35) and not neutralResetTried then
        neutralResetTried = true
        -- The stock module may not exist in custom-camera experiences.
        if camera.CameraType == Enum.CameraType.Custom or camera.CameraType == Enum.CameraType.Follow then
            task.spawn(resetNativeCameraInput)
        end
    end
    local focus = root.Position + Vector3.new(0, 2, 0)
    local position = root.Position + neutralOffset
    local offset = position - focus
    if offset.Magnitude > 1 then
        driftParams.FilterDescendantsInstances = {character}
        local hit = workspace:Raycast(focus, offset, driftParams)
        if hit then position = focus + offset.Unit * math.max(0.1, hit.Distance - 0.25) end
    end
    -- Avoid replacing the native eye position in first person.
    if neutralOffset.Magnitude <= 3 then position = current.Position end
    camera.CFrame = CFrame.new(position) * neutralRotation
    driftButton.Text = string.format("Reset | Stick %.0f%%", math.clamp(magnitude, 0, 1) * 100)
end

RunService:BindToRenderStep(DRIFT_KEY, Enum.RenderPriority.Last.Value, function(dt)
    if not alive or STICK_RESUME == 0 or enabled or UserInputService:GetFocusedTextBox()
        or os.clock() - lastManualCamera < 0.5 then
        resetDrift()
        return
    end
    local camera = workspace.CurrentCamera
    local character = player.Character
    local subject = camera and camera.CameraSubject
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local ownHumanoid = character and character:FindFirstChildOfClass("Humanoid")
    local nearbyCustom = (stableMode or resetMode) and game.PlaceId == 107065386554237 and camera
        and camera.CameraType == Enum.CameraType.Scriptable and root and root:IsA("BasePart")
        and ownHumanoid and ownHumanoid.Health > 0
        and (camera.CFrame.Position - root.Position).Magnitude <= 50
        and (not subject or subject:IsDescendantOf(character))
    local nativeCamera = camera and (camera.CameraType == Enum.CameraType.Custom or camera.CameraType == Enum.CameraType.Follow)
    local ownedStable = stableMode and camera and camera == stableCamera and camera.CameraType == Enum.CameraType.Scriptable
    if not camera or not character or not (nativeCamera or ownedStable or nearbyCustom)
        or (not nearbyCustom and not ownedStable and (not subject or not subject:IsDescendantOf(character))) then
        resetDrift()
        if stableMode then driftButton.Text = "Stable | Camera not eligible"
        elseif resetMode then driftButton.Text = "Reset | Camera not eligible" end
        return
    end
    local pad, magnitude, stick = readStick()
    if not pad then
        resetDrift()
        if stableMode then driftButton.Text = "Stable | No gamepad"
        elseif resetMode then driftButton.Text = "Reset | No gamepad" end
        return
    end
    if resetMode then
        if not root or not root:IsA("BasePart") or not ownHumanoid or ownHumanoid.Health <= 0 then resetDrift(); return end
        applyNeutralReset(camera, character, root, pad, magnitude)
        return
    end
    local current = camera.CFrame
    local function rememberView()
        driftRotation = current.Rotation
        local offset = current.Position - camera.Focus.Position
        driftOrbit = offset.Magnitude > 1 and offset.Unit or nil
    end
    if driftCamera ~= camera or driftSubject ~= subject or driftPad ~= pad then
        resetDrift()
        driftCamera, driftSubject, driftPad = camera, subject, pad
        rememberView()
        stickTurning = magnitude > STICK_RELEASE
    end
    if stableMode then
        if not root or not root:IsA("BasePart") or not ownHumanoid or ownHumanoid.Health <= 0 then resetDrift(); return end
        if not stableCamera then
            stableCamera, stableType, stableAnchor = camera, camera.CameraType, root
            -- Anchor the orbit to the avatar, never to the game's stale Focus.
            local center = root.Position + Vector3.new(0, 2, 0)
            local offset = current.Position - center
            stableDistance = math.clamp(offset.Magnitude, 4, 24)
            local heading = offset.Magnitude > 0.1 and -offset.Unit or current.LookVector
            local pitch = math.clamp(math.asin(math.clamp(heading.Y, -1, 1)), math.rad(-80), math.rad(80))
            local yaw = math.atan2(-heading.X, -heading.Z)
            driftRotation = CFrame.fromOrientation(pitch, yaw, 0)
            driftOrbit = nil
            camera.CameraType = Enum.CameraType.Scriptable
        elseif stableAnchor ~= root then
            resetDrift()
            return
        end
        -- A stuck, unchanged input must not keep turning indefinitely.
        -- This is deliberately strict; a perfectly steady hold may time out.
        local rawMagnitude = magnitude
        if os.clock() - lastStickEvent > 0.25 or lastStickPad ~= pad or eventStick.Magnitude < STICK_RELEASE
            or rawMagnitude < STICK_RELEASE then
            magnitude, stick = 0, Vector2.zero
        else
            stick, magnitude = eventStick, eventStick.Magnitude
        end
        driftButton.Text = string.format("Stable | Raw %.0f / %.0f%%", math.clamp(rawMagnitude, 0, 1) * 100, math.clamp(magnitude, 0, 1) * 100)
    end
    if stickTurning then
        stickTurning = magnitude > STICK_RELEASE
    else
        stickTurning = magnitude >= STICK_RESUME
    end
    if stickTurning then
        if not directMode then
            rememberView()
            return
        end
        -- Never adopt the native camera's yaw/pitch in Direct mode after
        -- acquiring the view. Stop integrating as soon as the stick is released.
        local pitch, yaw = driftRotation:ToOrientation()
        local delta = DIRECT_TURN_RATE * math.clamp(dt, 0, 0.05)
        local vector = magnitude > 1 and stick.Unit or stick
        local rotation = CFrame.fromOrientation(
            math.clamp(pitch + vector.Y * delta, math.rad(-80), math.rad(80)),
            yaw - vector.X * delta, 0)
        if driftOrbit then
            driftOrbit = rotation:VectorToWorldSpace(driftRotation:VectorToObjectSpace(driftOrbit))
        end
        driftRotation = rotation
    end

    if not driftRotation then return end
    local focus = stableMode and (stableAnchor.Position + Vector3.new(0, 2, 0)) or camera.Focus.Position
    local distance = stableMode and stableDistance or (current.Position - focus).Magnitude
    -- First person: keep native eye position. Third person: keep the orbit
    -- on the last intentional heading while still following the moving focus.
    local position = current.Position
    if distance > 1 then
        local offset = (stableMode and -driftRotation.LookVector or (driftOrbit or -driftRotation.LookVector)) * distance
        driftParams.FilterDescendantsInstances = {character}
        local hit = workspace:Raycast(focus, offset, driftParams)
        if hit then offset = offset.Unit * math.max(0.1, hit.Distance - 0.25) end
        position = focus + offset
    end
    if stableMode then
        camera.Focus = CFrame.new(focus)
        camera.CFrame = CFrame.lookAt(position, focus)
    else
        camera.CFrame = CFrame.new(position) * driftRotation
    end
end)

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
    if not root or not root:IsA("BasePart") or root.Anchored or not humanoid
        or humanoid.Health <= 0 or humanoid.SeatPart then return end
    local velocity = root.AssemblyLinearVelocity
    local speed = -velocity.Y
    if speed < MIN_FALL_SPEED or humanoid.FloorMaterial ~= Enum.Material.Air then return end
    local state = humanoid:GetState()
    if state == Enum.HumanoidStateType.Swimming or state == Enum.HumanoidStateType.Climbing then return end

    local footOffset = root.Size.Y * 0.5 + humanoid.HipHeight
    if humanoid.RigType == Enum.HumanoidRigType.R6 then
        local leg = character:FindFirstChild("Left Leg")
        footOffset += leg and leg:IsA("BasePart") and leg.Size.Y or 2
    end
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
    restoreSpeed()
    enabled = false
    espEnabled = false
    clearEsp()
    RunService:UnbindFromRenderStep(RENDER_KEY)
    RunService:UnbindFromRenderStep(DRIFT_KEY)
    resetDrift()
    table.clear(humanoids)
    table.clear(indexedBillboards)
    table.clear(externalHealthBillboards)
    for _, connection in ipairs(connections) do connection:Disconnect() end
    target = nil
end)
