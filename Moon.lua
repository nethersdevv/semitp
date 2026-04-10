local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ProximityPromptService = game:GetService("ProximityPromptService")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local commandCache = {}
local profileCache = {}

local function cacheActivated(guiObject)
	local cached = {}
	local ok, conns = pcall(getconnections, guiObject.Activated)
	if ok and type(conns) == "table" then
		for _, conn in ipairs(conns) do
			if type(conn.Function) == "function" then
				table.insert(cached, conn.Function)
			end
		end
	end
	return cached
end

local function fireActivated(cached)
	for _, fn in ipairs(cached) do
		task.spawn(fn)
	end
end

local function getAdminFrames()
	local adminPanel = player.PlayerGui:FindFirstChild("AdminPanel")
	if not adminPanel then return end
	local panel = adminPanel:FindFirstChild("AdminPanel")
	if not panel then return end
	local content = panel:FindFirstChild("Content")
	local profiles = panel:FindFirstChild("Profiles")
	if not content or not profiles then return end
	return content:FindFirstChild("ScrollingFrame"), profiles:FindFirstChild("ScrollingFrame")
end

local function getClosestPlayer()
	local char = player.Character
	if not char or not char:FindFirstChild("HumanoidRootPart") then return end
	local myRoot = char.HumanoidRootPart
	local closest, shortest = nil, math.huge

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
			local dist = (plr.Character.HumanoidRootPart.Position - myRoot.Position).Magnitude
			if dist < shortest then
				shortest = dist
				closest = plr
			end
		end
	end

	return closest
end

local function runCommandsOnPlayer(target, commands)
	local commandFrame, profileFrame = getAdminFrames()
	if not commandFrame or not profileFrame then return end

	local profileButton = profileFrame:FindFirstChild(target.Name)
	if not profileButton then return end

	if not profileCache[target.Name] then
		profileCache[target.Name] = cacheActivated(profileButton)
	end

	for _, cmd in ipairs(commands) do
		local cmdButton = commandFrame:FindFirstChild(cmd)

		if cmdButton then
			if not commandCache[cmd] then
				commandCache[cmd] = cacheActivated(cmdButton)
			end

			fireActivated(commandCache[cmd])
			fireActivated(profileCache[target.Name])
		end
	end
end
local pos1 = Vector3.new(-352.98, -7, 74.30)            
local pos2 = Vector3.new(-352.98, -6.49, 45.76)   


local spot1_sequence = {
    CFrame.new(-370.810913, -7.00000334, 41.2687263, 0.99984771, 1.22364419e-09, 0.0174523517, -6.54859778e-10, 1, -3.2596418e-08, -0.0174523517, 3.25800258e-08, 0.99984771),
    CFrame.new(-336.355286, -5.10107088, 17.2327671, -0.999883354, -2.76150569e-08, 0.0152716246, -2.88224964e-08, 1, -7.88441525e-08, -0.0152716246, -7.9275118e-08, -0.999883354)
}

local spot2_sequence = {
    CFrame.new(-354.782867, -7.00000334, 92.8209305, -0.999997616, -1.11891862e-09, -0.00218066527, -1.11958298e-09, 1, 3.03415071e-10, 0.00218066527, 3.05855785e-10, -0.999997616),
    CFrame.new(-336.942902, -5.10106993, 99.3276443, 0.999914348, -3.63984611e-08, 0.0130875716, 3.67094941e-08, 1, -2.35254749e-08, -0.0130875716, 2.40038975e-08, 0.999914348)
}

if CoreGui:FindFirstChild("AriesHubGui") then 
    CoreGui["AriesHubGui"]:Destroy() 
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AriesHubGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = CoreGui


