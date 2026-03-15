--// ═══════════════════════════════════════════════════════════════════════
--//              🎮 ULTIMATE HUB v4 - RAYFIELD UI
--//     AIMBOT MELHORADO | PROTEÇÃO REFORÇADA | 150+ FUNÇÕES
--// ═══════════════════════════════════════════════════════════════════════

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

--// Serviços
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")
local CoreGui = game:GetService("CoreGui")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local Stats = game:GetService("Stats")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Debris = game:GetService("Debris")

--// Jogador
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
local Mouse = LocalPlayer:GetMouse()
local Camera = workspace.CurrentCamera

--// ╔══════════════════════════════════════════════════════╗
--// ║              VARIÁVEIS GLOBAIS                       ║
--// ╚══════════════════════════════════════════════════════╝

-- ═══ MOVIMENTO ═══
local FlyEnabled = false
local InfiniteJumpEnabled = false
local BoostJumpEnabled = false
local NoClipEnabled = false
local BunnyHopEnabled = false
local LongJumpEnabled = false
local SpiderClimbEnabled = false
local AntiFallDamageEnabled = false
local AutoWalkEnabled = false
local FreezeEnabled = false
local MoonGravityEnabled = false
local AntiVoidEnabled = false
local DashEnabled = false
local WalkOnAirEnabled = false
local CurrentSpeed = 50
local BoostJumpPower = 100
local FlyBody, FlyGyro = nil, nil
local NoClipConnection = nil
local OriginalGravity = workspace.Gravity
local SavedWaypoints = {}
local SpiderClimbSpeed = 50
local DashForce = 150
local HipHeightValue = 0
local AirPlatforms = {}

-- ═══ AIMBOT AVANÇADO ═══
local AimbotEnabled = false
local AimbotMode = "Smooth" -- "Snap", "Smooth", "Prediction"
local AimbotLocked = false
local AimbotLockedTarget = nil
local AimbotFOV = 250
local AimbotSmooth = 5
local AimbotTargetPart = "Head"
local AimbotKey = "MouseButton2" -- Tecla para ativar
local AimbotShowFOV = true
local AimbotShowTarget = true
local AimbotStickyAim = true -- Gruda na mira mesmo
local AimbotTeamCheck = false
local AimbotWallCheck = false
local AimbotAutoShoot = false
local AimbotPredictionAmount = 0.165
local FOVCircle = nil
local TargetCircle = nil
local TargetLine = nil
local LockedIcon = nil

-- ═══ SILENT AIM ═══
local SilentAimEnabled = false
local SilentAimFOV = 200
local SilentFOVCircle = nil

-- ═══ TRIGGERBOT ═══
local TriggerbotEnabled = false
local TriggerbotDelay = 0.05

-- ═══ COMBATE ═══
local KillAuraEnabled = false
local ReachEnabled = false
local AutoClickEnabled = false
local AntiKnockbackEnabled = false
local HitboxExpanderEnabled = false
local AutoParryEnabled = false
local TPBehindEnabled = false
local InfStaminaEnabled = false
local AimbotFOVValue = 250
local KillAuraRange = 15
local ReachDistance = 20
local AutoClickCPS = 12
local HitboxSize = 10

-- ═══ VISUAIS ═══
local ESPEnabled = false
local TracersEnabled = false
local BoxESPEnabled = false
local HeadDotEnabled = false
local CrosshairEnabled = false
local FullbrightEnabled = false
local NoFogEnabled = false
local InvisEnabled = false
local NightVisionEnabled = false
local XRayEnabled = false
local NoCameraShakeEnabled = false
local NoParticlesEnabled = false
local ESPFolder = nil
local TracerLines = {}
local BoxDrawings = {}
local HeadDots = {}
local CrosshairDrawings = {}
local SavedLighting = {}
local SavedTransparencies = {}
local XRayParts = {}

-- ═══ PROTEÇÃO AVANÇADA ═══
local AntiAFKEnabled = false
local AntiKickEnabled = false
local AntiSlowEnabled = false
local AntiTeleportEnabled = false
local AntiRagdollEnabled = false
local AntiResetEnabled = false
local AntiLagEnabled = false
local CharCheckBypassEnabled = false
local AntiReportEnabled = false
local PlayerNotifierEnabled = false

-- ═══ AUTOMAÇÃO ═══
local AutoCollectEnabled = false
local AutoAttackEnabled = false
local AutoRespawnEnabled = false
local MobTPEnabled = false
local ToolSpamEnabled = false

-- ═══ PERSONAGEM ═══
local GodModeEnabled = false
local SpinEnabled = false
local FlingEnabled = false
local OrbitEnabled = false
local SpinSpeed = 10
local OrbitTarget = ""
local OrbitRadius = 10
local OrbitSpeed = 2

-- ═══ CHAT ═══
local ChatSpammerEnabled = false
local ChatLoggerEnabled = false
local ChatSpyEnabled = false
local ChatSpamMessage = "Ultimate Hub v4!"
local ChatSpamDelay = 2
local ChatLogs = {}

-- ═══ UTILIDADES ═══
local FPSBoosterEnabled = false
local FPSCounterEnabled = false
local PingDisplayEnabled = false
local WatermarkEnabled = false
local PanicKey = Enum.KeyCode.RightShift

-- Drawings
local FPSText, PingText, WatermarkText = nil, nil, nil
local TargetInfoText = nil

--// ╔══════════════════════════════════════════════════════╗
--// ║           ATUALIZAÇÃO DE PERSONAGEM                  ║
--// ╚══════════════════════════════════════════════════════╝

LocalPlayer.CharacterAdded:Connect(function(char)
    Character = char
    Humanoid = char:WaitForChild("Humanoid")
    HumanoidRootPart = char:WaitForChild("HumanoidRootPart")
    Humanoid.WalkSpeed = CurrentSpeed
    FlyEnabled = false
    FlyBody, FlyGyro = nil, nil
    AimbotLocked = false
    AimbotLockedTarget = nil
    if NoClipEnabled then task.defer(StartNoClip) end
    if InvisEnabled then task.wait(1) ApplyInvisibility() end
    if GodModeEnabled then pcall(function() Humanoid.MaxHealth = math.huge Humanoid.Health = math.huge end) end
    if AntiRagdollEnabled then
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
    end
end)

--// ═══════════════════════════════════════════════════════════════════════
--//                          SISTEMAS PRINCIPAIS
--// ═══════════════════════════════════════════════════════════════════════

--// ╔══════════════════════════════════════════════════════╗
--// ║                 SISTEMA DE FLY                       ║
--// ╚══════════════════════════════════════════════════════╝

local function StartFly()
    if not Character or not HumanoidRootPart then return end
    if FlyBody then FlyBody:Destroy() end
    if FlyGyro then FlyGyro:Destroy() end
    FlyBody = Instance.new("BodyVelocity")
    FlyBody.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    FlyBody.Velocity = Vector3.new(0, 0, 0)
    FlyBody.Parent = HumanoidRootPart
    FlyGyro = Instance.new("BodyGyro")
    FlyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
    FlyGyro.P = 9000
    FlyGyro.D = 500
    FlyGyro.Parent = HumanoidRootPart
    Humanoid.PlatformStand = true
end

local function StopFly()
    if FlyBody then FlyBody:Destroy() FlyBody = nil end
    if FlyGyro then FlyGyro:Destroy() FlyGyro = nil end
    if Humanoid then Humanoid.PlatformStand = false end
end

--// ╔══════════════════════════════════════════════════════╗
--// ║                SISTEMA DE NOCLIP                     ║
--// ╚══════════════════════════════════════════════════════╝

