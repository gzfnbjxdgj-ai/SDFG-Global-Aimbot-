-- ★ SDFG VIP VISUALS V9.0 - LOADING SCREEN + NEON HUB ★
print("[SDFG] جاري تشغيل السكربت...")

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local P = Players.LocalPlayer

-- مكان الواجهة (حماية)
local guiParent
pcall(function()
    if gethui then guiParent = gethui() end
end)
if not guiParent then guiParent = P:WaitForChild("PlayerGui") end

-- ═══════════════════════════════════════
-- 1. شاشة الدخول الأسطورية (اللي طلبتها)
-- ═══════════════════════════════════════
local loadGui = Instance.new("ScreenGui")
loadGui.Name = "SDFG_Loading"
loadGui.DisplayOrder = 999999
loadGui.IgnoreGuiInset = true
loadGui.Parent = guiParent

local bg = Instance.new("Frame", loadGui)
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
bg.BorderSizePixel = 0

local bgGrad = Instance.new("UIGradient", bg)
bgGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(8, 8, 12)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(20, 10, 35)), -- بنفسجي غامق
    ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 8, 12))
})

-- صورة اللاعب
local avatar = Instance.new("ImageLabel", bg)
avatar.Size = UDim2.new(0, 100, 0, 100)
avatar.Position = UDim2.new(0.5, -50, 0.3, -50)
avatar.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
avatar.Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format(P.UserId)
avatar.Parent = bg
Instance.new("UICorner", avatar).CornerRadius = UDim.new(1, 0)

local avatarStroke = Instance.new("UIStroke", avatar)
avatarStroke.Color = Color3.fromRGB(0, 162, 255)
avatarStroke.Thickness = 3

-- اسم اللاعب
local nameLbl = Instance.new("TextLabel", bg)
nameLbl.Size = UDim2.new(0, 300, 0, 30)
nameLbl.Position = UDim2.new(0.5, -150, 0.45, 0)
nameLbl.BackgroundTransparency = 1
nameLbl.Text = P.DisplayName
nameLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
nameLbl.Font = Enum.Font.GothamBold
nameLbl.TextSize = 22

-- اسم التيم
local teamLbl = Instance.new("TextLabel", bg)
teamLbl.Size = UDim2.new(0, 300, 0, 20)
teamLbl.Position = UDim2.new(0.5, -150, 0.5, 0)
teamLbl.BackgroundTransparency = 1
teamLbl.Text = "SDFG | Premium Hub"
teamLbl.TextColor3 = Color3.fromRGB(0, 162, 255)
teamLbl.Font = Enum.Font.GothamBlack
teamLbl.TextSize = 14

-- شريط التحميل
local barBg = Instance.new("Frame", bg)
barBg.Size = UDim2.new(0, 300, 0, 10)
barBg.Position = UDim2.new(0.5, -150, 0.6, 0)
barBg.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
barBg.BorderSizePixel = 0
Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

local barFill = Instance.new("Frame", barBg)
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(0, 162, 255)
barFill.BorderSizePixel = 0
Instance.new("UICorner", barFill).CornerRadius = UDim.new(1, 0)

local fillGrad = Instance.new("UIGradient", barFill)
fillGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 162, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 50, 255))
})

local percentLbl = Instance.new("TextLabel", bg)
percentLbl.Size = UDim2.new(0, 100, 0, 20)
percentLbl.Position = UDim2.new(0.5, -50, 0.62, 5)
percentLbl.BackgroundTransparency = 1
percentLbl.Text = "0%"
percentLbl.TextColor3 = Color3.fromRGB(0, 162, 255)
percentLbl.Font = Enum.Font.GothamBold
percentLbl.TextSize = 12

-- تشغيل التحميل (4 ثواني)
task.spawn(function()
    for i = 1, 40 do
        task.wait(0.1)
        barFill.Size = UDim2.new(i / 40, 0, 1, 0)
        percentLbl.Text = math.floor((i / 40) * 100) .. "%"
    end
    task.wait(0.3)
    
    -- أنيميشن الإغلاق
    TweenService:Create(bg, TweenInfo.new(0.6), {BackgroundTransparency = 1}):Play()
    for _, v in ipairs(bg:GetDescendants()) do
        pcall(function()
            if v:IsA("TextLabel") then TweenService:Create(v, TweenInfo.new(0.6), {TextTransparency = 1}):Play()
            elseif v:IsA("ImageLabel") then TweenService:Create(v, TweenInfo.new(0.6), {ImageTransparency = 1}):Play()
            elseif v:IsA("Frame") then 
                if v.BackgroundTransparency < 1 then TweenService:Create(v, TweenInfo.new(0.6), {BackgroundTransparency = 1}):Play() end
            elseif v:IsA("UIStroke") then TweenService:Create(v, TweenInfo.new(0.6), {Transparency = 1}):Play() 
            end
        end)
    end
    task.wait(0.7)
    loadGui:Destroy()
end)