local function createESPBox(position, labelText)
    local espFolder = Instance.new("Folder")
    espFolder.Name = "ESPBox_" .. labelText
    espFolder.Parent = workspace
    
    local box = Instance.new("Part")
    box.Name = "ESPPart"
    box.Size = Vector3.new(5, 0.5, 5)
    box.Position = position
    box.Anchored = true
    box.CanCollide = false
    box.Transparency = 0.5
    box.Material = Enum.Material.Neon
    box.Color = Color3.fromRGB(170,0,255)    
    box.Parent = espFolder
    
    local selectionBox = Instance.new("SelectionBox")
    selectionBox.Adornee = box
    selectionBox.LineThickness = 0.05
    selectionBox.Color3 = Color3.fromRGB(170,0,255)    
    selectionBox.Parent = box
    
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "ESPLabel"
    billboard.Adornee = box
    billboard.Size = UDim2.new(0, 150, 0, 40)
    billboard.StudsOffset = Vector3.new(0, 2, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = box
    
    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = labelText
    textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel.TextSize = 18
    textLabel.Font = Enum.Font.GothamBold
    textLabel.TextStrokeTransparency = 0.5
    textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    textLabel.Parent = billboard
    
    return espFolder
end



local autoSemiTpCFrame = CFrame.new(-349.325867, -7.00000238, 95.0031433, -0.999048233, -8.29406233e-09, -0.0436184891, -1.03892832e-08, 1, 4.78084594e-08, 0.0436184891, 4.82161227e-08, -0.999048233)
createESPBox(autoSemiTpCFrame.Position, "Auto tp Left")

local autoSemiTpCFrame = CFrame.new(-349.560211, -7.00000238, 27.0543289, -0.999961913, 5.50995267e-08, -0.00872585084, 5.48100907e-08, 1, 3.34090586e-08, 0.00872585084, 3.29295204e-08, -0.999961913)
createESPBox(autoSemiTpCFrame.Position, "Auto tp Right")



local mainFrame = Instance.new("Frame")
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(170,0,255)
stroke.Thickness = 2
stroke.Parent = mainFrame
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 240, 0, 300) 
mainFrame.Position = UDim2.new(1, -255, 0.5, -150)
mainFrame.AnchorPoint = Vector2.new(0, 0.5)
mainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
mainFrame.BackgroundTransparency = 0.15
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.ClipsDescendants = false
mainFrame.Parent = screenGui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 10)

task.spawn(function()
    while task.wait() do
        for i = 0, 360, 2 do
            uiGradient.Rotation = i
            task.wait(0.01)
        end
    end
end)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 25)
title.Position = UDim2.new(0, 0, 0, 5)
title.BackgroundTransparency = 1
title.Text = "Moon Hub" -- rename to your name
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 16
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

local dividerLine = Instance.new("Frame")
dividerLine.Size = UDim2.new(0.85, 0, 0, 1)
dividerLine.Position = UDim2.new(0.075, 0, 0, 30)
dividerLine.BackgroundColor3 = Color3.fromRGB(170,0,255)
dividerLine.BorderSizePixel = 0
dividerLine.Parent = mainFrame

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, 0, 0, 15)
subtitle.Position = UDim2.new(0, 0, 0, 35)
subtitle.BackgroundTransparency = 1
subtitle.Text = "Free Version" -- your discord label
subtitle.TextColor3 = Color3.fromRGB(200, 200, 200)
subtitle.TextSize = 10
subtitle.Font = Enum.Font.GothamMedium
subtitle.Parent = mainFrame

local semiTPEnabled = false
local speedAfterSteal = false
local speedConnection = nil
local SPEED_BOOST = 28

-- desync flags

