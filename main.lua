-- GYAT HUB v0.40 | Local visual effects
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local CollectionService = game:GetService("CollectionService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local VERSION = "0.40"
local UPDATE_URL = "https://raw.githubusercontent.com/kurofunways-cpu/Gyat/main/main.lua"

local previous = playerGui:FindFirstChild("GyatHub")
if previous then previous:Destroy() end

local CONFIG_FILE = "GyatHubSettings.json"
local defaults = {distance = 8, minimized = false, tool = ""}
local session = shared
if type(getgenv) == "function" then
    local ok, env = pcall(getgenv)
    if ok and type(env) == "table" then session = env end
end
if type(session) ~= "table" then session = {} end
local saved = session.GyatHubSettings
if type(saved) ~= "table" and type(readfile) == "function" then
    local ok, data = pcall(function()
        return HttpService:JSONDecode(readfile(CONFIG_FILE))
    end)
    if ok and type(data) == "table" then saved = data end
end
local settings = table.clone(defaults)
if type(saved) == "table" then
    for _, key in ipairs({"minimized"}) do
        if type(saved[key]) == "boolean" then settings[key] = saved[key] end
    end
    if type(saved.distance) == "number" and saved.distance == saved.distance then
        settings.distance = math.clamp(math.floor(saved.distance + 0.5), 1, 100)
    end
    if type(saved.tool) == "string" then settings.tool = saved.tool end
    for _, key in ipairs({"x", "y"}) do
        if type(saved[key]) == "number" and math.abs(saved[key]) < 100000 then settings[key] = saved[key] end
    end
end
local function saveSettings()
    session.GyatHubSettings = table.clone(settings)
    if type(writefile) == "function" then
        local ok = pcall(function()
            writefile(CONFIG_FILE, HttpService:JSONEncode(settings))
        end)
        if not ok then warn("GYAT: settings saved for current session only") end
    end
end

local gui = Instance.new("ScreenGui")
gui.Name = "GyatHub"
gui.ResetOnSpawn = false
gui.DisplayOrder = 20
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local frame = Instance.new("Frame")
local WIDTH, HEIGHT, HEADER = 182, 214, 30
frame.Size = UDim2.fromOffset(WIDTH, HEIGHT)
frame.Position = UDim2.new(1, -WIDTH - 8, 0.2, 0)
frame.ClipsDescendants = true
frame.BackgroundColor3 = Color3.fromRGB(23, 24, 30)
frame.BorderSizePixel = 0
frame.Parent = gui

local function round(object, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius)
    corner.Parent = object
end
round(frame, 12)

local function label(text, y, size, color)
    local item = Instance.new("TextLabel")
    item.Size = UDim2.new(1, -12, 0, 20)
    item.Position = UDim2.fromOffset(6, y)
    item.BackgroundTransparency = 1
    item.Font = Enum.Font.GothamBold
    item.TextSize = size
    item.TextColor3 = color
    item.Text = text
    item.Parent = frame
    return item
end

local function button(text, y)
    local item = Instance.new("TextButton")
    item.Size = UDim2.new(1, -12, 0, 27)
    item.Position = UDim2.fromOffset(6, y)
    item.BackgroundColor3 = Color3.fromRGB(49, 51, 61)
    item.TextColor3 = Color3.new(1, 1, 1)
    item.Font = Enum.Font.GothamBold
    item.TextSize = 12
    item.Text = text
    item.Parent = frame
    round(item, 8)
    return item
end

local title = label("GYAT v" .. VERSION, 4, 13, Color3.fromRGB(240, 240, 245))
title.Size = UDim2.new(1, -64, 0, 24)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Active = true
local greenButton = button("Mark tree", 32)
local update = button("Update Script", 32)
for _, item in ipairs({greenButton, update}) do
    item.Size = UDim2.fromOffset(82, 27)
    item.TextSize = 10
end
greenButton.BackgroundColor3 = Color3.fromRGB(30, 116, 63)
update.Position = UDim2.fromOffset(94, 32)
local walk = button("Walk to nearest tree", 62)
local toolButton = button("Choose tool", 92)
local hitButton = button("Hit green trees", 92)
for _, item in ipairs({toolButton, hitButton}) do
    item.Size = UDim2.fromOffset(82, 27)
    item.TextSize = 10
end
toolButton.TextTruncate = Enum.TextTruncate.AtEnd
hitButton.Position = UDim2.fromOffset(94, 92)
local distanceLabel = label("Distance (studs)", 122, 11, Color3.fromRGB(180, 184, 196))
distanceLabel.Size = UDim2.new(1, -65, 0, 25)
distanceLabel.TextXAlignment = Enum.TextXAlignment.Left
local distanceBox = Instance.new("TextBox")
distanceBox.Size = UDim2.fromOffset(48, 25)
distanceBox.Position = UDim2.new(1, -54, 0, 122)
distanceBox.BackgroundColor3 = Color3.fromRGB(49, 51, 61)
distanceBox.TextColor3 = Color3.new(1, 1, 1)
distanceBox.Font = Enum.Font.GothamBold
distanceBox.TextSize = 12
distanceBox.Text = tostring(settings.distance)
distanceBox.ClearTextOnFocus = false
distanceBox.Parent = frame
round(distanceBox, 8)
local selectionStatus = label("0 trees marked green", 148, 10, Color3.fromRGB(180, 184, 196))
local walkStatus = label("Ready", 168, 10, Color3.fromRGB(180, 184, 196))
walkStatus.TextScaled = true
local statusLimit = Instance.new("UITextSizeConstraint")
statusLimit.MaxTextSize = 10
statusLimit.MinTextSize = 8
statusLimit.Parent = walkStatus
local diagnostic = label("Last issue: none", 189, 9, Color3.fromRGB(255, 180, 100))
diagnostic.TextWrapped = true
diagnostic.TextScaled = true
local function reportIssue(message)
    diagnostic.Text = tostring(message)
    warn("GYAT: " .. tostring(message))
end

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(24, 24)
close.Position = UDim2.new(1, -26, 0, 3)
close.BackgroundTransparency = 1
close.Text = "X"
close.TextColor3 = Color3.fromRGB(180, 184, 196)
close.TextSize = 12
close.Parent = frame

local RED = Color3.fromRGB(255, 0, 0)
local GREEN = Color3.fromRGB(0, 255, 0)
local selectingGreen = false
if session.GyatMarkedWorkspace ~= workspace or type(session.GyatMarkedTrees) ~= "table" then
    session.GyatMarkedWorkspace = workspace
    session.GyatMarkedTrees = {}
    session.GyatMarkedSpots = {}
end
if type(session.GyatMarkedSpots) ~= "table" then session.GyatMarkedSpots = {} end
local markedSpots = session.GyatMarkedSpots
local oldMarks = session.GyatMarkedTrees
local markedTrees = {}
session.GyatMarkedTrees = markedTrees
local originals = setmetatable({}, { __mode = "k" })
local connections = {}
local alive = true
local pending = false

local minimized = settings.minimized
local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(24, 24)
minimize.Position = UDim2.new(1, -52, 0, 3)
minimize.BackgroundColor3 = Color3.fromRGB(49, 51, 61)
minimize.TextColor3 = Color3.new(1, 1, 1)
minimize.TextSize = 16
minimize.Text = "-"
minimize.Parent = frame
round(minimize, 6)

local body = {greenButton, update, walk, toolButton, hitButton, distanceLabel, distanceBox, selectionStatus, walkStatus, diagnostic}
local function clampPosition(x, y)
    local viewport = gui.AbsoluteSize
    if viewport.X <= 0 or viewport.Y <= 0 then return end
    local height = minimized and HEADER or HEIGHT
    frame.Position = UDim2.fromOffset(
        math.clamp(x, 0, math.max(0, viewport.X - WIDTH)),
        math.clamp(y, 0, math.max(0, viewport.Y - height))
    )
end

local function applyMinimized()
    for _, item in ipairs(body) do item.Visible = not minimized end
    frame.Size = UDim2.fromOffset(WIDTH, minimized and HEADER or HEIGHT)
    minimize.Text = minimized and "+" or "-"
end
local function savePosition()
    local viewport = gui.AbsoluteSize
    if viewport.X > 0 and viewport.Y > 0 then
        local p = frame.Position
        local x = p.X.Scale * viewport.X + p.X.Offset
        local y = p.Y.Scale * viewport.Y + p.Y.Offset
        settings.x, settings.y = x, y
    end
    saveSettings()
end
applyMinimized()
if settings.x and settings.y then
    frame.Position = UDim2.fromOffset(settings.x, settings.y)
    task.defer(function()
        if alive then clampPosition(settings.x, settings.y) end
    end)
end
minimize.Activated:Connect(function()
    minimized = not minimized
    settings.minimized = minimized
    if minimized and distanceBox:IsFocused() then distanceBox:ReleaseFocus() end
    applyMinimized()
    local p = frame.AbsolutePosition
    clampPosition(p.X - gui.AbsolutePosition.X, p.Y - gui.AbsolutePosition.Y)
    savePosition()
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
        savePosition()
    end
end))
table.insert(connections, gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
    local p = frame.AbsolutePosition - gui.AbsolutePosition
    clampPosition(p.X, p.Y)
end))