-- ═══════════════════════════════════════
-- 2. الواجهة الرئيسية (المخفيّة لحد ما يخلص التحميل)
-- ═══════════════════════════════════════
local gui = Instance.new("ScreenGui")
gui.Name = "SDFG_VIP_V9"
gui.ResetOnSpawn = false
gui.Parent = guiParent

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0, 340, 0, 420)
main.Position = UDim2.new(0.5, -170, 0.5, -210)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.Visible = false -- مخفية لحد ما يخلص التحميل
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

local mainStroke = Instance.new("UIStroke", main)
mainStroke.Color = Color3.fromRGB(0, 162, 255)
mainStroke.Thickness = 2

-- الهيدر (مع تدرج ألوان)
local header = Instance.new("Frame", main)
header.Size = UDim2.new(1, 0, 0, 45)
header.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
header.BorderSizePixel = 0
header.Active = true
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 12)

local headerGrad = Instance.new("UIGradient", header)
headerGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 162, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 50, 255))
})
headerGrad.Rotation = 45

local title = Instance.new("TextLabel", header)
title.Size = UDim2.new(1, -50, 1, 0)
title.Position = UDim2.new(0, 15, 0, 0)
title.BackgroundTransparency = 1
title.Text = "✦ SDFG VIP V9 ✦"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBlack
title.TextSize = 16
title.TextXAlignment = Enum.TextXAlignment.Left

local closeBtn = Instance.new("TextButton", header)
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -40, 0, 7.5)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.BorderSizePixel = 0
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)
closeBtn.MouseButton1Click:Connect(function() 
    TweenService:Create(main, TweenInfo.new(0.2), {Size = UDim2.new(0, 0, 0, 0)}):Play()
    task.wait(0.2)
    main.Visible = false
end)

local content = Instance.new("Frame", main)
content.Size = UDim2.new(1, -20, 1, -65)
content.Position = UDim2.new(0, 10, 0, 55)
content.BackgroundTransparency = 1
Instance.new("UIListLayout", content).Padding = UDim.new(0, 10)

-- ═══════════════════════════════════════
-- 3. نظام ESP + Hitbox
-- ═══════════════════════════════════════
local espEnabled = false
local hitboxEnabled = false
local espTable = {}
local hitboxTable = {}
local originalSizes = {}

local function createESP(player)
    if player == P or not player.Character then return end
    local char = player.Character
    if char:FindFirstChild("SDFG_ESP") then return end

    local highlight = Instance.new("Highlight")
    highlight.Name = "SDFG_ESP"
    highlight.Adornee = char
    highlight.FillColor = Color3.fromRGB(0, 162, 255)
    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    highlight.FillTransparency = 0.5
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Parent = char
    espTable[player] = highlight

    local head = char:FindFirstChild("Head")
    if head then
        local billboard = Instance.new("BillboardGui")
        billboard.Name = "SDFG_ESP_Name"
        billboard.Adornee = head
        billboard.Size = UDim2.new(0, 200, 0, 50)
        billboard.StudsOffset = Vector3.new(0, 2.5, 0)
        billboard.AlwaysOnTop = true
        billboard.Parent = char

        local text = Instance.new("TextLabel")
        text.Size = UDim2.new(1, 0, 1, 0)
        text.BackgroundTransparency = 1
        text.Text = player.Name
        text.TextColor3 = Color3.fromRGB(0, 162, 255)
        text.TextStrokeTransparency = 0
        text.Font = Enum.Font.GothamBold
        text.TextSize = 14
        text.Parent = billboard
    end
end

local function createHitbox(player)
    if player == P or not player.Character then return end
    local char = player.Character
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    if hrp:FindFirstChild("SDFG_HitboxVisual") then return end

    local box = Instance.new("BoxHandleAdornment")
    box.Name = "SDFG_HitboxVisual"
    box.Adornee = hrp
    box.AlwaysOnTop = true
    box.ZIndex = 10
    box.Size = Vector3.new(8, 8, 8)
    box.Color3 = Color3.fromRGB(255, 50, 50)
    box.Transparency = 0.4
    box.Parent = hrp
    hitboxTable[player] = box

    originalSizes[hrp] = hrp.Size
    hrp.Size = Vector3.new(10, 10, 10)
end

local function updateFeatures()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= P and player.Character then
            if espEnabled then pcall(function() createESP(player) end) end
            if hitboxEnabled then pcall(function() createHitbox(player) end) end
        end
    end
end

local function removeAll()
    for _, hl in pairs(espTable) do pcall(function() hl:Destroy() end) end
    for _, box in pairs(hitboxTable) do pcall(function() box:Destroy() end) end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr.Character then
            local bb = plr.Character:FindFirstChild("SDFG_ESP_Name")
            if bb then bb:Destroy() end
        end
    end
    for hrp, size in pairs(originalSizes) do
        if hrp and hrp.Parent then pcall(function() hrp.Size = size end) end
    end
    espTable = {}; hitboxTable = {}; originalSizes = {}
end