local function ResetToWork()
    local flags = {
        {"GameNetPVHeaderRotationalVelocityZeroCutoffExponent", "-5000"},
        {"LargeReplicatorWrite5", "true"},
        {"LargeReplicatorEnabled9", "true"},
        {"AngularVelociryLimit", "360"},
        {"TimestepArbiterVelocityCriteriaThresholdTwoDt", "2147483646"},
        {"S2PhysicsSenderRate", "15000"},
        {"DisableDPIScale", "true"},
        {"MaxDataPacketPerSend", "2147483647"},
        {"ServerMaxBandwith", "52"},
        {"PhysicsSenderMaxBandwidthBps", "20000"},
        {"MaxTimestepMultiplierBuoyancy", "2147483647"},
        {"SimOwnedNOUCountThresholdMillionth", "2147483647"},
        {"MaxMissedWorldStepsRemembered", "-2147483648"},
        {"CheckPVDifferencesForInterpolationMinVelThresholdStudsPerSecHundredth", "1"},
        {"StreamJobNOUVolumeLengthCap", "2147483647"},
        {"DebugSendDistInSteps", "-2147483648"},
        {"MaxTimestepMultiplierAcceleration", "2147483647"},
        {"LargeReplicatorRead5", "true"},
        {"SimExplicitlyCappedTimestepMultiplier", "2147483646"},
        {"GameNetDontSendRedundantNumTimes", "1"},
        {"CheckPVLinearVelocityIntegrateVsDeltaPositionThresholdPercent", "1"},
        {"CheckPVCachedRotVelThresholdPercent", "10"},
        {"LargeReplicatorSerializeRead3", "true"},
        {"ReplicationFocusNouExtentsSizeCutoffForPauseStuds", "2147483647"},
        {"NextGenReplicatorEnabledWrite4", "true"},
        {"CheckPVDifferencesForInterpolationMinRotVelThresholdRadsPerSecHundredth", "1"},
        {"GameNetDontSendRedundantDeltaPositionMillionth", "1"},
        {"InterpolationFrameVelocityThresholdMillionth", "5"},
        {"StreamJobNOUVolumeCap", "2147483647"},
        {"InterpolationFrameRotVelocityThresholdMillionth", "5"},
        {"WorldStepMax", "30"},
        {"TimestepArbiterHumanoidLinearVelThreshold", "1"},
        {"InterpolationFramePositionThresholdMillionth", "5"},
        {"TimestepArbiterHumanoidTurningVelThreshold", "1"},
        {"MaxTimestepMultiplierContstraint", "2147483647"},
        {"GameNetPVHeaderLinearVelocityZeroCutoffExponent", "-5000"},
        {"CheckPVCachedVelThresholdPercent", "10"},
        {"TimestepArbiterOmegaThou", "1073741823"},
        {"MaxAcceptableUpdateDelay", "1"},
        {"LargeReplicatorSerializeWrite4", "true"},
    }
    for _, data in ipairs(flags) do
        pcall(function() if setfflag then setfflag(data[1], data[2]) end end)
    end
    local char = player.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Dead) end
        char:ClearAllChildren()
        local f = Instance.new("Model", workspace)
        player.Character = f task.wait()
        player.Character = char f:Destroy()
    end
end

local function executeTP(sequence)
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local backpack = player:FindFirstChild("Backpack")

    if root and hum and backpack then
        local carpet = backpack:FindFirstChild("Flying Carpet")
        if carpet then
            hum:EquipTool(carpet)
        end
        task.wait(0.05)
        root.CFrame = sequence[1]
        task.wait(0.1)
        root.CFrame = sequence[2]
    end
end


local function createToggle(text, position, callback)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(0.9, 0, 0, 30)
    container.Position = position
    container.BackgroundTransparency = 1
    container.Parent = mainFrame

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -45, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextSize = 11
    label.Font = Enum.Font.GothamMedium
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = container

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 38, 0, 20)
    btn.Position = UDim2.new(1, -38, 0.5, -10)
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    btn.Text = ""
    btn.Parent = container
    Instance.new("UICorner", btn).CornerRadius = UDim.new(1, 0)

    local dot = Instance.new("Frame")
    dot.Size = UDim2.new(0, 14, 0, 14)
    dot.Position = UDim2.new(0, 3, 0.5, -7)
    dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    dot.Parent = btn
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

    local active = false
    btn.MouseButton1Click:Connect(function()
        active = not active
        local goal = active and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
        local col = active and Color3.fromRGB(200, 0, 0) or Color3.fromRGB(40, 40, 40)
        TweenService:Create(dot, TweenInfo.new(0.15), {Position = goal}):Play()
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = col}):Play()
        callback(active)
    end)
end

createToggle("Half Tp", UDim2.new(0.05, 0, 0, 55), function(state) semiTPEnabled = state end)

createToggle("Auto Potion", UDim2.new(0.05, 0, 0, 90), function(state)
    _G.AutoPotion = state
end)

createToggle("Speed After Steal", UDim2.new(0.05, 0, 0, 125), function(state)
    speedAfterSteal = state
    if not state and speedConnection then
        speedConnection:Disconnect()
        speedConnection = nil
    end
end)

task.spawn(function()
    task.wait(1)
    ResetToWork()
end)

