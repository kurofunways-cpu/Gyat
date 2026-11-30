-- GYAT HUB v0.4 | Local visual effects
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local CollectionService = game:GetService("CollectionService")
local PathfindingService = game:GetService("PathfindingService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local VERSION = "0.4"
local UPDATE_URL = "https://raw.githubusercontent.com/kurofunways-cpu/Gyat/main/main.lua"

local previous = playerGui:FindFirstChild("GyatHub")
if previous then previous:Destroy() end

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
    item.Position = UDim2.fromOffset(10, y)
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
local refresh = button("Refresh trees", 62)
local update = button("Update Script", 92)
local walk = button("Walk to nearest tree", 122)
local distanceLabel = label("Distance (studs)", 152, 11, Color3.fromRGB(180, 184, 196))
distanceLabel.Size = UDim2.new(1, -65, 0, 25)
distanceLabel.TextXAlignment = Enum.TextXAlignment.Left
local distanceBox = Instance.new("TextBox")
distanceBox.Size = UDim2.fromOffset(48, 25)
distanceBox.Position = UDim2.new(1, -54, 0, 152)
distanceBox.BackgroundColor3 = Color3.fromRGB(49, 51, 61)
distanceBox.TextColor3 = Color3.new(1, 1, 1)
distanceBox.Font = Enum.Font.GothamBold
distanceBox.TextSize = 12
distanceBox.Text = "8"
distanceBox.ClearTextOnFocus = false
distanceBox.Parent = frame
round(distanceBox, 8)
local walkStatus = label("Ready", 179, 10, Color3.fromRGB(180, 184, 196))
local status = label("", 196, 10, Color3.fromRGB(180, 184, 196))

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(24, 24)
close.Position = UDim2.new(1, -26, 0, 3)
close.BackgroundTransparency = 1
close.Text = "X"
close.TextColor3 = Color3.fromRGB(180, 184, 196)
close.TextSize = 12
close.Parent = frame

local RED = Color3.fromRGB(255, 0, 0)
local enabled = true
local originals = setmetatable({}, { __mode = "k" })
local connections = {}
local alive = true
local pending = false

local minimized = false
local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(24, 24)
minimize.Position = UDim2.new(1, -52, 0, 3)
minimize.BackgroundColor3 = Color3.fromRGB(49, 51, 61)
minimize.TextColor3 = Color3.new(1, 1, 1)
minimize.TextSize = 16
minimize.Text = "-"
minimize.Parent = frame
round(minimize, 6)

local body = {toggle, refresh, update, walk, distanceLabel, distanceBox, walkStatus, status}
local function clampPosition(x, y)
    local viewport = gui.AbsoluteSize
    if viewport.X <= 0 or viewport.Y <= 0 then return end
    local height = minimized and HEADER or HEIGHT
    frame.Position = UDim2.fromOffset(
        math.clamp(x, 0, math.max(0, viewport.X - WIDTH)),
        math.clamp(y, 0, math.max(0, viewport.Y - height))
    )
end

minimize.Activated:Connect(function()
    minimized = not minimized
    if minimized and distanceBox:IsFocused() then distanceBox:ReleaseFocus() end
    for _, item in ipairs(body) do item.Visible = not minimized end
    frame.Size = UDim2.fromOffset(WIDTH, minimized and HEADER or HEIGHT)
    minimize.Text = minimized and "+" or "-"
    local p = frame.AbsolutePosition
    clampPosition(p.X - gui.AbsolutePosition.X, p.Y - gui.AbsolutePosition.Y)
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
table.insert(connections, gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
    local p = frame.AbsolutePosition - gui.AbsolutePosition
    clampPosition(p.X, p.Y)
end))


local function isTree(object)
    local node = object
    while node and node ~= workspace do
        local name = node.Name:lower():gsub("Á", "a"):gsub("á", "a"):gsub("[^%w]", "")
        if CollectionService:HasTag(node, "Tree")
            or CollectionService:HasTag(node, "Trees")
            or name:match("^tree")
            or name:match("trees?%d*$")
            or name:match("^arvore") then
            return true
        end
        node = node.Parent
    end
    return false
end

local function paint(object)
    if not enabled or not object:IsA("BasePart") or not isTree(object) then return end
    if originals[object] == nil then
        originals[object] = object.Color
    end
    object.Color = RED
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
    if enabled then
        for _, object in ipairs(workspace:GetDescendants()) do
            paint(object)
        end
    end
    updateStatus()
end

table.insert(connections, workspace.DescendantAdded:Connect(function(object)
    if enabled then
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
        if enabled and object:IsDescendantOf(workspace) then
            paint(object)
            for _, child in ipairs(object:GetDescendants()) do paint(child) end
            queueStatus()
        end
    end))
end

toggle.Activated:Connect(function()
    enabled = not enabled
    if enabled then scan() else restore(); updateStatus() end
end)
refresh.Activated:Connect(scan)


local stopDistance = 8
local walking = false
local walkToken = 0
local activeHumanoid

local function readDistance()
    local number = tonumber(distanceBox.Text)
    if number and number == number then
        stopDistance = math.clamp(math.floor(number + 0.5), 1, 100)
    end
    distanceBox.Text = tostring(stopDistance)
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
    walkStatus.Text = "Finding path..."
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
            local path = PathfindingService:CreatePath({AgentCanJump = true})
            path:ComputeAsync(root.Position, goal)
            if not valid() then return end
            if not available() then stopWalk("Tree or character lost"); return end
            if path.Status ~= Enum.PathStatus.Success then
                stopWalk("No walkable path")
                return
            end
            walkStatus.Text = "Walking..."
            for _, waypoint in ipairs(path:GetWaypoints()) do
                if not valid() then return end
                if not available() then stopWalk("Tree or character lost"); return end
                if inRange() then stopWalk("Tree reached"); return end
                if waypoint.Action == Enum.PathWaypointAction.Jump then
                    humanoid.Jump = true
                end
                local finished, reached = false, false
                local connection = humanoid.MoveToFinished:Connect(function(success)
                    finished, reached = true, success
                end)
                humanoid:MoveTo(waypoint.Position)
                local deadline = os.clock() + 9
                while valid() and available() and not inRange() and not finished and os.clock() < deadline do
                    task.wait(0.1)
                end
                connection:Disconnect()
                if not valid() then return end
                if not available() then stopWalk("Tree or character lost"); return end
                if inRange() then stopWalk("Tree reached"); return end
                if not finished or not reached then stopWalk("Path blocked"); return end
            end
            if valid() then
                stopWalk(inRange() and "Tree reached" or "Outside target range")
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
update.Activated:Connect(function()
    if updating or not alive then return end
    updating = true
    update.Text = "Updating..."
    local ok, err = pcall(function()
        local source = game:HttpGet(UPDATE_URL .. "?t=" .. tostring(os.time()))
        local run, compileError = loadstring(source)
        assert(run, compileError or "Invalid script")
        if not alive then return end
        run()
    end)
    if alive then
        updating = false
        update.Text = ok and "Update Script" or "Update failed - Retry"
        if not ok then warn("GYAT update: " .. tostring(err)) end
    end
end)
close.Activated:Connect(function() gui:Destroy() end)

gui.Destroying:Connect(function()
    alive = false
    if walking then stopWalk() end
    for _, connection in ipairs(connections) do connection:Disconnect() end
    restore()
end)

scan()
