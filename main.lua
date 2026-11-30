-- GYAT HUB v0.2 | Local visual effects
local Players = game:GetService("Players")
local CollectionService = game:GetService("CollectionService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local VERSION = "0.2"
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
frame.Size = UDim2.fromOffset(224, 212)
frame.Position = UDim2.new(1, -12, 0.5, 0)
frame.AnchorPoint = Vector2.new(1, 0.5)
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
    item.Size = UDim2.new(1, -20, 0, 28)
    item.Position = UDim2.fromOffset(10, y)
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
    item.Size = UDim2.new(1, -20, 0, 36)
    item.Position = UDim2.fromOffset(10, y)
    item.BackgroundColor3 = Color3.fromRGB(49, 51, 61)
    item.TextColor3 = Color3.new(1, 1, 1)
    item.Font = Enum.Font.GothamBold
    item.TextSize = 14
    item.Text = text
    item.Parent = frame
    round(item, 8)
    return item
end

label("GYAT HUB v" .. VERSION, 6, 18, Color3.fromRGB(240, 240, 245))
local toggle = button("Red Trees", 42)
local refresh = button("Refresh trees", 84)
local update = button("Update Script", 126)
local status = label("", 170, 12, Color3.fromRGB(180, 184, 196))

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(24, 24)
close.Position = UDim2.new(1, -28, 0, 4)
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
    for _, connection in ipairs(connections) do connection:Disconnect() end
    restore()
end)

scan()