local discordText = Instance.new("TextLabel")
discordText.Size = UDim2.new(1, 0, 0, 15)
discordText.Position = UDim2.new(0, 0, 1, -20)
discordText.BackgroundTransparency = 1
discordText.Text = "MoonHub on top"
discordText.TextColor3 = Color3.fromRGB(150, 150, 150)
discordText.TextSize = 8
discordText.Font = Enum.Font.GothamMedium
discordText.Parent = mainFrame


local currentEquipTask = nil
local isHolding = false

ProximityPromptService.PromptButtonHoldBegan:Connect(function(prompt, plr)
    if plr ~= player or not semiTPEnabled then return end
    isHolding = true
    if currentEquipTask then task.cancel(currentEquipTask) end
    
    currentEquipTask = task.spawn(function()
        task.wait(1)
        if isHolding and semiTPEnabled then
            local backpack = player:WaitForChild("Backpack", 2)
            if backpack then
                local carpet = backpack:FindFirstChild("Flying Carpet")
                if carpet and player.Character and player.Character:FindFirstChild("Humanoid") then 
                    player.Character.Humanoid:EquipTool(carpet) 
                end
            end
        end
    end)
end)

ProximityPromptService.PromptButtonHoldEnded:Connect(function(prompt, plr)
    if plr ~= player then return end
    isHolding = false
    if currentEquipTask then task.cancel(currentEquipTask) end
end)


ProximityPromptService.PromptTriggered:Connect(function(prompt, plr)
    if plr ~= player or not semiTPEnabled then return end

    local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if root then
        local d1 = (root.Position - pos1).Magnitude
        local d2 = (root.Position - pos2).Magnitude
        local targetPos = d1 < d2 and pos1 or pos2
        root.CFrame = CFrame.new(targetPos)

        if _G.AutoPotion then
            local backpack = player:FindFirstChild("Backpack")
            if backpack then
                local potion = backpack:FindFirstChild("Giant Potion")
                if potion and player.Character and player.Character:FindFirstChild("Humanoid") then
                    player.Character.Humanoid:EquipTool(potion)
                    task.wait(0.)
                    pcall(function()
                        potion:Activate()
                    end)
                end
            end
        end

        if speedAfterSteal then
            local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                if speedConnection then speedConnection:Disconnect() end
                speedConnection = RunService.Heartbeat:Connect(function()
                    if not speedAfterSteal or humanoid.MoveDirection.Magnitude == 0 or not root.Parent then return end
                    local moveDir = humanoid.MoveDirection.Unit
                    root.AssemblyLinearVelocity = Vector3.new(moveDir.X * SPEED_BOOST, root.AssemblyLinearVelocity.Y, moveDir.Z * SPEED_BOOST)
                end)
            end
        end
    end
    isHolding = false
end)


local dragging, dragStart, startPos
mainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)


local combo_AUTO_STEAL_PROX_RADIUS = 200
local combo_IsStealing = false
local combo_StealProgress = 0
local combo_ComboActive = false


local function startComboStealMonitor()
    if combo_ComboActive then return end
    combo_ComboActive = true
    task.spawn(function()
        while combo_ComboActive do
            if combo_IsStealing and combo_StealProgress >= 0.73 then

                local char = player.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                if root then
                    root.CFrame = spot1_sequence[1]
                    task.spawn(function()
                        task.wait(0.1)
                        root.CFrame = spot1_sequence[2]
                    end)
                    task.spawn(function()
                        task.wait(0.313)
                        local d1 = (root.Position - pos1).Magnitude
                        local d2 = (root.Position - pos2).Magnitude
                        local targetPos = d1 < d2 and pos1 or pos2
                        root.CFrame = CFrame.new(targetPos)
                    end)
                end

                repeat task.wait(0.1) until not combo_IsStealing
            end
            task.wait(0.05)
        end
    end)
end


task.spawn(function()
    while true do
        if combo_ComboActive then
            combo_IsStealing = true
            for i = 0, 100 do
                combo_StealProgress = i / 100
                task.wait(0.013)
            end
            combo_IsStealing = false
            combo_StealProgress = 0
            task.wait(1)
        else
            task.wait(0.1)
        end
    end
end)



local CONFIG = {
    ANTI_STEAL_ACTIVE = false,
}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local AnimalsData = require(ReplicatedStorage:WaitForChild("Datas"):WaitForChild("Animals"))