function StartNoClip()
    if NoClipConnection then NoClipConnection:Disconnect() end
    NoClipConnection = RunService.Stepped:Connect(function()
        if NoClipEnabled and Character then
            for _, part in pairs(Character:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end
    end)
end

function StopNoClip()
    if NoClipConnection then NoClipConnection:Disconnect() NoClipConnection = nil end
    if Character then
        for _, p in pairs(Character:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = true end
        end
    end
end

--// ╔══════════════════════════════════════════════════════╗
--// ║             SISTEMA DE INVISIBILIDADE                ║
--// ╚══════════════════════════════════════════════════════╝

function ApplyInvisibility()
    if not Character then return end
    SavedTransparencies = {}
    for _, part in pairs(Character:GetDescendants()) do
        if part:IsA("BasePart") then
            SavedTransparencies[part] = part.Transparency
            part.Transparency = 1
        elseif part:IsA("Decal") or part:IsA("Texture") then
            SavedTransparencies[part] = part.Transparency
            part.Transparency = 1
        elseif part:IsA("ParticleEmitter") or part:IsA("Trail") or part:IsA("Beam") then
            SavedTransparencies[part] = part.Enabled
            part.Enabled = false
        end
    end
    for _, acc in pairs(Character:GetChildren()) do
        if acc:IsA("Accessory") then
            local h = acc:FindFirstChild("Handle")
            if h then
                SavedTransparencies[h] = h.Transparency
                h.Transparency = 1
                for _, c in pairs(h:GetChildren()) do
                    if c:IsA("SpecialMesh") then SavedTransparencies[c] = c.Scale c.Scale = Vector3.new(0,0,0) end
                end
            end
        end
    end
end

function RemoveInvisibility()
    for part, value in pairs(SavedTransparencies) do
        if part and part.Parent then
            pcall(function()
                if part:IsA("BasePart") or part:IsA("Decal") or part:IsA("Texture") then part.Transparency = value
                elseif part:IsA("ParticleEmitter") or part:IsA("Trail") or part:IsA("Beam") then part.Enabled = value
                elseif part:IsA("SpecialMesh") then part.Scale = value end
            end)
        end
    end
    SavedTransparencies = {}
end

--// ╔══════════════════════════════════════════════════════╗
--// ║              SISTEMA DE ESP COMPLETO                 ║
--// ╚══════════════════════════════════════════════════════╝

ESPFolder = Instance.new("Folder")
ESPFolder.Name = "ESPFolder_v4"
ESPFolder.Parent = CoreGui

local function CreateESPForPlayer(player)
    RemoveESPForPlayer(player)
    if player == LocalPlayer or not player.Character then return end
    local character = player.Character
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end

    local highlight = Instance.new("Highlight")
    highlight.Name = "ESP_HL_" .. player.Name
    highlight.Adornee = character
    highlight.FillColor = Color3.fromRGB(255, 0, 0)
    highlight.FillTransparency = 0.5
    highlight.OutlineColor = Color3.fromRGB(255, 50, 50)
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Parent = ESPFolder

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "ESP_BB_" .. player.Name
    billboard.Adornee = character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart")
    billboard.Size = UDim2.new(0, 200, 0, 90)
    billboard.StudsOffset = Vector3.new(0, 3.5, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = ESPFolder

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Name = "Name"
    nameLabel.Size = UDim2.new(1, 0, 0.3, 0)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = "👤 " .. player.Name
    nameLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
    nameLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    nameLabel.TextStrokeTransparency = 0
    nameLabel.TextScaled = true
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.Parent = billboard

    local hpBG = Instance.new("Frame")
    hpBG.Name = "HPBG"
    hpBG.Size = UDim2.new(0.8, 0, 0.1, 0)
    hpBG.Position = UDim2.new(0.1, 0, 0.33, 0)
    hpBG.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    hpBG.BorderSizePixel = 0
    hpBG.Parent = billboard
    Instance.new("UICorner", hpBG).CornerRadius = UDim.new(1, 0)

    local hpBar = Instance.new("Frame")
    hpBar.Name = "HP"
    hpBar.Size = UDim2.new(1, 0, 1, 0)
    hpBar.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
    hpBar.BorderSizePixel = 0
    hpBar.Parent = hpBG
    Instance.new("UICorner", hpBar).CornerRadius = UDim.new(1, 0)

    local distLabel = Instance.new("TextLabel")
    distLabel.Name = "Dist"
    distLabel.Size = UDim2.new(1, 0, 0.25, 0)
    distLabel.Position = UDim2.new(0, 0, 0.48, 0)
    distLabel.BackgroundTransparency = 1
    distLabel.Text = "0m"
    distLabel.TextColor3 = Color3.fromRGB(255, 255, 100)
    distLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    distLabel.TextStrokeTransparency = 0
    distLabel.TextScaled = true
    distLabel.Font = Enum.Font.GothamSemibold
    distLabel.Parent = billboard

    local hpText = Instance.new("TextLabel")
    hpText.Name = "HPText"
    hpText.Size = UDim2.new(1, 0, 0.22, 0)
    hpText.Position = UDim2.new(0, 0, 0.76, 0)
    hpText.BackgroundTransparency = 1
    hpText.Text = "❤️ 100"
    hpText.TextColor3 = Color3.fromRGB(255, 100, 100)
    hpText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    hpText.TextStrokeTransparency = 0
    hpText.TextScaled = true
    hpText.Font = Enum.Font.GothamSemibold
    hpText.Parent = billboard
end

function RemoveESPForPlayer(player)
    for _, child in pairs(ESPFolder:GetChildren()) do
        if string.find(child.Name, player.Name) then child:Destroy() end
    end
end

local function EnableESP() for _, p in pairs(Players:GetPlayers()) do if p ~= LocalPlayer then CreateESPForPlayer(p) end end end
local function DisableESP() for _, c in pairs(ESPFolder:GetChildren()) do c:Destroy() end end

for _, player in pairs(Players:GetPlayers()) do
    if player ~= LocalPlayer then
        player.CharacterAdded:Connect(function() task.wait(1) if ESPEnabled then CreateESPForPlayer(player) end end)
    end
end
Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function() task.wait(1) if ESPEnabled then CreateESPForPlayer(player) end end)
    if PlayerNotifierEnabled then
        Rayfield:Notify({Title="👤 Jogador Entrou", Content=player.Name.." entrou no servidor!", Duration=4, Image=4483362458})
    end
end)
Players.PlayerRemoving:Connect(function(player)
    RemoveESPForPlayer(player)
    if PlayerNotifierEnabled then
        Rayfield:Notify({Title="👤 Jogador Saiu", Content=player.Name.." saiu do servidor!", Duration=4, Image=4483362458})
    end
end)

--// ╔══════════════════════════════════════════════════════════════════╗
--// ║           🎯 SISTEMA DE AIMBOT AVANÇADO (GRUDA A MIRA)          ║
--// ╚══════════════════════════════════════════════════════════════════╝

-- Cria desenhos do Aimbot
pcall(function()
    -- Círculo de FOV
    FOVCircle = Drawing.new("Circle")
    FOVCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    FOVCircle.Radius = AimbotFOV
    FOVCircle.Color = Color3.fromRGB(255, 255, 0)
    FOVCircle.Thickness = 1.5
    FOVCircle.Filled = false
    FOVCircle.Transparency = 0.7
    FOVCircle.Visible = false

    -- Círculo no alvo travado
    TargetCircle = Drawing.new("Circle")
    TargetCircle.Radius = 15
    TargetCircle.Color = Color3.fromRGB(255, 0, 0)
    TargetCircle.Thickness = 2
    TargetCircle.Filled = false
    TargetCircle.Visible = false

    -- Linha do centro até o alvo
    TargetLine = Drawing.new("Line")
    TargetLine.Color = Color3.fromRGB(255, 0, 0)
    TargetLine.Thickness = 1
    TargetLine.Visible = false

    -- Ícone de travado
    LockedIcon = Drawing.new("Text")
    LockedIcon.Text = "🔒 LOCKED"
    LockedIcon.Size = 18
    LockedIcon.Color = Color3.fromRGB(255, 0, 0)
    LockedIcon.Outline = true
    LockedIcon.OutlineColor = Color3.fromRGB(0, 0, 0)
    LockedIcon.Center = true
    LockedIcon.Visible = false

    -- Info do alvo
    TargetInfoText = Drawing.new("Text")
    TargetInfoText.Text = ""
    TargetInfoText.Size = 14
    TargetInfoText.Color = Color3.fromRGB(255, 200, 200)
    TargetInfoText.Outline = true
    TargetInfoText.OutlineColor = Color3.fromRGB(0, 0, 0)
    TargetInfoText.Center = true
    TargetInfoText.Visible = false

    -- Silent Aim FOV
    SilentFOVCircle = Drawing.new("Circle")
    SilentFOVCircle.Radius = SilentAimFOV
    SilentFOVCircle.Color = Color3.fromRGB(0, 200, 255)
    SilentFOVCircle.Thickness = 1
    SilentFOVCircle.Filled = false
    SilentFOVCircle.Transparency = 0.5
    SilentFOVCircle.Visible = false
end)

-- Verifica se o alvo é válido
local function IsValidTarget(player)
    if player == LocalPlayer then return false end
    if not player.Character then return false end
    local hum = player.Character:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    if not player.Character:FindFirstChild(AimbotTargetPart) then return false end
    
    -- Team Check
    if AimbotTeamCheck and player.Team and LocalPlayer.Team and player.Team == LocalPlayer.Team then
        return false
    end
    
    -- Wall Check (Raycast)
    if AimbotWallCheck then
        local targetPart = player.Character:FindFirstChild(AimbotTargetPart)
        if targetPart and HumanoidRootPart then
            local origin = Camera.CFrame.Position
            local direction = (targetPart.Position - origin)
            local rayParams = RaycastParams.new()
            rayParams.FilterDescendantsInstances = {Character, player.Character}
            rayParams.FilterType = Enum.RaycastFilterType.Blacklist
            local result = workspace:Raycast(origin, direction, rayParams)
            if result then return false end
        end
    end
    
    return true
end

-- Encontra o alvo mais próximo do centro da tela
local function GetClosestPlayerToMouse()
    local closest, closestDist = nil, AimbotFOV
    local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    
    for _, p in pairs(Players:GetPlayers()) do
        if IsValidTarget(p) then
            local part = p.Character:FindFirstChild(AimbotTargetPart)
            if part then
                local pos, onScreen = Camera:WorldToViewportPoint(part.Position)
                if onScreen then
                    local dist = (Vector2.new(pos.X, pos.Y) - center).Magnitude
                    if dist < closestDist then
                        closestDist = dist
                        closest = p
                    end
                end
            end
        end
    end
    return closest
end

-- Predição de movimento do alvo
local lastTargetPositions = {}

local function GetPredictedPosition(player)
    local part = player.Character:FindFirstChild(AimbotTargetPart)
    if not part then return nil end
    
    local currentPos = part.Position
    local playerName = player.Name
    
    if AimbotMode == "Prediction" then
        if lastTargetPositions[playerName] then
            local lastPos = lastTargetPositions[playerName]
            local velocity = (currentPos - lastPos) / RunService.Heartbeat:Wait()
            lastTargetPositions[playerName] = currentPos
            return currentPos + (velocity * AimbotPredictionAmount)
        else
            lastTargetPositions[playerName] = currentPos
            return currentPos
        end
    end
    
    return currentPos
end

-- Verifica se a tecla do aimbot está pressionada
local function IsAimbotKeyDown()
    if AimbotKey == "MouseButton2" then
        return UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
    elseif AimbotKey == "MouseButton1" then
        return UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
    elseif AimbotKey == "CapsLock" then
        return UserInputService:IsKeyDown(Enum.KeyCode.CapsLock)
    elseif AimbotKey == "E" then
        return UserInputService:IsKeyDown(Enum.KeyCode.E)
    elseif AimbotKey == "X" then
        return UserInputService:IsKeyDown(Enum.KeyCode.X)
    elseif AimbotKey == "C" then
        return UserInputService:IsKeyDown(Enum.KeyCode.C)
    end
    return false
end

--// ╔══════════════════════════════════════════════════════╗
--// ║              TRACERS / BOX ESP / HEAD DOT            ║
--// ╚══════════════════════════════════════════════════════╝

local function ClearTracers() for _, l in pairs(TracerLines) do pcall(function() l:Remove() end) end TracerLines = {} end
local function ClearBoxESP() for _, b in pairs(BoxDrawings) do for _, d in pairs(b) do pcall(function() d:Remove() end) end end BoxDrawings = {} end
local function ClearHeadDots() for _, d in pairs(HeadDots) do pcall(function() d:Remove() end) end HeadDots = {} end

local function UpdateTracers()
    ClearTracers()
    if not TracersEnabled then return end
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local root = player.Character:FindFirstChild("HumanoidRootPart")
            local hum = player.Character:FindFirstChildOfClass("Humanoid")
            if root and hum and hum.Health > 0 then
                local pos, onScreen = Camera:WorldToViewportPoint(root.Position)
                if onScreen then
                    local line = Drawing.new("Line")
                    line.From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
                    line.To = Vector2.new(pos.X, pos.Y)
                    line.Color = Color3.fromRGB(255, 0, 0)
                    line.Thickness = 1.5
                    line.Visible = true
                    table.insert(TracerLines, line)
                end
            end
        end
    end
end

local function UpdateBoxESP()
    ClearBoxESP()
    if not BoxESPEnabled then return end
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local root = player.Character:FindFirstChild("HumanoidRootPart")
            local hum = player.Character:FindFirstChildOfClass("Humanoid")
            if root and hum and hum.Health > 0 and HumanoidRootPart then
                local pos, onScreen = Camera:WorldToViewportPoint(root.Position)
                if onScreen then
                    local dist = (HumanoidRootPart.Position - root.Position).Magnitude
                    local sf = 1 / (dist * 0.014)
                    local outline = Drawing.new("Square")
                    outline.Position = Vector2.new(pos.X - (100*sf)/2, pos.Y - (200*sf)/2)
                    outline.Size = Vector2.new(100*sf, 200*sf)
                    outline.Color = Color3.fromRGB(255, 0, 0)
                    outline.Thickness = 1.5
                    outline.Filled = false
                    outline.Visible = true
                    table.insert(BoxDrawings, {outline})
                end
            end
        end
    end
end

local function UpdateHeadDots()
    ClearHeadDots()
    if not HeadDotEnabled then return end
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local head = player.Character:FindFirstChild("Head")
            local hum = player.Character:FindFirstChildOfClass("Humanoid")
            if head and hum and hum.Health > 0 then
                local pos, onScreen = Camera:WorldToViewportPoint(head.Position)
                if onScreen then
                    local dot = Drawing.new("Circle")
                    dot.Position = Vector2.new(pos.X, pos.Y)
                    dot.Radius = 3
                    dot.Color = Color3.fromRGB(255, 0, 0)
                    dot.Filled = true
                    dot.Visible = true
                    table.insert(HeadDots, dot)
                end
            end
        end
    end
end

--// ╔══════════════════════════════════════════════════════╗
--// ║           CROSSHAIR / FULLBRIGHT / DRAWINGS          ║
--// ╚══════════════════════════════════════════════════════╝

local function CreateCrosshair()
    RemoveCrosshair()
    local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    local size, gap = 12, 4
    local lines = {
        {Vector2.new(center.X - size, center.Y), Vector2.new(center.X - gap, center.Y)},
        {Vector2.new(center.X + gap, center.Y), Vector2.new(center.X + size, center.Y)},
        {Vector2.new(center.X, center.Y - size), Vector2.new(center.X, center.Y - gap)},
        {Vector2.new(center.X, center.Y + gap), Vector2.new(center.X, center.Y + size)},
    }
    for _, l in pairs(lines) do
        local line = Drawing.new("Line")
        line.From = l[1] line.To = l[2]
        line.Color = Color3.fromRGB(0, 255, 0)
        line.Thickness = 2 line.Visible = true
        table.insert(CrosshairDrawings, line)
    end
    local dot = Drawing.new("Circle")
    dot.Position = center dot.Radius = 2
    dot.Color = Color3.fromRGB(255, 0, 0)
    dot.Filled = true dot.Visible = true
    table.insert(CrosshairDrawings, dot)
end

function RemoveCrosshair()
    for _, d in pairs(CrosshairDrawings) do pcall(function() d:Remove() end) end
    CrosshairDrawings = {}
end

local function EnableFullbright()
    SavedLighting = {
        Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime,
        FogEnd = Lighting.FogEnd, FogStart = Lighting.FogStart,
        GlobalShadows = Lighting.GlobalShadows, Ambient = Lighting.Ambient,
        OutdoorAmbient = Lighting.OutdoorAmbient,
    }
    Lighting.Brightness = 2 Lighting.ClockTime = 14
    Lighting.FogEnd = 100000 Lighting.FogStart = 0
    Lighting.GlobalShadows = false
    Lighting.Ambient = Color3.fromRGB(178, 178, 178)
    Lighting.OutdoorAmbient = Color3.fromRGB(178, 178, 178)
end

local function DisableFullbright()
    for prop, val in pairs(SavedLighting) do pcall(function() Lighting[prop] = val end) end
end

pcall(function()
    FPSText = Drawing.new("Text") FPSText.Position = Vector2.new(10, 10)
    FPSText.Text = "FPS: 0" FPSText.Size = 18
    FPSText.Color = Color3.fromRGB(0, 255, 0) FPSText.Outline = true FPSText.Visible = false

    PingText = Drawing.new("Text") PingText.Position = Vector2.new(10, 32)
    PingText.Text = "Ping: 0ms" PingText.Size = 18
    PingText.Color = Color3.fromRGB(255, 255, 0) PingText.Outline = true PingText.Visible = false

    WatermarkText = Drawing.new("Text") WatermarkText.Position = Vector2.new(Camera.ViewportSize.X - 300, 10)
    WatermarkText.Text = "Ultimate Hub v4" WatermarkText.Size = 20
    WatermarkText.Color = Color3.fromRGB(128, 0, 255) WatermarkText.Outline = true WatermarkText.Visible = false
end)

--// ╔══════════════════════════════════════════════════════╗
--// ║              FUNÇÕES AUXILIARES                       ║
--// ╚══════════════════════════════════════════════════════╝

local function GetPlayerList()
    local names = {}
    for _, p in pairs(Players:GetPlayers()) do if p ~= LocalPlayer then table.insert(names, p.Name) end end
    if #names == 0 then table.insert(names, "Nenhum jogador") end
    return names
end

local function TeleportToPlayer(targetName)
    local tp = Players:FindFirstChild(targetName)
    if tp and tp.Character then
        local tr = tp.Character:FindFirstChild("HumanoidRootPart")
        if tr and HumanoidRootPart then
            HumanoidRootPart.CFrame = tr.CFrame * CFrame.new(0, 0, 3)
            Rayfield:Notify({Title="✅ Teleport", Content="Teleportado para: "..targetName, Duration=3, Image=4483362458})
        end
    end
end

local function TPBehindPlayer(targetName)
    local tp = Players:FindFirstChild(targetName)
    if tp and tp.Character then
        local tr = tp.Character:FindFirstChild("HumanoidRootPart")
        if tr and HumanoidRootPart then
            HumanoidRootPart.CFrame = tr.CFrame * CFrame.new(0, 0, -5)
            Rayfield:Notify({Title="🔪 TP Behind", Content="Atrás de: "..targetName, Duration=3, Image=4483362458})
        end
    end
end

--// ╔══════════════════════════════════════════════════════════════════════╗
--// ║                    LOOP PRINCIPAL DE RENDER                         ║
--// ╚══════════════════════════════════════════════════════════════════════╝

local lastFPSUpdate = 0
local frameCount = 0

RunService.RenderStepped:Connect(function(dt)
    -- ═══ FLY ═══
    if FlyEnabled and FlyBody and FlyGyro and HumanoidRootPart then
        local CamCF = Camera.CFrame
        local Move = Vector3.new(0, 0, 0)
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then Move = Move + CamCF.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then Move = Move - CamCF.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then Move = Move - CamCF.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then Move = Move + CamCF.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then Move = Move + Vector3.new(0,1,0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then Move = Move - Vector3.new(0,1,0) end
        if Move.Magnitude > 0 then Move = Move.Unit end
        FlyBody.Velocity = Move * CurrentSpeed
        FlyGyro.CFrame = CamCF
    end

    -- ═══ AIMBOT AVANÇADO (GRUDA NA MIRA!) ═══
    local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

    -- Atualiza FOV Circle
    if FOVCircle then
        FOVCircle.Position = screenCenter
        FOVCircle.Radius = AimbotFOV
        FOVCircle.Visible = AimbotEnabled and AimbotShowFOV
    end

    if SilentFOVCircle then
        SilentFOVCircle.Position = screenCenter
        SilentFOVCircle.Radius = SilentAimFOV
        SilentFOVCircle.Visible = SilentAimEnabled
    end

    if AimbotEnabled then
        local aimKeyDown = IsAimbotKeyDown()
        
        if aimKeyDown then
            -- STICKY AIM: Se já tem alvo travado, mantém nele
            if AimbotStickyAim and AimbotLocked and AimbotLockedTarget then
                -- Verifica se o alvo ainda é válido
                if IsValidTarget(AimbotLockedTarget) then
                    local targetPart = AimbotLockedTarget.Character:FindFirstChild(AimbotTargetPart)
                    if targetPart then
                        local targetPos
                        
                        -- Predição de movimento
                        if AimbotMode == "Prediction" then
                            targetPos = GetPredictedPosition(AimbotLockedTarget) or targetPart.Position
                        else
                            targetPos = targetPart.Position
                        end
                        
                        local targetCFrame = CFrame.new(Camera.CFrame.Position, targetPos)
                        
                        -- Aplica mira baseada no modo
                        if AimbotMode == "Snap" then
                            Camera.CFrame = targetCFrame
                        elseif AimbotMode == "Smooth" then
                            Camera.CFrame = Camera.CFrame:Lerp(targetCFrame, 1 / AimbotSmooth)
                        elseif AimbotMode == "Prediction" then
                            Camera.CFrame = Camera.CFrame:Lerp(targetCFrame, 1 / (AimbotSmooth * 0.8))
                        end
                        
                        -- Auto Shoot
                        if AimbotAutoShoot then
                            pcall(function() mouse1click() end)
                        end
                    end
                else
                    -- Alvo morreu ou sumiu, destrava
                    AimbotLocked = false
                    AimbotLockedTarget = nil
                end
            else
                -- Procura novo alvo
                local newTarget = GetClosestPlayerToMouse()
                if newTarget then
                    AimbotLocked = true
                    AimbotLockedTarget = newTarget
                end
            end
        else
            -- Soltou a tecla, destrava
            AimbotLocked = false
            AimbotLockedTarget = nil
        end
    else
        AimbotLocked = false
        AimbotLockedTarget = nil
    end

    -- Desenhos visuais do alvo
    if AimbotLockedTarget and AimbotLocked and AimbotShowTarget then
        local targetPart = AimbotLockedTarget.Character and AimbotLockedTarget.Character:FindFirstChild(AimbotTargetPart)
        if targetPart then
            local pos, onScreen = Camera:WorldToViewportPoint(targetPart.Position)
            if onScreen then
                if TargetCircle then
                    TargetCircle.Position = Vector2.new(pos.X, pos.Y)
                    TargetCircle.Visible = true
                end
                if TargetLine then
                    TargetLine.From = screenCenter
                    TargetLine.To = Vector2.new(pos.X, pos.Y)
                    TargetLine.Visible = true
                end
                if LockedIcon then
                    LockedIcon.Position = Vector2.new(pos.X, pos.Y - 25)
                    LockedIcon.Visible = true
                end
                if TargetInfoText then
                    local hum = AimbotLockedTarget.Character:FindFirstChildOfClass("Humanoid")
                    local hp = hum and math.floor(hum.Health) or 0
                    local dist = HumanoidRootPart and math.floor((HumanoidRootPart.Position - targetPart.Position).Magnitude) or 0
                    TargetInfoText.Position = Vector2.new(pos.X, pos.Y + 22)
                    TargetInfoText.Text = AimbotLockedTarget.Name .. " | HP: " .. hp .. " | " .. dist .. "m"
                    TargetInfoText.Visible = true
                end
            end
        end
    else
        if TargetCircle then TargetCircle.Visible = false end
        if TargetLine then TargetLine.Visible = false end
        if LockedIcon then LockedIcon.Visible = false end
        if TargetInfoText then TargetInfoText.Visible = false end
    end

    -- ═══ TRIGGERBOT ═══
    if TriggerbotEnabled then
        local target = Mouse.Target
        if target then
            local model = target:FindFirstAncestorOfClass("Model")
            if model then
                local p = Players:GetPlayerFromCharacter(model)
                if p and p ~= LocalPlayer then
                    task.wait(TriggerbotDelay)
                    pcall(function() mouse1click() end)
                end
            end
        end
    end

    -- ═══ DRAWINGS UPDATES ═══
    if TracersEnabled then UpdateTracers() end
    if BoxESPEnabled then UpdateBoxESP() end
    if HeadDotEnabled then UpdateHeadDots() end

    -- ═══ ESP UPDATE ═══
    if ESPEnabled then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local bb = ESPFolder:FindFirstChild("ESP_BB_" .. player.Name)
                if bb then
                    local distL = bb:FindFirstChild("Dist")
                    local hpL = bb:FindFirstChild("HPText")
                    local hpBG = bb:FindFirstChild("HPBG")
                    if distL and HumanoidRootPart then
                        local tr = player.Character:FindFirstChild("HumanoidRootPart")
                        if tr then distL.Text = "📏 " .. math.floor((HumanoidRootPart.Position - tr.Position).Magnitude) .. "m" end
                    end
                    local hum = player.Character:FindFirstChildOfClass("Humanoid")
                    if hum and hpL and hpBG then
                        local ratio = hum.Health / hum.MaxHealth
                        hpL.Text = "❤️ " .. math.floor(hum.Health) .. "/" .. math.floor(hum.MaxHealth)
                        local hpBar = hpBG:FindFirstChild("HP")
                        if hpBar then
                            hpBar.Size = UDim2.new(math.clamp(ratio, 0, 1), 0, 1, 0)
                            hpBar.BackgroundColor3 = ratio > 0.6 and Color3.fromRGB(0,255,0) or ratio > 0.3 and Color3.fromRGB(255,255,0) or Color3.fromRGB(255,0,0)
                        end
                    end
                else CreateESPForPlayer(player) end
            end
        end
    end

    -- ═══ FPS / PING / WATERMARK ═══
    frameCount = frameCount + 1
    lastFPSUpdate = lastFPSUpdate + dt
    if lastFPSUpdate >= 1 then
        if FPSText and FPSCounterEnabled then FPSText.Text = "FPS: " .. frameCount end
        pcall(function()
            if PingText and PingDisplayEnabled then
                PingText.Text = "Ping: " .. math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()) .. "ms"
            end
        end)
        if WatermarkText and WatermarkEnabled then
            WatermarkText.Text = "Ultimate Hub v4 | " .. os.date("%H:%M:%S") .. " | FPS: " .. frameCount
        end
        frameCount = 0 lastFPSUpdate = 0
    end

    -- ═══ OUTROS SISTEMAS ═══
    if AntiKnockbackEnabled and HumanoidRootPart then HumanoidRootPart.Velocity = Vector3.new(0, HumanoidRootPart.Velocity.Y, 0) end
    if SpinEnabled and HumanoidRootPart then HumanoidRootPart.CFrame = HumanoidRootPart.CFrame * CFrame.Angles(0, math.rad(SpinSpeed), 0) end
    if OrbitEnabled and OrbitTarget ~= "" then
        local tp = Players:FindFirstChild(OrbitTarget)
        if tp and tp.Character and tp.Character:FindFirstChild("HumanoidRootPart") then
            local tr = tp.Character.HumanoidRootPart
            local t = tick()
            HumanoidRootPart.CFrame = tr.CFrame + Vector3.new(math.cos(t*OrbitSpeed)*OrbitRadius, 0, math.sin(t*OrbitSpeed)*OrbitRadius)
        end
    end
    if MoonGravityEnabled then workspace.Gravity = 50 end
    if AntiVoidEnabled and HumanoidRootPart and HumanoidRootPart.Position.Y < -150 then HumanoidRootPart.CFrame = CFrame.new(0, 100, 0) end
    if AutoWalkEnabled and Humanoid then Humanoid:Move(Vector3.new(0, 0, -1), true) end
    if BunnyHopEnabled and Humanoid and Humanoid.MoveDirection.Magnitude > 0 and Humanoid:GetState() ~= Enum.HumanoidStateType.Freefall then
        Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
    if FlingEnabled and HumanoidRootPart then
        HumanoidRootPart.Velocity = Vector3.new(math.random(-500,500), math.random(0,500), math.random(-500,500))
    end
    if KillAuraEnabled and Character then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local root = player.Character:FindFirstChild("HumanoidRootPart")
                local hum = player.Character:FindFirstChildOfClass("Humanoid")
                if root and hum and hum.Health > 0 and HumanoidRootPart and (root.Position - HumanoidRootPart.Position).Magnitude <= KillAuraRange then
                    pcall(function() local tool = Character:FindFirstChildOfClass("Tool") if tool then tool:Activate() end end)
                end
            end
        end
    end
    if HitboxExpanderEnabled then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local root = player.Character:FindFirstChild("HumanoidRootPart")
                if root then root.Size = Vector3.new(HitboxSize, HitboxSize, HitboxSize) root.Transparency = 0.7 end
            end
        end
    end
    if AntiSlowEnabled and Humanoid and Humanoid.WalkSpeed < CurrentSpeed then Humanoid.WalkSpeed = CurrentSpeed end
    if SpiderClimbEnabled and Humanoid and HumanoidRootPart then
        local ray = Ray.new(HumanoidRootPart.Position, HumanoidRootPart.CFrame.LookVector * 3)
        local hit = workspace:FindPartOnRay(ray, Character)
        if hit and UserInputService:IsKeyDown(Enum.KeyCode.W) then
            HumanoidRootPart.Velocity = Vector3.new(HumanoidRootPart.Velocity.X, SpiderClimbSpeed, HumanoidRootPart.Velocity.Z)
        end
    end
    if HipHeightValue > 0 and Humanoid then Humanoid.HipHeight = HipHeightValue end
    if NoCameraShakeEnabled then
        pcall(function() Camera.CFrame = Camera.CFrame end)
    end
    
    -- Walk On Air
    if WalkOnAirEnabled and HumanoidRootPart then
        if Humanoid:GetState() == Enum.HumanoidStateType.Freefall then
            -- Cria plataforma invisível nos pés
            for _, p in pairs(AirPlatforms) do if p and p.Parent then p:Destroy() end end
            AirPlatforms = {}
            local platform = Instance.new("Part")
            platform.Size = Vector3.new(5, 0.2, 5)
            platform.Position = HumanoidRootPart.Position - Vector3.new(0, 3.5, 0)
            platform.Anchored = true
            platform.Transparency = 1
            platform.CanCollide = true
            platform.Parent = workspace
            table.insert(AirPlatforms, platform)
            Debris:AddItem(platform, 0.5)
        end
    end
end)

--// ╔══════════════════════════════════════════════════════╗
--// ║              LOOPS HEARTBEAT                         ║
--// ╚══════════════════════════════════════════════════════╝

RunService.Heartbeat:Connect(function()
    if AutoClickEnabled then
        pcall(function()
            VirtualInputManager:SendMouseButtonEvent(Mouse.X, Mouse.Y, 0, true, game, 1)
            task.wait(1/AutoClickCPS)
            VirtualInputManager:SendMouseButtonEvent(Mouse.X, Mouse.Y, 0, false, game, 1)
        end)
    end
    if GodModeEnabled and Humanoid then pcall(function() Humanoid.Health = Humanoid.MaxHealth end) end
    if AntiFallDamageEnabled and Humanoid then
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
    end
    if AntiRagdollEnabled and Humanoid then
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true)
    end
    if ReachEnabled and Character then
        for _, tool in pairs(Character:GetChildren()) do
            if tool:IsA("Tool") then
                local h = tool:FindFirstChild("Handle")
                if h then h.Size = Vector3.new(0.5, 0.5, ReachDistance) h.Massless = true h.Transparency = 1 end
            end
        end
    end
    if ToolSpamEnabled and Character then
        pcall(function()
            local tool = Character:FindFirstChildOfClass("Tool")
            if tool then tool:Activate() end
        end)
    end
    -- Infinite Stamina attempt
    if InfStaminaEnabled then
        pcall(function()
            for _, gui in pairs(LocalPlayer.PlayerGui:GetDescendants()) do
                if gui:IsA("Frame") and (gui.Name:lower():find("stamina") or gui.Name:lower():find("energy") or gui.Name:lower():find("sprint")) then
                    gui.Size = UDim2.new(1, 0, gui.Size.Y.Scale, gui.Size.Y.Offset)
                end
            end
        end)
    end
end)

