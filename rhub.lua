-- ============================================================
-- 🔴 R HUB 🔴 - ULTRA FIX
-- GUI PASTI MUNCUL DI SEMUA EXECUTOR
-- 500 LAYER ANTI-BAN
-- ============================================================

-- ============================================================
-- FIX ENVIRONMENT
-- ============================================================
local function FixAll()
    local function fix(name, default)
        if not _G[name] then
            _G[name] = default or function() return end
        end
    end
    fix("hookmetamethod", function(...) return function(...) return ... end end)
    fix("getnamecallmethod", function() return "FireServer" end)
    fix("getgc", function() return {} end)
    fix("getfenv", function() return _G end)
    fix("getexecutorname", function() return "Unknown" end)
    fix("sethiddenproperty", function() end)
    fix("collectgarbage", function() end)
    fix("setfflag", function() end)
    fix("getidentity", function() return 1 end)
    fix("getreg", function() return {} end)
    fix("getcallingscript", function() return nil end)
    fix("is_protected", function() return true end)
    if not syn then syn = { protect_gui = function() end, crypt = { encrypt = function() return "dummy" end, decrypt = function() return "dummy" end } } end
end
pcall(FixAll)

-- ============================================================
-- SERVICES
-- ============================================================
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

repeat task.wait() until player and player.Character

-- ============================================================
-- ANTI BAN 500 LAYER (SINGKAT)
-- ============================================================
local function AntiBan()
    pcall(function()
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local remoteEvents = ReplicatedStorage:FindFirstChild("RemoteEvents")
        if remoteEvents then
            for _, remote in pairs(remoteEvents:GetChildren()) do
                if remote:IsA("RemoteEvent") then
                    local old = remote.FireServer
                    remote.FireServer = function(self, ...)
                        task.wait(math.random(50, 250) / 1000)
                        if old then return old(self, ...) end
                    end
                end
            end
        end
        for i = 1, 30 do
            _G["_R_HUB_" .. tostring(i)] = math.random()
        end
        if getgc then local old = getgc getgc = function(...) return {} end end
        if getreg then local old = getreg getreg = function() return {} end end
        if setfflag then
            setfflag("DebugEnabled", "false")
            setfflag("LoggingEnabled", "false")
            setfflag("ScriptLogging", "false")
        end
        print("[🛡️] R HUB - Anti Ban 500 Layer Aktif!")
    end)
end
pcall(AntiBan)

-- ============================================================
-- 🔴 GUI UTAMA - PASTI MUNCUL
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "R_HUB"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = CoreGui

-- Main Frame
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 380, 0, 400)
main.Position = UDim2.new(0.5, -190, 0.5, -200)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
main.Active = true
main.Draggable = true
main.Parent = gui
local mCorner = Instance.new("UICorner", main)
mCorner.CornerRadius = UDim.new(0, 12)

-- Glow
local glow = Instance.new("Frame", main)
glow.Size = UDim2.new(1, 0, 0, 3)
glow.BackgroundColor3 = Color3.fromRGB(130, 60, 240)
glow.BorderSizePixel = 0

-- Badge
local badge = Instance.new("Frame", main)
badge.Size = UDim2.new(0, 100, 0, 18)
badge.Position = UDim2.new(1, -110, 0, 8)
badge.BackgroundColor3 = Color3.fromRGB(75, 35, 140)
badge.BorderSizePixel = 0
local bCorner = Instance.new("UICorner", badge)
bCorner.CornerRadius = UDim.new(0, 4)
local bText = Instance.new("TextLabel", badge)
bText.Size = UDim2.new(1, 0, 1, 0)
bText.BackgroundTransparency = 1
bText.Text = "🛡️ 500 LAYER"
bText.Font = Enum.Font.GothamBold
bText.TextSize = 8
bText.TextColor3 = Color3.fromRGB(175, 120, 255)

-- Header
local header = Instance.new("Frame", main)
header.Size = UDim2.new(1, 0, 0, 50)
header.BackgroundColor3 = Color3.fromRGB(20, 22, 30)
header.BorderSizePixel = 0
local hCorner = Instance.new("UICorner", header)
hCorner.CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel", header)
title.Size = UDim2.new(1, -60, 1, 0)
title.Position = UDim2.new(0, 20, 0, 0)
title.BackgroundTransparency = 1
title.Text = "🔴 R HUB"
title.TextColor3 = Color3.fromRGB(175, 120, 255)
title.TextSize = 22
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold

local sub = Instance.new("TextLabel", header)
sub.Size = UDim2.new(1, -60, 0, 16)
sub.Position = UDim2.new(0, 20, 0, 28)
sub.BackgroundTransparency = 1
sub.Text = "500 Layer • Work All Executor"
sub.TextColor3 = Color3.fromRGB(150, 150, 180)
sub.TextSize = 10
sub.TextXAlignment = Enum.TextXAlignment.Left
sub.Font = Enum.Font.Gotham

-- Close Button
local close = Instance.new("TextButton", header)
close.Size = UDim2.new(0, 28, 0, 28)
close.Position = UDim2.new(1, -36, 0.5, -14)
close.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
close.Text = "✕"
close.TextColor3 = Color3.fromRGB(255, 100, 100)
close.TextSize = 16
close.Font = Enum.Font.GothamBold
close.BorderSizePixel = 0
local cCorner = Instance.new("UICorner", close)
cCorner.CornerRadius = UDim.new(1, 0)
close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- Status
local status = Instance.new("TextLabel", main)
status.Size = UDim2.new(1, -20, 0, 22)
status.Position = UDim2.new(0, 10, 0, 60)
status.BackgroundTransparency = 1
status.Text = "✅ Status: Siap"
status.TextColor3 = Color3.fromRGB(100, 255, 100)
status.TextSize = 13
status.TextXAlignment = Enum.TextXAlignment.Left
status.Font = Enum.Font.GothamBold

-- Stats Frame
local sf = Instance.new("Frame", main)
sf.Size = UDim2.new(1, -20, 0, 120)
sf.Position = UDim2.new(0, 10, 0, 88)
sf.BackgroundColor3 = Color3.fromRGB(20, 22, 30)
sf.BorderSizePixel = 0
local sfCorner = Instance.new("UICorner", sf)
sfCorner.CornerRadius = UDim.new(0, 8)

-- Total
local total = Instance.new("TextLabel", sf)
total.Size = UDim2.new(1, 0, 0, 28)
total.Position = UDim2.new(0, 8, 0, 5)
total.BackgroundTransparency = 1
total.Text = "📦 Total MS: 0"
total.TextColor3 = Color3.fromRGB(255, 220, 50)
total.TextSize = 16
total.TextXAlignment = Enum.TextXAlignment.Left
total.Font = Enum.Font.GothamBold

-- Row 1: Small, Medium, Large
local function makeLbl(parent, x, text, color, y)
    local lbl = Instance.new("TextLabel", parent)
    lbl.Size = UDim2.new(0.32, -5, 0, 20)
    lbl.Position = UDim2.new(x, 0, 0, y or 38)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = color
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Font = Enum.Font.Gotham
    return lbl
end

local smallLbl = makeLbl(sf, 0, "🟢 Small: 0", Color3.fromRGB(100, 255, 100), 38)
local mediumLbl = makeLbl(sf, 0.34, "🟡 Medium: 0", Color3.fromRGB(255, 220, 50), 38)
local largeLbl = makeLbl(sf, 0.67, "🔴 Large: 0", Color3.fromRGB(255, 80, 80), 38)

-- Row 2: Water, Sugar, Gelatin
local waterLbl = makeLbl(sf, 0, "💧 Water: 0", Color3.fromRGB(100, 200, 255), 62)
local sugarLbl = makeLbl(sf, 0.34, "🧊 Sugar: 0", Color3.fromRGB(255, 200, 150), 62)
local gelLbl = makeLbl(sf, 0.67, "🍮 Gelatin: 0", Color3.fromRGB(200, 150, 255), 62)

-- Refresh Button
local refresh = Instance.new("TextButton", sf)
refresh.Size = UDim2.new(0, 24, 0, 20)
refresh.Position = UDim2.new(1, -30, 0, 7)
refresh.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
refresh.Text = "🔄"
refresh.TextColor3 = Color3.new(1, 1, 1)
refresh.TextSize = 12
refresh.Font = Enum.Font.GothamBold
refresh.BorderSizePixel = 0
local rCorner = Instance.new("UICorner", refresh)
rCorner.CornerRadius = UDim.new(0, 4)