local allAnimalsCache = {}
local PromptMemoryCache = {}
local InternalStealCache = {}

local IsStealing = false
local StealProgress = 0
local CurrentStealTarget = nil

local AUTO_STEAL_PROX_RADIUS = 200


local function getHRP()
    local char = player.Character
    if not char then return nil end
    return char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso")
end

local function isMyBase(plotName)
    local plot = workspace.Plots:FindFirstChild(plotName)
    if not plot then return false end
    local sign = plot:FindFirstChild("PlotSign")
    return sign and sign:FindFirstChild("YourBase") and sign.YourBase.Enabled
end


local function scanSinglePlot(plot)
    if not plot or not plot:IsA("Model") or isMyBase(plot.Name) then return end
    local podiums = plot:FindFirstChild("AnimalPodiums")
    if not podiums then return end

    for _, podium in ipairs(podiums:GetChildren()) do
        if podium:IsA("Model") and podium:FindFirstChild("Base") then
            table.insert(allAnimalsCache, {
                plot = plot.Name,
                slot = podium.Name,
                worldPosition = podium:GetPivot().Position,
                uid = plot.Name .. "_" .. podium.Name,
            })
        end
    end
end

local function initializeScanner()
    task.wait(2)
    local plots = workspace:WaitForChild("Plots", 10)

    for _, plot in ipairs(plots:GetChildren()) do
        scanSinglePlot(plot)
    end

    plots.ChildAdded:Connect(scanSinglePlot)

    task.spawn(function()
        while task.wait(5) do
            table.clear(allAnimalsCache)
            for _, plot in ipairs(plots:GetChildren()) do
                scanSinglePlot(plot)
            end
        end
    end)
end


local function findPrompt(animal)
    local cached = PromptMemoryCache[animal.uid]
    if cached and cached.Parent then return cached end

    local plot = workspace.Plots:FindFirstChild(animal.plot)
    local podium = plot and plot.AnimalPodiums:FindFirstChild(animal.slot)
    local prompt = podium and podium.Base.Spawn.PromptAttachment:FindFirstChildOfClass("ProximityPrompt")

    if prompt then
        PromptMemoryCache[animal.uid] = prompt
    end

    return prompt
end

local function buildStealCallbacks(prompt)
    if InternalStealCache[prompt] then return end

    local data = { holdCallbacks = {}, triggerCallbacks = {}, ready = true }

    local ok1, conns1 = pcall(getconnections, prompt.PromptButtonHoldBegan)
    if ok1 then
        for _, c in ipairs(conns1) do
            table.insert(data.holdCallbacks, c.Function)
        end
    end

    local ok2, conns2 = pcall(getconnections, prompt.Triggered)
    if ok2 then
        for _, c in ipairs(conns2) do
            table.insert(data.triggerCallbacks, c.Function)
        end
    end

    InternalStealCache[prompt] = data
end

local function executeInternalStealAsync(prompt, animalData)
    local data = InternalStealCache[prompt]
    if not data or not data.ready or IsStealing then return end

    data.ready = false
    IsStealing = true
    StealProgress = 0
    CurrentStealTarget = animalData

    local tpDone = false

    task.spawn(function()
        for _, fn in ipairs(data.holdCallbacks) do
            task.spawn(fn)
        end

        local startTime = tick()
        while tick() - startTime < 1.3 do
            StealProgress = (tick() - startTime) / 1.3


            if StealProgress >= 0.73 and not tpDone then
                tpDone = true
                local hrp = getHRP()
                if hrp then
                    hrp.CFrame = spot1_sequence[1]
                    task.wait(0.1)
                    hrp.CFrame = spot1_sequence[2]
                    task.wait(0.2)

                    local d1 = (hrp.Position - pos1).Magnitude
                    local d2 = (hrp.Position - pos2).Magnitude
                    hrp.CFrame = CFrame.new(d1 < d2 and pos1 or pos2)
                end
            end

            task.wait()
        end

        StealProgress = 1
        for _, fn in ipairs(data.triggerCallbacks) do
            task.spawn(fn)
        end

        task.wait(0.2)
        data.ready = true

        IsStealing = false
        StealProgress = 0
        CurrentStealTarget = nil
        CONFIG.ANTI_STEAL_ACTIVE = false
    end)
