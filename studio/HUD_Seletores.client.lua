-- LocalScript para uma experiência própria no Roblox Studio.
-- Coloque em StarterPlayer > StarterPlayerScripts e use Play.
-- Exemplo independente: só muda a aparência deste menu.
local Players = game:GetService("Players")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

local previous = playerGui:FindFirstChild("PainelPreferencias")
if previous then previous:Destroy() end

local function create(className, parent, props)
    local object = Instance.new(className)
    for name, value in pairs(props or {}) do
        object[name] = value
    end
    object.Parent = parent
    return object
end

local function corner(parent, radius)
    create("UICorner", parent, {CornerRadius = UDim.new(0, radius)})
end

local gui = create("ScreenGui", playerGui, {
    Name = "PainelPreferencias",
    ResetOnSpawn = false
})

local panel = create("Frame", gui, {
    Size = UDim2.fromScale(0.94, 0.90),
    Position = UDim2.fromScale(0.5, 0.5),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BorderSizePixel = 0
})
corner(panel, 15)
create("UISizeConstraint", panel, {MaxSize = Vector2.new(390, 350)})

local title = create("TextLabel", panel, {
    Text = "Preferências do HUD",
    Font = Enum.Font.GothamBold,
    TextSize = 19,
    TextXAlignment = Enum.TextXAlignment.Left,
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(14, 10),
    Size = UDim2.new(1, -28, 0, 30)
})

local body = create("ScrollingFrame", panel, {
    Position = UDim2.fromOffset(12, 49),
    Size = UDim2.new(1, -24, 1, -60),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 4,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.fromOffset(0, 0)
})
create("UIListLayout", body, {
    SortOrder = Enum.SortOrder.LayoutOrder,
    Padding = UDim.new(0, 10)
})
create("UIPadding", body, {PaddingRight = UDim.new(0, 5), PaddingBottom = UDim.new(0, 4)})

local colors = {
    Azul = Color3.fromRGB(57, 134, 255),
    Verde = Color3.fromRGB(35, 155, 115),
    Roxo = Color3.fromRGB(130, 88, 225),
    Laranja = Color3.fromRGB(211, 105, 37)
}

local selected = {Tema = "Escuro", Destaque = "Verde", Texto = "Normal"}
local rows = {}
local refresh

local function selector(label, options, order)
    local row = create("Frame", body, {
        LayoutOrder = order,
        Size = UDim2.new(1, 0, 0, 76),
        BackgroundTransparency = 1
    })
    local heading = create("TextLabel", row, {
        Text = label,
        Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextSize = 14,
        Size = UDim2.new(1, 0, 0, 24),
        BackgroundTransparency = 1
    })
    local bar = create("Frame", row, {
        Position = UDim2.fromOffset(0, 28),
        Size = UDim2.new(1, 0, 0, 46),
        BackgroundTransparency = 1
    })
    create("UIListLayout", bar, {
        FillDirection = Enum.FillDirection.Horizontal,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 4)
    })
    local buttons = {}
    local totalGap = 4 * (#options - 1)
    for i, option in ipairs(options) do
        local button = create("TextButton", bar, {
            LayoutOrder = i,
            Text = option,
            TextSize = 13,
            Font = Enum.Font.GothamMedium,
            Size = UDim2.new(1 / #options, -totalGap / #options, 1, 0),
            AutoButtonColor = false,
            BorderSizePixel = 0
        })
        corner(button, 8)
        local stroke = create("UIStroke", button, {
            Thickness = 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        })
        buttons[option] = {button = button, stroke = stroke}
        button.Activated:Connect(function()
            selected[label] = option
            refresh()
        end)
    end
    rows[label] = {heading = heading, buttons = buttons}
end

refresh = function()
    local dark = selected.Tema == "Escuro"
    local background = dark and Color3.fromRGB(21, 29, 43) or Color3.fromRGB(238, 242, 247)
    local inactive = dark and Color3.fromRGB(42, 54, 72) or Color3.fromRGB(215, 223, 233)
    local foreground = dark and Color3.fromRGB(240, 245, 252) or Color3.fromRGB(25, 34, 49)
    local border = dark and Color3.fromRGB(68, 80, 98) or Color3.fromRGB(179, 192, 209)
    local accent = colors[selected.Destaque]
    local textSizes = {Pequeno = 12, Normal = 14, Grande = 16}
    local size = textSizes[selected.Texto]

    panel.BackgroundColor3 = background
    title.TextColor3 = foreground
    title.TextSize = size + 5
    body.ScrollBarImageColor3 = accent

    for name, row in pairs(rows) do
        row.heading.TextColor3 = foreground
        row.heading.TextSize = size
        for option, controls in pairs(row.buttons) do
            local active = selected[name] == option
            controls.button.BackgroundColor3 = active and accent or inactive
            controls.button.TextColor3 = active and Color3.fromRGB(255, 255, 255) or foreground
            controls.button.Font = active and Enum.Font.GothamBold or Enum.Font.GothamMedium
            controls.button.TextSize = math.min(size - 1, 14)
            controls.stroke.Color = active and Color3.fromRGB(255, 255, 255) or border
            controls.stroke.Thickness = active and 2 or 1
        end
    end
end

selector("Tema", {"Claro", "Escuro"}, 1)
selector("Destaque", {"Azul", "Verde", "Roxo", "Laranja"}, 2)
selector("Texto", {"Pequeno", "Normal", "Grande"}, 3)
refresh()