local function treeName(node)
    return node.Name:lower():gsub("Á", "a"):gsub("á", "a"):gsub("[^%w]", "")
end
local function namedTree(node)
    local name = treeName(node)
    return CollectionService:HasTag(node, "Tree")
        or CollectionService:HasTag(node, "Trees")
        or name:match("^tree") ~= nil
        or name:match("trees?%d*$") ~= nil
        or name:match("^arvore") ~= nil
end
local function treeRoot(object)
    local node = object
    local highestModel
    local candidate
    while node and node ~= workspace do
        local name = treeName(node)
        local group = (node:IsA("Folder") and namedTree(node))
            or name == "trees" or name == "arvores"
            or CollectionService:HasTag(node, "Trees")
        if group then
            return highestModel or candidate or (object:IsA("BasePart") and object or nil)
        end
        if node:IsA("Model") then
            highestModel = node
            if namedTree(node) then candidate = node end
        elseif node:IsA("BasePart") and namedTree(node) then
            candidate = candidate or node
        elseif node:IsA("Folder") and candidate then
            return candidate
        end
        -- Prefer an individual model rather than its named trunk/leaf.
        if candidate and node:IsA("Model") and not namedTree(node)
            and candidate:IsA("BasePart") then
            candidate = node
        end
        node = node.Parent
    end
    return candidate
end

local function hasTreeParts(tree)
    if not tree or not tree:IsDescendantOf(workspace) then return false end
    if tree:IsA("BasePart") then return true end
    return tree:FindFirstChildWhichIsA("BasePart", true) ~= nil
end

-- Keep a mark by spawn position as well as by live instance.
local treeSpots = setmetatable({}, {__mode = "k"})
local function spawnPosition(tree)
    if tree:IsA("Model") then return tree:GetPivot().Position end
    if tree:IsA("BasePart") then return tree.Position end
end
local function findSpot(tree)
    local pos = spawnPosition(tree)
    if not pos then return nil end
    local best, bestDistance = nil, 3
    for _, spot in ipairs(markedSpots) do
        local delta = pos - spot.position
        local distance = Vector3.new(delta.X, 0, delta.Z).Magnitude
        if distance <= bestDistance and math.abs(delta.Y) <= 8 then
            best, bestDistance = spot, distance
        end
    end
    return best
end
local function rememberTree(tree)
    local spot = findSpot(tree)
    if not spot then
        local pos = spawnPosition(tree)
        if not pos then return end
        spot = {position = pos}
        table.insert(markedSpots, spot)
    end
    treeSpots[tree] = spot
    markedTrees[tree] = true
end
local function recoverTree(tree)
    if markedTrees[tree] then return true end
    local spot = findSpot(tree)
    if not spot then return false end
    for liveTree, liveSpot in pairs(treeSpots) do
        if liveSpot == spot and liveTree ~= tree and markedTrees[liveTree]
            and liveTree:IsDescendantOf(workspace) then return false end
    end
    treeSpots[tree] = spot
    markedTrees[tree] = true
    return true
end
local function forgetTree(tree)
    local spot = treeSpots[tree] or findSpot(tree)
    if spot then
        for i = #markedSpots, 1, -1 do
            if markedSpots[i] == spot then table.remove(markedSpots, i) end
        end
        for other, otherSpot in pairs(treeSpots) do
            if otherSpot == spot then markedTrees[other] = nil; treeSpots[other] = nil end
        end
    end
    markedTrees[tree] = nil
end

for tree in pairs(oldMarks) do
    if hasTreeParts(tree) then
        local part = tree:IsA("BasePart") and tree or tree:FindFirstChildWhichIsA("BasePart", true)
        local canonical = treeRoot(part) or tree
        if hasTreeParts(canonical) then rememberTree(canonical) end
    end
end
oldMarks = nil

local function isTree(object)
    return treeRoot(object) ~= nil
end

local function paint(object)
    if not object:IsA("BasePart") then return end
    local root = treeRoot(object)
    if not root then return end
    if originals[object] == nil then originals[object] = object.Color end
    object.Color = recoverTree(root) and GREEN or RED
end

local function restore()
    for part, color in pairs(originals) do
        if part.Parent then part.Color = color end
        originals[part] = nil
    end
end

local function updateStatus()
    local count = 0
    for tree in pairs(markedTrees) do
        if hasTreeParts(tree) then count += 1 end
    end
    selectionStatus.Text = selectingGreen and "Tap a tree in the world" or (tostring(count) .. " trees marked green")
end

local function queueStatus()
    if pending or not alive then return end
    pending = true
    task.defer(function()
        pending = false
        if alive then updateStatus() end
    end)
end

local function scan()
    for _, object in ipairs(workspace:GetDescendants()) do paint(object) end
    updateStatus()
end

local function selectTree(object, hitPosition, hitNormal)
    local tree = object and treeRoot(object)
    if not hasTreeParts(tree) then
        selectionStatus.Text = "Tree not identified"
        return false
    end
    if recoverTree(tree) then
        forgetTree(tree)
    else
        rememberTree(tree)
        local spot = treeSpots[tree]
        if spot and hitPosition then
            spot.hitOffset = hitPosition - spawnPosition(tree)
            spot.partName = object.Name
            spot.localHit = object.CFrame:PointToObjectSpace(hitPosition)
            spot.localNormal = hitNormal and object.CFrame:VectorToObjectSpace(hitNormal) or nil
        end
    end
    selectingGreen = false
    greenButton.Text = "Mark tree"
    greenButton.BackgroundColor3 = Color3.fromRGB(30, 116, 63)
    scan()
    return true
end

local function selectAt(position)
    if not selectingGreen then return end
    local camera = workspace.CurrentCamera
    if not camera then return end
    local ray = camera:ScreenPointToRay(position.X, position.Y)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = player.Character and {player.Character} or {}
    local hit = workspace:Raycast(ray.Origin, ray.Direction * 15000, params)
    if hit then selectTree(hit.Instance, hit.Position, hit.Normal) end