local function setupPlayer(plr)
    plr.CharacterAdded:Connect(function()
        task.wait(1)
        if plr ~= P then
            if espEnabled then pcall(function() createESP(plr) end) end
            if hitboxEnabled then pcall(function() createHitbox(plr) end) end
        end
    end)
end
for _, plr in ipairs(Players:GetPlayers()) do setupPlayer(plr) end
Players.PlayerAdded:Connect(setupPlayer)

-- ═══════════════════════════════════════
-- 4. الأزرار
-- ═══════════════════════════════════════
local function createButton(text, color1, color2, callback)
    local btn = Instance.new("TextButton", content)
    btn.Size = UDim2.new(1, 0, 0, 48)
    btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    btn.Text = ""
    btn.BorderSizePixel = 0
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    
    local grad = Instance.new("UIGradient", btn)
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, color1),
        ColorSequenceKeypoint.new(1, color2)
    })
    grad.Rotation = 45

    local textLbl = Instance.new("TextLabel", btn)
    textLbl.Size = UDim2.new(1, 0, 1, 0)
    textLbl.BackgroundTransparency = 1
    textLbl.Text = text
    textLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLbl.Font = Enum.Font.GothamBold
    textLbl.TextSize = 14
    textLbl.ZIndex = 2

    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {Size = UDim2.new(1.02, 0, 0, 48)}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {Size = UDim2.new(1, 0, 0, 48)}):Play()
    end)

    btn.MouseButton1Click:Connect(callback)
    return textLbl
end

local espText = createButton("👁️ تفعيل ESP (رؤية اللاعبين)", Color3.fromRGB(0, 100, 200), Color3.fromRGB(0, 200, 255), function()
    espEnabled = not espEnabled
    if espEnabled then
        updateFeatures()
        espText.Text = "👁️ إيقاف ESP (مفعل)"
    else
        removeAll()
        if hitboxEnabled then updateFeatures() end
        espText.Text = "👁️ تفعيل ESP (رؤية اللاعبين)"
    end
end)

local hitboxText = createButton("🎯 تفعيل Hitbox (تصويب)", Color3.fromRGB(150, 50, 200), Color3.fromRGB(255, 50, 150), function()
    hitboxEnabled = not hitboxEnabled
    if hitboxEnabled then
        updateFeatures()
        hitboxText.Text = "🎯 إيقاف Hitbox (مفعل)"
    else
        removeAll()
        if espEnabled then updateFeatures() end
        hitboxText.Text = "🎯 تفعيل Hitbox (تصويب)"
    end
end)

-- ═══════════════════════════════════════
-- 5. نظام السحب
-- ═══════════════════════════════════════
local dragging = false
local dragStart, startPos

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)

header.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- ═══════════════════════════════════════
-- 6. الأيقونة العائمة (تظهر بعد التحميل)
-- ═══════════════════════════════════════
local icon = Instance.new("TextButton", gui)
icon.Size = UDim2.new(0, 50, 0, 50)
icon.Position = UDim2.new(0, 20, 0.5, -25)
icon.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
icon.Text = "👁️"
icon.TextSize = 24
icon.Font = Enum.Font.GothamBlack
icon.TextColor3 = Color3.fromRGB(0, 162, 255)
icon.BorderSizePixel = 0
icon.Visible = false -- مخفية لحد ما يخلص التحميل
Instance.new("UICorner", icon).CornerRadius = UDim.new(1, 0)
local tStroke = Instance.new("UIStroke", icon)
tStroke.Color = Color3.fromRGB(0, 162, 255)
tStroke.Thickness = 2

-- أنيميشن النبض
task.spawn(function()
    local pulse = 0
    while gui.Parent do
        task.wait(0.05)
        pulse = pulse + 0.1
        local scale = 1 + math.sin(pulse) * 0.05
        icon.Size = UDim2.new(0, 50 * scale, 0, 50 * scale)
        icon.Position = UDim2.new(0, 20 - (50*(scale-1))/2, 0.5, -25 - (50*(scale-1))/2)
    end
end)

local isOpen = true
icon.MouseButton1Click:Connect(function() 
    isOpen = not isOpen
    if isOpen then
        main.Visible = true
        main.Size = UDim2.new(0, 0, 0, 0)
        TweenService:Create(main, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 340, 0, 420)}):Play()
    else
        local closeTween = TweenService:Create(main, TweenInfo.new(0.2), {Size = UDim2.new(0, 0, 0, 0)})
        closeTween:Play()
        closeTween.Completed:Connect(function() main.Visible = false end)
    end
end)

-- ═══════════════════════════════════════
-- 7. إظهار الواجهة بعد انتهاء التحميل (4 ثواني)
-- ═══════════════════════════════════════
task.delay(4.5, function()
    main.Visible = true
    icon.Visible = true
    main.Size = UDim2.new(0, 0, 0, 0)
    TweenService:Create(main, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 340, 0, 420)}):Play()
end)

print("[SDFG] ✅ السكربت جاهز! (رجعنا شاشة التحميل اللي طلبتها)")