--// Infinite Jump
UserInputService.JumpRequest:Connect(function()
    if InfiniteJumpEnabled and Humanoid then Humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end
end)

--// ╔══════════════════════════════════════════════════════╗
--// ║             PROTEÇÃO AVANÇADA                        ║
--// ╚══════════════════════════════════════════════════════╝

-- Anti-AFK Reforçado
pcall(function()
    LocalPlayer.Idled:Connect(function()
        if AntiAFKEnabled then
            VirtualUser:Button2Down(Vector2.new(0,0), Camera.CFrame)
            task.wait(1)
            VirtualUser:Button2Up(Vector2.new(0,0), Camera.CFrame)
        end
    end)
end)

-- Anti-AFK Loop (backup)
task.spawn(function()
    while task.wait(60) do
        if AntiAFKEnabled then
            pcall(function()
                VirtualUser:ClickButton2(Vector2.new(0,0), Camera.CFrame)
                local vu = game:GetService("VirtualUser")
                vu:SetKeyDown("0x77")
                task.wait(0.1)
                vu:SetKeyUp("0x77")
            end)
        end
    end
end)

-- Anti-Kick Reforçado
pcall(function()
    local mt = getrawmetatable(game)
    if mt then
        local old = mt.__namecall
        setreadonly(mt, false)
        mt.__namecall = newcclosure(function(self, ...)
            local method = getnamecallmethod()
            if AntiKickEnabled and method == "Kick" then return nil end
            if AntiTeleportEnabled and method == "Teleport" then return nil end
            if AntiTeleportEnabled and method == "TeleportToPlaceInstance" then return nil end
            return old(self, ...)
        end)
        setreadonly(mt, true)
    end
end)