end
table.insert(connections, UserInputService.TouchTapInWorld:Connect(function(position, processed)
    if not processed and alive and selectingGreen then selectAt(position) end
end))
table.insert(connections, UserInputService.InputBegan:Connect(function(input, processed)
    if not processed and alive and selectingGreen and input.UserInputType == Enum.UserInputType.MouseButton1 then
        selectAt(input.Position)
    end
end))

table.insert(connections, workspace.DescendantAdded:Connect(function(object)
    if object:IsA("BasePart") then
        paint(object)
        queueStatus()
        task.defer(function()
            if alive and object:IsDescendantOf(workspace) then paint(object); queueStatus() end
        end)
    end
end))

table.insert(connections, workspace.DescendantRemoving:Connect(function(object)
    if markedTrees[object] then markedTrees[object] = nil; queueStatus() end
    local color = originals[object]
    if color then
        object.Color = color
        originals[object] = nil
        queueStatus()
    end
end))

for _, tag in ipairs({"Tree", "Trees"}) do
    table.insert(connections, CollectionService:GetInstanceAddedSignal(tag):Connect(function(object)
        if object:IsDescendantOf(workspace) then
            paint(object)
            for _, child in ipairs(object:GetDescendants()) do paint(child) end
            queueStatus()
        end
    end))
end

local stopDistance = settings.distance
local walking = false
local walkToken = 0
local activeHumanoid
local hitting = false
local hitToken = 0
local hitHumanoid
local activeHitTool
local releaseInput
local restoreAim
local approaching = false
local treeBase

local function readDistance()
    local number = tonumber(distanceBox.Text)
    if number and number == number then
        stopDistance = math.clamp(math.floor(number + 0.5), 1, 100)
    end
    distanceBox.Text = tostring(stopDistance)
    settings.distance = stopDistance
    saveSettings()
    return stopDistance
end

distanceBox.FocusLost:Connect(readDistance)

local function flat(vector)
    return Vector3.new(vector.X, 0, vector.Z)
end

-- Distance from character root to trunk edge along the approach direction.
local function trunkGap(root, trunk, point)
    local offset = flat(root.Position - point)
    if offset.Magnitude < 0.001 then return 0, offset, 0 end
    local direction = trunk.CFrame:VectorToObjectSpace(offset.Unit)
    local localPoint = trunk.CFrame:PointToObjectSpace(point)
    local half = trunk.Size * 0.5
    local radius = math.huge
    for _, axis in ipairs({"X", "Y", "Z"}) do
        local d = direction[axis]
        if math.abs(d) > 0.0001 then
            local edge = d > 0 and half[axis] or -half[axis]
            radius = math.min(radius, math.max(0, (edge - localPoint[axis]) / d))
        end
    end
    if radius == math.huge then radius = 0 end
    return math.max(0, offset.Magnitude - radius), offset, radius
end

-- Local anti-void support follows horizontally but stays at a fixed
-- height while airborne so normal jumps can land on it.
local support
local supportCharacter
local lastGroundY
local lastJump = 0
local TELEPORT_RANGE = 20
local NEAR_RANGE = 22
local travelGap = math.huge
local stalledSince
local function clearSupport()
    if support then support:Destroy(); support = nil end
    lastGroundY = nil
    supportCharacter = nil
    lastJump = 0
    stalledSince = nil
end

table.insert(connections, game:GetService("RunService").Heartbeat:Connect(function()
    if not alive then return end
    local moving = walking or approaching
    if not moving then
        if support then clearSupport() end
        return
    end
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root or not humanoid or humanoid.Health <= 0 then
        clearSupport()
        return
    end
    if supportCharacter ~= character then
        clearSupport()
        supportCharacter = character
    end
    local footOffset = root.Size.Y * 0.5 + humanoid.HipHeight
    if humanoid.RigType == Enum.HumanoidRigType.R6 then
        local leg = character:FindFirstChild("Left Leg")
        footOffset += leg and leg.Size.Y or 2
    end
    local feetY = root.Position.Y - footOffset
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = support and {character, support} or {character}
    params.RespectCanCollide = true
    local ground = workspace:Raycast(root.Position, Vector3.new(0, -(footOffset + 5), 0), params)
    local nearGround = ground and ground.Normal.Y > 0.35
        and ground.Position.Y <= feetY + 0.5
    if nearGround then
        if not support or ground.Position.Y >= support.Position.Y + support.Size.Y * 0.5 - 0.5
            or math.abs(feetY - ground.Position.Y) <= 0.75 then
            if support then support:Destroy(); support = nil end
            lastGroundY = ground.Position.Y
        end
    elseif moving and not support then
        local top = math.min(feetY - 0.05, lastGroundY or (feetY - 0.2))
        support = Instance.new("Part")
        support.Name = "GyatAntiVoid"
        support.Size = Vector3.new(8, 0.5, 8)
        support.Anchored = true
        support.CanCollide = true
        support.CanTouch = false
        support.CanQuery = false
        support.Transparency = 0.55
        support.Color = Color3.fromRGB(70, 180, 255)
        support.CFrame = CFrame.new(root.Position.X, top - 0.25, root.Position.Z)
        support.Parent = workspace
    end
    if support then
        support.CFrame = CFrame.new(root.Position.X, support.Position.Y, root.Position.Z)
    end
end))

-- Jump only when horizontal movement stalls during the approach.
table.insert(connections, game:GetService("RunService").Heartbeat:Connect(function()
    if not alive or not (walking or approaching) or travelGap <= NEAR_RANGE then
        stalledSince = nil
        return
    end
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root or not humanoid or humanoid.Health <= 0 then return end
    local now = os.clock()
    if flat(root.AssemblyLinearVelocity).Magnitude > 0.8 then
        stalledSince = nil
        return
    end
    stalledSince = stalledSince or now
    if now - stalledSince < 0.12 or now - lastJump < 0.35 then return end
    local state = humanoid:GetState()
    local grounded = humanoid.FloorMaterial ~= Enum.Material.Air
        or state == Enum.HumanoidStateType.Landed
        or state == Enum.HumanoidStateType.Running
    if not grounded and math.abs(root.AssemblyLinearVelocity.Y) < 1.5 then
        local footOffset = root.Size.Y * 0.5 + humanoid.HipHeight
        if humanoid.RigType == Enum.HumanoidRigType.R6 then
            local leg = character:FindFirstChild("Left Leg")
            footOffset += leg and leg.Size.Y or 2
        end
        local feetY = root.Position.Y - footOffset
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances = {character}
        params.RespectCanCollide = true
        local ground = workspace:Raycast(root.Position, Vector3.new(0, -(footOffset + 0.45), 0), params)
        grounded = ground ~= nil and ground.Normal.Y > 0.35
        if not grounded and support then
            grounded = math.abs(feetY - (support.Position.Y + support.Size.Y * 0.5)) <= 0.65
        end
    end
    if grounded then
        lastJump = now
        stalledSince = nil
        humanoid.Jump = true
        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end))