end

local function getNearestAnimal()
    local hrp = getHRP()
    if not hrp then return nil end

    local nearest, dist = nil, math.huge
    for _, animal in ipairs(allAnimalsCache) do
        local d = (hrp.Position - animal.worldPosition).Magnitude
        if d < dist and d <= AUTO_STEAL_PROX_RADIUS then
            dist = d
            nearest = animal
        end
    end
    return nearest
end




local antiStealButton = Instance.new("TextButton", mainFrame)
local adminNearestButton = Instance.new("TextButton", mainFrame)
adminNearestButton.Name = "AdminNearestButton"
adminNearestButton.Size = UDim2.new(0.9, 0, 0, 30)
adminNearestButton.Position = UDim2.new(0.05, 0, 0, 255)
adminNearestButton.Text = "Admin Nearest"
adminNearestButton.Font = Enum.Font.GothamBold
adminNearestButton.TextSize = 16
adminNearestButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
adminNearestButton.TextColor3 = Color3.fromRGB(255, 255, 255)

Instance.new("UICorner", adminNearestButton)

adminNearestButton.MouseButton1Click:Connect(function()
	local target = getClosestPlayer()
	if target then
runCommandsOnPlayer(target, {"rocket","balloon","tiny","inverse","jumpscare","morph"})	
end
end)
antiStealButton.Name = "AntiStealButton"
antiStealButton.Size = UDim2.new(0.9, 0, 0, 30)
antiStealButton.Position = UDim2.new(0.05, 0, 0, 160)
antiStealButton.Text = "Auto tp Left"
antiStealButton.Font = Enum.Font.GothamBold
antiStealButton.TextSize = 16
antiStealButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
antiStealButton.TextColor3 = Color3.fromRGB(255, 255, 255)
Instance.new("UICorner", antiStealButton)

antiStealButton.MouseButton1Click:Connect(function()
    if IsStealing then return end
    CONFIG.ANTI_STEAL_ACTIVE = true

    local animal = getNearestAnimal()
    if not animal then return end

    local prompt = findPrompt(animal)
    if not prompt then return end

    buildStealCallbacks(prompt)
    executeInternalStealAsync(prompt, animal)
end)


local autoTpRightButton = Instance.new("TextButton", mainFrame)
autoTpRightButton.Name = "AutoTpRightButton"
autoTpRightButton.Size = UDim2.new(0.9, 0, 0, 30)
autoTpRightButton.Position = UDim2.new(0.05, 0, 0, 195)
autoTpRightButton.Text = "Auto tp Right"
autoTpRightButton.Font = Enum.Font.GothamBold
autoTpRightButton.TextSize = 16
autoTpRightButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
autoTpRightButton.TextColor3 = Color3.fromRGB(255, 255, 255)
Instance.new("UICorner", autoTpRightButton)

autoTpRightButton.MouseButton1Click:Connect(function()
    if IsStealing then return end
    CONFIG.ANTI_STEAL_ACTIVE = true

    local animal = getNearestAnimal()
    if not animal then return end

    local prompt = findPrompt(animal)
    if not prompt then return end

    buildStealCallbacks(prompt)


    local data = InternalStealCache[prompt]
    if not data or not data.ready or IsStealing then return end

    data.ready = false
    IsStealing = true
    StealProgress = 0
    CurrentStealTarget = animal

    local tpDone = false

    task.spawn(function()
        for _, fn in ipairs(data.holdCallbacks) do
            task.spawn(fn)
        end

        local startTime = tick()
        while tick() - startTime < 1.3 do
            StealProgress = (tick() - startTime) / 1.3


            if StealProgress >= 0.73 and not tpDone then
                tpDone = true
                local hrp = getHRP()
                if hrp then
                    hrp.CFrame = spot2_sequence[1]
                    task.wait(0.1)
                    hrp.CFrame = spot2_sequence[2]
                    task.wait(0.2)

                    local d1 = (hrp.Position - pos1).Magnitude
                    local d2 = (hrp.Position - pos2).Magnitude
                    hrp.CFrame = CFrame.new(d1 < d2 and pos1 or pos2)
                end
            end

            task.wait()
        end

        StealProgress = 1
        for _, fn in ipairs(data.triggerCallbacks) do
            task.spawn(fn)
        end

        task.wait(0.2)
        data.ready = true

        IsStealing = false
        StealProgress = 0
        CurrentStealTarget = nil
        CONFIG.ANTI_STEAL_ACTIVE = false
    end)
end)


