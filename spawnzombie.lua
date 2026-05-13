--[[
Zombie Spawner PRO - Survive The Apocalypse
Delta Executor Ready
Fitur: Pilih player, jumlah zombie, spawn langsung teleport & attack
]]

local player = game.Players.LocalPlayer
local mouse = player:GetMouse()

-- Services
local replicatedStorage = game:GetService("ReplicatedStorage")
local workspace = game:GetService("Workspace")
local players = game:GetService("Players")

-- GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ZombieSpawnerPRO"
screenGui.Parent = player.PlayerGui

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 380, 0, 480)
mainFrame.Position = UDim2.new(0.5, -190, 0.5, -240)
mainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
mainFrame.BackgroundTransparency = 0.15
mainFrame.BorderSizePixel = 2
mainFrame.BorderColor3 = Color3.fromRGB(255, 0, 0)
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.Position = UDim2.new(0, 0, 0, 0)
title.Text = "🧟 ZOMBIE SPAWNER - AMBATUKAM EDITION 🧟"
title.TextColor3 = Color3.fromRGB(255, 0, 0)
title.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.Parent = mainFrame

-- Close button
local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 30, 0, 30)
close.Position = UDim2.new(1, -35, 0, 8)
close.Text = "X"
close.TextColor3 = Color3.fromRGB(255,255,255)
close.BackgroundColor3 = Color3.fromRGB(255,0,0)
close.Font = Enum.Font.Bold
close.TextSize = 16
close.Parent = mainFrame
close.MouseButton1Click:Connect(function() screenGui:Destroy() end)

-- Player list frame
local playerFrame = Instance.new("Frame")
playerFrame.Size = UDim2.new(0.9, 0, 0, 180)
playerFrame.Position = UDim2.new(0.05, 0, 0, 55)
playerFrame.BackgroundColor3 = Color3.fromRGB(20,20,30)
playerFrame.BorderSizePixel = 1
playerFrame.BorderColor3 = Color3.fromRGB(100,0,0)
playerFrame.Parent = mainFrame

local playerList = Instance.new("ScrollingFrame")
playerList.Size = UDim2.new(1, -10, 1, -10)
playerList.Position = UDim2.new(0, 5, 0, 5)
playerList.BackgroundColor3 = Color3.fromRGB(15,15,25)
playerList.BorderSizePixel = 0
playerList.CanvasSize = UDim2.new(0, 0, 0, 0)
playerList.ScrollBarThickness = 8
playerList.Parent = playerFrame

local playerLayout = Instance.new("UIListLayout")
playerLayout.Parent = playerList
playerLayout.Padding = UDim.new(0, 5)

-- Jumlah zombie slider
local sliderFrame = Instance.new("Frame")
sliderFrame.Size = UDim2.new(0.9, 0, 0, 70)
sliderFrame.Position = UDim2.new(0.05, 0, 0, 250)
sliderFrame.BackgroundColor3 = Color3.fromRGB(20,20,30)
sliderFrame.BorderSizePixel = 1
sliderFrame.BorderColor3 = Color3.fromRGB(100,0,0)
sliderFrame.Parent = mainFrame

local sliderLabel = Instance.new("TextLabel")
sliderLabel.Size = UDim2.new(0.5, 0, 0, 25)
sliderLabel.Position = UDim2.new(0, 5, 0, 5)
sliderLabel.Text = "Jumlah Zombie: 1"
sliderLabel.TextColor3 = Color3.fromRGB(255,200,100)
sliderLabel.BackgroundTransparency = 1
sliderLabel.Font = Enum.Font.SourceSansBold
sliderLabel.TextSize = 14
sliderLabel.Parent = sliderFrame

local slider = Instance.new("TextBox")
slider.Size = UDim2.new(0.4, 0, 0, 35)
slider.Position = UDim2.new(0.5, 0, 0, 20)
slider.Text = "1"
slider.TextColor3 = Color3.fromRGB(255,255,255)
slider.BackgroundColor3 = Color3.fromRGB(50,50,70)
slider.Font = Enum.Font.SourceSans
slider.TextSize = 16
slider.Parent = sliderFrame

local count = 1
slider:GetPropertyChangedSignal("Text"):Connect(function()
    local num = tonumber(slider.Text)
    if num and num > 0 and num <= 50 then
        count = num
        sliderLabel.Text = "Jumlah Zombie: " .. count
    else
        slider.Text = tostring(count)
    end
end)

-- Spawn button
local spawnBtn = Instance.new("TextButton")
spawnBtn.Size = UDim2.new(0.6, 0, 0, 50)
spawnBtn.Position = UDim2.new(0.2, 0, 0, 340)
spawnBtn.Text = "🔥 SPAWN ZOMBIE 🔥"
spawnBtn.TextColor3 = Color3.fromRGB(255,255,255)
spawnBtn.BackgroundColor3 = Color3.fromRGB(200,0,0)
spawnBtn.Font = Enum.Font.GothamBold
spawnBtn.TextSize = 18
spawnBtn.Parent = mainFrame

-- Status
local status = Instance.new("TextLabel")
status.Size = UDim2.new(0.9, 0, 0, 40)
status.Position = UDim2.new(0.05, 0, 0, 410)
status.Text = "Pilih player, atur jumlah, klik spawn!"
status.TextColor3 = Color3.fromRGB(100,255,100)
status.BackgroundColor3 = Color3.fromRGB(0,0,0)
status.BackgroundTransparency = 0.5
status.Font = Enum.Font.SourceSans
status.TextSize = 13
status.Parent = mainFrame

-- Selected player
local selected = nil