pcall(function()
    local oldKick = hookfunction(LocalPlayer.Kick, function(self, ...)
        if AntiKickEnabled then return nil end
        return oldKick(self, ...)
    end)
end)

pcall(function()
    local oldTP = hookfunction(TeleportService.Teleport, function(self, ...)
        if AntiTeleportEnabled then return nil end
        return oldTP(self, ...)
    end)
    local oldTPPlace = hookfunction(TeleportService.TeleportToPlaceInstance, function(self, ...)
        if AntiTeleportEnabled then return nil end
        return oldTPPlace(self, ...)
    end)
end)

-- Anti-Reset
pcall(function()
    if AntiResetEnabled then
        StarterGui:SetCore("ResetButtonCallback", false)
    end
end)

-- Anti-Lag
task.spawn(function()
    while task.wait(5) do
        if AntiLagEnabled then
            pcall(function()
                for _, obj in pairs(workspace:GetDescendants()) do
                    if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
                        obj.Rate = math.min(obj.Rate, 5)
                    end
                end
            end)
        end
    end
end)

--// Chat Spam
task.spawn(function()
    while task.wait(ChatSpamDelay) do
        if ChatSpammerEnabled then
            pcall(function() ReplicatedStorage.DefaultChatSystemChatEvents.SayMessageRequest:FireServer(ChatSpamMessage, "All") end)
            pcall(function() game:GetService("TextChatService").TextChannels.RBXGeneral:SendAsync(ChatSpamMessage) end)
        end
    end
end)