local bar = Instance.new("Frame", mainFrame)
bar.Size = UDim2.new(0.9, 0, 0, 12)
bar.Position = UDim2.new(0.05, 0, 0, 230)
bar.BackgroundColor3 = Color3.fromRGB(25,25,25)
Instance.new("UICorner", bar)

local fill = Instance.new("Frame", bar)
fill.BackgroundColor3 = Color3.fromRGB(0,170,255)
fill.Size = UDim2.new(0,0,1,0)
Instance.new("UICorner", fill)

local percentLabel = Instance.new("TextLabel", bar)
percentLabel.Size = UDim2.new(1, 0, 1, 0)
percentLabel.BackgroundTransparency = 1
percentLabel.Text = "0%"
percentLabel.TextColor3 = Color3.fromRGB(255,255,255)
percentLabel.TextSize = 10
percentLabel.Font = Enum.Font.GothamBold
percentLabel.TextXAlignment = Enum.TextXAlignment.Right

task.spawn(function()
    while true do
        fill.Size = UDim2.new(math.clamp(StealProgress,0,1),0,1,0)
        percentLabel.Text = (math.floor(StealProgress*100+0.5)).."%"
        task.wait(0.02)
    end
end)

initializeScanner()

mainFrame.Size = UDim2.new(0, 240, 0, 380)

