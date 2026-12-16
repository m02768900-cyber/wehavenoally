--// WUKASHI AUTO | Oto Görev / Boss / NPC (kendi oyunda test)
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local lp = Players.LocalPlayer

local Config = {
    ToggleKey = Enum.KeyCode.RightAlt,     -- paneli aç/kapat

    -- NPC / Boss
    NpcFolders = {},                       -- örn {"NPCs", "Enemies"}; boşsa Workspace'teki tüm NPC'ler
    BossNames = {"Boss"},                  -- adında bu geçen modeller boss sayılır
    Range = 150,                           -- Auto Kill menzili (stud), 0 = sınırsız
    TeleportToTarget = true,               -- hedefin yanına ışınlan
    TargetOffset = Vector3.new(0, 0, 4),   -- hedefe göre konum
    Interval = 0.25,                       -- döngü hızı (sn)

    -- Gerçek saldırı remote'u (client'tan Health=0 işe yaramazsa)
    AttackRemote = "",                     -- örn "ReplicatedStorage.Remotes.Attack"
    AttackRemoteArgs = {"{TARGET}"},       -- {TARGET} = hedef model

    -- Görev
    MissionKeywords = {"quest", "mission", "görev"}, -- ProximityPrompt'ta aranacak kelimeler
    MissionRemote = "",                    -- örn "ReplicatedStorage.Remotes.AcceptQuest"
    MissionRemoteArgs = {},
}

--------------------------------------------------------------
-- TEMA & YARDIMCILAR
--------------------------------------------------------------
local Theme = {
    Panel2 = Color3.fromRGB(34, 28, 20),
    Gold = Color3.fromRGB(212, 175, 55),
    GoldLight = Color3.fromRGB(247, 222, 126),
    GoldDark = Color3.fromRGB(128, 96, 22),
    Text = Color3.fromRGB(242, 232, 205),
    Muted = Color3.fromRGB(156, 141, 108),
    Dark = Color3.fromRGB(30, 20, 5),
    Off = Color3.fromRGB(58, 48, 32),
}
local GoldSeq = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Theme.GoldDark),
    ColorSequenceKeypoint.new(0.5, Theme.GoldLight),
    ColorSequenceKeypoint.new(1, Theme.GoldDark),
})
local TitleSeq = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Theme.Gold),
    ColorSequenceKeypoint.new(0.5, Theme.GoldLight),
    ColorSequenceKeypoint.new(1, Theme.Gold),
})

local function new(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props or {}) do o[k] = v end
    if parent then o.Parent = parent end
    return o