--// Chat Spy
pcall(function()
    local function hookChat(player)
        if player ~= LocalPlayer then
            player.Chatted:Connect(function(msg)
                if ChatLoggerEnabled or ChatSpyEnabled then
                    table.insert(ChatLogs, "[" .. os.date("%H:%M:%S") .. "] " .. player.Name .. ": " .. msg)
                    if ChatSpyEnabled then
                        StarterGui:SetCore("SendNotification", {Title = "💬 " .. player.Name, Text = msg, Duration = 4})
                    end
                end
            end)
        end
    end
    for _, p in pairs(Players:GetPlayers()) do hookChat(p) end
    Players.PlayerAdded:Connect(hookChat)
end)

--// ╔══════════════════════════════════════════════════════╗
--// ║         INPUT HANDLER / PANIC KEY                    ║
--// ╚══════════════════════════════════════════════════════╝

UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) and HumanoidRootPart then
            HumanoidRootPart.CFrame = Mouse.Hit + Vector3.new(0, 5, 0)
        end
    end

    if input.KeyCode == PanicKey then
        pcall(function()
            FlyEnabled = false StopFly()
            NoClipEnabled = false StopNoClip()
            AimbotEnabled = false AimbotLocked = false
            ESPEnabled = false DisableESP()
            if FOVCircle then FOVCircle:Remove() end
            if TargetCircle then TargetCircle:Remove() end
            if TargetLine then TargetLine:Remove() end
            if LockedIcon then LockedIcon:Remove() end
            if TargetInfoText then TargetInfoText:Remove() end
            if SilentFOVCircle then SilentFOVCircle:Remove() end
            ClearTracers() ClearBoxESP() ClearHeadDots() RemoveCrosshair()
            if FPSText then FPSText:Remove() end
            if PingText then PingText:Remove() end
            if WatermarkText then WatermarkText:Remove() end
            RemoveInvisibility() DisableFullbright()
            Rayfield:Destroy()
        end)
    end

    if input.KeyCode == Enum.KeyCode.Q and DashEnabled and HumanoidRootPart then
        local moveDir = Humanoid.MoveDirection
        if moveDir.Magnitude > 0 then
            local bv = Instance.new("BodyVelocity")
            bv.MaxForce = Vector3.new(math.huge, 0, math.huge)
            bv.Velocity = moveDir.Unit * DashForce
            bv.Parent = HumanoidRootPart
            Debris:AddItem(bv, 0.2)
        end
    end

    if input.KeyCode == Enum.KeyCode.Space and LongJumpEnabled and Humanoid and Humanoid.MoveDirection.Magnitude > 0 then
        local bv = Instance.new("BodyVelocity")
        bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        bv.Velocity = Humanoid.MoveDirection.Unit * CurrentSpeed * 1.5 + Vector3.new(0, 50, 0)
        bv.Parent = HumanoidRootPart
        Debris:AddItem(bv, 0.3)
    end
end)

--// ═══════════════════════════════════════════════════════════════════════
--//                    🎮 INTERFACE RAYFIELD
--// ═══════════════════════════════════════════════════════════════════════

local Window = Rayfield:CreateWindow({
    Name = "🎮 Ultimate Hub v4 | 150+ Funções",
    LoadingTitle = "Ultimate Hub v4",
    LoadingSubtitle = "Aimbot Avançado | Proteção Reforçada",
    ConfigurationSaving = {Enabled = true, FolderName = "UltimateHubV4", FileName = "Config"},
    KeySystem = false
})

--// ═══════════════════════════════════════════
--//        TAB 1: 🏃 MOVIMENTO
--// ═══════════════════════════════════════════

local MovTab = Window:CreateTab("🏃 Movimento", 4483362458)

MovTab:CreateSection("⚡ Velocidade & Voo")

MovTab:CreateSlider({
    Name = "⚡ Velocidade (Speed & Fly)", Range = {15, 500}, Increment = 5,
    Suffix = " studs/s", CurrentValue = 50, Flag = "SpeedS",
    Callback = function(v) CurrentSpeed = v if Humanoid then Humanoid.WalkSpeed = v end end
})

MovTab:CreateToggle({
    Name = "✈️ Fly (Voar)", CurrentValue = false, Flag = "FlyT",
    Callback = function(v)
        FlyEnabled = v
        if v then StartFly() Rayfield:Notify({Title="✈️ Fly ON", Content="Vel: "..CurrentSpeed.." | Space/Shift", Duration=3, Image=4483362458})
        else StopFly() end
    end
})

MovTab:CreateToggle({
    Name = "👻 NoClip", CurrentValue = false, Flag = "NoClipT",
    Callback = function(v) NoClipEnabled = v if v then StartNoClip() else StopNoClip() end end
})

MovTab:CreateSection("🦘 Pulos")

MovTab:CreateToggle({Name = "🔄 Infinite Jump", CurrentValue = false, Flag = "InfJT", Callback = function(v) InfiniteJumpEnabled = v end})

MovTab:CreateToggle({
    Name = "🚀 Boost Jump", CurrentValue = false, Flag = "BoostJT",
    Callback = function(v) BoostJumpEnabled = v if Humanoid then Humanoid.JumpPower = v and BoostJumpPower or 50 Humanoid.UseJumpPower = true end end
})

MovTab:CreateSlider({
    Name = "💥 Poder do Boost", Range = {50, 500}, Increment = 10,
    Suffix = "", CurrentValue = 100, Flag = "BoostPwrS",
    Callback = function(v) BoostJumpPower = v if BoostJumpEnabled and Humanoid then Humanoid.JumpPower = v end end
})

MovTab:CreateToggle({Name = "🐰 Bunny Hop", CurrentValue = false, Flag = "BHopT", Callback = function(v) BunnyHopEnabled = v end})
MovTab:CreateToggle({Name = "🏃 Long Jump (Space andando)", CurrentValue = false, Flag = "LJumpT", Callback = function(v) LongJumpEnabled = v end})

MovTab:CreateSection("🌍 Movimentação Especial")

MovTab:CreateToggle({Name = "🕷️ Spider Climb", CurrentValue = false, Flag = "SpiderT", Callback = function(v) SpiderClimbEnabled = v end})
MovTab:CreateSlider({Name = "🕷️ Spider Speed", Range = {20, 200}, Increment = 5, Suffix = "", CurrentValue = 50, Flag = "SpiderSpS", Callback = function(v) SpiderClimbSpeed = v end})
MovTab:CreateToggle({Name = "🌙 Moon Gravity", CurrentValue = false, Flag = "MoonGT", Callback = function(v) MoonGravityEnabled = v if not v then workspace.Gravity = OriginalGravity end end})
MovTab:CreateToggle({Name = "🛡️ Anti-Fall Damage", CurrentValue = false, Flag = "AntiFallT", Callback = function(v) AntiFallDamageEnabled = v end})
MovTab:CreateToggle({Name = "🚶 Auto Walk", CurrentValue = false, Flag = "AutoWT", Callback = function(v) AutoWalkEnabled = v end})
MovTab:CreateToggle({Name = "🧊 Freeze", CurrentValue = false, Flag = "FreezeT", Callback = function(v) FreezeEnabled = v if HumanoidRootPart then HumanoidRootPart.Anchored = v end end})
MovTab:CreateToggle({Name = "🚫 Anti-Void", CurrentValue = false, Flag = "AntiVT", Callback = function(v) AntiVoidEnabled = v end})
MovTab:CreateToggle({Name = "💨 Dash (Pressione Q)", CurrentValue = false, Flag = "DashT", Callback = function(v) DashEnabled = v end})
MovTab:CreateSlider({Name = "💨 Força Dash", Range = {50, 500}, Increment = 10, Suffix = "", CurrentValue = 150, Flag = "DashFS", Callback = function(v) DashForce = v end})
MovTab:CreateSlider({Name = "📏 Hip Height", Range = {0, 50}, Increment = 1, Suffix = " studs", CurrentValue = 0, Flag = "HipHS", Callback = function(v) HipHeightValue = v if Humanoid then Humanoid.HipHeight = v end end})
MovTab:CreateToggle({Name = "☁️ Walk On Air", CurrentValue = false, Flag = "WalkAirT", Callback = function(v) WalkOnAirEnabled = v end})

--// ═══════════════════════════════════════════
--//     TAB 2: 🎯 AIMBOT (NOVA ABA DEDICADA!)
--// ═══════════════════════════════════════════

local AimTab = Window:CreateTab("🎯 Aimbot", 4483362458)

AimTab:CreateSection("🔒 AIMBOT - GRUDA NA MIRA")

AimTab:CreateToggle({
    Name = "🎯 Ativar Aimbot", CurrentValue = false, Flag = "AimbotMainT",
    Callback = function(v)
        AimbotEnabled = v
        if not v then AimbotLocked = false AimbotLockedTarget = nil end
        Rayfield:Notify({Title="🎯 Aimbot", Content=v and "ON! A mira vai GRUDAR no inimigo!" or "OFF!", Duration=4, Image=4483362458})
    end
})

AimTab:CreateDropdown({
    Name = "⚙️ Modo do Aimbot",
    Options = {"Snap", "Smooth", "Prediction"},
    CurrentOption = {"Smooth"}, MultipleOptions = false, Flag = "AimModeDD",
    Callback = function(v)
        AimbotMode = v
        Rayfield:Notify({Title="⚙️ Modo", Content="Modo: "..v, Duration=2, Image=4483362458})
    end
})

AimTab:CreateParagraph({
    Title = "📖 Modos Explicados",
    Content = "🔴 Snap = Trava INSTANTÂNEO (mais forte)\n🟡 Smooth = Trava SUAVE (mais natural)\n🟢 Prediction = Prevê movimento do inimigo"
})

AimTab:CreateSection("🎛️ Configurações")

AimTab:CreateSlider({
    Name = "📐 FOV (Raio de Detecção)", Range = {30, 800}, Increment = 10,
    Suffix = " px", CurrentValue = 250, Flag = "AimFOVS",
    Callback = function(v) AimbotFOV = v end
})

AimTab:CreateSlider({
    Name = "🎚️ Suavidade (Só modo Smooth)", Range = {1, 20}, Increment = 1,
    Suffix = "", CurrentValue = 5, Flag = "AimSmoothS",
    Callback = function(v) AimbotSmooth = v end
})

AimTab:CreateSlider({
    Name = "🔮 Prediction Amount", Range = {1, 50}, Increment = 1,
    Suffix = "", CurrentValue = 16, Flag = "AimPredS",
    Callback = function(v) AimbotPredictionAmount = v / 100 end
})