local function finishApproach(humanoid, root, trunk, point, distance)
    travelGap = math.huge
    humanoid.Jump = false
    local _, offset, radius = trunkGap(root, trunk, point)
    local direction
    if offset.Magnitude > 0.001 then
        direction = offset.Unit
    else
        direction = flat(-root.CFrame.LookVector)
        if direction.Magnitude < 0.001 then direction = Vector3.new(1, 0, 0) end
        direction = direction.Unit
        local d = trunk.CFrame:VectorToObjectSpace(direction)
        local p = trunk.CFrame:PointToObjectSpace(point)
        local half = trunk.Size * 0.5
        radius = math.huge
        for _, axis in ipairs({"X", "Y", "Z"}) do
            if math.abs(d[axis]) > 0.0001 then
                local edge = d[axis] > 0 and half[axis] or -half[axis]
                radius = math.min(radius, math.max(0, (edge - p[axis]) / d[axis]))
            end
        end
        if radius == math.huge then radius = 0 end
    end
    local goal = point + direction * (radius + distance)
    local character = humanoid.Parent
    local footOffset = root.Size.Y * 0.5 + humanoid.HipHeight
    if humanoid.RigType == Enum.HumanoidRigType.R6 then
        local leg = character:FindFirstChild("Left Leg")
        footOffset += leg and leg.Size.Y or 2
    end
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = support and {character, trunk, support} or {character, trunk}
    params.RespectCanCollide = true
    local startY = math.max(root.Position.Y, point.Y + footOffset) + 3
    local ground = workspace:Raycast(Vector3.new(goal.X, startY, goal.Z), Vector3.new(0, -35, 0), params)
    local y = root.Position.Y
    if ground and ground.Normal.Y > 0.35 then
        y = ground.Position.Y + footOffset + 0.1
    end
    -- Never carry or recreate the travel platform during the strike.
    clearSupport()
    local destination = Vector3.new(goal.X, y, goal.Z)
    humanoid:MoveTo(root.Position)
    root.AssemblyLinearVelocity = Vector3.zero
    root.AssemblyAngularVelocity = Vector3.zero
    root.CFrame = CFrame.new(destination) * root.CFrame.Rotation
    humanoid:MoveTo(destination)
    humanoid.Jump = false
    walkStatus.Text = string.format("TP: %d studs", distance)
end

local function stopWalk(message)
    walkToken += 1
    walking = false
    travelGap = math.huge
    clearSupport()
    if activeHumanoid and activeHumanoid.Parent then
        activeHumanoid.Jump = false
        local root = activeHumanoid.Parent:FindFirstChild("HumanoidRootPart")
        if root then activeHumanoid:MoveTo(root.Position) end
    end
    activeHumanoid = nil
    if alive then
        walk.Text = "Walk to nearest tree"
        walkStatus.Text = message or "Stopped"
    end
end

local function nearestTree(position)
    local nearest, best = nil, math.huge
    local seen = {}
    for _, object in ipairs(workspace:GetDescendants()) do
        if object:IsA("BasePart") then
            local tree = treeRoot(object)
            if tree and not seen[tree] then
                seen[tree] = true
                local point, trunk = treeBase(tree)
                if point and trunk then
                    local distance = flat(point - position).Magnitude
                    if distance < best then nearest, best = tree, distance end
                end
            end
        end
    end
    return nearest
end

greenButton.Activated:Connect(function()
    selectingGreen = true
    greenButton.Text = "Tap a tree..."
    greenButton.BackgroundColor3 = Color3.fromRGB(45, 145, 80)
    updateStatus()
end)

walk.Activated:Connect(function()
    if hitting then walkStatus.Text = "Stop hitting first"; return end
    if walking then stopWalk("Stopped"); return end
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root or humanoid.Health <= 0 then
        walkStatus.Text = "Character unavailable"
        return
    end
    local distance = readDistance()
    local target = nearestTree(root.Position)
    if not target then walkStatus.Text = "No tree found"; return end
    local point, trunk = treeBase(target)
    if not point or not trunk then walkStatus.Text = "No trunk found"; return end
    local remaining, offset, radius = trunkGap(root, trunk, point)
    if remaining <= TELEPORT_RANGE then
        finishApproach(humanoid, root, trunk, point, distance)
        return
    end
    walking = true
    travelGap = remaining
    lastJump = 0
    stalledSince = nil
    walkToken += 1
    local token = walkToken
    activeHumanoid = humanoid
    walk.Text = "Stop walking"
    walkStatus.Text = "Starting..."
    local function valid()
        return alive and walking and token == walkToken
    end
    local function available()
        return root.Parent and target:IsDescendantOf(workspace) and trunk:IsDescendantOf(workspace) and humanoid.Health > 0
    end
    task.spawn(function()
        local ok, err = pcall(function()
            local goal = point + offset.Unit * (TELEPORT_RANGE - 4 + radius)
            goal = Vector3.new(goal.X, root.Position.Y, goal.Z)
            walkStatus.Text = "Walking straight..."
            local lastDistance = trunkGap(root, trunk, point)
            local lastProgress = os.clock()
            local lastCommand = os.clock()
            humanoid:MoveTo(goal)
            while valid() do
                if not available() then stopWalk("Tree or character lost"); return end
                local remaining = trunkGap(root, trunk, point)
                travelGap = remaining
                if remaining < lastDistance - 0.1 then
                    lastDistance = remaining
                    lastProgress = os.clock()
                end
                if remaining <= TELEPORT_RANGE or (remaining <= NEAR_RANGE and os.clock() - lastProgress >= 0.35) then
                    humanoid.Jump = false
                    finishApproach(humanoid, root, trunk, point, distance)
                    stopWalk(string.format("TP: %d studs", distance))
                    return
                end
                if os.clock() - lastProgress > 4 then
                    stopWalk("Blocked or stalled")
                    return
                end
                if os.clock() - lastCommand >= 0.5 then
                    humanoid:MoveTo(goal)
                    lastCommand = os.clock()
                end
                task.wait(0.05)
            end
        end)
        if not ok and valid() then
            warn("GYAT walk: " .. tostring(err))
            stopWalk("Walk failed - Retry")
        end
    end)
end)


local function inventoryTools()
    local tools, seen = {}, {}
    local function collect(container)
        if not container then return end
        for _, item in ipairs(container:GetChildren()) do
            if item:IsA("Tool") and not seen[item.Name] then
                seen[item.Name] = true
                table.insert(tools, item)
            end
        end
    end
    collect(player.Character)
    collect(player:FindFirstChildOfClass("Backpack"))
    table.sort(tools, function(a, b) return a.Name < b.Name end)
    return tools
end

local function chosenTool()
    for _, tool in ipairs(inventoryTools()) do
        if tool.Name == settings.tool then return tool end
    end
end

local function showTool()
    toolButton.Text = settings.tool ~= "" and settings.tool or "Choose tool"