end
local function corner(o, r) return new("UICorner", {CornerRadius = UDim.new(0, r)}, o) end
local function stroke(o, color, th, tr)
    return new("UIStroke", {
        Color = color, Thickness = th or 1, Transparency = tr or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, o)
end
local function tween(o, t, props)
    TweenService:Create(o, TweenInfo.new(t, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end

--------------------------------------------------------------
-- OYUN MANTIĞI
--------------------------------------------------------------
local State = {Kill = false, Boss = false, Mission = false}

local function getRoot()
    local c = lp.Character
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function partOf(model)
    return model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
        or model:FindFirstChildWhichIsA("BasePart")
end

local function findByPath(path)
    if not path or path == "" then return nil end
    local cur = game
    for part in tostring(path):gmatch("[^%.]+") do
        local nxt = cur:FindFirstChild(part)
        if not nxt and cur == game then
            pcall(function() nxt = game:GetService(part) end)
        end
        if not nxt then return nil end
        cur = nxt
    end
    return cur
end

local function buildArgs(args, target)
    local out = {}
    for i, a in ipairs(args) do
        out[i] = (a == "{TARGET}") and target.Model or a
    end
    return out, #args
end

local function collect(root, out)
    for _, d in ipairs(root:GetDescendants()) do
        if d:IsA("Humanoid") then
            local m = d.Parent
            if m and m:IsA("Model") and not Players:GetPlayerFromCharacter(m) then
                table.insert(out, {Model = m, Hum = d})
            end
        end
    end
end

local function getTargets()
    local out = {}
    if #Config.NpcFolders == 0 then
        collect(workspace, out)
    else
        for _, n in ipairs(Config.NpcFolders) do
            local f = workspace:FindFirstChild(n, true)
            if f then collect(f, out) end
        end
    end
    return out
end

local cache, cacheT = {}, 0
local function targets()
    if os.clock() - cacheT > 1 then
        cache = getTargets()
        cacheT = os.clock()
    end
    return cache
end

local function isAlive(t)
    return t.Hum.Parent ~= nil and t.Hum.Health > 0
end

local function isBoss(t)
    local n = t.Model.Name:lower()
    for _, b in ipairs(Config.BossNames) do
        if n:find(b:lower(), 1, true) then return true end
    end
    return false
end

local function nearest(filter)
    local root = getRoot()
    if not root then return nil end
    local best, bd
    for _, t in ipairs(targets()) do
        if isAlive(t) and (not filter or filter(t)) then
            local p = partOf(t.Model)
            if p then
                local d = (p.Position - root.Position).Magnitude
                if not bd or d < bd then best, bd = t, d end
            end
        end
    end
    return best
end

local function goTo(t)
    local root, p = getRoot(), partOf(t.Model)
    if root and p then root.CFrame = p.CFrame * CFrame.new(Config.TargetOffset) end
end

local function hit(t)
    pcall(function() t.Hum.Health = 0 end)
    local r = findByPath(Config.AttackRemote)
    if r then
        local args, n = buildArgs(Config.AttackRemoteArgs, t)
        pcall(function() r:FireServer(table.unpack(args, 1, n)) end)
    end
end

-- Görev
local prompts, promptT = {}, 0
local function scanPrompts()
    local out = {}
    for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("ProximityPrompt") then
            local txt = ((d.ActionText or "") .. " " .. (d.ObjectText or "") .. " " .. d.Parent.Name):lower()
            for _, k in ipairs(Config.MissionKeywords) do
                if txt:find(k:lower(), 1, true) then
                    table.insert(out, d)
                    break
                end
            end
        end
    end
    return out
end

local function promptPart(p)
    local par = p.Parent
    if par:IsA("BasePart") then return par end
    if par:IsA("Attachment") then return par.Parent end
    if par:IsA("Model") then return par.PrimaryPart or par:FindFirstChildWhichIsA("BasePart") end
end

local function missionStep()
    local r = findByPath(Config.MissionRemote)
    if r then
        pcall(function()
            r:FireServer(table.unpack(Config.MissionRemoteArgs, 1, #Config.MissionRemoteArgs))
        end)
    end

    if os.clock() - promptT > 3 then
        prompts = scanPrompts()
        promptT = os.clock()
    end
    local root = getRoot()
    if not root then return end
    local best, bd
    for _, p in ipairs(prompts) do
        if p.Parent and p.Enabled then
            local part = promptPart(p)
            if part then
                local d = (part.Position - root.Position).Magnitude
                if not bd or d < bd then best, bd = p, d end
            end
        end
    end
    if best then
        local part = promptPart(best)
        if bd > math.max(best.MaxActivationDistance - 2, 4) then
            root.CFrame = CFrame.new(part.Position + Vector3.new(0, 3, 3))
        end
        if fireproximityprompt then pcall(fireproximityprompt, best) end
    end
end

--------------------------------------------------------------
-- GUI
--------------------------------------------------------------
local function getGuiParent()
    local ok, h = pcall(function() return gethui and gethui() end)
    if ok and h then return h end
    local ok2, cg = pcall(function() return game:GetService("CoreGui") end)
    if ok2 and cg then return cg end
    return lp:WaitForChild("PlayerGui")
end

local parentGui = getGuiParent()
local old = parentGui:FindFirstChild("WukashiAuto")
if old then old:Destroy() end

local gui = new("ScreenGui", {
    Name = "WukashiAuto", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, parentGui)

local main = new("Frame", {
    AnchorPoint = Vector2.new(0.5, 0), Size = UDim2.fromOffset(270, 280),
    Position = UDim2.new(0.5, 330, 0.5, -140),
    BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ClipsDescendants = true,
}, gui)
corner(main, 12)
new("UIGradient", {
    Color = ColorSequence.new(Color3.fromRGB(28, 22, 14), Color3.fromRGB(11, 9, 7)), Rotation = 90,
}, main)
new("UIGradient", {Color = GoldSeq, Rotation = 90}, stroke(main, Color3.new(1, 1, 1), 1.5, 0))
local uiScale = new("UIScale", {Scale = 0.85}, main)

local header = new("Frame", {Size = UDim2.new(1, 0, 0, 52), BackgroundTransparency = 1, Active = true}, main)
local title = new("TextLabel", {
    Position = UDim2.new(0, 16, 0, 8), Size = UDim2.new(1, -60, 0, 22), BackgroundTransparency = 1,
    Text = "WUKASHI AUTO", Font = Enum.Font.GothamBlack, TextSize = 17, TextColor3 = Color3.new(1, 1, 1),
    TextXAlignment = Enum.TextXAlignment.Left,
}, header)
new("UIGradient", {Color = TitleSeq}, title)
new("TextLabel", {
    Position = UDim2.new(0, 16, 0, 29), Size = UDim2.new(1, -60, 0, 14), BackgroundTransparency = 1,
    Text = "Test araçları", Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = Theme.Muted,
    TextXAlignment = Enum.TextXAlignment.Left,
}, header)

local closeBtn = new("TextButton", {
    Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, -40, 0, 12),
    BackgroundColor3 = Theme.Panel2, Text = "×", Font = Enum.Font.GothamBold, TextSize = 16,
    TextColor3 = Theme.GoldLight, AutoButtonColor = false, BorderSizePixel = 0,
}, header)
corner(closeBtn, 8)
stroke(closeBtn, Theme.Gold, 1, 0.7)
closeBtn.MouseEnter:Connect(function() tween(closeBtn, 0.15, {BackgroundColor3 = Color3.fromRGB(176, 64, 52)}) end)
closeBtn.MouseLeave:Connect(function() tween(closeBtn, 0.15, {BackgroundColor3 = Theme.Panel2}) end)

local div = new("Frame", {
    Position = UDim2.new(0, 14, 0, 50), Size = UDim2.new(1, -28, 0, 1),
    BackgroundColor3 = Theme.Gold, BorderSizePixel = 0,
}, main)
new("UIGradient", {
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1),
    }),
}, div)

do
    local dragging, dragStart, startPos = false, nil, nil
    header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging, dragStart, startPos = true, input.Position, main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            local d = input.Position - dragStart
            main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X,
                startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
end

local function toggleRow(text, y, key)
    local row = new("TextButton", {
        Size = UDim2.new(1, -24, 0, 38), Position = UDim2.new(0, 12, 0, y),
        BackgroundColor3 = Theme.Panel2, Text = "", AutoButtonColor = false, BorderSizePixel = 0,
    }, main)
    corner(row, 8)
    local st = stroke(row, Theme.Gold, 1, 0.75)
    new("TextLabel", {
        Text = text, Position = UDim2.new(0, 14, 0, 0), Size = UDim2.new(1, -80, 1, 0),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 13,
        TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    local track = new("Frame", {
        Size = UDim2.fromOffset(40, 20), Position = UDim2.new(1, -54, 0.5, -10),
        BackgroundColor3 = Theme.Off, BorderSizePixel = 0,
    }, row)
    corner(track, 10)
    local knob = new("Frame", {
        Size = UDim2.fromOffset(16, 16), Position = UDim2.new(0, 2, 0.5, -8),
        BackgroundColor3 = Theme.Muted, BorderSizePixel = 0,
    }, track)
    corner(knob, 8)
    row.MouseEnter:Connect(function()
        if not State[key] then tween(st, 0.15, {Transparency = 0.4}) end
    end)
    row.MouseLeave:Connect(function()
        if not State[key] then tween(st, 0.15, {Transparency = 0.75}) end
    end)
    row.MouseButton1Click:Connect(function()
        State[key] = not State[key]
        local on = State[key]
        tween(track, 0.15, {BackgroundColor3 = on and Theme.Gold or Theme.Off})
        tween(knob, 0.15, {
            Position = on and UDim2.new(0, 22, 0.5, -8) or UDim2.new(0, 2, 0.5, -8),
            BackgroundColor3 = on and Theme.Dark or Theme.Muted,
        })
        tween(st, 0.15, {Transparency = on and 0.1 or 0.75})
    end)
end

toggleRow("Auto Kill NPC", 60, "Kill")
toggleRow("Auto Boss", 104, "Boss")
toggleRow("Auto Görev", 148, "Mission")

local killAllBtn = new("TextButton", {
    Text = "Hepsini Bir Kez Öldür", Position = UDim2.new(0, 12, 0, 196), Size = UDim2.new(1, -24, 0, 34),
    BackgroundColor3 = Theme.Gold, TextColor3 = Theme.Dark, Font = Enum.Font.GothamBold,
    TextSize = 13, AutoButtonColor = false, BorderSizePixel = 0,
}, main)
corner(killAllBtn, 8)
new("UIGradient", {Color = GoldSeq, Rotation = 90}, killAllBtn)
stroke(killAllBtn, Theme.GoldLight, 1, 0.5)
killAllBtn.MouseEnter:Connect(function() tween(killAllBtn, 0.15, {BackgroundColor3 = Theme.GoldLight}) end)
killAllBtn.MouseLeave:Connect(function() tween(killAllBtn, 0.15, {BackgroundColor3 = Theme.Gold}) end)

local status = new("TextLabel", {
    Position = UDim2.new(0, 14, 0, 240), Size = UDim2.new(1, -28, 0, 30), BackgroundTransparency = 1,
    Text = "Hazır", Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = Theme.Muted,
    TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
    TextWrapped = true,
}, main)

killAllBtn.MouseButton1Click:Connect(function()
    cache = getTargets()
    cacheT = os.clock()
    local n = 0
    for _, t in ipairs(cache) do
        if isAlive(t) then
            hit(t)
            n = n + 1
        end
    end
    status.Text = n .. " hedefe vuruldu"
end)

--------------------------------------------------------------
-- AÇ / KAPAT
--------------------------------------------------------------
local visible = true
local function setVisible(v)
    visible = v
    if v then
        main.Visible = true
        tween(uiScale, 0.2, {Scale = 1})
    else
        tween(uiScale, 0.15, {Scale = 0.85})
        task.delay(0.15, function() if not visible then main.Visible = false end end)
    end
end
closeBtn.MouseButton1Click:Connect(function() setVisible(false) end)

local fab = new("TextButton", {
    Size = UDim2.fromOffset(40, 40), Position = UDim2.new(0, 17, 0.5, 34),
    BackgroundColor3 = Color3.new(1, 1, 1), Text = "A", Font = Enum.Font.GothamBlack,
    TextSize = 17, TextColor3 = Theme.Dark, AutoButtonColor = false, BorderSizePixel = 0,
}, gui)
corner(fab, 20)
new("UIGradient", {Color = GoldSeq, Rotation = 45}, fab)
stroke(fab, Theme.GoldLight, 1.5, 0.2)
fab.MouseButton1Click:Connect(function() setVisible(not visible) end)

UIS.InputBegan:Connect(function(input, gpe)
    if not gpe and input.KeyCode == Config.ToggleKey then setVisible(not visible) end
end)

--------------------------------------------------------------
-- ANA DÖNGÜ (öncelik: Boss > Kill > Görev)
--------------------------------------------------------------
task.spawn(function()
    local missionT, statusT = 0, 0
    while gui.Parent do
        task.wait(Config.Interval)
        local root = getRoot()
        if root then
            local acted = false

            if State.Boss then
                local t = nearest(isBoss)
                if t then
                    goTo(t)
                    hit(t)
                    acted = true
                end
            end

            if not acted and State.Kill then
                local n = nearest()
                if n then
                    if Config.TeleportToTarget then goTo(n) end
                    local r = getRoot()
                    for _, t in ipairs(targets()) do
                        if isAlive(t) then
                            local p = partOf(t.Model)
                            if p and r and (Config.Range <= 0 or (p.Position - r.Position).Magnitude <= Config.Range) then
                                hit(t)
                            end
                        end
                    end
                    acted = true
                end
            end

            if not acted and State.Mission and os.clock() - missionT > 1 then
                missionT = os.clock()
                missionStep()
            end
        end

        if os.clock() - statusT > 1 then
            statusT = os.clock()
            local alive, boss = 0, 0
            for _, t in ipairs(targets()) do
                if isAlive(t) then
                    alive = alive + 1
                    if isBoss(t) then boss = boss + 1 end
                end
            end
            status.Text = string.format("Canlı NPC: %d  •  Boss: %d  •  Görev kutusu: %d", alive, boss, #prompts)
        end
    end
end)

tween(uiScale, 0.3, {Scale = 1})
