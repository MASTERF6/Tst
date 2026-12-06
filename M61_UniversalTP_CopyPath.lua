--[[
    M61 UNIVERSAL TP (+ Cari Objek + Anti Pause)
    Semua fitur asli dipertahankan: browse, search, double-tap TP,
    BACK / RESCAN / WORKSPACE, TELEPORT, VIEW CAMERA, minimize, drag.
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

if not math.clamp then
    function math.clamp(n, a, b)
        if n < a then return a end
        if n > b then return b end
        return n
    end
end
if not table.clear then
    function table.clear(t)
        for k in pairs(t) do
            t[k] = nil
        end
    end
end

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local rootFolder = workspace

local old = playerGui:FindFirstChild("M61_UniversalTP_UI")
if old then old:Destroy() end
pcall(function()
    local cg = game:GetService("CoreGui"):FindFirstChild("M61_UniversalTP_UI")
    if cg then cg:Destroy() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "M61_UniversalTP_UI"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 999
pcall(function()
    gui.Parent = game:GetService("CoreGui")
end)
if not gui.Parent then
    gui.Parent = playerGui
end

local function make(className, props, parent)
    local obj = Instance.new(className)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

-- sedikit lebih kecil dari mentahan 290x375
local UI_W, UI_H = 240, 360

local main = make("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(UI_W, UI_H),
    Position = UDim2.new(0.5, -UI_W / 2, 0.5, -UI_H / 2),
    BackgroundColor3 = Color3.fromRGB(23, 25, 33),
    BorderSizePixel = 0,
}, gui)
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
local outline = Instance.new("UIStroke", main)
outline.Color = Color3.fromRGB(75, 115, 195)
outline.Thickness = 1.2

local header = make("Frame", {
    Name = "Header",
    Size = UDim2.new(1, 0, 0, 32),
    BackgroundColor3 = Color3.fromRGB(35, 44, 64),
    BorderSizePixel = 0,
}, main)
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 10)
make("Frame", {
    Position = UDim2.new(0, 0, 1, -8),
    Size = UDim2.new(1, 0, 0, 8),
    BackgroundColor3 = header.BackgroundColor3,
    BorderSizePixel = 0,
}, header)
make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(10, 0),
    Size = UDim2.new(1, -80, 1, 0),
    Font = Enum.Font.GothamBold,
    Text = "M61 UNIVERSAL TP",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left,
}, header)

local minimize = make("TextButton", {
    Name = "Minimize",
    Position = UDim2.new(1, -62, 0, 5),
    Size = UDim2.fromOffset(25, 25),
    BackgroundColor3 = Color3.fromRGB(65, 76, 100),
    Text = "—",
    TextColor3 = Color3.new(1, 1, 1),
    Font = Enum.Font.GothamBold,
    TextSize = 15,
    BorderSizePixel = 0,
}, header)
Instance.new("UICorner", minimize).CornerRadius = UDim.new(0, 6)

local close = make("TextButton", {
    Name = "Close",
    Position = UDim2.new(1, -32, 0, 5),
    Size = UDim2.fromOffset(25, 25),
    BackgroundColor3 = Color3.fromRGB(145, 55, 60),
    Text = "×",
    TextColor3 = Color3.new(1, 1, 1),
    Font = Enum.Font.GothamBold,
    TextSize = 17,
    BorderSizePixel = 0,
}, header)
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 6)

local status = make("TextLabel", {
    Name = "Status",
    Position = UDim2.fromOffset(10, 40),
    Size = UDim2.new(1, -20, 0, 18),
    BackgroundTransparency = 1,
    Font = Enum.Font.Gotham,
    Text = "Scanning Workspace...",
    TextColor3 = Color3.fromRGB(190, 200, 220),
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
}, main)

local pathLabel = make("TextLabel", {
    Name = "Path",
    Position = UDim2.fromOffset(10, 58),
    Size = UDim2.new(1, -20, 0, 16),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold,
    Text = "Workspace",
    TextColor3 = Color3.fromRGB(125, 175, 245),
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
}, main)

local search = make("TextBox", {
    Name = "Search",
    Position = UDim2.fromOffset(10, 108),
    Size = UDim2.new(1, -20, 0, 28),
    BackgroundColor3 = Color3.fromRGB(39, 42, 53),
    PlaceholderText = "Search category / object...",
    Text = "",
    TextColor3 = Color3.new(1, 1, 1),
    PlaceholderColor3 = Color3.fromRGB(145, 150, 165),
    Font = Enum.Font.Gotham,
    TextSize = 11,
    ClearTextOnFocus = false,
    BorderSizePixel = 0,
}, main)
Instance.new("UICorner", search).CornerRadius = UDim.new(0, 7)

local explorerTab = make("TextButton", {
    Name = "ExplorerTab", Position = UDim2.fromOffset(8, 70), Size = UDim2.fromOffset(72, 24),
    BackgroundColor3 = Color3.fromRGB(55, 100, 155), Text = "EXPLORER",
    TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 9, BorderSizePixel = 0,
}, main)
Instance.new("UICorner", explorerTab).CornerRadius = UDim.new(0, 6)
local coordTab = make("TextButton", {
    Name = "CoordinateTab", Position = UDim2.fromOffset(84, 70), Size = UDim2.fromOffset(72, 24),
    BackgroundColor3 = Color3.fromRGB(45, 48, 62), Text = "COORD",
    TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 9, BorderSizePixel = 0,
}, main)
Instance.new("UICorner", coordTab).CornerRadius = UDim.new(0, 6)
local otherTab = make("TextButton", {
    Name = "OtherTab", Position = UDim2.fromOffset(160, 70), Size = UDim2.fromOffset(72, 24),
    BackgroundColor3 = Color3.fromRGB(45, 48, 62), Text = "OTHER",
    TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 9, BorderSizePixel = 0,
}, main)
Instance.new("UICorner", otherTab).CornerRadius = UDim.new(0, 6)


