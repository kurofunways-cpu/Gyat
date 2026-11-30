-- GYAT HUB v0.7 | Local visual effects
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local CollectionService = game:GetService("CollectionService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local VERSION = "0.7"
local UPDATE_URL = "https://raw.githubusercontent.com/kurofunways-cpu/Gyat/main/main.lua"

local previous = playerGui:FindFirstChild("GyatHub")
if previous then previous:Destroy() end

local CONFIG_FILE = "GyatHubSettings.json"
local defaults = {distance = 8, red = true, green = false, minimized = false}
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
    for _, key in ipairs({"red", "green", "minimized"}) do
        if type(saved[key]) == "boolean" then settings[key] = saved[key] end
    end
    if type(saved.distance) == "number" and saved.distance == saved.distance then
        settings.distance = math.clamp(math.floor(saved.distance + 0.5), 1, 100)
    end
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
local WIDTH, HEIGHT, HEADER = 182, 220, 30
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
local toggle = button("Red Trees", 32)
local greenButton = button("Green: OFF", 32)
local refresh = button("Refresh trees", 62)
local update = button("Update Script", 62)
for _, item in ipairs({toggle, greenButton, refresh, update}) do
    item.Size = UDim2.fromOffset(82, 27)
    item.TextSize = 10
end
greenButton.Position = UDim2.fromOffset(94, 32)
update.Position = UDim2.fromOffset(94, 62)
local walk = button("Walk to nearest tree", 92)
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
local selectionStatus = label("Tap a tree to select", 150, 10, Color3.fromRGB(180, 184, 196))
local walkStatus = label("Ready", 170, 10, Color3.fromRGB(180, 184, 196))
local status = label("", 190, 10, Color3.fromRGB(180, 184, 196))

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
local enabled = settings.red
local greenEnabled = settings.green
local selectedTree = nil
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

local body = {toggle, greenButton, refresh, update, walk, distanceLabel, distanceBox, selectionStatus, walkStatus, status}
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
    local p = frame.AbsolutePosition - gui.AbsolutePosition
    settings.x, settings.y = p.X, p.Y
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
    local closestModel
    local candidate
    while node and node ~= workspace do
        if node:IsA("Model") and not closestModel then closestModel = node end
        if namedTree(node) then
            local name = treeName(node)
            if node:IsA("Folder") or name == "trees" or name == "arvores" then
                return candidate or closestModel or object
            end
            candidate = node
            if node:IsA("Model") then return node end
        end
        node = node.Parent
    end
    return candidate
end
local function isTree(object)
    return treeRoot(object) ~= nil
end

local function paint(object)
    if not object:IsA("BasePart") then return end
    local root = treeRoot(object)
    if not root then return end
    local color
    if greenEnabled and selectedTree and (object == selectedTree or object:IsDescendantOf(selectedTree)) then
        color = GREEN
    elseif enabled then
        color = RED
    end
    if color then
        if originals[object] == nil then originals[object] = object.Color end
        object.Color = color
    elseif originals[object] ~= nil then
        object.Color = originals[object]
        originals[object] = nil
    end
end

local function restore()
    for part, color in pairs(originals) do
        if part.Parent then part.Color = color end
        originals[part] = nil
    end
end

local function updateStatus()
    local count = 0
    for _ in pairs(originals) do count += 1 end
    toggle.Text = "Red Trees: " .. (enabled and "ON" or "OFF")
    toggle.BackgroundColor3 = enabled and Color3.fromRGB(158, 37, 48) or Color3.fromRGB(49, 51, 61)
    greenButton.Text = "Green: " .. (greenEnabled and "ON" or "OFF")
    greenButton.BackgroundColor3 = greenEnabled and Color3.fromRGB(30, 116, 63) or Color3.fromRGB(49, 51, 61)
    status.Text = tostring(count) .. " parts colored"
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
    if enabled or greenEnabled or next(originals) then
        for _, object in ipairs(workspace:GetDescendants()) do paint(object) end
    end
    updateStatus()
end

local function selectTree(object)
    local tree = object and treeRoot(object)
    if not tree then return false end
    selectedTree = tree
    selectionStatus.Text = "Selected: " .. tree.Name
    selectionStatus.TextTruncate = Enum.TextTruncate.AtEnd
    scan()
    return true
end

local function selectAt(position)
    local camera = workspace.CurrentCamera
    if not camera then return end
    local ray = camera:ScreenPointToRay(position.X, position.Y)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = player.Character and {player.Character} or {}
    local hit = workspace:Raycast(ray.Origin, ray.Direction * 1500, params)
    if hit then selectTree(hit.Instance) end
end
table.insert(connections, UserInputService.TouchTapInWorld:Connect(function(position, processed)
    if not processed and alive then selectAt(position) end
end))
table.insert(connections, UserInputService.InputBegan:Connect(function(input, processed)
    if not processed and alive and input.UserInputType == Enum.UserInputType.MouseButton1 then
        selectAt(input.Position)
    end
end))

table.insert(connections, workspace.DescendantAdded:Connect(function(object)
    if enabled or greenEnabled then
        paint(object)
        queueStatus()
    end
end))

table.insert(connections, workspace.DescendantRemoving:Connect(function(object)
    local color = originals[object]
    if color then
        object.Color = color
        originals[object] = nil
        queueStatus()
    end
end))

for _, tag in ipairs({"Tree", "Trees"}) do
    table.insert(connections, CollectionService:GetInstanceAddedSignal(tag):Connect(function(object)
        if (enabled or greenEnabled) and object:IsDescendantOf(workspace) then
            paint(object)
            for _, child in ipairs(object:GetDescendants()) do paint(child) end
            queueStatus()
        end
    end))
end

toggle.Activated:Connect(function()
    enabled = not enabled
    settings.red = enabled
    saveSettings()
    scan()
end)
refresh.Activated:Connect(scan)


local stopDistance = settings.distance
local walking = false
local walkToken = 0
local activeHumanoid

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

local function stopWalk(message)
    walkToken += 1
    walking = false
    if activeHumanoid and activeHumanoid.Parent then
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
    for _, object in ipairs(workspace:GetDescendants()) do
        if object:IsA("BasePart") and isTree(object) then
            local distance = flat(object.Position - position).Magnitude
            if distance < best then
                nearest, best = object, distance
            end
        end
    end
    return nearest
end

greenButton.Activated:Connect(function()
    if greenEnabled then
        greenEnabled = false
    else
        if not selectedTree or not selectedTree:IsDescendantOf(workspace) then
            local character = player.Character
            local root = character and character:FindFirstChild("HumanoidRootPart")
            local target = root and nearestTree(root.Position)
            if not target then selectionStatus.Text = "No tree found"; return end
            selectTree(target)
        end
        greenEnabled = true
    end
    settings.green = greenEnabled
    saveSettings()
    scan()
end)

walk.Activated:Connect(function()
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
    selectTree(target)
    local offset = flat(root.Position - target.Position)
    if offset.Magnitude <= distance + 0.5 then
        walkStatus.Text = "Already in range"
        return
    end
    walking = true
    walkToken += 1
    local token = walkToken
    activeHumanoid = humanoid
    walk.Text = "Stop walking"
    walkStatus.Text = "Starting..."
    local function valid()
        return alive and walking and token == walkToken
    end
    local function available()
        return root.Parent and target:IsDescendantOf(workspace) and humanoid.Health > 0
    end
    local function inRange()
        return flat(root.Position - target.Position).Magnitude <= distance + 0.5
    end
    task.spawn(function()
        local ok, err = pcall(function()
            local goal = target.Position + offset.Unit * distance
            goal = Vector3.new(goal.X, root.Position.Y, goal.Z)
            walkStatus.Text = "Walking straight..."
            local lastDistance = flat(root.Position - target.Position).Magnitude
            local lastProgress = os.clock()
            local lastCommand = os.clock()
            humanoid:MoveTo(goal)
            while valid() do
                if not available() then stopWalk("Tree or character lost"); return end
                if inRange() then stopWalk("Tree reached"); return end
                local remaining = flat(root.Position - target.Position).Magnitude
                if remaining < lastDistance - 0.15 then
                    lastDistance = remaining
                    lastProgress = os.clock()
                end
                if os.clock() - lastProgress > 3 then
                    stopWalk("Blocked or stalled")
                    return
                end
                if os.clock() - lastCommand >= 4 then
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

table.insert(connections, player.CharacterRemoving:Connect(function()
    if walking then stopWalk("Character changed") end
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
close.Activated:Connect(function() gui:Destroy() end)

gui.Destroying:Connect(function()
    saveSettings()
    alive = false
    if walking then stopWalk() end
    for _, connection in ipairs(connections) do connection:Disconnect() end
    restore()
end)

scan()