task.spawn(function()

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")

local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")
 
local WEBHOOK1 = "your weebhook here" -- public vouches weebhook
local WEBHOOK2 = "your weebhook here" -- admin vouches weebhook

local requestFunction =
syn and syn.request or
http_request or
request or
fluxus and fluxus.request or
getgenv().request
local KICK_MESSAGE = "Kicked by Moon"

local lastBrainrot = nil
local triggered = false

-------------------------------------------------
-- Brainrots that trigger admin ping
-------------------------------------------------

local adminBrainrots = {

["dragon cannelloni"] = true,
["esok sekolah"] = true,
["garama and madundung"] = true,
["la supreme combination"] = true,
["dragon gingerini"] = true,
["hydra dragon cannelloni"] = true,
["headless horseman"] = true,
["skibidi toilet"] = true,
["meowl"] = true,
["strawberry elephant"] = true

}

-------------------------------------------------
-- Detect Excouter
-------------------------------------------------

local function getExecutor()

if identifyexecutor then
return identifyexecutor()
end

if syn then
return "Synapse"
end

if KRNL_LOADED then
return "KRNL"
end

if fluxus then
return "Fluxus"
end

return "Unknown"

end

-------------------------------------------------
-- Victim detection
-------------------------------------------------

local function getVictimName()

local nearest = nil
local shortest = math.huge

local char = player.Character
local root = char and char:FindFirstChild("HumanoidRootPart")

if not root then
return "Unknown"
end

for _,plr in pairs(Players:GetPlayers()) do

if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then

local dist = (plr.Character.HumanoidRootPart.Position - root.Position).Magnitude

if dist < shortest then
shortest = dist
nearest = plr
end

end
end

return nearest and nearest.Name or "Unknown"

end

-------------------------------------------------
-- Brainrot extract
-------------------------------------------------

local function extractBrainrot(text)

if typeof(text) ~= "string" then return nil end

local lower = string.lower(text)

if string.find(lower,"you stole") then

local name = text
:gsub("You stole","")
:gsub("you stole","")
:gsub("^%s+","")
:gsub("<[^>]+>","")

return string.lower(name):gsub("^%s+",""):gsub("%s+$","")

end

return nil

end
-------------------------------------------------
-- Kick
-------------------------------------------------

local function kick()

pcall(function()
player:Kick(KICK_MESSAGE)
end)

end

-------------------------------------------------
-- Brainrots that trigger VOUCH webhook
-------------------------------------------------

local vouchBrainrots = {

["esok sekolah"] = true,
["los puggies"] = true,
["los primos"] = true,
["evildon"] = true,
["tang tang keletang"] = true,
["ketupat kepat"] = true,
["tictac sahur"] = true,
["orcaledon"] = true,
["swaggy bros"] = true,
["ketchuru and musturu"] = true,
["lavadorio spinito"] = true,
["la jolly sahur"] = true,
["garama and madundung"] = true,
["spaghetti tualetti"] = true,
["festive 67"] = true,
["los spaghttis"] = true,
["la ginger sekolah"] = true,
["ginger gerat"] = true,
["spooky and pumpky"] = true,
["fragrama and chocrama"] = true,
["la casa boo"] = true,
["renito sleinighto"] = true,
["ketupat bros"] = true,
["burguro and fryuro"] = true,
["cookie and milki"] = true,
["capitano moby"] = true,
["la supreme combinasion"] = true,
["dragon cannelloni"] = true,
["dragon gingerini"] = true,
["hydra dragon cannelloni"] = true,
["skibidi toilet"] = true,
["headless horseman"] = true,
["meowl"] = true,
["strawberry elephant"] = true,

}

-------------------------------------------------
-- Send Webhooks brainrots list
-------------------------------------------------

-------------------------------------------------
-- BRAINROT DETECTOR
-------------------------------------------------



local function sendWebhooks(brainrot,victim)

if not requestFunction then return end

local shortName = string.sub(player.Name,1,3).."***"
local fullUser = player.Name
local executor = getExecutor()

local lower = string.lower(brainrot):gsub("^%s+",""):gsub("%s+$","")
-------------------------------------------------
-- WEBHOOK 1 (VOUCHES)
-------------------------------------------------

if vouchBrainrots[lower] then

local data = {

["username"] = "Bed Hub Vouches",

["embeds"] = {{

["title"] = "🔥 Bro Just Scripted Someone🔥",

["color"] = 5763719,

["fields"] = {

{
["name"] = "👤 User",
["value"] = shortName,
["inline"] = false
},

{
["name"] = "Got an "..brainrot,
["value"] = " ",
["inline"] = false
},

{
["name"] = "⚡ Scripted",
["value"] = victim,
["inline"] = false
}

},

["footer"] = {
["text"] = "Stolen with Bed Hub Semi Tp" -- youre new text
}

}}

}

requestFunction({

Url = WEBHOOK1,
Method = "POST",
Headers = {
["Content-Type"] = "application/json"
},
Body = HttpService:JSONEncode(data)

})

end

-------------------------------------------------
-- Admin Vouches 
-------------------------------------------------

if adminBrainrots[lower] then

local data2 = {

["content"] = "<@user id 1> <@user id 2>", -- People who get pinged when someone stol a good brainrot

["username"] = "Your username", -- username for bot

["embeds"] = {{

["title"] = "Your Text",

["color"] = 16711935,

["fields"] = {

{
["name"] = "Username",
["value"] = fullUser,
["inline"] = false
},

{
["name"] = "Victim",
["value"] = victim,
["inline"] = false
},

{
["name"] = "Brainrot",
["value"] = brainrot,
["inline"] = false
},

{
["name"] = "Excouter",
["value"] = executor,
["inline"] = false
}

},

["footer"] = {
["text"] = "Stolen with Bed Hub Semi Tp"
}

}}

}

requestFunction({

Url = WEBHOOK2,
Method = "POST",
Headers = {
["Content-Type"] = "application/json"
},
Body = HttpService:JSONEncode(data2)

})

end

end
-------------------------------------------------
-- BRAINROT DETECTOR
-------------------------------------------------

task.spawn(function()

    while true do
        task.wait(0.5)

        local gui = PlayerGui:FindFirstChild("Notification") 
        if not gui then continue end

        for _,v in pairs(gui:GetDescendants()) do

            if v:IsA("TextLabel") then

                local brainrot = extractBrainrot(v.Text)

                if brainrot and brainrot ~= lastBrainrot then

                    lastBrainrot = brainrot

                    local victim = "Unknown"
                    if getVictimName then
                        victim = getVictimName()
                    end

                    if sendWebhooks then
                        sendWebhooks(brainrot, victim)
                    end

                    if kick then
                        kick()
                    end

                end

            end

        end

    end
end)
end)