local list = make("ScrollingFrame", {
    Name = "ExplorerList",
    Position = UDim2.fromOffset(8, 132),
    Size = UDim2.new(1, -20, 0, 105),
    BackgroundColor3 = Color3.fromRGB(29, 32, 41),
    BorderSizePixel = 0,
    ScrollBarThickness = 4,
    CanvasSize = UDim2.new(),
}, main)
Instance.new("UICorner", list).CornerRadius = UDim.new(0, 7)
make("UIListLayout", {
    Padding = UDim.new(0, 4),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, list)
make("UIPadding", {
    PaddingTop = UDim.new(0, 5),
    PaddingBottom = UDim.new(0, 5),
    PaddingLeft = UDim.new(0, 5),
    PaddingRight = UDim.new(0, 5),
}, list)

local function makeButton(label, x, y, width, color)
    local b = make("TextButton", {
        Size = UDim2.fromOffset(width, 28),
        Position = UDim2.fromOffset(x, y),
        BackgroundColor3 = color or Color3.fromRGB(55, 85, 135),
        Text = label,
        TextColor3 = Color3.new(1, 1, 1),
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        BorderSizePixel = 0,
    }, main)
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    return b
end

-- Baris 1: fitur baru
local pickButton = makeButton("CARI OBJEK", 8, 248, 108, Color3.fromRGB(55, 100, 155))
local antiButton = makeButton("ANTI PAUSE OFF", 122, 248, 110, Color3.fromRGB(70, 70, 90))

-- Baris 2: navigasi asli
local backButton = makeButton("BACK", 8, 280, 70, Color3.fromRGB(70, 95, 110))
local refreshButton = makeButton("RESCAN", 84, 280, 70, Color3.fromRGB(65, 105, 85))
local homeButton = makeButton("WORKSPACE", 160, 280, 72, Color3.fromRGB(75, 85, 115))

-- Baris 3: aksi asli
local tpButton = makeButton("TELEPORT", 8, 310, 52, Color3.fromRGB(55, 95, 155))
local viewButton = makeButton("VIEW CAM", 64, 310, 52, Color3.fromRGB(85, 85, 125))
local copyModelBtn = makeButton("SALIN CF", 120, 310, 52, Color3.fromRGB(50, 90, 140))
local copyPathBtn = makeButton("COPY PATH", 176, 310, 56, Color3.fromRGB(55, 115, 100))


-- Coordinate category merged from the second uploaded M61 Coord script.
local coordPanel = make("Frame", {Name = "CoordinatePanel", Position = UDim2.fromOffset(8, 100),
    Size = UDim2.new(1, -16, 0, 250), BackgroundTransparency = 1, Visible = false}, main)
local coordStatus = make("TextLabel", {Position = UDim2.fromOffset(0, 0), Size = UDim2.new(1, -114, 0, 18),
    BackgroundTransparency = 1, Font = Enum.Font.Gotham, Text = "Salin koordinatmu", TextColor3 = Color3.fromRGB(140, 200, 140),
    TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd}, coordPanel)
local coordAntiButton = make("TextButton", {Position = UDim2.new(1, -110, 0, 0), Size = UDim2.fromOffset(110, 18),
    BackgroundColor3 = Color3.fromRGB(70, 70, 90), Text = "ANTI PAUSE OFF", TextColor3 = Color3.new(1, 1, 1),
    Font = Enum.Font.GothamBold, TextSize = 8, BorderSizePixel = 0}, coordPanel)
Instance.new("UICorner", coordAntiButton).CornerRadius = UDim.new(0, 4)
local coordCopyNow = make("TextButton", {Position = UDim2.fromOffset(0, 21), Size = UDim2.new(1, 0, 0, 30),
    BackgroundColor3 = Color3.fromRGB(55, 100, 180), Text = "SALIN KOORDINAT SEKARANG", TextColor3 = Color3.new(1, 1, 1),
    Font = Enum.Font.GothamBold, TextSize = 10, BorderSizePixel = 0}, coordPanel)
Instance.new("UICorner", coordCopyNow).CornerRadius = UDim.new(0, 6)
local coordScroll = make("ScrollingFrame", {Position = UDim2.fromOffset(0, 57), Size = UDim2.new(1, 0, 0, 112),
    BackgroundColor3 = Color3.fromRGB(16, 16, 22), BorderSizePixel = 0, ScrollBarThickness = 4, CanvasSize = UDim2.new()}, coordPanel)
Instance.new("UICorner", coordScroll).CornerRadius = UDim.new(0, 6)
make("UIListLayout", {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder}, coordScroll)
make("UIPadding", {PaddingTop = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4)}, coordScroll)
local noclipBtn = makeButton("NOCLIP: OFF", 0, 177, 116, Color3.fromRGB(45, 45, 58)); noclipBtn.Parent = coordPanel
local coordCopyAll = makeButton("SALIN SEMUA", 124, 177, 116, Color3.fromRGB(50, 90, 140)); coordCopyAll.Parent = coordPanel
local coordClear = makeButton("HAPUS HISTORY", 0, 211, 116, Color3.fromRGB(80, 45, 45)); coordClear.Parent = coordPanel
local flyToggle = makeButton("FLY: OFF", 124, 211, 116, Color3.fromRGB(65, 75, 100)); flyToggle.Parent = coordPanel
local flySpeedBox = make("TextBox", {Position = UDim2.fromOffset(0, 245), Size = UDim2.fromOffset(116, 26),
    BackgroundColor3 = Color3.fromRGB(39, 42, 53), Text = "50", PlaceholderText = "Speed", TextColor3 = Color3.new(1, 1, 1),
    Font = Enum.Font.Gotham, TextSize = 11, ClearTextOnFocus = false, BorderSizePixel = 0}, coordPanel)
Instance.new("UICorner", flySpeedBox).CornerRadius = UDim.new(0, 6)
local flyHelp = make("TextLabel", {Position = UDim2.fromOffset(124, 245), Size = UDim2.fromOffset(116, 26),
    BackgroundTransparency = 1, Font = Enum.Font.Gotham, Text = "WASD Space/Ctrl",
    TextColor3 = Color3.fromRGB(160, 165, 185), TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left}, coordPanel)

-- ===== OTHER category =====
local otherPanel = make("Frame", {Name = "OtherPanel", Position = UDim2.fromOffset(8, 100),
    Size = UDim2.new(1, -16, 0, 250), BackgroundTransparency = 1, Visible = false}, main)
local otherStatus = make("TextLabel", {Position = UDim2.fromOffset(0, 0), Size = UDim2.new(1, 0, 0, 16),
    BackgroundTransparency = 1, Font = Enum.Font.Gotham, Text = "Other utilities", TextColor3 = Color3.fromRGB(180, 190, 210),
    TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left}, otherPanel)
local otherFlyGui = make("TextButton", {Position = UDim2.fromOffset(0, 22), Size = UDim2.new(1, 0, 0, 30),
    BackgroundColor3 = Color3.fromRGB(55, 100, 160), Text = "EXECUTE FLY GUI (Arceus)", TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.GothamBold, TextSize = 10, BorderSizePixel = 0}, otherPanel)
Instance.new("UICorner", otherFlyGui).CornerRadius = UDim.new(0, 6)
local otherAntiPause = make("TextButton", {Position = UDim2.fromOffset(0, 58), Size = UDim2.new(0.48, -4, 0, 28),
    BackgroundColor3 = Color3.fromRGB(70, 70, 90), Text = "ANTI PAUSE OFF", TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.GothamBold, TextSize = 9, BorderSizePixel = 0}, otherPanel)
Instance.new("UICorner", otherAntiPause).CornerRadius = UDim.new(0, 6)
local otherInfJump = make("TextButton", {Position = UDim2.new(0.52, 0, 0, 58), Size = UDim2.new(0.48, -4, 0, 28),
    BackgroundColor3 = Color3.fromRGB(70, 70, 90), Text = "INF JUMP OFF", TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.GothamBold, TextSize = 9, BorderSizePixel = 0}, otherPanel)