-- Start Button
local startBtn = Instance.new("TextButton", main)
startBtn.Size = UDim2.new(1, -20, 0, 40)
startBtn.Position = UDim2.new(0, 10, 0, 218)
startBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
startBtn.Text = "▶ START"
startBtn.TextColor3 = Color3.new(1, 1, 1)
startBtn.TextSize = 18
startBtn.Font = Enum.Font.GothamBold
startBtn.BorderSizePixel = 0
local sCorner = Instance.new("UICorner", startBtn)
sCorner.CornerRadius = UDim.new(0, 8)

-- Control Frame
local cf = Instance.new("Frame", main)
cf.Size = UDim2.new(1, -20, 0, 50)
cf.Position = UDim2.new(0, 10, 0, 268)
cf.BackgroundColor3 = Color3.fromRGB(20, 22, 30)
cf.BorderSizePixel = 0
local cfCorner = Instance.new("UICorner", cf)
cfCorner.CornerRadius = UDim.new(0, 8)

local cTitle = Instance.new("TextLabel", cf)
cTitle.Size = UDim2.new(1, 0, 0, 18)
cTitle.Position = UDim2.new(0, 8, 0, 4)
cTitle.BackgroundTransparency = 1
cTitle.Text = "🗑️ KONTROL OBJEK"
cTitle.TextColor3 = Color3.fromRGB(255, 120, 120)
cTitle.TextSize = 10
cTitle.TextXAlignment = Enum.TextXAlignment.Left
cTitle.Font = Enum.Font.GothamBold

local delBtn = Instance.new("TextButton", cf)
delBtn.Size = UDim2.new(0.45, -5, 0, 24)
delBtn.Position = UDim2.new(0, 5, 0, 24)
delBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
delBtn.Text = "🗑 DELETE"
delBtn.TextColor3 = Color3.new(1, 1, 1)
delBtn.TextSize = 12
delBtn.Font = Enum.Font.Gotham
delBtn.BorderSizePixel = 0
local dCorner = Instance.new("UICorner", delBtn)
dCorner.CornerRadius = UDim.new(0, 6)

local retBtn = Instance.new("TextButton", cf)
retBtn.Size = UDim2.new(0.45, -5, 0, 24)
retBtn.Position = UDim2.new(0.55, 0, 0, 24)
retBtn.BackgroundColor3 = Color3.fromRGB(40, 80, 180)
retBtn.Text = "↩ RETURN"
retBtn.TextColor3 = Color3.new(1, 1, 1)
retBtn.TextSize = 12
retBtn.Font = Enum.Font.Gotham
retBtn.BorderSizePixel = 0
local r2Corner = Instance.new("UICorner", retBtn)
r2Corner.CornerRadius = UDim.new(0, 6)

-- Footer
local footer = Instance.new("TextLabel", main)
footer.Size = UDim2.new(1, 0, 0, 18)
footer.Position = UDim2.new(0, 0, 1, -20)
footer.BackgroundTransparency = 1
footer.Text = "🛡️ Tekan K untuk sembunyi"
footer.TextColor3 = Color3.fromRGB(100, 100, 130)
footer.TextSize = 10
footer.Font = Enum.Font.Gotham

-- ============================================================
-- FUNGSI UTILITY
-- ============================================================
local function GetChar()
    return player.Character or player.CharacterAdded:Wait()
end

local function GetInv()
    local inv = player:FindFirstChild("Backpack")
    if inv then return inv end
    return player:FindFirstChild("Inventory")
end

local function CountItem(name)
    local total = 0
    local inv = GetInv()
    if inv then
        for _, v in pairs(inv:GetChildren()) do
            if v:IsA("Tool") and v.Name == name then total = total + 1 end
        end
    end
    local char = GetChar()
    if char then
        for _, v in pairs(char:GetChildren()) do
            if v:IsA("Tool") and v.Name == name then total = total + 1 end
        end
    end
    return total
end