AimTab:CreateDropdown({
    Name = "🦴 Parte do Corpo Alvo",
    Options = {"Head", "HumanoidRootPart", "UpperTorso", "LowerTorso", "LeftHand", "RightHand"},
    CurrentOption = {"Head"}, MultipleOptions = false, Flag = "AimPartDD",
    Callback = function(v) AimbotTargetPart = v end
})

AimTab:CreateDropdown({
    Name = "🔑 Tecla para Travar",
    Options = {"MouseButton2", "MouseButton1", "CapsLock", "E", "X", "C"},
    CurrentOption = {"MouseButton2"}, MultipleOptions = false, Flag = "AimKeyDD",
    Callback = function(v) AimbotKey = v Rayfield:Notify({Title="🔑 Tecla", Content="Aimbot Key: "..v, Duration=2, Image=4483362458}) end
})

AimTab:CreateSection("🔧 Opções Extras")

AimTab:CreateToggle({
    Name = "🔒 Sticky Aim (Mantém no Alvo)", CurrentValue = true, Flag = "StickyT",
    Callback = function(v) AimbotStickyAim = v end
})

AimTab:CreateToggle({
    Name = "🔫 Auto Shoot (Atira ao Travar)", CurrentValue = false, Flag = "AutoShootT",
    Callback = function(v) AimbotAutoShoot = v end
})

AimTab:CreateToggle({
    Name = "👥 Team Check (Ignora Aliados)", CurrentValue = false, Flag = "TeamCheckT",
    Callback = function(v) AimbotTeamCheck = v end
})

AimTab:CreateToggle({
    Name = "🧱 Wall Check (Ignora atrás de parede)", CurrentValue = false, Flag = "WallCheckT",
    Callback = function(v) AimbotWallCheck = v end
})

AimTab:CreateSection("👁️ Visual do Aimbot")

AimTab:CreateToggle({
    Name = "⭕ Mostrar Círculo FOV", CurrentValue = true, Flag = "ShowFOVT",
    Callback = function(v) AimbotShowFOV = v end
})

AimTab:CreateToggle({
    Name = "🎯 Mostrar Alvo Travado", CurrentValue = true, Flag = "ShowTargetT",
    Callback = function(v) AimbotShowTarget = v end
})

--// ═══════════════════════════════════════════
--//        TAB 3: ⚔️ COMBATE
--// ═══════════════════════════════════════════

local CombatTab = Window:CreateTab("⚔️ Combate", 4483362458)

CombatTab:CreateSection("🤖 Triggerbot")

CombatTab:CreateToggle({Name = "🤖 Triggerbot", CurrentValue = false, Flag = "TriggerT", Callback = function(v) TriggerbotEnabled = v end})

CombatTab:CreateSlider({
    Name = "⏱️ Delay do Triggerbot", Range = {0, 500}, Increment = 10,
    Suffix = " ms", CurrentValue = 50, Flag = "TrigDelayS",
    Callback = function(v) TriggerbotDelay = v / 1000 end
})

CombatTab:CreateSection("⚔️ Melee & Combate")

CombatTab:CreateToggle({Name = "💀 Kill Aura", CurrentValue = false, Flag = "KAuraT", Callback = function(v) KillAuraEnabled = v end})
CombatTab:CreateSlider({Name = "💀 Alcance Kill Aura", Range = {5, 50}, Increment = 1, Suffix = " studs", CurrentValue = 15, Flag = "KAuraRS", Callback = function(v) KillAuraRange = v end})

CombatTab:CreateToggle({
    Name = "📏 Reach Extender", CurrentValue = false, Flag = "ReachT",
    Callback = function(v) ReachEnabled = v
        if not v and Character then
            for _, t in pairs(Character:GetChildren()) do if t:IsA("Tool") then local h = t:FindFirstChild("Handle") if h then h.Size = Vector3.new(1,1,1) h.Transparency = 0 end end end
        end
    end
})
CombatTab:CreateSlider({Name = "📏 Distância Reach", Range = {5, 100}, Increment = 5, Suffix = " studs", CurrentValue = 20, Flag = "ReachDS", Callback = function(v) ReachDistance = v end})

CombatTab:CreateSection("🖱️ Auto Click")

CombatTab:CreateToggle({Name = "🖱️ Auto Clicker", CurrentValue = false, Flag = "AutoClickT", Callback = function(v) AutoClickEnabled = v end})
CombatTab:CreateSlider({Name = "🖱️ CPS", Range = {1, 50}, Increment = 1, Suffix = " CPS", CurrentValue = 12, Flag = "CPSS", Callback = function(v) AutoClickCPS = v end})

CombatTab:CreateSection("🛡️ Defesas")

CombatTab:CreateToggle({Name = "🛡️ Anti-Knockback", CurrentValue = false, Flag = "AntiKBT", Callback = function(v) AntiKnockbackEnabled = v end})
CombatTab:CreateToggle({Name = "🛡️ Anti-Ragdoll", CurrentValue = false, Flag = "AntiRagT", Callback = function(v) AntiRagdollEnabled = v end})

CombatTab:CreateSection("📦 Hitbox Expander")

CombatTab:CreateToggle({
    Name = "📦 Hitbox Expander", CurrentValue = false, Flag = "HitboxT",
    Callback = function(v) HitboxExpanderEnabled = v
        if not v then for _, p in pairs(Players:GetPlayers()) do if p ~= LocalPlayer and p.Character then local r = p.Character:FindFirstChild("HumanoidRootPart") if r then r.Size = Vector3.new(2,2,1) r.Transparency = 1 end end end end
    end
})
CombatTab:CreateSlider({Name = "📦 Tamanho", Range = {2, 50}, Increment = 1, Suffix = " studs", CurrentValue = 10, Flag = "HitboxSS", Callback = function(v) HitboxSize = v end})

CombatTab:CreateSection("🔧 Extras Combate")

CombatTab:CreateToggle({Name = "🔧 Tool Spam (Ativa Ferramenta)", CurrentValue = false, Flag = "ToolSpamT", Callback = function(v) ToolSpamEnabled = v end})
CombatTab:CreateToggle({Name = "⚡ Infinite Stamina", CurrentValue = false, Flag = "InfStamT", Callback = function(v) InfStaminaEnabled = v end})

--// ═══════════════════════════════════════════
--//        TAB 4: 👁️ VISUAIS
--// ═══════════════════════════════════════════

local VisTab = Window:CreateTab("👁️ Visuais", 4483362458)

VisTab:CreateSection("🔴 ESP")

VisTab:CreateToggle({Name = "🔴 ESP Highlight + Info", CurrentValue = false, Flag = "ESPT", Callback = function(v) ESPEnabled = v if v then EnableESP() else DisableESP() end end})
VisTab:CreateToggle({Name = "📏 Tracers", CurrentValue = false, Flag = "TracersT", Callback = function(v) TracersEnabled = v if not v then ClearTracers() end end})
VisTab:CreateToggle({Name = "📦 Box ESP 2D", CurrentValue = false, Flag = "BoxESPT", Callback = function(v) BoxESPEnabled = v if not v then ClearBoxESP() end end})
VisTab:CreateToggle({Name = "🔵 Head Dot", CurrentValue = false, Flag = "HeadDotT", Callback = function(v) HeadDotEnabled = v if not v then ClearHeadDots() end end})

VisTab:CreateSection("🎯 Mira")

VisTab:CreateToggle({Name = "➕ Crosshair Custom", CurrentValue = false, Flag = "CrosshairT", Callback = function(v) CrosshairEnabled = v if v then CreateCrosshair() else RemoveCrosshair() end end})

VisTab:CreateSection("💡 Iluminação & Ambiente")

VisTab:CreateToggle({Name = "💡 Fullbright", CurrentValue = false, Flag = "FullbrightT", Callback = function(v) FullbrightEnabled = v if v then EnableFullbright() else DisableFullbright() end end})
VisTab:CreateToggle({Name = "🌫️ No Fog", CurrentValue = false, Flag = "NoFogT", Callback = function(v) NoFogEnabled = v Lighting.FogEnd = v and 100000 or (SavedLighting.FogEnd or 10000) end})

VisTab:CreateToggle({
    Name = "🌙 Night Vision", CurrentValue = false, Flag = "NightVisT",
    Callback = function(v)
        NightVisionEnabled = v
        if v then Lighting.Ambient = Color3.fromRGB(255, 255, 255) Lighting.Brightness = 3
        else pcall(function() Lighting.Ambient = SavedLighting.Ambient or Color3.fromRGB(0,0,0) Lighting.Brightness = SavedLighting.Brightness or 1 end) end
    end
})

VisTab:CreateToggle({
    Name = "🔍 X-Ray (Ver através de paredes)", CurrentValue = false, Flag = "XRayT",
    Callback = function(v)
        XRayEnabled = v
        if v then
            for _, obj in pairs(workspace:GetDescendants()) do
                if obj:IsA("BasePart") and obj.Transparency < 0.5 then
                    table.insert(XRayParts, {Part = obj, OriginalTransparency = obj.Transparency})
                    obj.Transparency = 0.7
                end
            end
        else
            for _, data in pairs(XRayParts) do
                if data.Part and data.Part.Parent then data.Part.Transparency = data.OriginalTransparency end
            end
            XRayParts = {}
        end
    end
})

VisTab:CreateToggle({
    Name = "📷 No Camera Shake", CurrentValue = false, Flag = "NoCamShakeT",
    Callback = function(v) NoCameraShakeEnabled = v end
})

VisTab:CreateToggle({
    Name = "💨 No Particles", CurrentValue = false, Flag = "NoParticlesT",
    Callback = function(v)
        NoParticlesEnabled = v
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
                obj.Enabled = not v
            end
        end
    end
})

VisTab:CreateSection("📷 Câmera")

VisTab:CreateSlider({Name = "📷 FOV Câmera", Range = {30, 120}, Increment = 1, Suffix = "°", CurrentValue = 70, Flag = "CamFOVS", Callback = function(v) Camera.FieldOfView = v end})
VisTab:CreateSlider({Name = "📷 3ª Pessoa", Range = {5, 50}, Increment = 1, Suffix = " studs", CurrentValue = 10, Flag = "3rdPS", Callback = function(v) LocalPlayer.CameraMaxZoomDistance = v end})
VisTab:CreateSlider({Name = "🕐 Horário", Range = {0, 24}, Increment = 1, Suffix = "h", CurrentValue = 14, Flag = "TimeS", Callback = function(v) Lighting.ClockTime = v end})

VisTab:CreateSection("👻 Invisibilidade")

VisTab:CreateToggle({
    Name = "👻 Invisibilidade", CurrentValue = false, Flag = "InvisT",
    Callback = function(v) InvisEnabled = v if v then ApplyInvisibility() else RemoveInvisibility() end end
})

--// ═══════════════════════════════════════════
--//        TAB 5: 📍 TELEPORT
--// ═══════════════════════════════════════════

local TPTab = Window:CreateTab("📍 Teleport", 4483362458)

TPTab:CreateSection("👤 Teleport para Jogador")

local SelectedPlayer = ""