Instance.new("UICorner", otherInfJump).CornerRadius = UDim.new(0, 6)
local otherAntiFling = make("TextButton", {Position = UDim2.fromOffset(0, 92), Size = UDim2.new(0.48, -4, 0, 28),
    BackgroundColor3 = Color3.fromRGB(70, 70, 90), Text = "ANTI FLING OFF", TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.GothamBold, TextSize = 9, BorderSizePixel = 0}, otherPanel)
Instance.new("UICorner", otherAntiFling).CornerRadius = UDim.new(0, 6)
local otherFlingAll = make("TextButton", {Position = UDim2.new(0.52, 0, 0, 92), Size = UDim2.new(0.48, -4, 0, 28),
    BackgroundColor3 = Color3.fromRGB(140, 55, 55), Text = "FLING ALL", TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.GothamBold, TextSize = 9, BorderSizePixel = 0}, otherPanel)
Instance.new("UICorner", otherFlingAll).CornerRadius = UDim.new(0, 6)
local otherSpeedBtn = make("TextButton", {Position = UDim2.fromOffset(0, 126), Size = UDim2.new(0.48, -4, 0, 26),
    BackgroundColor3 = Color3.fromRGB(70, 70, 90), Text = "SPEED OFF", TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.GothamBold, TextSize = 9, BorderSizePixel = 0}, otherPanel)
Instance.new("UICorner", otherSpeedBtn).CornerRadius = UDim.new(0, 6)
local otherSpeedBox = make("TextBox", {Position = UDim2.new(0.52, 0, 0, 126), Size = UDim2.new(0.48, -4, 0, 26),
    BackgroundColor3 = Color3.fromRGB(39, 42, 53), Text = "50", PlaceholderText = "Speed", TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.Gotham, TextSize = 10, ClearTextOnFocus = false, BorderSizePixel = 0}, otherPanel)
Instance.new("UICorner", otherSpeedBox).CornerRadius = UDim.new(0, 6)
local otherNoclipBtn = make("TextButton", {Position = UDim2.fromOffset(0, 158), Size = UDim2.new(1, 0, 0, 26),
    BackgroundColor3 = Color3.fromRGB(70, 70, 90), Text = "NOCLIP OFF", TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.GothamBold, TextSize = 9, BorderSizePixel = 0}, otherPanel)
Instance.new("UICorner", otherNoclipBtn).CornerRadius = UDim.new(0, 6)
local otherNote = make("TextLabel", {Position = UDim2.fromOffset(0, 190), Size = UDim2.new(1, 0, 0, 50),
    BackgroundTransparency = 1, Font = Enum.Font.Gotham,
    Text = "Speed/Fly tetap nyala setelah respawn sampai dimatikan manual. Noclip OFF = langsung collidable.",
    TextColor3 = Color3.fromRGB(150, 155, 175), TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true}, otherPanel)



local currentContainer = rootFolder
local history = {}
local selectedObject = nil
local minimized = false
local savedCameraType, savedCameraSubject
local connections = {}
local renderQueued = false
local lastTappedObject = nil
local lastTapTime = 0
local DOUBLE_TAP_WINDOW = 0.4

-- pick + anti pause state
local picking = false
local pickConn = nil
local pickHighlight = nil
local antiPaused = false
local antiConn = nil

local function setStatus(message)
    if status and status.Parent then
        status.Text = message
    end
end

local function isFolder(obj)
    return obj:IsA("Folder")
end

local function isDestination(obj)
    return obj:IsA("Model") or obj:IsA("BasePart")
end

local function objectCount(folder)
    local count = 0
    for _, child in ipairs(folder:GetChildren()) do
        if isDestination(child) or isFolder(child) then
            count += 1
        end
    end
    return count
end

local function getDisplayItems(container)
    local result = {}
    for _, child in ipairs(container:GetChildren()) do
        if isFolder(child) or isDestination(child) then
            table.insert(result, child)
        end
    end
    table.sort(result, function(a, b)
        if isFolder(a) ~= isFolder(b) then
            return isFolder(a)
        end
        return a.Name:lower() < b.Name:lower()
    end)
    return result
end

local function targetCFrame(obj)
    if not obj or not obj.Parent then
        return nil
    end
    if obj:IsA("BasePart") then
        return obj.CFrame
    end
    if obj:IsA("Model") then
        local ok, cf = pcall(function()
            return obj:GetBoundingBox()
        end)
        if ok then
            return cf
        end
    end
    return nil
end

local function teleportTo(obj)
    local character = player.Character or player.CharacterAdded:Wait()
    local root = character:FindFirstChild("HumanoidRootPart")
        or character:WaitForChild("HumanoidRootPart", 5)
    local cf = targetCFrame(obj)
    if not root or not cf then
        return false
    end
    root.CFrame = cf + Vector3.new(0, 4, 0)
    return true
end

local function viewObject(obj)
    local cf = targetCFrame(obj)
    if not cf then
        return false
    end
    local camera = workspace.CurrentCamera
    if not savedCameraType then
        savedCameraType = camera.CameraType
        savedCameraSubject = camera.CameraSubject
    end
    camera.CameraType = Enum.CameraType.Scriptable
    camera.CFrame = CFrame.lookAt(cf.Position + Vector3.new(0, 8, 18), cf.Position)
    return true
end

local function restoreCamera()
    local camera = workspace.CurrentCamera
    if not camera then
        return
    end
    camera.CameraType = savedCameraType or Enum.CameraType.Custom
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    camera.CameraSubject = humanoid or savedCameraSubject
    savedCameraType, savedCameraSubject = nil, nil
end