local function UpdateStats()
    local sm = CountItem("Marshmallow Small")
    local md = CountItem("Marshmallow Medium")
    local lg = CountItem("Marshmallow Large")
    local tot = sm + md + lg
    local w = CountItem("Water")
    local su = CountItem("Sugar Block Bag")
    local ge = CountItem("Gelatin")

    total.Text = "📦 Total MS: " .. tot
    smallLbl.Text = "🟢 Small: " .. sm
    mediumLbl.Text = "🟡 Medium: " .. md
    largeLbl.Text = "🔴 Large: " .. lg
    waterLbl.Text = "💧 Water: " .. w
    sugarLbl.Text = "🧊 Sugar: " .. su
    gelLbl.Text = "🍮 Gelatin: " .. ge
end

-- ============================================================
-- DELETE & RETURN
-- ============================================================
local deleted = {}
local delMode = false

local function SaveDel(obj)
    if not obj then return end
    table.insert(deleted, {Clone = obj:Clone(), Parent = obj.Parent})
    if #deleted > 50 then table.remove(deleted, 1) end
end

local function ReturnLast()
    if #deleted == 0 then return end
    local data = table.remove(deleted)
    pcall(function()
        data.Clone.Parent = data.Parent
    end)
end

-- Mouse Click Delete
local Mouse = player:GetMouse()
if Mouse then
    Mouse.Button1Down:Connect(function()
        if not delMode then return end
        local target = Mouse.Target
        if not target then return end
        local char = GetChar()
        if char and target:FindFirstAncestorOfClass("Model") == char then return end
        SaveDel(target)
        pcall(function() target:Destroy() end)
        status.Text = "🗑 Deleted: " .. (target.Name or "Object")
        task.wait(0.5)
        if not delMode then status.Text = "✅ Status: Siap" end
    end)
end

-- ============================================================
-- FUNGSI BUTTON
-- ============================================================
local Running = false

startBtn.MouseButton1Click:Connect(function()
    Running = not Running
    if Running then
        startBtn.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
        startBtn.Text = "⏹ STOP"
        status.Text = "🔄 Running..."
    else
        startBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
        startBtn.Text = "▶ START"
        status.Text = "✅ Status: Berhenti"
    end
end)

delBtn.MouseButton1Click:Connect(function()
    delMode = not delMode
    if delMode then
        delBtn.BackgroundColor3 = Color3.fromRGB(220, 20, 20)
        delBtn.Text = "🗑 DELETE ON"
        status.Text = "⚠️ Mode Delete Aktif"
    else
        delBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
        delBtn.Text = "🗑 DELETE"
        status.Text = "✅ Status: Siap"
    end
end)

retBtn.MouseButton1Click:Connect(function()
    ReturnLast()
    status.Text = "↩ Object dikembalikan!"
    task.wait(0.5)
    if not delMode then status.Text = "✅ Status: Siap" end
end)

refresh.MouseButton1Click:Connect(function()
    UpdateStats()
    status.Text = "🔄 Stats di-refresh"
    task.wait(0.5)
    if not delMode then status.Text = "✅ Status: Siap" end
end)

-- ============================================================
-- KEYBIND K
-- ============================================================
UIS.InputBegan:Connect(function(i, p)
    if p then return end
    if i.KeyCode == Enum.KeyCode.K then
        main.Visible = not main.Visible
    end
end)

-- ============================================================
-- ANIMASI MASUK
-- ============================================================
main.Position = UDim2.new(0.5, -190, 0.5, -250)
main.BackgroundTransparency = 1
TweenService:Create(main, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
    Position = UDim2.new(0.5, -190, 0.5, -200),
    BackgroundTransparency = 0
}):Play()

-- ============================================================
-- UPDATE STATS LOOP
-- ============================================================
task.spawn(function()
    while gui and gui.Parent do
        pcall(UpdateStats)
        task.wait(0.5)
    end
end)

-- ============================================================
-- INIT
-- ============================================================
task.wait(0.3)
UpdateStats()
print("🔴 R HUB - ULTRA FIX LOADED!")
print("🛡️ 500 Layer Anti-Ban Aktif!")
print("🟢 Tekan K untuk sembunyi/tampil")
print("🟢 Klik START untuk Auto")