-- Fungsi refresh list player
local function refreshPlayers()
    for _, child in pairs(playerList:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    
    local allPlayers = players:GetPlayers()
    for _, p in pairs(allPlayers) do
        if p ~= player then
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, -10, 0, 35)
            btn.Text = "👤 " .. p.Name
            btn.BackgroundColor3 = (selected == p) and Color3.fromRGB(150,30,30) or Color3.fromRGB(40,40,60)
            btn.TextColor3 = Color3.fromRGB(255,255,255)
            btn.Font = Enum.Font.SourceSans
            btn.TextSize = 14
            btn.Parent = playerList
            
            btn.MouseButton1Click:Connect(function()
                selected = p
                status.Text = "✅ Target: " .. p.Name .. " | Jumlah: " .. count
                refreshPlayers()
            end)
        end
    end
    
    local canvasHeight = playerLayout.AbsoluteContentSize.Y
    playerList.CanvasSize = UDim2.new(0, 0, 0, canvasHeight + 10)
end

-- Cari model zombie asli dari game
local function getZombieModel()
    local models = {}
    -- Cari di Workspace, ReplicatedStorage, ServerStorage
    local places = {workspace, replicatedStorage, game:GetService("ServerStorage")}
    for _, place in pairs(places) do
        for _, v in pairs(place:GetChildren()) do
            if v:IsA("Model") and (v.Name:lower():find("zombie") or v.Name:lower():find("zomb")) then
                return v
            end
        end
    end
    -- Fallback: clone dari zombie yang ada di map
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("Model") and v:FindFirstChild("Humanoid") and (v.Name:lower():find("zomb") or v:FindFirstChild("Humanoid").Name:lower():find("zomb")) then
            return v:Clone()
        end
    end
    return nil
end

-- Fungsi spawn zombie dan teleport ke target, lalu serang
local function spawnZombieAtPlayer(target, jumlah)
    if not target or not target.Character or not target.Character:FindFirstChild("HumanoidRootPart") then
        status.Text = "❌ Player gak valid atau udah mati!"
        return false
    end
    
    local zombieTemplate = getZombieModel()
    if not zombieTemplate then
        status.Text = "❌ Gak nemu model zombie! Mungkin game punya nama beda."
        return false
    end
    
    local targetPos = target.Character.HumanoidRootPart.Position
    local spawned = 0
    
    for i = 1, jumlah do
        local zombie = zombieTemplate:Clone()
        zombie.Parent = workspace
        
        -- Posisi acak di sekitar target (radius 3-8 stud)
        local offset = Vector3.new(math.random(-8, 8), 0, math.random(-8, 8))
        local spawnPos = targetPos + offset
        
        if zombie:FindFirstChild("HumanoidRootPart") then
            zombie.HumanoidRootPart.CFrame = CFrame.new(spawnPos)
        else
            local primaryPart = zombie:FindFirstChildWhichIsA("BasePart")
            if primaryPart then
                zombie:SetPrimaryPartCFrame(CFrame.new(spawnPos))
            end
        end
        
        local humanoid = zombie:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = 30
            humanoid.JumpPower = 0
            
            -- Script serangan sederhana: kejar dan serang target
            local attackConnection
            local chaseConnection
            
            local function stopChase()
                if chaseConnection then chaseConnection:Disconnect() end
                if attackConnection then attackConnection:Disconnect() end
            end
            
            -- Kejar target
            chaseConnection = game:GetService("RunService").Heartbeat:Connect(function()
                if not zombie or not zombie.Parent or not target.Character or not target.Character:FindFirstChild("HumanoidRootPart") then
                    stopChase()
                    if zombie and zombie.Parent then zombie:Destroy() end
                    return
                end
                local hrp = zombie:FindFirstChild("HumanoidRootPart")
                local targetHrp = target.Character.HumanoidRootPart
                if hrp and targetHrp then
                    local direction = (targetHrp.Position - hrp.Position).Unit
                    hrp.CFrame = hrp.CFrame + direction * 8
                    hrp.CFrame = CFrame.new(hrp.Position, targetHrp.Position)
                    
                    -- Serang jika jarak dekat
                    if (hrp.Position - targetHrp.Position).Magnitude < 5 then
                        -- Coba panggil remote event atau damage langsung
                        local humanoidTarget = target.Character:FindFirstChildOfClass("Humanoid")
                        if humanoidTarget then
                            humanoidTarget:TakeDamage(20)
                        end
                    end
                end
            end)
            
            humanoid.Died:Connect(stopChase)
            spawned = spawned + 1
        else
            zombie:Destroy()
        end
        wait(0.2)
    end
    
    status.Text = "✅ " .. spawned .. " zombie berhasil spawn di " .. target.Name
    return true
end

-- Event tombol spawn
spawnBtn.MouseButton1Click:Connect(function()
    if not selected then
        status.Text = "⚠️ Pilih dulu target player nya!"
        return
    end
    local jumlah = tonumber(slider.Text)
    if not jumlah or jumlah < 1 then jumlah = 1 end
    if jumlah > 50 then jumlah = 50 end
    status.Text = "🌀 Lagi spawn " .. jumlah .. " zombie ke " .. selected.Name .. "..."
    spawnZombieAtPlayer(selected, jumlah)
end)

-- Hotkey P untuk spawn cepat
game:GetService("ContextActionService"):BindAction("SpawnZombieHotkey", function()
    if selected then
        local jml = tonumber(slider.Text) or 1
        spawnZombieAtPlayer(selected, jml)
    else
        status.Text = "⚠️ Hotkey P: Belum pilih player!"
    end
end, false, Enum.KeyCode.P)

-- Refresh player list tiap 3 detik
refreshPlayers()
spawn(function()
    while screenGui and screenGui.Parent do
        wait(3)
        refreshPlayers()
    end
end)

status.Text = "✅ SCRIPT SIAP! Pilih player, atur jumlah, klik SPAWN atau tekan P."