local function clearRows()
    for _, child in ipairs(list:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end
end

local function fullPath(obj)
    if obj == workspace then
        return "Workspace"
    end
    local names = {}
    local node = obj
    while node and node ~= workspace do
        table.insert(names, 1, node.Name)
        node = node.Parent
    end
    return "Workspace/" .. table.concat(names, "/")
end

local function clearPickHighlight()
    if pickHighlight then
        pcall(function()
            pickHighlight:Destroy()
        end)
        pickHighlight = nil
    end
end

local function setPickHighlight(obj)
    clearPickHighlight()
    if not obj then
        return
    end
    local adornee = obj
    local h = Instance.new("Highlight")
    h.Name = "M61_PickHL"
    h.FillColor = Color3.fromRGB(80, 160, 255)
    h.OutlineColor = Color3.fromRGB(255, 255, 255)
    h.FillTransparency = 0.55
    h.OutlineTransparency = 0
    h.Adornee = adornee
    h.Parent = adornee:IsA("Model") and adornee or workspace
    pickHighlight = h
end

local function watchCurrentContainer()
    for _, connection in ipairs(connections) do
        pcall(function()
            connection:Disconnect()
        end)
    end
    table.clear(connections)
    connections[#connections + 1] = currentContainer.ChildAdded:Connect(function()
        task.defer(function()
            if gui.Parent then
                render()
            end
        end)
    end)
    connections[#connections + 1] = currentContainer.ChildRemoved:Connect(function(obj)
        if selectedObject == obj then
            selectedObject = nil
        end
        task.defer(function()
            if gui.Parent then
                render()
            end
        end)
    end)
end

local function openContainer(container)
    if container ~= currentContainer then
        table.insert(history, currentContainer)
        currentContainer = container
    end
    selectedObject = nil
    search.Text = ""
    watchCurrentContainer()
    render()
    setStatus("Opened " .. fullPath(container))
end

local function navigate(container)
    currentContainer = container
    selectedObject = nil
    search.Text = ""
    watchCurrentContainer()
    render()
    setStatus("Opened " .. fullPath(container))
end

-- Fokus list ke objek hasil pick.
-- Jika yang diklik adalah Part di dalam Model, pilih baris Model teratas
-- yang memang bisa ditampilkan oleh Explorer UI.
local function focusObject(obj)
    if not obj or not obj.Parent then
        return
    end

    local displayObject = obj
    local function hasWorkspaceFolderPath(folder)
        local node = folder
        while node and node ~= workspace do
            if not isFolder(node) then
                return false
            end
            node = node.Parent
        end
        return node == workspace
    end

    while displayObject.Parent ~= workspace
        and not (isFolder(displayObject.Parent) and hasWorkspaceFolderPath(displayObject.Parent)) do
        if not displayObject.Parent then
            break
        end
        displayObject = displayObject.Parent
    end

    local chain = {}
    local node = displayObject.Parent
    while node and node ~= workspace do
        if not isFolder(node) then
            -- Struktur berada di dalam Model lain; naik ke Model yang
            -- berada pada level Explorer yang dapat dijangkau.
            displayObject = node
            node = displayObject.Parent
            table.clear(chain)
        else
            table.insert(chain, 1, node)
            node = node.Parent
        end
    end

    table.clear(history)
    currentContainer = workspace
    for _, folder in ipairs(chain) do
        table.insert(history, currentContainer)
        currentContainer = folder
    end

    selectedObject = displayObject
    search.Text = ""
    watchCurrentContainer()
    setPickHighlight(obj)
    render()
    setStatus("DIPILIH: " .. displayObject.Name .. "  |  Klik: " .. fullPath(obj))
end

function render()
    if not list.Parent then
        return
    end
    clearRows()
    pathLabel.Text = fullPath(currentContainer)
    local query = search.Text:lower()
    local shown = 0
    local selectedRow = nil
    local items = getDisplayItems(currentContainer)

    for index, obj in ipairs(items) do
        local isDir = isFolder(obj)
        local matches = query == "" or obj.Name:lower():find(query, 1, true)
        if matches then
            shown += 1
            local isSelected = selectedObject == obj
            local suffix = isDir and (tostring(objectCount(obj)) .. " items  ›") or obj.ClassName
            local prefix = isDir and "📁 " or (obj:IsA("Model") and "▣ " or "◆ ")
            local row = make("TextButton", {
                Name = "Item_" .. tostring(index),
                Size = UDim2.new(1, -2, 0, 28),
                BackgroundColor3 = isSelected and Color3.fromRGB(20, 105, 210)
                    or Color3.fromRGB(43, 46, 58),
                BorderSizePixel = 0,
                AutoButtonColor = not isSelected,
                Text = (isSelected and "✓  " or prefix) .. obj.Name .. "   [" .. suffix .. "]",
                TextColor3 = Color3.new(1, 1, 1),
                Font = Enum.Font.Gotham,
                TextSize = 10,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }, list)
            Instance.new("UICorner", row).CornerRadius = UDim.new(0, 5)
            if isSelected then
                selectedRow = row
                local selectedStroke = Instance.new("UIStroke")
                selectedStroke.Color = Color3.fromRGB(115, 195, 255)
                selectedStroke.Thickness = 1.5
                selectedStroke.Parent = row
            end
            row.Activated:Connect(function()
                if isFolder(obj) then
                    lastTappedObject = nil
                    lastTapTime = 0
                    openContainer(obj)
                    return
                end

                local now = os.clock()
                local isDoubleTap = lastTappedObject == obj
                    and (now - lastTapTime) <= DOUBLE_TAP_WINDOW

                lastTappedObject = obj
                lastTapTime = now
                selectedObject = obj
                setPickHighlight(obj)

                if isDoubleTap then
                    lastTappedObject = nil
                    lastTapTime = 0
                    if teleportTo(obj) then
                        setStatus("Double-tap TP: " .. obj.Name)
                    else
                        setStatus("Cannot teleport to " .. obj.Name)
                    end
                else
                    render()
                    setStatus("Selected: " .. obj.Name .. " — tap again quickly to teleport")
                end
            end)
        end
    end

    list.CanvasSize = UDim2.fromOffset(0, shown * 32 + 10)

    -- Gulir otomatis agar baris terpilih terlihat jelas di area daftar.
    -- task.defer memberi kesempatan UIListLayout memperbarui posisi baris.
    if selectedRow then
        local rowToFocus = selectedRow
        task.defer(function()
            if not rowToFocus.Parent or not list.Parent then
                return
            end

            local rowTop = rowToFocus.AbsolutePosition.Y - list.AbsolutePosition.Y
                + list.CanvasPosition.Y
            local rowBottom = rowTop + rowToFocus.AbsoluteSize.Y
            local viewTop = list.CanvasPosition.Y
            local viewH = (list.AbsoluteWindowSize and list.AbsoluteWindowSize.Y) or list.AbsoluteSize.Y
            local viewBottom = viewTop + viewH

            local targetY = viewTop
            if rowTop < viewTop then
                targetY = rowTop - 6
            elseif rowBottom > viewBottom then
                targetY = rowBottom - viewH + 6
            end

            local maxY = math.max(0, list.AbsoluteCanvasSize.Y - viewH)
            list.CanvasPosition = Vector2.new(0, math.clamp(targetY, 0, maxY))
        end)
    end

    if shown == 0 then
        setStatus(query == "" and "No folders, Models, or Parts here" or "No matching items")
    else
        setStatus(string.format("%d item(s) in this category", shown))
    end
end

-- ===== Cari Objek (raycast) =====
local function getPointerRayResult(screenPosition)
    -- Gunakan koordinat pointer yang benar-benar ditekan.
    -- Pada perangkat touch, jangan mengarahkan ray ke tengah layar.
    local cam = workspace.CurrentCamera
    if not cam or not screenPosition then
        return nil
    end

    local unitRay = cam:ScreenPointToRay(screenPosition.X, screenPosition.Y)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = { player.Character }
    params.IgnoreWater = true

    return workspace:Raycast(unitRay.Origin, unitRay.Direction * 2000, params)
end

local function resolvePicked(result)
    if not result or not result.Instance then
        return nil
    end
    local inst = result.Instance
    local model = inst:FindFirstAncestorOfClass("Model")
    if model and model ~= player.Character then
        return model
    end
    return inst
end

local function stopPick()
    picking = false
    if pickConn then
        pickConn:Disconnect()
        pickConn = nil
    end
    pickButton.Text = "CARI OBJEK"
    pickButton.BackgroundColor3 = Color3.fromRGB(55, 100, 155)
end

local function startPick()
    if picking then
        stopPick()
        setStatus("Pick dibatalkan")
        return
    end
    picking = true
    pickButton.Text = "KLIK OBJEK..."
    pickButton.BackgroundColor3 = Color3.fromRGB(160, 100, 40)
    setStatus(
        UserInputService.TouchEnabled and "Arahkan tengah layar, lalu tap"
            or "Klik objek di dunia (pintu, lampu, dll.)"
    )

    pickConn = UserInputService.InputBegan:Connect(function(input, gp)
        if gp or not picking then
            return
        end
        local isClick = input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch
        if not isClick then
            return
        end
        -- Simpan koordinat input yang benar-benar ditekan.
        -- Pada HP ini adalah posisi jari, bukan titik tengah layar.
        local pointerPosition = input.Position

        task.defer(function()
            if not picking then
                return
            end

            local result = getPointerRayResult(pointerPosition)
            local obj = resolvePicked(result)
            stopPick()

            if obj then
                focusObject(obj)
                setStatus("Tepat memilih: " .. result.Instance:GetFullName())
            else
                setStatus("Tidak ada objek tepat di posisi pointer")
            end
        end)
    end)
end

-- ===== Coordinate history + category selection =====
local coordHistory = {}
local coordRows = {}
local flyTouchButtons = {}
local MAX_COORD_HISTORY = 40
local activeCategory = "Explorer"
local function copyClipboard(value)
    return pcall(function()
        if setclipboard then setclipboard(value) elseif toclipboard then toclipboard(value) else error("clipboard unavailable") end
    end)
end
local function formatCoordinate(cf)
    local p, look = cf.Position, cf.LookVector
    return string.format("CFrame.new(%.3f, %.3f, %.3f) -- look %.2f,%.2f,%.2f", p.X, p.Y, p.Z, look.X, look.Y, look.Z)
end
local function coordLabel(cf)
    local p = cf.Position
    return string.format("%.1f, %.1f, %.1f", p.X, p.Y, p.Z)
end
local function rebuildCoordHistory()
    for _, row in ipairs(coordRows) do if row.Parent then row:Destroy() end end
    table.clear(coordRows)
    local height = 4
    for i, entry in ipairs(coordHistory) do
        local row = make("Frame", {Size = UDim2.new(1, -4, 0, 48), BackgroundColor3 = Color3.fromRGB(32, 32, 42),
            BorderSizePixel = 0, LayoutOrder = i}, coordScroll)
        Instance.new("UICorner", row).CornerRadius = UDim.new(0, 5)
        table.insert(coordRows, row)
        make("TextLabel", {Position = UDim2.fromOffset(6, 2), Size = UDim2.new(1, -12, 0, 18), BackgroundTransparency = 1,
            Font = Enum.Font.Gotham, Text = "#" .. i .. "  " .. entry.label, TextColor3 = Color3.fromRGB(210, 210, 230),
            TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd}, row)
        local copy = make("TextButton", {Position = UDim2.fromOffset(4, 22), Size = UDim2.new(0.48, -6, 0, 22),
            BackgroundColor3 = Color3.fromRGB(50, 90, 140), Text = "SALIN", TextColor3 = Color3.new(1, 1, 1),
            Font = Enum.Font.GothamBold, TextSize = 10, BorderSizePixel = 0}, row)
        Instance.new("UICorner", copy).CornerRadius = UDim.new(0, 4)
        copy.Activated:Connect(function()
            coordStatus.Text = copyClipboard(entry.text) and ("Disalin #" .. i) or "Clipboard tidak tersedia"
        end)
        local tp = make("TextButton", {Position = UDim2.new(0.52, 0, 0, 22), Size = UDim2.new(0.48, -6, 0, 22),
            BackgroundColor3 = Color3.fromRGB(50, 110, 70), Text = "TP", TextColor3 = Color3.new(1, 1, 1),
            Font = Enum.Font.GothamBold, TextSize = 10, BorderSizePixel = 0}, row)
        Instance.new("UICorner", tp).CornerRadius = UDim.new(0, 4)
        tp.Activated:Connect(function()
            local character = player.Character or player.CharacterAdded:Wait()
            local root = character:FindFirstChild("HumanoidRootPart") or character:WaitForChild("HumanoidRootPart", 5)
            if root and entry.cf then
                root.AssemblyLinearVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero
                root.CFrame = entry.cf + Vector3.new(0, 3, 0)
                coordStatus.Text = "TP ke #" .. i .. " (" .. entry.label .. ")"
            else
                coordStatus.Text = "Character belum siap"
            end
        end)
        height += 51
    end
    coordScroll.CanvasSize = UDim2.fromOffset(0, height)
end
local function addCoordinate(cf)
    local text = formatCoordinate(cf)
    table.insert(coordHistory, 1, {text = text, cf = cf, label = coordLabel(cf)})
    while #coordHistory > MAX_COORD_HISTORY do table.remove(coordHistory) end
    rebuildCoordHistory()
    coordStatus.Text = copyClipboard(text) and "Koordinat disalin + masuk history" or "History tersimpan; clipboard tidak tersedia"
end
coordCopyNow.Activated:Connect(function()
    local char = player.Character; local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then addCoordinate(hrp.CFrame) else coordStatus.Text = "Character belum siap" end
end)
coordCopyAll.Activated:Connect(function()
    if #coordHistory == 0 then coordStatus.Text = "History kosong"; return end
    local lines = {}; for i = #coordHistory, 1, -1 do table.insert(lines, coordHistory[i].text) end
    coordStatus.Text = copyClipboard(table.concat(lines, "\n")) and ("Semua history disalin (" .. #coordHistory .. ")") or "Clipboard tidak tersedia"
end)
coordClear.Activated:Connect(function() table.clear(coordHistory); rebuildCoordHistory(); coordStatus.Text = "History dihapus" end)
local function restoreCollide()
    local char = player.Character
    if not char then return end
    for _, p in ipairs(char:GetDescendants()) do
        if p:IsA("BasePart") then
            p.CanCollide = true
        end
    end
    -- HumanoidRootPart & limbs typically collide; leave true
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if hrp then hrp.CanCollide = true end
end

local function setNoclip(on)
    noclipOn = on
    otherNoclipOn = on
    if noclipConn then
        noclipConn:Disconnect()
        noclipConn = nil
    end
    if otherNoclipConn then
        otherNoclipConn:Disconnect()
        otherNoclipConn = nil
    end
    if on then
        noclipConn = RunService.Stepped:Connect(function()
            local char = player.Character
            if not char then return end
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") then
                    p.CanCollide = false
                end
            end
        end)
        if noclipBtn then
            noclipBtn.Text = "NOCLIP: ON"
            noclipBtn.BackgroundColor3 = Color3.fromRGB(40, 100, 70)
        end
        if otherNoclipBtn then
            otherNoclipBtn.Text = "NOCLIP ON"
            otherNoclipBtn.BackgroundColor3 = Color3.fromRGB(40, 110, 70)
        end
        if coordStatus then coordStatus.Text = "Noclip ON" end
        if otherStatus then otherStatus.Text = "Noclip ON" end
    else
        restoreCollide()
        if noclipBtn then
            noclipBtn.Text = "NOCLIP: OFF"
            noclipBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 58)
        end
        if otherNoclipBtn then
            otherNoclipBtn.Text = "NOCLIP OFF"
            otherNoclipBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 90)
        end
        if coordStatus then coordStatus.Text = "Noclip OFF" end
        if otherStatus then otherStatus.Text = "Noclip OFF (collidable)" end
    end