local PlayerDD = TPTab:CreateDropdown({
    Name = "👤 Selecionar Jogador", Options = GetPlayerList(),
    CurrentOption = {}, MultipleOptions = false, Flag = "PlayerDD",
    Callback = function(v) SelectedPlayer = v end
})

TPTab:CreateButton({Name = "🚀 Teleportar para Jogador", Callback = function()
    if SelectedPlayer and SelectedPlayer ~= "" and SelectedPlayer ~= "Nenhum jogador" then TeleportToPlayer(SelectedPlayer) end
end})

TPTab:CreateButton({Name = "🔪 TP Atrás do Jogador", Callback = function()
    if SelectedPlayer and SelectedPlayer ~= "" and SelectedPlayer ~= "Nenhum jogador" then TPBehindPlayer(SelectedPlayer) end
end})

TPTab:CreateButton({Name = "🔄 Atualizar Lista", Callback = function() PlayerDD:Set(GetPlayerList()) end})

TPTab:CreateSection("📌 Coordenadas")

local TPX, TPY, TPZ = 0, 100, 0

TPTab:CreateSlider({Name = "X", Range = {-5000, 5000}, Increment = 10, Suffix = "", CurrentValue = 0, Flag = "TPX", Callback = function(v) TPX = v end})
TPTab:CreateSlider({Name = "Y", Range = {-500, 5000}, Increment = 10, Suffix = "", CurrentValue = 100, Flag = "TPY", Callback = function(v) TPY = v end})
TPTab:CreateSlider({Name = "Z", Range = {-5000, 5000}, Increment = 10, Suffix = "", CurrentValue = 0, Flag = "TPZ", Callback = function(v) TPZ = v end})

TPTab:CreateButton({Name = "📌 TP para Coordenadas", Callback = function()
    if HumanoidRootPart then HumanoidRootPart.CFrame = CFrame.new(TPX, TPY, TPZ) end
end})

TPTab:CreateSection("💾 Waypoints")