end
showTool()
toolButton.Activated:Connect(function()
    if hitting then walkStatus.Text = "Stop hitting first"; return end
    local tools = inventoryTools()
    if #tools == 0 then walkStatus.Text = "No tools in inventory"; return end
    local index = 0
    for i, tool in ipairs(tools) do
        if tool.Name == settings.tool then index = i; break end
    end
    settings.tool = tools[index % #tools + 1].Name
    showTool()
    saveSettings()
    walkStatus.Text = "Tool: " .. settings.tool
end)

local function verticalBounds(part)
    local cf, half = part.CFrame, part.Size * 0.5
    local height = math.abs(cf.RightVector.Y) * half.X
        + math.abs(cf.UpVector.Y) * half.Y
        + math.abs(cf.LookVector.Y) * half.Z
    return part.Position.Y - height, part.Position.Y + height
end

treeBase = function(tree)
    local parts = {}
    if tree:IsA("BasePart") then table.insert(parts, tree) end
    for _, child in ipairs(tree:GetDescendants()) do
        if child:IsA("BasePart") then table.insert(parts, child) end
    end
    local trunk, bestRank, bestScore = nil, -math.huge, -math.huge
    for _, part in ipairs(parts) do
        local name = part.Name:lower()
        local foliage = name:find("leaf", 1, true) or name:find("leaves", 1, true)
            or name:find("branch", 1, true) or name:find("folha", 1, true)
            or name:find("galho", 1, true) or name:find("canopy", 1, true)
        if not foliage and part.Transparency < 1 and part.CanQuery then
            local rank = 0
            if name:find("trunk", 1, true) or name:find("tronco", 1, true) then
                rank = 3
            elseif name:find("wood", 1, true) or name:find("log", 1, true) then
                rank = 2
            elseif part.Material == Enum.Material.Wood or part.Material == Enum.Material.WoodPlanks then
                rank = 1
            end
            local spot = treeSpots[tree]
            if spot and spot.partName == part.Name then rank += 5 end
            local size = part.Size
            local low, high = verticalBounds(part)
            local score = (high - low) / math.max(0.1, size.X * math.abs(part.CFrame.RightVector.X) + size.Z * math.abs(part.CFrame.LookVector.X), size.X * math.abs(part.CFrame.RightVector.Z) + size.Z * math.abs(part.CFrame.LookVector.Z))
            if rank > bestRank or (rank == bestRank and score > bestScore) then
                trunk, bestRank, bestScore = part, rank, score
            end
        end
    end
    if not trunk then return nil end
    -- Aim low in world space, independent of the part local axis.
    local low, high = verticalBounds(trunk)
    local y = low + math.min(1.5, (high - low) * 0.2)
    return Vector3.new(trunk.Position.X, y, trunk.Position.Z), trunk
end

-- Client-only crosshair at the calculated target point.
local aimAttachment
local aimBillboard
local function clearAimMarker()
    if aimBillboard then aimBillboard:Destroy(); aimBillboard = nil end
    if aimAttachment then aimAttachment:Destroy(); aimAttachment = nil end
end

local function showAimMarker(tree, striking, surfacePoint, surfacePart)
    local point, trunk = treeBase(tree)
    point = surfacePoint or point
    trunk = surfacePart or trunk
    if not point or not trunk then clearAimMarker(); return end
    if not aimAttachment or aimAttachment.Parent ~= trunk then
        clearAimMarker()
        aimAttachment = Instance.new("Attachment")
        aimAttachment.Name = "GyatAimPoint"
        aimAttachment.Parent = trunk
        aimBillboard = Instance.new("BillboardGui")
        aimBillboard.Name = "GyatAimMarker"
        aimBillboard.Adornee = aimAttachment
        aimBillboard.AlwaysOnTop = true
        aimBillboard.Size = UDim2.fromOffset(42, 42)
        aimBillboard.LightInfluence = 0
        aimBillboard.Parent = gui
        local ring = Instance.new("Frame")
        ring.Name = "Ring"
        ring.Size = UDim2.fromOffset(26, 26)
        ring.AnchorPoint = Vector2.new(0.5, 0.5)
        ring.Position = UDim2.fromScale(0.5, 0.5)
        ring.BackgroundTransparency = 1
        ring.Parent = aimBillboard
        round(ring, 26)
        local outline = Instance.new("UIStroke")
        outline.Thickness = 2
        outline.Parent = ring
        for _, size in ipairs({UDim2.fromOffset(18, 2), UDim2.fromOffset(2, 18)}) do
            local line = Instance.new("Frame")
            line.Name = "Cross"
            line.Size = size
            line.AnchorPoint = Vector2.new(0.5, 0.5)
            line.Position = UDim2.fromScale(0.5, 0.5)
            line.BorderSizePixel = 0
            line.Parent = ring
        end
    end
    aimAttachment.Position = trunk.CFrame:PointToObjectSpace(point)
    local color = striking == "error" and Color3.fromRGB(255, 45, 45)
        or striking == "confirmed" and Color3.fromRGB(60, 180, 255)
        or striking and Color3.fromRGB(255, 100, 35) or Color3.fromRGB(255, 225, 30)
    local ring = aimBillboard:FindFirstChild("Ring")
    for _, child in ipairs(ring:GetChildren()) do
        if child:IsA("UIStroke") then child.Color = color end
        if child:IsA("Frame") then child.BackgroundColor3 = color end
    end
end

local touchObserved
local function releaseHeldInput()
    local release = releaseInput
    touchObserved = nil
    releaseInput = nil
    activeHitTool = nil
    if release then
        local ok, err = pcall(release)
        if not ok then warn("GYAT release: " .. tostring(err)) end
    end
end

local touchSequence = 8730
-- Observe actual Roblox touch events separately from the executor call.
table.insert(connections, UserInputService.TouchStarted:Connect(function(input, processed)
    local state = touchObserved
    if not state or state.input then return end
    local p = input.Position
    if math.abs(p.X - state.x) <= 16 and math.abs(p.Y - state.y) <= 16 then
        state.input = input
        state.started = true
        state.processed = processed
    end
end))
table.insert(connections, UserInputService.TouchEnded:Connect(function(input)
    local state = touchObserved
    if state and state.input == input then state.ended = true end
end))

local function pressAt(point, tree, trunk)
    local camera = workspace.CurrentCamera
    if not camera or not point then return false, "No aim point" end
    local projected, visible = camera:WorldToViewportPoint(point)
    if not visible then return false, "Target off screen" end
    local x, y = math.floor(projected.X + 0.5), math.floor(projected.Y + 0.5)
    local ray = camera:ViewportPointToRay(x, y)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = player.Character and {player.Character} or {}
    local hit = workspace:Raycast(ray.Origin, ray.Direction * 15000, params)
    if not hit or not (hit.Instance == trunk or hit.Instance:IsDescendantOf(tree)) then
        return false, "Trunk center blocked"
    end
    -- A small shift on the same trunk is still a valid touch.
    local inset = game:GetService("GuiService"):GetGuiInset()
    local p = frame.AbsolutePosition + inset
    local size = frame.AbsoluteSize
    if x >= p.X and x <= p.X + size.X and y >= p.Y and y <= p.Y + size.Y then
        return false, "Move HUD away from aim"
    end
    local ok, vim = pcall(function() return game:GetService("VirtualInputManager") end)
    if not ok or not vim then return false, "Touch input unsupported" end
    touchSequence += 1
    local touchId = touchSequence
    touchObserved = {x = x, y = y, started = false, ended = false}
    local pressed, err = pcall(function()
        vim:SendTouchEvent(touchId, 0, x, y)
    end)
    if not pressed then
        touchObserved = nil
        warn("GYAT touch begin: " .. tostring(err))
        return false, "Touch input unsupported"
    end
    releaseInput = function()
        vim:SendTouchEvent(touchId, 2, x, y)
    end
    return true, "Touch"
end

-- Read replicated health when the game exposes it. Never infer zero
-- merely because a raycast missed or a single visual part changed.
local function treeHealth(tree, trunk)
    local function read(node)
        if not node then return nil end
        for _, name in ipairs({"Health", "HP", "CurrentHealth", "TreeHealth", "HitPoints", "Durability"}) do
            local value = node:GetAttribute(name)
            if type(value) == "number" then return value, node, name end
            local child = node:FindFirstChild(name)
            if child and (child:IsA("NumberValue") or child:IsA("IntValue")) then return child.Value, child, "Value" end
        end
        if node:IsA("Humanoid") then return node.Health, node, "Health" end
    end
    local hp, source, key = read(tree)
    if hp ~= nil then return hp, source, key end
    hp, source, key = read(trunk)
    if hp ~= nil then return hp, source, key end
    for _, node in ipairs(tree:GetChildren()) do
        if node:IsA("Folder") or node:IsA("Humanoid") or node:IsA("Configuration") then
            hp, source, key = read(node)
            if hp ~= nil then return hp, source, key end
        end
    end
    return nil
end

local healthSeen = setmetatable({}, {__mode = "k"})
local damageSeen = setmetatable({}, {__mode = "k"})
local function treeDead(tree)
    if not tree:IsDescendantOf(workspace) or not hasTreeParts(tree) then return true end
    if tree:GetAttribute("Broken") == true or tree:GetAttribute("Destroyed") == true then return true end
    local _, trunk = treeBase(tree)
    local hp, source, key = treeHealth(tree, trunk)
    if hp == nil then return false end
    if hp > 0 then
        local seen = healthSeen[tree]
        if not seen or seen.source ~= source or seen.key ~= key then
            damageSeen[tree] = nil
        end
        healthSeen[tree] = {source = source, key = key}
        return false
    end
    local seen = healthSeen[tree]
    -- A zero read before any positive health may be a default or
    -- unrelated field, rather than evidence of a destroyed tree.
    return hp <= 0 and seen ~= nil and seen.source == source and seen.key == key
        and damageSeen[tree] == source
end

local function stopHit(message, keepMarker)
    hitToken += 1
    hitting = false
    approaching = false
    travelGap = math.huge
    clearSupport()
    if keepMarker and alive and aimBillboard and aimAttachment then
        local ring = aimBillboard:FindFirstChild("Ring")
        if ring then
            for _, child in ipairs(ring:GetChildren()) do
                if child:IsA("UIStroke") then child.Color = Color3.fromRGB(255, 45, 45) end
                if child:IsA("Frame") then child.BackgroundColor3 = Color3.fromRGB(255, 45, 45) end
            end
        end
        -- Keep the failed target visible until the next attempt.
    else
        clearAimMarker()
    end
    releaseHeldInput()
    if restoreAim then restoreAim(); restoreAim = nil end
    if hitHumanoid and hitHumanoid.Parent then
        hitHumanoid.Jump = false
        local root = hitHumanoid.Parent:FindFirstChild("HumanoidRootPart")
        if root then hitHumanoid:MoveTo(root.Position) end
    end
    hitHumanoid = nil
    if alive then
        hitButton.Text = "Hit green trees"
        walkStatus.Text = message or "Stopped"
    end
end

hitButton.Activated:Connect(function()
    if hitting then stopHit("Stopped"); return end
    clearAimMarker()
    if walking then stopWalk("Stopped") end
    selectingGreen = false
    greenButton.Text = "Mark tree"
    updateStatus()
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local tool = chosenTool()
    if not tool then walkStatus.Text = "Choose a tool first"; return end
    if not humanoid or not root or humanoid.Health <= 0 then
        walkStatus.Text = "Character unavailable"; return
    end
    local targets = {}
    for tree in pairs(markedTrees) do
        if hasTreeParts(tree) and treeBase(tree) then table.insert(targets, tree) end
    end
    if #targets == 0 and #markedSpots == 0 then walkStatus.Text = "No green trees"; return end
    local distance = readDistance()
    hitting = true
    hitToken += 1
    local token = hitToken
    hitHumanoid = humanoid
    hitButton.Text = "Stop hitting"
    local function valid()
        return alive and hitting and hitToken == token and root.Parent and humanoid.Health > 0
    end
    local function stillMarked(tree)
        return markedTrees[tree] and hasTreeParts(tree)
    end
    local function approach(tree, point)
        local _, trunk = treeBase(tree)
        if not trunk then return false, "Trunk unavailable" end
        local function gap()
            return trunkGap(root, trunk, point)
        end
        local remaining, offset, radius = gap()
        travelGap = remaining
        if remaining <= TELEPORT_RANGE then
            approaching = false
            finishApproach(humanoid, root, trunk, point, distance)
            return true
        end
        local goal = point + offset.Unit * (TELEPORT_RANGE - 4 + radius)
        goal = Vector3.new(goal.X, root.Position.Y, goal.Z)
        local best = remaining
        local progress, command = os.clock(), os.clock()
        humanoid:MoveTo(goal)
        while valid() and stillMarked(tree) and trunk:IsDescendantOf(workspace) do
            remaining = gap()
            travelGap = remaining
            walkStatus.Text = string.format("Approach: %.1f / 20 studs", remaining)
            if remaining < best - 0.1 then best, progress = remaining, os.clock() end
            if remaining <= TELEPORT_RANGE or (remaining <= NEAR_RANGE and os.clock() - progress >= 0.35) then
                approaching = false
                humanoid.Jump = false
                finishApproach(humanoid, root, trunk, point, distance)
                return true
            end
            if os.clock() - progress > 4 then
                humanoid:MoveTo(root.Position)
                return false, string.format("Blocked: %.1f studs", remaining)
            end
            if os.clock() - command >= 0.5 then humanoid:MoveTo(goal); command = os.clock() end
            task.wait(0.05)
        end
        if valid() then humanoid:MoveTo(root.Position) end
        return false, "Target unavailable"
    end
    task.spawn(function()
        local count, skipped = 0, 0
        local lastBlocked
        local cooldown = setmetatable({}, {__mode = "k"})
        local preferredTree
        local consecutiveRetries = 0
        local ok, err = pcall(function()
            while valid() do
                table.clear(targets)
                local living, noTrunk, nextRetry = 0, 0, math.huge
                for candidate in pairs(markedTrees) do
                    if stillMarked(candidate) and not treeDead(candidate) then
                        living += 1
                        if treeBase(candidate) then
                            local retryAt = cooldown[candidate] or 0
                            if retryAt <= os.clock() then
                                table.insert(targets, candidate)
                            else
                                nextRetry = math.min(nextRetry, retryAt)
                            end
                        else
                            noTrunk += 1
                        end
                    end
                end
                if preferredTree and stillMarked(preferredTree) and not treeDead(preferredTree) then
                    local retryAt = cooldown[preferredTree] or 0
                    if retryAt > os.clock() then
                        walkStatus.Text = "Retrying same tree"
                        task.wait(0.15)
                        continue
                    end
                end
                if #targets == 0 then
                    if living == 0 then
                        walkStatus.Text = #markedSpots == 0 and "Waiting for marked trees" or "Waiting / respawn..."
                    elseif nextRetry < math.huge then
                        walkStatus.Text = string.format("Retry in %.1fs: %s", math.max(0, nextRetry-os.clock()), lastBlocked or "tree")
                    elseif noTrunk > 0 then
                        walkStatus.Text = "Live tree: trunk not found"
                    end
                    task.wait(0.3)
                    continue
                end
                local index, best = 1, math.huge
                for i, tree in ipairs(targets) do
                    local point = stillMarked(tree) and treeBase(tree)
                    local d = point and flat(root.Position - point).Magnitude or math.huge
                    if d < best then index, best = i, d end
                end
                if preferredTree then
                    for i, candidate in ipairs(targets) do
                        if candidate == preferredTree then index = i; break end
                    end
                end
                local tree = table.remove(targets, index)
                if tree ~= preferredTree then consecutiveRetries = 0 end
                preferredTree = tree
                cooldown[tree] = os.clock() + 2
                local point = stillMarked(tree) and treeBase(tree)
                if point then
                    showAimMarker(tree, false)
                    walkStatus.Text = "Approaching green tree..."
                    approaching = true
                    lastJump = 0
                    stalledSince = nil
                    local arrived, reason = approach(tree, point)
                    if not valid() then return end
                    approaching = false
                    travelGap = math.huge
                    clearSupport()
                    humanoid.Jump = false
                    if not arrived and stillMarked(tree) then
                        reportIssue(reason or "Approach failed")
                        skipped += 1
                        lastBlocked = reason or "Approach failed"
                        cooldown[tree] = os.clock() + 1.5
                        walkStatus.Text = lastBlocked
                    end
                    if arrived and stillMarked(tree) then
                        local settleUntil = os.clock() + 0.8
                        while valid() and stillMarked(tree) and humanoid.FloorMaterial == Enum.Material.Air and os.clock() < settleUntil do task.wait(0.05) end
                        if not valid() then return end
                        walkStatus.Text = "Equipping tool..."
                        local currentTool = chosenTool()
                        if not currentTool then walkStatus.Text = "Waiting for tool"; task.wait(1); continue end
                        humanoid:EquipTool(currentTool)
                        local equipUntil = os.clock() + 2
                        repeat
                            task.wait(0.05)
                            if not valid() then return end
                            if currentTool.Parent == character and currentTool.Enabled then break end
                            if currentTool.Parent ~= character and currentTool.Parent == player:FindFirstChildOfClass("Backpack") then
                                humanoid:EquipTool(currentTool)
                            end
                        until os.clock() >= equipUntil
                        local strikePoint, strikeTrunk = treeBase(tree)
                        local camera = workspace.CurrentCamera
                        if not strikePoint or not strikeTrunk or not camera then
                            walkStatus.Text = "Trunk or camera unavailable"
                            task.wait(0.5)
                            continue
                        end
                        local oldType, oldFrame, oldFocus = camera.CameraType, camera.CFrame, camera.Focus
                        restoreAim = function()
                            if camera.Parent then
                                camera.CFrame = oldFrame
                                camera.Focus = oldFocus
                                camera.CameraType = oldType
                            end
                        end
                        camera.CameraType = Enum.CameraType.Scriptable
                        local function aimOutside(retry)
                            local center, trunk = treeBase(tree)
                            if not center or not trunk then return false end
                            local direction = flat(root.Position - center)
                            if direction.Magnitude < 0.01 then direction = flat(-oldFrame.LookVector) end
                            if direction.Magnitude < 0.01 then direction = Vector3.new(1, 0, 0) end
                            direction = direction.Unit
                            local worldParams = RaycastParams.new()
                            worldParams.FilterType = Enum.RaycastFilterType.Exclude
                            worldParams.FilterDescendantsInstances = {character}
                            local onlyTree = RaycastParams.new()
                            onlyTree.FilterType = Enum.RaycastFilterType.Include
                            onlyTree.FilterDescendantsInstances = {tree}
                            local function belongs(part)
                                if not part or not part:IsA("BasePart") then return false end
                                if part ~= tree and not part:IsDescendantOf(tree) then return false end
                                local name = part.Name:lower()
                                return part.Transparency < 1 and not (
                                    name:find("leaf") or name:find("leaves") or name:find("branch")
                                    or name:find("folha") or name:find("galho") or name:find("canopy"))
                            end
                            local function accept(eye, target, expected)
                                local delta = target - eye
                                if delta.Magnitude < 0.15 then return false end
                                local hit = workspace:Raycast(eye, delta.Unit * (delta.Magnitude + 0.6), worldParams)
                                if not hit or not belongs(hit.Instance) then return false end
                                if expected and hit.Instance ~= expected then return false end
                                -- Reject a camera too close to the near clipping plane.
                                if (hit.Position - eye).Magnitude < 0.35 then return false end
                                strikeTrunk = hit.Instance
                                point = hit.Position
                                camera.CFrame = CFrame.lookAt(eye, point)
                                camera.Focus = CFrame.new(point)
                                showAimMarker(tree, true, point, strikeTrunk)
                                return true
                            end
                            local function fromSurface(hit)
                                if not hit or not belongs(hit.Instance) then return false end
                                for _, distance in ipairs({3, 2, 1, 0.5, 4.5}) do
                                    local eye = hit.Position + hit.Normal * distance
                                    if accept(eye, hit.Position, hit.Instance) then return true end
                                end
                                return false
                            end
                            local spot = treeSpots[tree]
                            if spot and spot.localHit and spot.localNormal and spot.partName == trunk.Name then
                                local savedPoint = trunk.CFrame:PointToWorldSpace(spot.localHit)
                                local normal = trunk.CFrame:VectorToWorldSpace(spot.localNormal)
                                if not retry and accept(savedPoint + normal * 2.5, savedPoint, trunk) then return true end
                            end
                            local parts = {trunk}
                            for _, part in ipairs(tree:GetDescendants()) do
                                if part ~= trunk and belongs(part) and part.CanQuery then table.insert(parts, part) end
                            end
                            local angles = retry and {70,-70,110,-110,180,35,-35,0}
                                or {0,35,-35,70,-70,110,-110,180}
                            for _, part in ipairs(parts) do
                                local low, high = verticalBounds(part)
                                local extent = part.Size.Magnitude + 3
                                local heights = {math.min(1.5 / math.max(high-low,0.01),0.25),0.12,0.2,0.35,0.5,0.65,0.8}
                                onlyTree.FilterDescendantsInstances = {part}
                                -- Try from the player's actual side first; this also
                                -- handles meshes whose bounding-box center is empty.
                                for _, fraction in ipairs(heights) do
                                    local target = Vector3.new(part.Position.X, low+(high-low)*fraction, part.Position.Z)
                                    local head = character:FindFirstChild("Head")
                                    if head and accept(head.Position, target, nil) then return true end
                                    if accept(oldFrame.Position, target, nil) then return true end
                                end
                                for _, fraction in ipairs(heights) do
                                    local target = Vector3.new(part.Position.X, low+(high-low)*fraction, part.Position.Z)
                                    -- Isolate geometry only to locate the real surface;
                                    -- the final ray must still be unobstructed in the world.
                                    for _, angle in ipairs(angles) do
                                        local dir = CFrame.fromAxisAngle(Vector3.yAxis,math.rad(angle)):VectorToWorldSpace(direction)
                                        for _, slope in ipairs({0,0.3,-0.3}) do
                                            local view = (dir + Vector3.new(0,slope,0)).Unit
                                            local hit = workspace:Raycast(target + view*extent,-view*(extent*2),onlyTree)
                                            if fromSurface(hit) then return true end
                                        end
                                    end
                                end
                            end
                            return false
                        end
                        walkStatus.Text = "Finding visible trunk..."
                        local foundSurface = false
                        for attempt = 1, 3 do
                            if not valid() then return end
                            if not stillMarked(tree) then break end
                            walkStatus.Text = string.format("Finding trunk: %d/3", attempt)
                            if aimOutside(attempt > 1) then foundSurface = true; break end
                            task.wait(0.2)
                        end
                        if not valid() then return end
                        if not foundSurface then
                            skipped += 1
                            lastBlocked = "No surface: " .. strikeTrunk.Name
                            reportIssue(lastBlocked)
                            cooldown[tree] = os.clock() + 3
                            walkStatus.Text = lastBlocked
                            if restoreAim then restoreAim(); restoreAim = nil end
                            clearAimMarker()
                            task.wait(0.75)
                            continue
                        end
                        task.wait(0.15)
                        if not valid() then return end
                        local function broken()
                            return treeDead(tree)
                        end
                        if valid() and stillMarked(tree) and not broken() then
                            local readyDeadline = os.clock() + 2
                            while valid() and stillMarked(tree) and not broken() and currentTool.Parent == character and not currentTool.Enabled and os.clock() < readyDeadline do
                                walkStatus.Text = "Waiting for tool..."
                                task.wait(0.05)
                            end
                            if not valid() then return end
                            if currentTool.Parent ~= character or not currentTool.Enabled then
                                reportIssue("Tool not ready")
                                walkStatus.Text = "Tool not ready; retrying"
                                if restoreAim then restoreAim(); restoreAim = nil end
                                clearAimMarker()
                                task.wait(0.5)
                                continue
                            end
                            local function attemptTouch(retry)
                                walkStatus.Text = retry and "Retry: initial tap" or "Initial tap..."
                                local lastHP, lastSource, lastKey = treeHealth(tree, strikeTrunk)
                                local pressed, method = pressAt(point, tree, strikeTrunk)
                                if not pressed then return method end
                                activeHitTool = currentTool
                                task.wait(0.06)
                                if hitToken ~= token then return nil end
                                releaseHeldInput()
                                task.wait(0.01)
                                if not valid() or not stillMarked(tree) or broken() then return nil end
                                if currentTool.Parent ~= character then return "Tool unequipped" end
                                pressed, method = pressAt(point, tree, strikeTrunk)
                                if not pressed then return method end
                                activeHitTool = currentTool
                                local started = os.clock()
                                local confirmed = false
                                local failure
                                local lastDamage = os.clock()
                                local lastRenew = lastDamage
                                local hadDamage = false
                                local restarts = 0
                                local lastToolEnabled = currentTool.Enabled
                                walkStatus.Text = "Touch sent; checking..."
                                while valid() and stillMarked(tree) and not broken()
                                    and currentTool.Parent == character do
                                    local state = touchObserved
                                    local elapsed = os.clock() - started
                                    if not strikeTrunk:IsDescendantOf(workspace) then failure = "Trunk changed"; break end
                                    local hp, source, key = treeHealth(tree, strikeTrunk)
                                    if hp ~= nil and lastHP ~= nil and source == lastSource and key == lastKey and hp < lastHP then
                                        lastDamage = os.clock()
                                        hadDamage = true
                                        damageSeen[tree] = source
                                        restarts = 0
                                        if hp <= 0 and broken() then break end
                                    end
                                    if hp ~= nil then lastHP, lastSource, lastKey = hp, source, key end
                                    if lastToolEnabled ~= currentTool.Enabled then
                                        lastToolEnabled = currentTool.Enabled
                                    end
                                    if state and state.ended then
                                        -- Renew an unexpectedly released finger at the same point.
                                        releaseHeldInput()
                                        task.wait(0.01)
                                        if not valid() or not stillMarked(tree) or broken() then return nil end
                                        restarts += 1
                                        reportIssue("Touch released; renewing")
                                        if restarts > 3 then failure = "Touch repeatedly released"; break end
                                        pressed, method = pressAt(point, tree, strikeTrunk)
                                        if not pressed then failure = method; break end
                                        activeHitTool = currentTool
                                        lastRenew = os.clock()
                                        confirmed = false
                                        walkStatus.Text = "Resuming touch..."
                                    elseif state and state.started and state.processed then
                                        -- UI flags alone are not proof of failure if damage continues.
                                        if not hadDamage and os.clock() - lastRenew >= 2 then failure = "Touch consumed by UI"; break end
                                    elseif state and state.started then
                                        if not confirmed then
                                            confirmed = true
                                            showAimMarker(tree, "confirmed", point, strikeTrunk)
                                        end
                                        walkStatus.Text = elapsed >= 8 and "Held; tree not broken" or "Touch held (confirmed)"
                                    elseif elapsed >= 1 then
                                        -- Some executor touches work in-game without
                                        -- firing the local observation event. Keep holding.
                                        walkStatus.Text = "Holding: event unverified"
                                    end
                                    if hp ~= nil and (hp > 0 or healthSeen[tree]) then
                                        walkStatus.Text = string.format("Tree HP: %g", hp)
                                    end
                                    -- A held input can silently stop without a TouchEnded event.
                                    -- Renew if no damage has been observed for several seconds.
                                    local stallLimit = hp ~= nil and 5 or 8
                                    if os.clock() - math.max(lastDamage, lastRenew) >= stallLimit then
                                        reportIssue(hp ~= nil and "HP stalled; renewing touch" or "HP unavailable; renewing touch")
                                        releaseHeldInput()
                                        task.wait(0.01)
                                        if not valid() or not stillMarked(tree) or broken() then return nil end
                                        if currentTool.Parent ~= character then return "Tool unequipped" end
                                        pressed, method = pressAt(point, tree, strikeTrunk)
                                        if not pressed then failure = method; break end
                                        activeHitTool = currentTool
                                        lastRenew = os.clock()
                                        confirmed = false
                                        restarts += 1
                                        if restarts >= 4 then failure = "No damage confirmed"; break end
                                    end
                                    task.wait(0.1)
                                end
                                if hitToken == token and activeHitTool == currentTool then releaseHeldInput() end
                                if valid() and stillMarked(tree) and not broken() and currentTool.Parent ~= character then
                                    return "Tool unequipped"
                                end
                                return failure
                            end
                            local failure = attemptTouch(false)
                            if not valid() then return end
                            for retryIndex = 1, 3 do
                                if not failure or not stillMarked(tree) or broken() then break end
                                if currentTool.Parent ~= character then
                                    humanoid:EquipTool(currentTool)
                                    task.wait(0.2)
                                end
                                if not valid() then return end
                                if currentTool.Parent ~= character then break end
                                walkStatus.Text = "Retry: another angle"
                                if aimOutside(true) then
                                    task.wait(0.15)
                                    if not valid() then return end
                                    if stillMarked(tree) and not broken() then
                                        failure = attemptTouch(true)
                                    else
                                        failure = nil
                                    end
                                else
                                    lastBlocked = failure .. " / blocked"
                                    task.wait(0.25)
                                end
                            end
                            if not valid() then return end
                            if failure and not broken() then
                                lastBlocked = failure
                                reportIssue(failure)
                                walkStatus.Text = failure .. "; retrying"
                                consecutiveRetries += 1
                                cooldown[tree] = os.clock() + 0.5
                                if restoreAim then restoreAim(); restoreAim = nil end
                                clearAimMarker()
                                task.wait(0.3)
                                continue
                            end
                            if not valid() then return end
                            if broken() then
                                count += 1
                                walkStatus.Text = "Tree broken"
                                preferredTree = nil
                                consecutiveRetries = 0
                                -- The spawn mark survives cutting; only the live target is removed.
                                if not hasTreeParts(tree) then markedTrees[tree] = nil end
                                updateStatus()
                            elseif currentTool.Parent ~= character then
                                walkStatus.Text = "Re-equipping tool"
                                cooldown[tree] = os.clock() + 1
                            end
                        end
                        if hitToken == token and restoreAim then restoreAim(); restoreAim = nil end
                    end
                    if hitToken == token then clearAimMarker() end
                end
                task.wait(0.15)
            end
        end)
        if alive and hitting and hitToken == token then
            if not ok then reportIssue("Error: " .. tostring(err)) end
            local result = skipped > 0 and string.format("Broken: %d | Blocked: %d", count, skipped) or ("Trees broken: " .. tostring(count))
            if skipped > 0 and count == 0 and lastBlocked then result = lastBlocked end
            stopHit(ok and result or ("Error: " .. tostring(err)), not ok)
        end
    end)
end)

table.insert(connections, player.CharacterRemoving:Connect(function()
    if walking then stopWalk("Character changed") end
    if hitting then stopHit("Character changed") end
    clearSupport()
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
        readDistance()
        savePosition()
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
    readDistance()
    savePosition()
    gui:Destroy()
end)

gui.Destroying:Connect(function()
    saveSettings()
    alive = false
    if walking then stopWalk() end
    if hitting then stopHit() end
    clearSupport()
    clearAimMarker()
    for _, connection in ipairs(connections) do connection:Disconnect() end
    restore()
end)

scan()