end


noclipBtn.Activated:Connect(function()
    setNoclip(not noclipOn)
end)

local explorerObjects = {search, list, pickButton, antiButton, backButton, refreshButton, homeButton, tpButton, viewButton, copyModelBtn, copyPathBtn}
local function setCategory(category)
    activeCategory = category
    local showExplorer = category == "Explorer"
    local showCoord = category == "Cordinate"
    local showOther = category == "Other"
    for _, object in ipairs(explorerObjects) do
        object.Visible = showExplorer
    end
    coordPanel.Visible = showCoord
    otherPanel.Visible = showOther
    for _, touchButton in ipairs(flyTouchButtons) do
        touchButton.Visible = showCoord and UserInputService.TouchEnabled
    end
    explorerTab.BackgroundColor3 = showExplorer and Color3.fromRGB(55, 100, 155) or Color3.fromRGB(45, 48, 62)
    coordTab.BackgroundColor3 = showCoord and Color3.fromRGB(55, 100, 155) or Color3.fromRGB(45, 48, 62)
    otherTab.BackgroundColor3 = showOther and Color3.fromRGB(55, 100, 155) or Color3.fromRGB(45, 48, 62)
    if showExplorer then
        setStatus("Kategori Explorer")
    elseif showCoord then
        setStatus("Kategori Cordinate")
    else
        setStatus("Kategori Other")
    end