TPTab:CreateButton({Name = "💾 Salvar Posição", Callback = function()
    if HumanoidRootPart then table.insert(SavedWaypoints, HumanoidRootPart.CFrame) Rayfield:Notify({Title="💾 Salvo", Content="WP #"..#SavedWaypoints, Duration=2, Image=4483362458}) end
end})

TPTab:CreateButton({Name = "📍 TP Último Waypoint", Callback = function()
    if #SavedWaypoints > 0 and HumanoidRootPart then HumanoidRootPart.CFrame = SavedWaypoints[#SavedWaypoints] end
end})

TPTab:CreateButton({Name = "🗑️ Limpar Waypoints", Callback = function() SavedWaypoints = {} end})

TPTab:CreateParagraph({Title = "🖱️ ClickTP", Content = "CTRL + Click Esquerdo = Teleport para onde o mouse aponta"})

--// ═══════════════════════════════════════════
--//        TAB 6: 🎭 PERSONAGEM
--// ═══════════════════════════════════════════

local CharTab = Window:CreateTab("🎭 Personagem", 4483362458)

CharTab:CreateSection("❤️ Vida")
CharTab:CreateToggle({Name = "❤️ God Mode", CurrentValue = false, Flag = "GodMT", Callback = function(v) GodModeEnabled = v if v and Humanoid then pcall(function() Humanoid.MaxHealth = math.huge Humanoid.Health = math.huge end) end end})

CharTab:CreateSection("🔄 Efeitos")
CharTab:CreateToggle({Name = "🌀 Spin", CurrentValue = false, Flag = "SpinT", Callback = function(v) SpinEnabled = v end})
CharTab:CreateSlider({Name = "🌀 Spin Speed", Range = {1, 50}, Increment = 1, Suffix = "", CurrentValue = 10, Flag = "SpinSS", Callback = function(v) SpinSpeed = v end})
CharTab:CreateToggle({Name = "💥 Fling", CurrentValue = false, Flag = "FlingT", Callback = function(v) FlingEnabled = v end})

CharTab:CreateSection("🌐 Orbitar")
CharTab:CreateDropdown({Name = "🌐 Jogador", Options = GetPlayerList(), CurrentOption = {}, MultipleOptions = false, Flag = "OrbitDD", Callback = function(v) OrbitTarget = v end})
CharTab:CreateToggle({Name = "🌐 Orbitar", CurrentValue = false, Flag = "OrbitT", Callback = function(v) OrbitEnabled = v end})
CharTab:CreateSlider({Name = "🌐 Raio", Range = {5, 50}, Increment = 1, Suffix = "", CurrentValue = 10, Flag = "OrbitRS", Callback = function(v) OrbitRadius = v end})

CharTab:CreateSection("📏 Escala")
CharTab:CreateSlider({
    Name = "📏 Escala do Corpo", Range = {2, 50}, Increment = 1, Suffix = "", CurrentValue = 10, Flag = "ScaleS",
    Callback = function(v) pcall(function()
        local s = v/10
        Humanoid:WaitForChild("BodyHeightScale").Value = s
        Humanoid:WaitForChild("BodyWidthScale").Value = s
        Humanoid:WaitForChild("BodyDepthScale").Value = s
        Humanoid:WaitForChild("HeadScale").Value = s
    end) end
})

CharTab:CreateSection("💃 Animações")
CharTab:CreateButton({Name = "💃 Dança 1", Callback = function() pcall(function() local a = Instance.new("Animation") a.AnimationId = "rbxassetid://507771019" Humanoid:LoadAnimation(a):Play() end) end})
CharTab:CreateButton({Name = "🕺 Dança 2", Callback = function() pcall(function() local a = Instance.new("Animation") a.AnimationId = "rbxassetid://507776879" Humanoid:LoadAnimation(a):Play() end) end})
CharTab:CreateButton({Name = "🤸 Flip", Callback = function() pcall(function() local a = Instance.new("Animation") a.AnimationId = "rbxassetid://507770453" Humanoid:LoadAnimation(a):Play() end) end})
CharTab:CreateButton({Name = "⏹️ Parar Tudo", Callback = function() pcall(function() for _, t in pairs(Humanoid:GetPlayingAnimationTracks()) do t:Stop() end end) end})

--// ═══════════════════════════════════════════
--//     TAB 7: 🛡️ PROTEÇÃO REFORÇADA
--// ═══════════════════════════════════════════

local ProtTab = Window:CreateTab("🛡️ Proteção", 4483362458)

ProtTab:CreateSection("🔒 Anti-Detecção Avançada")

ProtTab:CreateToggle({
    Name = "💤 Anti-AFK (Reforçado)", CurrentValue = false, Flag = "AntiAFKT",
    Callback = function(v) AntiAFKEnabled = v
        Rayfield:Notify({Title="💤 Anti-AFK", Content=v and "ON! Loop duplo ativo!" or "OFF!", Duration=3, Image=4483362458})
    end
})

ProtTab:CreateToggle({
    Name = "🚫 Anti-Kick (Reforçado)", CurrentValue = false, Flag = "AntiKickT",
    Callback = function(v) AntiKickEnabled = v
        Rayfield:Notify({Title="🚫 Anti-Kick", Content=v and "ON! Hookfunction + Namecall!" or "OFF!", Duration=3, Image=4483362458})
    end
})

ProtTab:CreateToggle({
    Name = "🚫 Anti-Teleport (Bloqueia TP forçado)", CurrentValue = false, Flag = "AntiTPT",
    Callback = function(v) AntiTeleportEnabled = v end
})

ProtTab:CreateToggle({
    Name = "⚡ Anti-Slow (Mantém velocidade)", CurrentValue = false, Flag = "AntiSlowT",
    Callback = function(v) AntiSlowEnabled = v end
})

ProtTab:CreateToggle({
    Name = "🛡️ Anti-Ragdoll", CurrentValue = false, Flag = "AntiRagdollT",
    Callback = function(v) AntiRagdollEnabled = v end
})

ProtTab:CreateToggle({
    Name = "🔒 Anti-Reset (Bloqueia reset)", CurrentValue = false, Flag = "AntiResetT",
    Callback = function(v)
        AntiResetEnabled = v
        pcall(function()
            if v then StarterGui:SetCore("ResetButtonCallback", false)
            else StarterGui:SetCore("ResetButtonCallback", true) end
        end)
    end
})

ProtTab:CreateToggle({
    Name = "🧹 Anti-Lag (Reduz partículas)", CurrentValue = false, Flag = "AntiLagT",
    Callback = function(v) AntiLagEnabled = v end
})

ProtTab:CreateToggle({
    Name = "📢 Notificador de Jogadores", CurrentValue = false, Flag = "PlayerNotifT",
    Callback = function(v) PlayerNotifierEnabled = v
        Rayfield:Notify({Title="📢 Notificador", Content=v and "ON! Avisa quando alguém entra/sai!" or "OFF!", Duration=3, Image=4483362458})
    end
})

ProtTab:CreateSection("🔑 Panic Key")
ProtTab:CreateParagraph({Title = "🔑 RIGHT SHIFT", Content = "Pressione RIGHT SHIFT para destruir TUDO instantaneamente!\nRemove interface, desenhos, ESP, tudo!"})

--// ═══════════════════════════════════════════
--//        TAB 8: 🌍 MUNDO
--// ═══════════════════════════════════════════

local WorldTab = Window:CreateTab("🌍 Mundo", 4483362458)

WorldTab:CreateSection("🏗️ Mapa")

WorldTab:CreateButton({Name = "🔓 Desbloquear Portas", Callback = function()
    local c = 0
    for _, o in pairs(workspace:GetDescendants()) do
        if o:IsA("BasePart") and (o.Name:lower():find("door") or o.Name:lower():find("gate")) then o.CanCollide = false o.Transparency = 0.5 c = c + 1 end
    end
    Rayfield:Notify({Title="🔓", Content=c.." portas!", Duration=3, Image=4483362458})
end})

WorldTab:CreateButton({Name = "🧱 Remover Paredes Invisíveis", Callback = function()
    local c = 0
    for _, o in pairs(workspace:GetDescendants()) do
        if o:IsA("BasePart") and o.Transparency >= 0.9 and o.CanCollide then o.CanCollide = false c = c + 1 end
    end
    Rayfield:Notify({Title="🧱", Content=c.." removidas!", Duration=3, Image=4483362458})
end})

WorldTab:CreateButton({Name = "🏗️ Criar Plataforma", Callback = function()
    if HumanoidRootPart then
        local p = Instance.new("Part") p.Size = Vector3.new(30,1,30) p.Position = HumanoidRootPart.Position - Vector3.new(0,3,0)
        p.Anchored = true p.BrickColor = BrickColor.new("Bright blue") p.Material = Enum.Material.Neon p.Transparency = 0.3 p.Parent = workspace
    end
end})

WorldTab:CreateButton({Name = "💣 Remover Efeitos (FPS+)", Callback = function()
    local c = 0
    for _, o in pairs(workspace:GetDescendants()) do
        if o:IsA("ParticleEmitter") or o:IsA("Trail") or o:IsA("Fire") or o:IsA("Smoke") or o:IsA("Sparkles") then o:Destroy() c = c + 1 end
    end
    Rayfield:Notify({Title="💣", Content=c.." removidos!", Duration=3, Image=4483362458})
end})

WorldTab:CreateButton({Name = "🔍 Deletar Parte (Click)", Callback = function()
    Rayfield:Notify({Title="🔍", Content="Clique em uma parte!", Duration=3, Image=4483362458})
    local c c = Mouse.Button1Down:Connect(function() if Mouse.Target then Mouse.Target:Destroy() end c:Disconnect() end)
end})

--// ═══════════════════════════════════════════
--//        TAB 9: 🤖 AUTOMAÇÃO
--// ═══════════════════════════════════════════

local AutoTab = Window:CreateTab("🤖 Auto", 4483362458)

AutoTab:CreateSection("⚔️ Automação")

AutoTab:CreateToggle({Name = "⚔️ Auto Attack", CurrentValue = false, Flag = "AutoAtkT", Callback = function(v)
    AutoAttackEnabled = v
    if v then task.spawn(function() while AutoAttackEnabled and task.wait(0.5) do pcall(function() local t = Character:FindFirstChildOfClass("Tool") if t then t:Activate() end end) end end) end
end})

AutoTab:CreateToggle({Name = "📦 Auto Collect", CurrentValue = false, Flag = "AutoCollT", Callback = function(v)
    AutoCollectEnabled = v
    if v then task.spawn(function() while AutoCollectEnabled and task.wait(1) do pcall(function()
        for _, o in pairs(workspace:GetDescendants()) do
            if o:IsA("TouchTransmitter") and o.Parent and o.Parent:IsA("BasePart") and HumanoidRootPart then
                if (o.Parent.Position - HumanoidRootPart.Position).Magnitude < 50 then
                    firetouchinterest(HumanoidRootPart, o.Parent, 0) task.wait() firetouchinterest(HumanoidRootPart, o.Parent, 1)
                end
            end
        end
    end) end end) end
end})

AutoTab:CreateToggle({Name = "👾 TP Mobs", CurrentValue = false, Flag = "MobTPT", Callback = function(v)
    MobTPEnabled = v
    if v then task.spawn(function() while MobTPEnabled and task.wait(2) do pcall(function()
        for _, m in pairs(workspace:GetDescendants()) do
            if m:IsA("Humanoid") and m.Parent ~= Character and not Players:GetPlayerFromCharacter(m.Parent) then
                local r = m.Parent:FindFirstChild("HumanoidRootPart") or m.Parent:FindFirstChild("Torso")
                if r and HumanoidRootPart then r.CFrame = HumanoidRootPart.CFrame * CFrame.new(0,0,-5) end
            end
        end
    end) end end) end
end})

--// ═══════════════════════════════════════════
--//        TAB 10: 💬 CHAT
--// ═══════════════════════════════════════════

local ChatTab = Window:CreateTab("💬 Chat", 4483362458)

ChatTab:CreateSection("📨 Spam")
ChatTab:CreateToggle({Name = "📨 Chat Spammer", CurrentValue = false, Flag = "ChatSpamT", Callback = function(v) ChatSpammerEnabled = v end})
ChatTab:CreateInput({Name = "💬 Mensagem", PlaceholderText = "Mensagem...", RemoveTextAfterFocusLost = false, Flag = "ChatMsgI", Callback = function(v) if v ~= "" then ChatSpamMessage = v end end})
ChatTab:CreateSlider({Name = "⏱️ Delay", Range = {1, 30}, Increment = 1, Suffix = "s", CurrentValue = 2, Flag = "ChatDelS", Callback = function(v) ChatSpamDelay = v end})

ChatTab:CreateSection("🕵️ Espionagem")
ChatTab:CreateToggle({Name = "🕵️ Chat Spy", CurrentValue = false, Flag = "ChatSpyT", Callback = function(v) ChatSpyEnabled = v end})
ChatTab:CreateToggle({Name = "📋 Chat Logger", CurrentValue = false, Flag = "ChatLogT", Callback = function(v) ChatLoggerEnabled = v end})
ChatTab:CreateButton({Name = "📋 Ver Logs", Callback = function()
    local t = "" for i = math.max(1, #ChatLogs-15), #ChatLogs do t = t .. ChatLogs[i] .. "\n" end
    Rayfield:Notify({Title="📋 Logs", Content=t=="" and "Vazio" or t, Duration=10, Image=4483362458})
end})

ChatTab:CreateSection("👤 Info")
local InfoPlayer = ""
ChatTab:CreateDropdown({Name = "👤 Jogador", Options = GetPlayerList(), CurrentOption = {}, MultipleOptions = false, Flag = "InfoDD", Callback = function(v) InfoPlayer = v end})
ChatTab:CreateButton({Name = "ℹ️ Ver Info", Callback = function()
    local p = Players:FindFirstChild(InfoPlayer)
    if p then Rayfield:Notify({Title="ℹ️ "..p.Name, Content="ID: "..p.UserId.."\nDisplay: "..p.DisplayName.."\nConta: "..p.AccountAge.." dias", Duration=8, Image=4483362458}) end
end})

--// ═══════════════════════════════════════════
--//        TAB 11: 🔧 UTILIDADES
--// ═══════════════════════════════════════════

local UtilTab = Window:CreateTab("🔧 Utilidades", 4483362458)

UtilTab:CreateSection("🖥️ Performance")

UtilTab:CreateToggle({Name = "🚀 FPS Booster", CurrentValue = false, Flag = "FPSBoostT", Callback = function(v)
    FPSBoosterEnabled = v
    if v then pcall(function()
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        for _, o in pairs(workspace:GetDescendants()) do
            if o:IsA("ParticleEmitter") or o:IsA("Trail") or o:IsA("Beam") then o.Enabled = false
            elseif o:IsA("Decal") or o:IsA("Texture") then o.Transparency = 1 end
        end
        Lighting.GlobalShadows = false
    end) else pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic end) end
end})

UtilTab:CreateSection("📊 HUD")
UtilTab:CreateToggle({Name = "📊 FPS Counter", CurrentValue = false, Flag = "FPST", Callback = function(v) FPSCounterEnabled = v if FPSText then FPSText.Visible = v end end})
UtilTab:CreateToggle({Name = "📡 Ping", CurrentValue = false, Flag = "PingT", Callback = function(v) PingDisplayEnabled = v if PingText then PingText.Visible = v end end})
UtilTab:CreateToggle({Name = "🏷️ Watermark", CurrentValue = false, Flag = "WMT", Callback = function(v) WatermarkEnabled = v if WatermarkText then WatermarkText.Visible = v end end})

UtilTab:CreateSection("🌐 Servidor")

UtilTab:CreateButton({Name = "🔄 Rejoin", Callback = function() task.wait(1) TeleportService:Teleport(game.PlaceId, LocalPlayer) end})
UtilTab:CreateButton({Name = "🌐 Server Hop", Callback = function()
    pcall(function()
        local s = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Asc&limit=100"))
        for _, sv in pairs(s.data) do if sv.id ~= game.JobId and sv.playing < sv.maxPlayers then TeleportService:TeleportToPlaceInstance(game.PlaceId, sv.id, LocalPlayer) return end end
    end)
end})

UtilTab:CreateButton({Name = "📋 Copiar Game ID", Callback = function() pcall(function() setclipboard(tostring(game.PlaceId)) end) Rayfield:Notify({Title="📋", Content="ID: "..game.PlaceId, Duration=3, Image=4483362458}) end})
UtilTab:CreateButton({Name = "📊 Lista Jogadores", Callback = function()
    local l = "" for i, p in pairs(Players:GetPlayers()) do l = l..i..". "..p.Name.."\n" end
    Rayfield:Notify({Title="📊 ("..#Players:GetPlayers()..")", Content=l, Duration=8, Image=4483362458})
end})

UtilTab:CreateSection("⌨️ Atalhos")
UtilTab:CreateParagraph({Title = "⌨️ Teclas", Content = "CTRL+Click = ClickTP\nQ = Dash\nRIGHT SHIFT = Panic Key\nAimbot = Tecla configurável"})

--// ═══════════════════════════════════════════
--//        TAB 12: ℹ️ INFO
--// ═══════════════════════════════════════════

local InfoTab = Window:CreateTab("ℹ️ Info", 4483362458)

InfoTab:CreateSection("📖 Ultimate Hub v4")

InfoTab:CreateParagraph({
    Title = "🎯 AIMBOT AVANÇADO",
    Content = table.concat({
        "🔴 3 MODOS: Snap | Smooth | Prediction",
        "🔒 STICKY AIM: Gruda e NÃO solta do alvo!",
        "🔫 Auto Shoot: Atira ao travar",
        "👥 Team Check: Ignora aliados",
        "🧱 Wall Check: Ignora atrás de parede",
        "🔑 Tecla configurável",
        "📐 FOV ajustável de 30 a 800",
        "🎯 Visual: Círculo no alvo + Linha + Info"
    }, "\n")
})

InfoTab:CreateParagraph({
    Title = "🛡️ PROTEÇÃO REFORÇADA",
    Content = table.concat({
        "💤 Anti-AFK: Loop duplo (2 métodos)",
        "🚫 Anti-Kick: Hookfunction + Namecall",
        "🚫 Anti-Teleport: Bloqueia TP forçados",
        "⚡ Anti-Slow: Mantém sua speed",
        "🛡️ Anti-Ragdoll: Nunca cai",
        "🔒 Anti-Reset: Bloqueia botão reset",
        "🧹 Anti-Lag: Reduz partículas auto",
        "📢 Notificador: Avisa entradas/saídas"
    }, "\n")
})

InfoTab:CreateParagraph({
    Title = "🆕 NOVIDADES v4",
    Content = table.concat({
        "☁️ Walk On Air: Andar no ar",
        "🔪 TP Atrás do Jogador",
        "🌙 Night Vision",
        "🔍 X-Ray (ver através de paredes)",
        "📷 No Camera Shake",
        "💨 No Particles",
        "🔧 Tool Spam",
        "⚡ Infinite Stamina",
        "📢 Player Notifier",
        "🤖 Triggerbot com Delay ajustável"
    }, "\n")
})

--// NOTIFICAÇÃO FINAL
Rayfield:Notify({
    Title = "✅ Ultimate Hub v4 Carregado!",
    Content = "150+ Funções | Aimbot que GRUDA | Proteção Reforçada\nPanic Key: RIGHT SHIFT",
    Duration = 6,
    Image = 4483362458
})

print("═══════════════════════════════════════")
print("  🎮 ULTIMATE HUB v4 - CARREGADO!")
print("  🎯 Aimbot Avançado (3 Modos)")
print("  🛡️ Proteção Reforçada")
print("  📦 150+ Funções | 12 Abas")
print("  🔑 Panic Key: RIGHT SHIFT")
print("═══════════════════════════════════════")