end
explorerTab.Activated:Connect(function() setCategory("Explorer") end)
coordTab.Activated:Connect(function() setCategory("Cordinate") end)
otherTab.Activated:Connect(function() setCategory("Other") end)


-- ===== Anti GameplayPaused =====
local function setAntiPause(on)
    antiPaused = on
    if antiConn then
        antiConn:Disconnect()
        antiConn = nil
    end
    if on then
        antiButton.Text = "ANTI PAUSE ON"
        antiButton.BackgroundColor3 = Color3.fromRGB(40, 110, 70)
        coordAntiButton.Text = "ANTI PAUSE ON"
        coordAntiButton.BackgroundColor3 = Color3.fromRGB(40, 110, 70)
        if otherAntiPause then
            otherAntiPause.Text = "ANTI PAUSE ON"
            otherAntiPause.BackgroundColor3 = Color3.fromRGB(40, 110, 70)
        end
        pcall(function()
            if player.GameplayPaused then
                player.GameplayPaused = false
            end
        end)
        antiConn = player:GetPropertyChangedSignal("GameplayPaused"):Connect(function()
            if antiPaused and player.GameplayPaused then
                player.GameplayPaused = false
            end
        end)
        setStatus("Anti GameplayPaused ON")
    else
        antiButton.Text = "ANTI PAUSE OFF"
        antiButton.BackgroundColor3 = Color3.fromRGB(70, 70, 90)
        coordAntiButton.Text = "ANTI PAUSE OFF"
        coordAntiButton.BackgroundColor3 = Color3.fromRGB(70, 70, 90)
        if otherAntiPause then
            otherAntiPause.Text = "ANTI PAUSE OFF"
            otherAntiPause.BackgroundColor3 = Color3.fromRGB(70, 70, 90)
        end
        setStatus("Anti GameplayPaused OFF")
    end
end

local flyOn, flyConn = false, nil
local infJumpOn, infJumpConn = false, nil
local antiFlingOn, antiFlingConn = false, nil
local flingAllRunning = false
local speedOn = false
local speedValue = 50
local speedConn = nil
local otherNoclipOn = false
local otherNoclipConn = nil

local noclipOn, noclipConn = false, nil

local flyKeys = {Forward=false, Back=false, Left=false, Right=false, Up=false, Down=false}

-- On-screen fly controls for touch devices (press and hold).
local touchFlyControls = {
    {text="◀", key="Left", x=0}, {text="▲", key="Forward", x=40},
    {text="▶", key="Right", x=80}, {text="▼", key="Back", x=120},
    {text="UP", key="Up", x=164}, {text="DN", key="Down", x=208},
}
for _, info in ipairs(touchFlyControls) do
    local button = make("TextButton", {Position = UDim2.fromOffset(info.x, 275), Size = UDim2.fromOffset(38, 25),
        BackgroundColor3 = Color3.fromRGB(55, 65, 85), Text = info.text, TextColor3 = Color3.new(1, 1, 1),
        Font = Enum.Font.GothamBold, TextSize = 10, BorderSizePixel = 0, Visible = false}, coordPanel)
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 5)
    button.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            flyKeys[info.key] = true
        end
    end)
    button.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            flyKeys[info.key] = false
        end
    end)
    table.insert(flyTouchButtons, button)
end

-- ===== Fly: speed adjustable, keyboard control =====
local function flySpeed()
    return math.clamp(tonumber(flySpeedBox.Text) or 50, 1, 250)
end
local function stopFly()
    flyOn = false
    if flyConn then
        flyConn:Disconnect()
        flyConn = nil
    end
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root then
        for _, obj in ipairs(root:GetChildren()) do
            if obj.Name == "M61_FlyVelocity" or obj.Name == "M61_FlyGyro" then
                obj:Destroy()
            end
        end
    end
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.PlatformStand = false
    end
    for k in pairs(flyKeys) do
        flyKeys[k] = false
    end
    flyToggle.Text = "FLY: OFF"
    flyToggle.BackgroundColor3 = Color3.fromRGB(65, 75, 100)
end

-- Fly bergaya Arceus X (mobile): analog maju + lihat atas = naik
local function startFly()
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not root or not hum then
        coordStatus.Text = "Character belum siap"
        return
    end
    stopFly()
    flyOn = true
    hum.PlatformStand = true

    local velocity = Instance.new("BodyVelocity")
    velocity.Name = "M61_FlyVelocity"
    velocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
    velocity.P = 9e4
    velocity.Velocity = Vector3.zero
    velocity.Parent = root

    local gyro = Instance.new("BodyGyro")
    gyro.Name = "M61_FlyGyro"
    gyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
    gyro.P = 9e4
    gyro.D = 500
    gyro.CFrame = root.CFrame
    gyro.Parent = root

    flyToggle.Text = "FLY: ON"
    flyToggle.BackgroundColor3 = Color3.fromRGB(40, 110, 70)
    coordStatus.Text = "Fly ON (Arceus-style)"

    flyConn = RunService.RenderStepped:Connect(function()
        if not flyOn then
            return
        end
        if not root.Parent or not hum.Parent then
            stopFly()
            return
        end
        local cam = workspace.CurrentCamera
        if not cam then
            return
        end

        local speed = flySpeed()
        local move = Vector3.zero
        local look = cam.CFrame.LookVector
        local right = cam.CFrame.RightVector

        if UserInputService.TouchEnabled then
            local md = hum.MoveDirection
            if md.Magnitude > 0.05 then
                local flatLook = Vector3.new(look.X, 0, look.Z)
                local flatRight = Vector3.new(right.X, 0, right.Z)
                if flatLook.Magnitude > 0.001 then
                    flatLook = flatLook.Unit
                end
                if flatRight.Magnitude > 0.001 then
                    flatRight = flatRight.Unit
                end
                local forwardAmt = md:Dot(flatLook)
                local rightAmt = md:Dot(flatRight)
                -- maju mengikuti arah pandang penuh (pitch), kanan/kiri horizontal kamera
                move = look * forwardAmt + right * rightAmt
            end
            if flyKeys.Up then
                move = move + Vector3.new(0, 1, 0)
            end
            if flyKeys.Down then
                move = move + Vector3.new(0, -1, 0)
            end
        else
            if flyKeys.Forward then
                move = move + look
            end
            if flyKeys.Back then
                move = move - look
            end
            if flyKeys.Right then
                move = move + right
            end
            if flyKeys.Left then
                move = move - right
            end
            if flyKeys.Up then
                move = move + Vector3.new(0, 1, 0)
            end
            if flyKeys.Down then
                move = move + Vector3.new(0, -1, 0)
            end
        end

        if move.Magnitude > 0.01 then
            move = move.Unit * speed
        else
            move = Vector3.zero
        end

        velocity.Velocity = move
        gyro.CFrame = cam.CFrame
    end)
end

flyToggle.Activated:Connect(function() if flyOn then stopFly() else startFly() end end)

local flyKeyMap = {[Enum.KeyCode.W]="Forward",[Enum.KeyCode.Up]="Forward",[Enum.KeyCode.S]="Back",[Enum.KeyCode.Down]="Back",
    [Enum.KeyCode.A]="Left",[Enum.KeyCode.Left]="Left",[Enum.KeyCode.D]="Right",[Enum.KeyCode.Right]="Right",
    [Enum.KeyCode.Space]="Up",[Enum.KeyCode.E]="Up",[Enum.KeyCode.LeftControl]="Down",[Enum.KeyCode.Q]="Down"}
UserInputService.InputBegan:Connect(function(input, processed) if not processed and flyKeyMap[input.KeyCode] then flyKeys[flyKeyMap[input.KeyCode]] = true end end)
UserInputService.InputEnded:Connect(function(input) if flyKeyMap[input.KeyCode] then flyKeys[flyKeyMap[input.KeyCode]] = false end end)

-- ===== Tombol asli =====
pickButton.Activated:Connect(startPick)
antiButton.Activated:Connect(function()
    setAntiPause(not antiPaused)
end)
coordAntiButton.Activated:Connect(function()
    setAntiPause(not antiPaused)
end)

backButton.Activated:Connect(function()
    local previous = table.remove(history)
    if previous then
        navigate(previous)
    else
        navigate(workspace)
    end
end)

homeButton.Activated:Connect(function()
    table.clear(history)
    navigate(workspace)
end)

refreshButton.Activated:Connect(function()
    render()
    setStatus("Workspace/category rescanned")
end)

tpButton.Activated:Connect(function()
    if selectedObject and teleportTo(selectedObject) then
        setStatus("Teleported to " .. selectedObject.Name)
    else
        setStatus("Select a Model or BasePart first")
    end
end)

copyPathBtn.Activated:Connect(function()
    local target = selectedObject or currentContainer
    if not target or (not target.Parent and target ~= workspace) then
        setStatus("Pilih objek atau folder terlebih dahulu")
        return
    end

    local path = fullPath(target)
    if copyClipboard(path) then
        setStatus("Path disalin: " .. path)
    else
        setStatus("Clipboard tidak tersedia")
    end
end)

copyModelBtn.Activated:Connect(function()
    if not selectedObject then
        setStatus("Pilih Model/Part dulu")
        return
    end
    local cf = targetCFrame(selectedObject)
    if not cf then
        setStatus("Tidak bisa ambil CFrame objek")
        return
    end
    addCoordinate(cf)
    setStatus("CF model disalin: " .. selectedObject.Name)
    -- juga pastikan history di tab cordinate ter-update
    if activeCategory ~= "Cordinate" then
        setStatus("CF " .. selectedObject.Name .. " → history (lihat tab Cordinate)")
    end
end)


viewButton.Activated:Connect(function()
    if savedCameraType then
        restoreCamera()
        setStatus("Camera returned to player")
        return
    end
    if selectedObject and viewObject(selectedObject) then
        setStatus("Viewing " .. selectedObject.Name .. " — tap VIEW CAMERA again to return")
    else
        setStatus("Select a Model or BasePart first")
    end
end)

search:GetPropertyChangedSignal("Text"):Connect(render)

local function setMinimized(value)
    minimized = value
    for _, child in ipairs(main:GetChildren()) do
        if child ~= header and child:IsA("GuiObject") then
            child.Visible = not minimized
        end
    end
    main.Size = minimized and UDim2.fromOffset(UI_W, 32) or UDim2.fromOffset(UI_W, UI_H)
    minimize.Text = minimized and "+" or "—"
    if not minimized then
        setCategory(activeCategory)
    end
end

minimize.Activated:Connect(function()
    setMinimized(not minimized)
end)


-- ===== Other category logic =====
otherFlyGui.Activated:Connect(function()
    otherStatus.Text = "Loading Fly GUI..."
    local ok, err = pcall(function()
        loadstring(game:HttpGet("https://pastefy.app/IHIgGN9b/raw"))()
    end)
    if ok then
        otherStatus.Text = "Fly GUI executed"
        setStatus("Fly GUI (pastefy) loaded")
    else
        otherStatus.Text = "Fly GUI gagal: " .. tostring(err)
        setStatus("Fly GUI error")
    end
end)

otherAntiPause.Activated:Connect(function()
    setAntiPause(not antiPaused)
    otherAntiPause.Text = antiPaused and "ANTI PAUSE ON" or "ANTI PAUSE OFF"
    otherAntiPause.BackgroundColor3 = antiPaused and Color3.fromRGB(40, 110, 70) or Color3.fromRGB(70, 70, 90)
end)

local function setInfJump(on)
    infJumpOn = on
    if infJumpConn then
        infJumpConn:Disconnect()
        infJumpConn = nil
    end
    if on then
        otherInfJump.Text = "INF JUMP ON"
        otherInfJump.BackgroundColor3 = Color3.fromRGB(40, 110, 70)
        infJumpConn = UserInputService.JumpRequest:Connect(function()
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end)
        otherStatus.Text = "Inf Jump ON"
    else
        otherInfJump.Text = "INF JUMP OFF"
        otherInfJump.BackgroundColor3 = Color3.fromRGB(70, 70, 90)
        otherStatus.Text = "Inf Jump OFF"
    end
end
otherInfJump.Activated:Connect(function()
    setInfJump(not infJumpOn)
end)

local function setAntiFling(on)
    antiFlingOn = on
    if antiFlingConn then
        antiFlingConn:Disconnect()
        antiFlingConn = nil
    end
    if on then
        otherAntiFling.Text = "ANTI FLING ON"
        otherAntiFling.BackgroundColor3 = Color3.fromRGB(40, 110, 70)
        antiFlingConn = RunService.Heartbeat:Connect(function()
            local char = player.Character
            if not char then return end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if not hrp then return end
            if hrp.AssemblyLinearVelocity.Magnitude > 150 then
                hrp.AssemblyLinearVelocity = Vector3.zero
            end
            if hrp.AssemblyAngularVelocity.Magnitude > 50 then
                hrp.AssemblyAngularVelocity = Vector3.zero
            end
        end)
        otherStatus.Text = "Anti Fling ON"
    else
        otherAntiFling.Text = "ANTI FLING OFF"
        otherAntiFling.BackgroundColor3 = Color3.fromRGB(70, 70, 90)
        otherStatus.Text = "Anti Fling OFF"
    end
end
otherAntiFling.Activated:Connect(function()
    setAntiFling(not antiFlingOn)
end)

otherFlingAll.Activated:Connect(function()
    if flingAllRunning then
        flingAllRunning = false
        otherFlingAll.Text = "FLING ALL"
        otherStatus.Text = "Fling All stopped"
        return
    end
    flingAllRunning = true
    otherFlingAll.Text = "STOP FLING"
    otherStatus.Text = "Fling All running..."
    task.spawn(function()
        local char = player.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not hrp then
            flingAllRunning = false
            otherFlingAll.Text = "FLING ALL"
            otherStatus.Text = "Character belum siap"
            return
        end
        local original = hrp.CFrame
        for _, plr in ipairs(Players:GetPlayers()) do
            if not flingAllRunning then break end
            if plr ~= player and plr.Character then
                local th = plr.Character:FindFirstChild("HumanoidRootPart")
                if th then
                    pcall(function()
                        hrp.CFrame = th.CFrame
                        hrp.AssemblyAngularVelocity = Vector3.new(9e9, 9e9, 9e9)
                        task.wait(0.12)
                        hrp.AssemblyAngularVelocity = Vector3.zero
                    end)
                end
            end
        end
        pcall(function()
            hrp.AssemblyAngularVelocity = Vector3.zero
            hrp.CFrame = original
        end)
        flingAllRunning = false
        otherFlingAll.Text = "FLING ALL"
        otherStatus.Text = "Fling All selesai"
    end)
end)


-- ===== Speed (persist setelah respawn) =====
local function applySpeed()
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    speedValue = math.clamp(tonumber(otherSpeedBox and otherSpeedBox.Text) or speedValue or 50, 1, 500)
    if speedOn then
        hum.WalkSpeed = speedValue
    else
        hum.WalkSpeed = 16
    end
end

local function setSpeed(on)
    speedOn = on
    if speedConn then
        speedConn:Disconnect()
        speedConn = nil
    end
    if on then
        otherSpeedBtn.Text = "SPEED ON"
        otherSpeedBtn.BackgroundColor3 = Color3.fromRGB(40, 110, 70)
        applySpeed()
        speedConn = RunService.Heartbeat:Connect(function()
            if not speedOn then return end
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum and math.abs(hum.WalkSpeed - speedValue) > 0.1 then
                hum.WalkSpeed = speedValue
            end
        end)
        otherStatus.Text = "Speed ON (" .. tostring(speedValue) .. ")"
    else
        otherSpeedBtn.Text = "SPEED OFF"
        otherSpeedBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 90)
        local char = player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 16 end
        otherStatus.Text = "Speed OFF"
    end
end

otherSpeedBtn.Activated:Connect(function()
    setSpeed(not speedOn)
end)
otherSpeedBox.FocusLost:Connect(function()
    speedValue = math.clamp(tonumber(otherSpeedBox.Text) or 50, 1, 500)
    otherSpeedBox.Text = tostring(speedValue)
    if speedOn then applySpeed() end
end)
otherNoclipBtn.Activated:Connect(function()
    setNoclip(not noclipOn)
end)

-- Persist Fly + Speed setelah mati/respawn (sampai dimatikan manual)
player.CharacterAdded:Connect(function(char)
    task.delay(0.35, function()
        if not char.Parent then return end
        if speedOn then
            applySpeed()
        end
        if flyOn then
            -- restart fly on new character
            startFly()
        end
        if noclipOn then
            -- re-bind noclip stepped on new parts
            setNoclip(true)
        end
        if infJumpOn then
            setInfJump(true)
        end
    end)
end)

close.Activated:Connect(function()
    stopPick()
    clearPickHighlight()
    stopFly()
    setNoclip(false)
    if speedOn then setSpeed(false) end
    if infJumpOn then setInfJump(false) end
    if antiFlingOn then setAntiFling(false) end
    if antiConn then
        antiConn:Disconnect()
    end
    for _, connection in ipairs(connections) do
        pcall(function()
            connection:Disconnect()
        end)
    end
    restoreCamera()
    gui:Destroy()
end)

-- Drag (asli)
local dragging, dragInput, dragStart, startPosition
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch
    then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input == dragInput or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

local okInit, errInit = pcall(function()
    watchCurrentContainer()
    render()
    rebuildCoordHistory()
    setCategory("Explorer")
    setStatus(string.format("Loaded Workspace — %d categories/items", #getDisplayItems(workspace)))
end)
if not okInit then
    warn("[M61 Universal TP] Init error: ", errInit)
    setStatus("Init error: " .. tostring(errInit))
end
print("[M61 Universal TP] Loaded")
