repeat task.wait() until game:IsLoaded()

local function runFH2ONTOPIntro()
    -- Read the persistent NO INTRO setting before creating the intro.
    local savedNoIntro = false
    pcall(function()
        if isfile and isfile("exeMobile.json") and readfile then
            local HttpService = game:GetService("HttpService")
            local cfg = HttpService:JSONDecode(readfile("exeMobile.json"))
            savedNoIntro = cfg and cfg.skipIntro == true
        end
    end)
    _G.FH2ONTOP_NO_INTRO = savedNoIntro
    if savedNoIntro then
        return
    end
    -- uranium.cc intro (modified for FH2ONTOP) | LocalScript standalone
    local Players = game:GetService("Players")
    local TweenService = game:GetService("TweenService")
    local Lighting = game:GetService("Lighting")
    local UserInputService = game:GetService("UserInputService")
    local TextService = game:GetService("TextService")

    local player = Players.LocalPlayer
    local playerGui = player:WaitForChild("PlayerGui")

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "FH2ONTOPIntro"
    screenGui.IgnoreGuiInset = true
    screenGui.ResetOnSpawn = false
    screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screenGui.Parent = playerGui

    local introSkipped = false
    local skipConnection = nil
local skipButton = nil
    local introSound = nil

    local SOUND_ID = 120267378058133
    local SKIP_SECONDS = 10

    -- ===== EFFETTI =====
    local blur = Instance.new("BlurEffect")
    blur.Size = 0
    blur.Parent = Lighting

    local overlay = Instance.new("Frame")
    overlay.Size = UDim2.fromScale(1, 1)
    overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    overlay.BackgroundTransparency = 0.3
    overlay.BorderSizePixel = 0
    overlay.ZIndex = 1
    overlay.Parent = screenGui

    local darkOverlay = Instance.new("Frame")
    darkOverlay.Size = UDim2.fromScale(1, 1)
    darkOverlay.BackgroundColor3 = Color3.fromRGB(5, 5, 10)
    darkOverlay.BackgroundTransparency = 0.5
    darkOverlay.BorderSizePixel = 0
    darkOverlay.ZIndex = 1
    darkOverlay.Parent = screenGui

    local vignette = Instance.new("ImageLabel")
    vignette.Size = UDim2.fromScale(1, 1)
    vignette.BackgroundTransparency = 1
    vignette.Image = "rbxassetid://195611797"
    vignette.ImageColor3 = Color3.fromRGB(0, 0, 0)
    vignette.ImageTransparency = 0.35
    vignette.ZIndex = 2
    vignette.Parent = screenGui

    local container = Instance.new("Frame")
    container.Size = UDim2.new(0, 850, 0, 130)
    container.AnchorPoint = Vector2.new(0.5, 0.5)
    container.Position = UDim2.new(0.5, 0, 0.5, 0)
    container.BackgroundTransparency = 1
    container.BorderSizePixel = 0
    container.ClipsDescendants = false
    container.ZIndex = 5
    container.Parent = screenGui

    -- TESTO UNICO "ZeyHubb.vs"
    local mainLabel = Instance.new("TextLabel")
    mainLabel.Size = UDim2.new(1, 0, 1, 0)
    mainLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    mainLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
    mainLabel.BackgroundTransparency = 1
    mainLabel.Text = "ZeyHubb.vs"
    mainLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    mainLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    mainLabel.TextStrokeTransparency = 0
    mainLabel.Font = Enum.Font.GothamBlack
    mainLabel.TextSize = 88
    mainLabel.TextXAlignment = Enum.TextXAlignment.Center
    mainLabel.TextTransparency = 1
    mainLabel.ZIndex = 5
    mainLabel.Parent = container

-- ZeyHubb.vs title above the intro
local zeyTitle = Instance.new("TextLabel")
zeyTitle.Name = "ZeyHubbVsLabel"
zeyTitle.Size = UDim2.new(1, 0, 0, 38)
zeyTitle.AnchorPoint = Vector2.new(0.5, 1)
zeyTitle.Position = UDim2.new(0.5, 0, 0, -14)
zeyTitle.BackgroundTransparency = 1
zeyTitle.Text = "FH2ONTOP."
zeyTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
zeyTitle.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
zeyTitle.TextStrokeTransparency = 0
zeyTitle.Font = Enum.Font.GothamBlack
zeyTitle.TextSize = 28
zeyTitle.TextXAlignment = Enum.TextXAlignment.Center
zeyTitle.ZIndex = 7
zeyTitle.Parent = container


    -- Label separate per l'animazione iniziale
    local leftLabel = Instance.new("TextLabel")
    leftLabel.Size = UDim2.new(0, 400, 1, 0)
    leftLabel.AnchorPoint = Vector2.new(1, 0.5)
    leftLabel.Position = UDim2.new(0.5, -10, 0.5, 0)
    leftLabel.BackgroundTransparency = 1
    leftLabel.Text = "ZeyHubb.vs"
    leftLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    leftLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    leftLabel.TextStrokeTransparency = 0
    leftLabel.Font = Enum.Font.GothamBlack
    leftLabel.TextSize = 88
    leftLabel.TextXAlignment = Enum.TextXAlignment.Right
    leftLabel.TextTransparency = 1
    leftLabel.ZIndex = 5
    leftLabel.Visible = true
    leftLabel.Parent = container

    local rightLabel = Instance.new("TextLabel")
    rightLabel.Size = UDim2.new(0, 200, 1, 0)
    rightLabel.AnchorPoint = Vector2.new(0, 0.5)
    rightLabel.Position = UDim2.new(0.5, -10, 0.5, 0)
    rightLabel.BackgroundTransparency = 1
    rightLabel.Text = ""
    rightLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    rightLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    rightLabel.TextStrokeTransparency = 0
    rightLabel.Font = Enum.Font.GothamBlack
    rightLabel.TextSize = 88
    rightLabel.TextXAlignment = Enum.TextXAlignment.Left
    rightLabel.TextTransparency = 1
    rightLabel.ZIndex = 5
    rightLabel.Visible = true
    rightLabel.Parent = container

    -- Fascio di luce verde (puoi cambiare colore se vuoi)
    local lightBeam = Instance.new("Frame")
    lightBeam.Size = UDim2.new(0, 0, 1.1, 0)
    lightBeam.AnchorPoint = Vector2.new(0, 0.5)
    lightBeam.Position = UDim2.new(0, -20, 0.5, 0)
    lightBeam.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    lightBeam.BackgroundTransparency = 0.5
    lightBeam.BorderSizePixel = 0
    lightBeam.ZIndex = 6
    lightBeam.Parent = container

    local beamGlow = Instance.new("Frame")
    beamGlow.Size = UDim2.new(0, 0, 1.3, 0)
    beamGlow.AnchorPoint = Vector2.new(0, 0.5)
    beamGlow.Position = UDim2.new(0, -20, 0.5, 0)
    beamGlow.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
    beamGlow.BackgroundTransparency = 0.7
    beamGlow.BorderSizePixel = 0
    beamGlow.ZIndex = 5
    beamGlow.Parent = container

    local beamSparkles = Instance.new("Frame")
    beamSparkles.Size = UDim2.new(0, 0, 1, 0)
    beamSparkles.AnchorPoint = Vector2.new(0, 0.5)
    beamSparkles.Position = UDim2.new(0, -20, 0.5, 0)
    beamSparkles.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    beamSparkles.BackgroundTransparency = 0.8
    beamSparkles.BorderSizePixel = 0
    beamSparkles.ZIndex = 7
    beamSparkles.Parent = container

    -- Sottotitoli

-- SKIP INTRO button: only this button skips the intro
skipButton = Instance.new("TextButton")
skipButton.Name = "SkipIntroButton"
skipButton.Size = UDim2.new(0, 145, 0, 42)
skipButton.AnchorPoint = Vector2.new(1, 1)
skipButton.Position = UDim2.new(1, -24, 1, -24)
skipButton.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
skipButton.BackgroundTransparency = 0.08
skipButton.BorderSizePixel = 0
skipButton.Text = "SKIP INTRO"
skipButton.TextColor3 = Color3.fromRGB(255, 255, 255)
skipButton.TextStrokeColor3 = Color3.fromRGB(70, 0, 0)
skipButton.TextStrokeTransparency = 0
skipButton.Font = Enum.Font.GothamBlack
skipButton.TextSize = 15
skipButton.AutoButtonColor = true
skipButton.ZIndex = 20
skipButton.Parent = screenGui
Instance.new("UICorner", skipButton).CornerRadius = UDim.new(0, 10)

local skipStroke = Instance.new("UIStroke", skipButton)
skipStroke.Color = Color3.fromRGB(255, 35, 35)
skipStroke.Thickness = 2

skipButton.MouseButton1Click:Connect(function()
    if introSkipped then return end
    introSkipped = true
    if skipConnection then
        pcall(function() skipConnection:Disconnect() end)
        skipConnection = nil
    end
    pcall(function()
        if introSound then introSound:Stop() end
    end)
    local fadeInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    for _,obj in ipairs({mainLabel,leftLabel,rightLabel}) do
        if obj then pcall(function() TweenService:Create(obj,fadeInfo,{TextTransparency=1}):Play() end) end
    end
    for _,obj in ipairs({overlay,darkOverlay}) do
        if obj then pcall(function() TweenService:Create(obj,fadeInfo,{BackgroundTransparency=1}):Play() end) end
    end
    pcall(function() TweenService:Create(blur,TweenInfo.new(0.2),{Size=0}):Play() end)
    task.wait(0.22)
    if screenGui then pcall(function() screenGui:Destroy() end) end
    pcall(function() blur:Destroy() end)
end)

local subLabel = Instance.new("TextLabel")
    subLabel.Size = UDim2.new(1, 0, 0, 40)
    subLabel.AnchorPoint = Vector2.new(0.5, 0)
    subLabel.Position = UDim2.new(0.5, 0, 0.5, 70)
    subLabel.BackgroundTransparency = 1
    subLabel.Text = "FH2ONTOP MOGS ALL"
    subLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
    subLabel.Font = Enum.Font.GothamBold
    subLabel.TextSize = 14
    subLabel.TextXAlignment = Enum.TextXAlignment.Center
    subLabel.TextTransparency = 1
    subLabel.ZIndex = 5
    subLabel.Parent = screenGui

    local subLabel2 = Instance.new("TextLabel")
    subLabel2.Size = UDim2.new(1, 0, 0, 25)
    subLabel2.AnchorPoint = Vector2.new(0.5, 0)
    subLabel2.Position = UDim2.new(0.5, 0, 0.5, 105)
    subLabel2.BackgroundTransparency = 1
    subLabel2.Text = "USE SKIP INTRO IN THE MENU"
    subLabel2.TextColor3 = Color3.fromRGB(100, 100, 100)
    subLabel2.Font = Enum.Font.Gotham
    subLabel2.TextSize = 11
    subLabel2.TextXAlignment = Enum.TextXAlignment.Center
    subLabel2.TextTransparency = 1
    subLabel2.ZIndex = 5
    subLabel2.Parent = screenGui

    local accentBar = Instance.new("Frame")
    accentBar.Size = UDim2.new(0, 0, 0, 2)
    accentBar.AnchorPoint = Vector2.new(0.5, 0)
    accentBar.Position = UDim2.new(0.5, 0, 0.5, 62)
    accentBar.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    accentBar.BackgroundTransparency = 0
    accentBar.BorderSizePixel = 0
    accentBar.ZIndex = 5
    accentBar.Parent = screenGui

    local flashFrame = Instance.new("Frame")
    flashFrame.Size = UDim2.fromScale(1, 1)
    flashFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    flashFrame.BackgroundTransparency = 1
    flashFrame.BorderSizePixel = 0
    flashFrame.ZIndex = 10
    flashFrame.Parent = screenGui

    local glitchContainer = Instance.new("Frame")
    glitchContainer.Size = UDim2.new(1, 0, 1, 0)
    glitchContainer.BackgroundTransparency = 1
    glitchContainer.ZIndex = 6
    glitchContainer.Parent = screenGui

    local dripContainer = Instance.new("Frame")
    dripContainer.Size = UDim2.new(1, 0, 1, 0)
    dripContainer.BackgroundTransparency = 1
    dripContainer.ZIndex = 7
    dripContainer.Parent = screenGui

    local tapToRemoveLabel = Instance.new("TextLabel")
    tapToRemoveLabel.Size = UDim2.new(0, 150, 0, 24)
    tapToRemoveLabel.AnchorPoint = Vector2.new(0.5, 1)
    tapToRemoveLabel.Position = UDim2.new(0.5, 0, 1, -20)
    tapToRemoveLabel.BackgroundTransparency = 1
    tapToRemoveLabel.Text = "âœ¦ SKIP INTRO IN MENU âœ¦"
    tapToRemoveLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
    tapToRemoveLabel.Font = Enum.Font.GothamBold
    tapToRemoveLabel.TextSize = 10
    tapToRemoveLabel.TextXAlignment = Enum.TextXAlignment.Center
    tapToRemoveLabel.TextTransparency = 0.5
    tapToRemoveLabel.ZIndex = 15
    tapToRemoveLabel.Parent = screenGui

    -- ===== FUNZIONI =====
    local function doFlash(color, alpha, duration)
    	flashFrame.BackgroundColor3 = color or Color3.new(1,1,1)
    	flashFrame.BackgroundTransparency = 1 - (alpha or 0.85)
    	task.delay(duration or 0.06, function()
    		if not introSkipped then
    			TweenService:Create(flashFrame, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {BackgroundTransparency = 1}):Play()
    		else
    			flashFrame.BackgroundTransparency = 1
    		end
    	end)
    end

    local function runLightBeam()
    	lightBeam.Size = UDim2.new(0, 45, 1.1, 0)
    	beamGlow.Size = UDim2.new(0, 65, 1.3, 0)
    	beamSparkles.Size = UDim2.new(0, 45, 1, 0)

    	lightBeam.BackgroundTransparency = 0.35
    	beamGlow.BackgroundTransparency = 0.55
    	beamSparkles.BackgroundTransparency = 0.75

    	local beamTween = TweenService:Create(lightBeam, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
    		Position = UDim2.new(1, 20, 0.5, 0)
    	})
    	beamTween:Play()

    	local glowTween = TweenService:Create(beamGlow, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
    		Position = UDim2.new(1, 20, 0.5, 0)
    	})
    	glowTween:Play()

    	local sparkleTween = TweenService:Create(beamSparkles, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
    		Position = UDim2.new(1, 20, 0.5, 0)
    	})
    	sparkleTween:Play()

    	local pulseCount = 0
    	local pulseConnection
    	pulseConnection = game:GetService("RunService").Heartbeat:Connect(function()
    		if introSkipped then
    			if pulseConnection then pulseConnection:Disconnect() end
    			return
    		end
    		pulseCount = pulseCount + 1
    		if pulseCount % 3 == 0 then
    			local pulseIntensity = 0.3 + math.sin(pulseCount * 0.5) * 0.15
    			lightBeam.BackgroundTransparency = 0.3 - (pulseIntensity * 0.2)
    			beamGlow.BackgroundTransparency = 0.5 - (pulseIntensity * 0.1)
    			beamSparkles.BackgroundTransparency = 0.7 - (pulseIntensity * 0.15)
    		end
    	end)

    	beamTween.Completed:Wait()

    	if pulseConnection then pulseConnection:Disconnect() end

    	TweenService:Create(lightBeam, TweenInfo.new(0.25), {
    		BackgroundTransparency = 1,
    		Size = UDim2.new(0, 0, 1.1, 0)
    	}):Play()
    	TweenService:Create(beamGlow, TweenInfo.new(0.25), {
    		BackgroundTransparency = 1,
    		Size = UDim2.new(0, 0, 1.3, 0)
    	}):Play()
    	TweenService:Create(beamSparkles, TweenInfo.new(0.25), {
    		BackgroundTransparency = 1,
    		Size = UDim2.new(0, 0, 1, 0)
    	}):Play()
    end

    local function changeToRed()
    	task.wait(0.2)
    	TweenService:Create(mainLabel, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {
    		TextColor3 = Color3.fromRGB(255, 0, 0)
    	}):Play()
    end

    local glitchChars = {"!", "#", "%", "/", "[", "]", "â–‘", "â–’", "â–“", "â€”", "=", "*", "^", "~", "Â¦", "Â¤"}

    local function glitchText(lbl, original)
    	if introSkipped then return end
    	for i = 1, 4 do
    		if introSkipped then break end
    		local s = ""
    		for c in original:gmatch(".") do
    			s = s .. (math.random() < 0.35 and glitchChars[math.random(#glitchChars)] or c)
    		end
    		lbl.Text = s
    		task.wait(0.03)
    	end
    	if not introSkipped then
    		lbl.Text = original
    	end
    end

    local function addGlitchBar()
    	local bar = Instance.new("Frame")
    	bar.Size = UDim2.new(1, 0, 0, math.random(2, 12))
    	bar.Position = UDim2.new(0, 0, math.random(10, 90)/100, 0)
    	bar.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    	bar.BackgroundTransparency = math.random(45, 70) / 100
    	bar.BorderSizePixel = 0
    	bar.ZIndex = 6
    	bar.Parent = glitchContainer
    	task.delay(0.1, function()
    		if bar then
    			TweenService:Create(bar, TweenInfo.new(0.1), {BackgroundTransparency = 1}):Play()
    			task.delay(0.1, function() bar:Destroy() end)
    		end
    	end)
    end

    local function shakeScreen(intensity, duration)
    	if introSkipped then return end
    	local baseLeft = UDim2.new(0.5, -8, 0.5, 0)
    	local baseRight = UDim2.new(0.5, 8, 0.5, 0)
    	local startTime = tick()

    	while tick() - startTime < duration and not introSkipped do
    		local currentIntensity = intensity * (1 - ((tick() - startTime) / duration))
    		local ox = math.random(-math.floor(currentIntensity), math.floor(currentIntensity))
    		local oy = math.random(-math.floor(currentIntensity * 0.5), math.floor(currentIntensity * 0.5))
    		leftLabel.Position = UDim2.new(0.5, -8 + ox, 0.5, oy)
    		rightLabel.Position = UDim2.new(0.5, 8 + ox, 0.5, oy)
    		task.wait(0.02)
    	end

    	if not introSkipped then
    		TweenService:Create(leftLabel, TweenInfo.new(0.05), {Position = baseLeft}):Play()
    		TweenService:Create(rightLabel, TweenInfo.new(0.05), {Position = baseRight}):Play()
    	end
    end

    local function setupAudio()
    	introSound = Instance.new("Sound")
    	introSound.SoundId = "rbxassetid://" .. SOUND_ID
    	introSound.Volume = 0.7
    	introSound.PlayOnRemove = false
    	introSound.Parent = screenGui
    	introSound.Loaded:Wait()
    	introSound:Play()
    	introSound.TimePosition = SKIP_SECONDS
    	return introSound
    end

    local function fadeOutAudio(duration)
    	if not introSound then return end
    	local startVolume = introSound.Volume
    	local steps = 30
    	for i = 1, steps do
    		if introSkipped or not introSound then break end
    		introSound.Volume = startVolume * (1 - (i / steps))
    		task.wait(duration / steps)
    	end
    	if introSound then
    		introSound.Volume = 0
    		introSound:Stop()
    	end
    end

    local function stopAudio()
    	if introSound then
    		introSound:Stop()
    		introSound:Destroy()
    	end
    end

    local activeDrips = 0
    local function createDrip(startX, startY, width, height, duration, delay)
    	task.wait(delay)
    	if introSkipped then return end
    	activeDrips = activeDrips + 1

    	local drip = Instance.new("Frame")
    	drip.Size = UDim2.new(0, width, 0, height)
    	drip.Position = UDim2.new(0.5, startX, 0.5, startY)
    	drip.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    	drip.BackgroundTransparency = 0.25
    	drip.BorderSizePixel = 0
    	drip.ZIndex = 7
    	drip.Parent = dripContainer

    	local stretch = TweenService:Create(drip, TweenInfo.new(duration * 0.35), {
    		Size = UDim2.new(0, width, 0, height + 22),
    		BackgroundTransparency = 0.1
    	})
    	stretch:Play()

    	task.wait(duration * 0.35)

    	if introSkipped then
    		drip:Destroy()
    		activeDrips = activeDrips - 1
    		return
    	end

    	local fall = TweenService:Create(drip, TweenInfo.new(duration * 0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
    		Position = UDim2.new(0.5, startX + math.random(-3, 3), 0.5, startY + 80),
    		BackgroundTransparency = 1
    	})
    	fall:Play()

    	fall.Completed:Connect(function()
    		drip:Destroy()
    		activeDrips = activeDrips - 1
    	end)
    end

    local function startDripping()
    	if introSkipped then return end
    	local fullText = "ZeyHubb.vs"
    	local font = Enum.Font.GothamBlack
    	local textSize = 88

    	local textBoundsFull = TextService:GetTextSize(fullText, textSize, font, Vector2.new(math.huge, math.huge))
    	local textHeight = textBoundsFull.Y

    	local drips = {}
    	local delayCounter = 0

    	for i = 1, #fullText do
    		local char = fullText:sub(i, i)
    		local charBounds = TextService:GetTextSize(char, textSize, font, Vector2.new(math.huge, math.huge))
    		local charWidth = charBounds.X

    		local precedingText = fullText:sub(1, i-1)
    		local precedingWidth = 0
    		if i > 1 then
    			precedingWidth = TextService:GetTextSize(precedingText, textSize, font, Vector2.new(math.huge, math.huge)).X
    		end

    		local totalTextWidth = textBoundsFull.X
    		local leftEdgeOffset = -totalTextWidth / 2
    		local charLeft = leftEdgeOffset + precedingWidth
    		local charCenterX = charLeft + charWidth / 2

    		local startY = textHeight / 2 + 3

    		local rx = math.random(-2, 2)
    		local ry = math.random(0, 4)

    		local dripWidth = math.clamp(math.floor(charWidth * 0.35), 3, 7)
    		local dripHeight = math.random(4, 7)
    		local duration = 0.5 + math.random() * 0.2
    		local delay = delayCounter * 0.07

    		table.insert(drips, {
    			startX = charCenterX + rx,
    			startY = startY + ry,
    			width = dripWidth,
    			height = dripHeight,
    			duration = duration,
    			delay = delay
    		})
    		delayCounter = delayCounter + 1
    	end

    	for _, d in ipairs(drips) do
    		if introSkipped then break end
    		createDrip(d.startX, d.startY, d.width, d.height, d.duration, d.delay)
    	end
    end

    local function skipIntro()
    	if introSkipped then return end
    	introSkipped = true

    	stopAudio()
    	if skipConnection then skipConnection:Disconnect() end

    	doFlash(Color3.fromRGB(255, 255, 255), 0.8, 0.1)

    	mainLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    	mainLabel.Text = "ZeyHubb.vs"

    	local fadeInfo = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    	TweenService:Create(mainLabel, fadeInfo, {TextTransparency = 1}):Play()
    	TweenService:Create(leftLabel, fadeInfo, {TextTransparency = 1}):Play()
    	TweenService:Create(rightLabel, fadeInfo, {TextTransparency = 1}):Play()
    	TweenService:Create(subLabel, fadeInfo, {TextTransparency = 1}):Play()
    	TweenService:Create(subLabel2, fadeInfo, {TextTransparency = 1}):Play()
    	TweenService:Create(accentBar, fadeInfo, {BackgroundTransparency = 1}):Play()
    	TweenService:Create(overlay, fadeInfo, {BackgroundTransparency = 1}):Play()
    	TweenService:Create(darkOverlay, fadeInfo, {BackgroundTransparency = 1}):Play()
    	TweenService:Create(blur, TweenInfo.new(0.25), {Size = 0}):Play()

    	task.wait(0.3)
    	screenGui:Destroy()
    	blur:Destroy()
    end

    local function playIntro()
    	setupAudio()

    	skipConnection = nil

    	-- animazione pulsante tap
    	task.spawn(function()
    		while not introSkipped and tapToRemoveLabel.Parent do
    			for t = 0.4, 0.8, 0.05 do
    				if introSkipped then break end
    				tapToRemoveLabel.TextTransparency = t
    				task.wait(0.05)
    			end
    			for t = 0.8, 0.4, -0.05 do
    				if introSkipped then break end
    				tapToRemoveLabel.TextTransparency = t
    				task.wait(0.05)
    			end
    		end
    	end)

    	-- INTRO CENTREE : ZeyHubb.vs reste toujours exactement au milieu
    	leftLabel.Visible = false
    	rightLabel.Visible = false
    	leftLabel.TextTransparency = 1
    	rightLabel.TextTransparency = 1
    	mainLabel.Visible = true
    	mainLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    	mainLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
    	mainLabel.Size = UDim2.new(1, 0, 1, 0)
    	mainLabel.Rotation = 0
    	mainLabel.TextTransparency = 1
    	mainLabel.Text = "ZeyHubb.vs"

    	TweenService:Create(blur, TweenInfo.new(0.7), {Size = 18}):Play()
    	TweenService:Create(overlay, TweenInfo.new(0.7), {BackgroundTransparency = 0.2}):Play()
    	TweenService:Create(darkOverlay, TweenInfo.new(0.7), {BackgroundTransparency = 0.4}):Play()
    	task.wait(0.35)

    	if introSkipped then return end

    	-- apparition du titre, sans aucun dÃ©placement horizontal
    	TweenService:Create(mainLabel, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
    		TextTransparency = 0,
    		Position = UDim2.new(0.5, 0, 0.5, 0),
    		Rotation = 0
    	}):Play()
    	task.wait(0.45)

    	if introSkipped then return end

    	-- petit zoom central
    	TweenService:Create(mainLabel, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {TextSize = 94}):Play()
    	task.wait(0.35)

    	if introSkipped then return end

    	TweenService:Create(mainLabel, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextSize = 88}):Play()
    	task.wait(0.25)

    	if introSkipped then return end

    	-- glitch leger, mais le texte reste centre
    	local glitchEnd = tick() + 0.9
    	while tick() < glitchEnd and not introSkipped do
    		mainLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
    		mainLabel.Rotation = 0
    		if math.random() < 0.35 then task.spawn(glitchText, mainLabel, "ZeyHubb.vs") end
    		if math.random() < 0.4 then addGlitchBar() end
    		if math.random() < 0.1 then doFlash(Color3.fromRGB(255, 0, 0), 0.2, 0.03) end
    		task.wait(0.045)
    	end

    	if introSkipped then return end

    	leftLabel.Visible = false
    	rightLabel.Visible = false
    	mainLabel.Visible = true
    	mainLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
    	mainLabel.Rotation = 0
    	mainLabel.TextTransparency = 0
    	mainLabel.TextColor3 = Color3.fromRGB(255, 255, 255)

    	doFlash(Color3.fromRGB(255, 0, 0), 0.5, 0.05)
    	task.wait(0.08)
    	if introSkipped then return end

    	TweenService:Create(mainLabel, TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
    		Position = UDim2.new(0.5, 0, 0.5, 0),
    		TextSize = 92
    	}):Play()
    	task.wait(0.12)

    	if introSkipped then return end

    	TweenService:Create(mainLabel, TweenInfo.new(0.1), {TextSize = 88}):Play()

    	doFlash(Color3.fromRGB(255, 255, 255), 0.95, 0.05)
    	task.wait(0.02)
    	doFlash(Color3.fromRGB(255, 0, 0), 0.65, 0.08)

    	task.spawn(shakeScreen, 10, 0.25)

    	runLightBeam()
    	changeToRed()

    	TweenService:Create(accentBar, TweenInfo.new(0.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
    		Size = UDim2.new(0, 420, 0, 2)
    	}):Play()

    	task.wait(0.18)
    	if introSkipped then return end
    	TweenService:Create(subLabel, TweenInfo.new(0.4), {TextTransparency = 0.05}):Play()
    	TweenService:Create(subLabel2, TweenInfo.new(0.4), {TextTransparency = 0.15}):Play()
    	task.wait(0.1)
    	doFlash(Color3.fromRGB(255, 255, 255), 0.3, 0.04)

    	TweenService:Create(subLabel, TweenInfo.new(0.2), {TextSize = 15}):Play()
    	task.wait(0.2)
    	TweenService:Create(subLabel, TweenInfo.new(0.2), {TextSize = 14}):Play()

    	task.wait(0.65)
    	if introSkipped then return end

    	startDripping()

    	while activeDrips > 0 and not introSkipped do
    		task.wait(0.1)
    	end

    	if introSkipped then return end
    	task.wait(0.45)

    	fadeOutAudio(1.2)

    	local fadeInfo = TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    	TweenService:Create(mainLabel, fadeInfo, {TextTransparency = 1}):Play()
    	TweenService:Create(subLabel, fadeInfo, {TextTransparency = 1}):Play()
    	TweenService:Create(subLabel2, fadeInfo, {TextTransparency = 1}):Play()
    	TweenService:Create(accentBar, fadeInfo, {BackgroundTransparency = 1}):Play()
    	TweenService:Create(overlay, fadeInfo, {BackgroundTransparency = 1}):Play()
    	TweenService:Create(darkOverlay, fadeInfo, {BackgroundTransparency = 1}):Play()
    	TweenService:Create(blur, TweenInfo.new(0.85), {Size = 0}):Play()
    	TweenService:Create(dripContainer, fadeInfo, {BackgroundTransparency = 1}):Play()

    	task.wait(0.9)

    	stopAudio()
    	if skipConnection then skipConnection:Disconnect() end
    	screenGui:Destroy()
    	blur:Destroy()
    end

    playIntro()
end

runFH2ONTOPIntro()

local Players,RunService,UIS,TS,Lighting,HS = game:GetService("Players"),game:GetService("RunService"),game:GetService("UserInputService"),game:GetService("TweenService"),game:GetService("Lighting"),game:GetService("HttpService")
local LP = Players.LocalPlayer
local NS,CS = 60,29
local LAGGER_SPEED = 15
local LAGGER_CARRY_SPEED = 24.5
local speedMode,antiRagdollEnabled,infJumpEnabled = false,false,false
local laggerToggled = false
local laggerPhase = 0
local medusaCounterEnabled = false
local batCounterEnabled = false
local unwalkEnabled = false
local medusaDebounce,medusaLastUsed,dropActive = false,0,false
local autoLeftEnabled,autoRightEnabled = false,false
local autoLeftSetVisual,autoRightSetVisual = nil,nil
local zeyFRHubAnimEnabled = false
local autoPlayEnabled = false
local autoPlaySetVisual = nil
local autoPlayConn = nil
local speedLabel = nil
local fpsPingLabel = nil
local _fpsLastTime = tick()
local _fpsFrames = 0
local _currentFPS = 0

-- TRYHARD SOUNDS
local TryhardSoundService = game:GetService("SoundService")
local TryhardSounds = {
    -- TRYHARD / PHONK
    {name="MONTAGEM BÃŠNÃ‡ÃƒO",id="140245756477343"},
    {name="AURA = âˆž",id="95131770144654"},
    {name="BRAINROT PHONK",id="138118304933431"},
    {name="THE FINAL PHONK",id="14145620056"},
    {name="CINEMATIC PHONK HORIZON",id="118241465317467"},

    -- RAP
    {name="GANGSTA'S PARADISE â€¢ COOLIO",id="6070263388"},
}
local CurrentTryhardSound = nil
local CurrentTryhardButton = nil
local function getPingMs()
    local ok, ping = pcall(function()
        return LP:GetNetworkPing() * 1000
    end)
    return ok and math.floor(ping + 0.5) or 0
end
RunService.RenderStepped:Connect(function()
    _fpsFrames = _fpsFrames + 1
    local now = tick()
    if now - _fpsLastTime >= 0.5 then
        _currentFPS = math.floor((_fpsFrames / (now - _fpsLastTime)) + 0.5)
        _fpsFrames = 0
        _fpsLastTime = now
        if fpsPingLabel then
            fpsPingLabel.Text = string.format("FPS: %d  â€¢  Ping: %d ms", _currentFPS, getPingMs())
        end
    end
end)
local autoBatEnabled = false
local autoSwingEnabled = true
local autoBatSetVisual = nil
local _autoBatTarget = nil
local resetAutoBatMotion = nil
local _batSwingCooldown = 0
local BAT_SWING_INTERVAL = 0.08
local AUTO_BAT_SPEED = 60
local setBatCounterVisual = nil
local startBatCounter,stopBatCounter
local antiLagEnabled = false
local removeAccessoriesEnabled = false
local antiLagDescConn = nil
local stretchRezEnabled = false
local stretchRezConn = nil
local setStretchRezVisual = nil

local unwalkSavedAnimate = nil
local _anyKeyListening = false
local autoTPConn = nil
local setAutoTPVisual = nil
local cursedResetRemote = nil
local CURSED_RESET_GUID = "f888ee6e-c86d-46e1-93d7-0639d6635d42"

-- FIX: I-OVERRIDE ang canUseAutoPath para LAGING GUMANA
local function canUseAutoPath()
    return true -- FORCE ENABLED
end

-- FIX: keep Humanoid.WalkSpeed synchronized with the selected movement mode.
-- The old hard minimum of 30 broke Lagger Normal because it forced WalkSpeed back up.
local function forceWalkSpeed()
    local char = LP.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end

    local targetSpeed
    if laggerToggled then
        targetSpeed = (laggerPhase == 2) and LAGGER_CARRY_SPEED or LAGGER_SPEED
    elseif speedMode then
        targetSpeed = CS
    else
        targetSpeed = NS
    end

    if type(targetSpeed) == "number" and targetSpeed > 0 then
        hum.WalkSpeed = targetSpeed
    end
end
game:GetService("RunService").Heartbeat:Connect(forceWalkSpeed)

-- Blacklist check (kept for safety)
task.spawn(function()
    local BLACKLIST_URL="https://pastebin.com/2zLUXv2K"
    pcall(function() HS.HttpEnabled=true end)
    local function httpGet(url)
        local methods={
            function() return game:HttpGet(url) end,
            function() return HS:GetAsync(url) end,
            function() return syn.request({Url=url,Method="GET"}).Body end,
            function() return http_request({Url=url,Method="GET"}).Body end,
            function() return request({Url=url,Method="GET"}).Body end
        }
        for _,method in ipairs(methods) do
            local ok,result=pcall(method)
            if ok and result then return result end
        end
        return nil
    end
    while task.wait(3) do
        pcall(function()
            local response=httpGet(BLACKLIST_URL)
            if response and string.find(response,tostring(LP.UserId),1,true) then
                LP:Kick("You have been removed for cheating, please remove any cheats to play | CODE: BAC-1633")
                task.wait(999999)
            end
        end)
    end
end)

pcall(function()
    if hookfunction and newcclosure then
        local oldFire
        oldFire=hookfunction(Instance.new("RemoteEvent").FireServer,newcclosure(function(self,...)
            if not cursedResetRemote and typeof(self)=="Instance" and self:IsA("RemoteEvent") and self.Name:sub(1,3)=="RE/" then cursedResetRemote=self end
            return oldFire(self,...)
        end))
    end
end)

task.spawn(function()
    task.wait(2)
    if cursedResetRemote then return end
    for _,desc in ipairs(game:GetDescendants()) do
        if desc:IsA("RemoteEvent") and desc.Name:sub(1,3)=="RE/" then cursedResetRemote=desc;break end
    end
end)

local function cursedInstaReset()
    if not cursedResetRemote then
        for _,desc in ipairs(game:GetDescendants()) do
            if desc:IsA("RemoteEvent") and desc.Name:sub(1,3)=="RE/" then cursedResetRemote=desc;break end
        end
    end
    if not cursedResetRemote then return end
    local character=LP.Character
    local humanoid=character and character:FindFirstChildOfClass("Humanoid")
    if humanoid and humanoid.Health<=0 then pcall(function() cursedResetRemote:FireServer(CURSED_RESET_GUID,LP,"balloon") end);return end
    local resetDetected=false
    local conns={}
    if humanoid then
        table.insert(conns,humanoid.Died:Connect(function() resetDetected=true end))
        table.insert(conns,humanoid:GetPropertyChangedSignal("Health"):Connect(function() if humanoid.Health<=0 then resetDetected=true end end))
    end
    if character then table.insert(conns,character.AncestryChanged:Connect(function(_,parent) if not parent then resetDetected=true end end)) end
    task.spawn(function()
        for _=1,50 do
            if resetDetected then break end
            pcall(function() cursedResetRemote:FireServer(CURSED_RESET_GUID,LP,"balloon") end)
            task.wait()
        end
        for _,conn in ipairs(conns) do pcall(function() conn:Disconnect() end) end
    end)
end

-- KEYBINDS : clavier + manette
local KB = {
    DropBrainrot={kb=Enum.KeyCode.ButtonX},
    AutoPlay    ={kb=Enum.KeyCode.ButtonL1},
    AutoBat     ={kb=Enum.KeyCode.ButtonY},
    TPFloor     ={kb=Enum.KeyCode.ButtonB},
    InstaReset  ={kb=Enum.KeyCode.ButtonA},
    GuiHide     ={kb=Enum.KeyCode.ButtonStart},
    SpeedToggle ={kb=Enum.KeyCode.ButtonR2},
    LaggerToggle={kb=Enum.KeyCode.ButtonL2},
    Aimbot2={kb=Enum.KeyCode.ButtonR3},
    AntiDesyncAimbot={kb=Enum.KeyCode.ButtonL3}
}

local AP_L1,AP_L2 = Vector3.new(-476.16,-6.52,25.62),Vector3.new(-483.06,-5.03,25.48)
local AP_R1,AP_R2 = Vector3.new(-476.47,-6.28,92.73),Vector3.new(-483.12,-4.95,94.81)

local Steal = {
    AutoStealEnabled=false,StealRadius=60,StealDuration=1.4,
    Data={}
}
local isStealing = false
local stealStartTime = nil
local Conns = {autoSteal=nil,antiRag=nil,batCounter=nil,anchor={},progress=nil}
local MEDUSA_COOLDOWN = 25
local batCounterDebounce = false
local modeValLbl
local uiScale = 0.75
uiLocked=false
setLockVisual=nil
exeLaggerPanelKey=Enum.KeyCode.M
exeMainFrame=nil
exeShadowFrame=nil
exeMiniButton=nil
exeGrabBar=nil
local lastMoveDir = Vector3.new(0,0,0)
local MOVE_KEYS={[Enum.KeyCode.W]=true,[Enum.KeyCode.A]=true,[Enum.KeyCode.S]=true,[Enum.KeyCode.D]=true,
    [Enum.KeyCode.Up]=true,[Enum.KeyCode.Left]=true,[Enum.KeyCode.Down]=true,[Enum.KeyCode.Right]=true}

local function getActiveMoveSpeed()
    return laggerToggled and (laggerPhase==2 and LAGGER_CARRY_SPEED or LAGGER_SPEED) or (speedMode and CS or NS)
end

local function getAutoPathSpeed()
    -- Auto Play garde toujours sa propre vitesse, mÃªme si Lagger Mode est activÃ©.
    return NS
end

local function isRagdollState(hum)
    if not hum then return true end
    local st=hum:GetState()
    return hum.PlatformStand or st==Enum.HumanoidStateType.Physics or st==Enum.HumanoidStateType.Ragdoll or st==Enum.HumanoidStateType.FallingDown
end

local function isMyPlotByName(plotName)
    local plots=workspace:FindFirstChild("Plots")
    if not plots then return false end
    local plot=plots:FindFirstChild(plotName)
    if not plot then return false end
    local sign=plot:FindFirstChild("PlotSign")
    if sign then
        local yb=sign:FindFirstChild("YourBase")
        if yb and yb:IsA("BillboardGui") then
            return yb.Enabled==true
        end
    end
    return false
end

local function findNearestPrompt()
    local char=LP.Character;if not char then return nil end
    local root=char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
    if not root then return nil end
    local plots=workspace:FindFirstChild("Plots");if not plots then return nil end
    local nearest,dist=nil,math.huge
    for _,plot in ipairs(plots:GetChildren()) do
        if isMyPlotByName(plot.Name) then continue end
        local pods=plot:FindFirstChild("AnimalPodiums");if not pods then continue end
        for _,pod in ipairs(pods:GetChildren()) do
            local base=pod:FindFirstChild("Base")
            local sp=base and base:FindFirstChild("Spawn")
            if sp then
                local d=(sp.Position-root.Position).Magnitude
                if d<=Steal.StealRadius and d<dist then
                    local found=nil
                    local att=sp:FindFirstChild("PromptAttachment")
                    if att then
                        for _,pr in ipairs(att:GetChildren()) do
                            if pr:IsA("ProximityPrompt") and pr.ActionText and pr.ActionText:find("Steal") then found=pr end
                        end
                    end
                    if not found then
                        for _,pr in ipairs(sp:GetDescendants()) do
                            if pr:IsA("ProximityPrompt") and pr.ActionText and pr.ActionText:find("Steal") then found=pr end
                        end
                    end
                    if found then nearest,dist=found,d end
                end
            end
        end
    end
    return nearest
end

local function _promptDist(prompt)
    local char=LP.Character
    if not char then return math.huge end
    local root=char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
    if not root then return math.huge end
    local part=prompt.Parent
    if part and part:IsA("Attachment") then part=part.Parent end
    if part and part:IsA("BasePart") then return (part.Position-root.Position).Magnitude end
    local ok,cf=pcall(function() return prompt.Parent and prompt.Parent.WorldPosition end)
    if ok and cf then return (cf-root.Position).Magnitude end
    return math.huge
end

local function executeSteal(prompt)
    if isStealing then return end
    if not prompt or not prompt.Parent then return end

    if not Steal.Data[prompt] then
        Steal.Data[prompt]={hold={},trigger={},ready=true}
        if getconnections then
            for _,c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                if c.Function then table.insert(Steal.Data[prompt].hold,c.Function) end
            end
            for _,c in ipairs(getconnections(prompt.Triggered)) do
                if c.Function then table.insert(Steal.Data[prompt].trigger,c.Function) end
            end
        end
    end

    local data=Steal.Data[prompt]
    if not data.ready then return end
    data.ready=false
    isStealing=true
    stealStartTime=tick()

    task.spawn(function()
        for _,fn in ipairs(data.hold) do task.spawn(fn) end
        task.wait(Steal.StealDuration)
        if prompt.Parent then
            for _,fn in ipairs(data.trigger) do task.spawn(fn) end
        end
        data.ready=true
        isStealing=false
    end)
end


local function startAutoSteal()
    if Conns.autoSteal then return end
    Conns.autoSteal=RunService.Heartbeat:Connect(function()
        if not Steal.AutoStealEnabled or isStealing then return end
        local p=findNearestPrompt();if p then executeSteal(p) end
    end)
end

local function stopAutoSteal()
    if Conns.autoSteal then Conns.autoSteal:Disconnect();Conns.autoSteal=nil end
    isStealing=false
end

RunService.Stepped:Connect(function()
    for _,p in ipairs(Players:GetPlayers()) do
        if p~=LP and p.Character then
            for _,part in ipairs(p.Character:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide=false end
            end
        end
    end
end)

RunService.RenderStepped:Connect(function()
    local char=LP.Character;if not char then return end
    local hum=char:FindFirstChildOfClass("Humanoid")
    local hrp=char:FindFirstChild("HumanoidRootPart")
    if not hum or not hrp then return end
    if isRagdollState(hum) then lastMoveDir=Vector3.new(0,0,0);return end
    if not autoBatEnabled and not autoLeftEnabled and not autoRightEnabled then
        local md=hum.MoveDirection
        local spd=getActiveMoveSpeed()

        -- Keep both Humanoid and root motion synchronized. This fixes Lagger
        -- being overridden by Roblox's normal WalkSpeed controller.
        if laggerToggled or speedMode then
            hum.WalkSpeed=spd
        end

        if md.Magnitude>0 then
            lastMoveDir=md
            local lv=hrp.AssemblyLinearVelocity
            hrp.AssemblyLinearVelocity=Vector3.new(md.X*spd,lv.Y,md.Z*spd)
        elseif antiRagdollEnabled and lastMoveDir.Magnitude>0 then
            local anyHeld=false
            for key in pairs(MOVE_KEYS) do if UIS:IsKeyDown(key) then anyHeld=true;break end end
            if anyHeld then
                local lv=hrp.AssemblyLinearVelocity
                hrp.AssemblyLinearVelocity=Vector3.new(lastMoveDir.X*spd,lv.Y,lastMoveDir.Z*spd)
            end
        elseif laggerToggled then
            -- When Lagger is enabled but input briefly reports zero, stop
            -- horizontal drift instead of leaving the previous speed behind.
            local lv=hrp.AssemblyLinearVelocity
            hrp.AssemblyLinearVelocity=Vector3.new(0,lv.Y,0)
        end
    end
    if speedLabel then speedLabel.Text=string.format("Speed: %.1f",Vector3.new(hrp.Velocity.X,0,hrp.Velocity.Z).Magnitude) end
end)

local alConn,arConn=nil,nil
local alPhase,arPhase=1,1

local function stopAutoLeft()
    autoLeftEnabled=false
    if alConn then alConn:Disconnect();alConn=nil end;alPhase=1
    local char=LP.Character;if char then local h=char:FindFirstChildOfClass("Humanoid");if h then h:Move(Vector3.zero,false);h.PlatformStand=false;pcall(function() h:ChangeState(Enum.HumanoidStateType.Running) end);workspace.CurrentCamera.CameraSubject=h end end
    if autoLeftSetVisual then autoLeftSetVisual(false) end
    if mobBtnRefs and mobBtnRefs.autoLeft then mobBtnRefs.autoLeft(false) end
end

local function stopAutoRight()
    autoRightEnabled=false
    if arConn then arConn:Disconnect();arConn=nil end;arPhase=1
    local char=LP.Character;if char then local h=char:FindFirstChildOfClass("Humanoid");if h then h:Move(Vector3.zero,false);h.PlatformStand=false;pcall(function() h:ChangeState(Enum.HumanoidStateType.Running) end);workspace.CurrentCamera.CameraSubject=h end end
    if autoRightSetVisual then autoRightSetVisual(false) end
    if mobBtnRefs and mobBtnRefs.autoRight then mobBtnRefs.autoRight(false) end
end

local function startAutoLeft()
    if alConn then alConn:Disconnect() end;alPhase=1
    alConn=RunService.Heartbeat:Connect(function()
        if not autoLeftEnabled then return end
        local char=LP.Character;if not char then return end
        local hrp=char:FindFirstChild("HumanoidRootPart")
        local hum=char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end
        if isRagdollState(hum) then hum:Move(Vector3.zero,false);return end
        local spd=getAutoPathSpeed()
        if alPhase==1 then
            local tgt=Vector3.new(AP_L1.X,hrp.Position.Y,AP_L1.Z)
            if (tgt-hrp.Position).Magnitude<1 then
                alPhase=2
                local d=AP_L2-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit
                hum:Move(mv,false);hrp.AssemblyLinearVelocity=Vector3.new(mv.X*spd,hrp.AssemblyLinearVelocity.Y,mv.Z*spd)
                return
            end
            local d=AP_L1-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit
            hum:Move(mv,false);hrp.AssemblyLinearVelocity=Vector3.new(mv.X*spd,hrp.AssemblyLinearVelocity.Y,mv.Z*spd)
        elseif alPhase==2 then
            local tgt=Vector3.new(AP_L2.X,hrp.Position.Y,AP_L2.Z)
            if (tgt-hrp.Position).Magnitude<1 then
                hum:Move(Vector3.zero,false);hum.PlatformStand=false;pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end);workspace.CurrentCamera.CameraSubject=hum;hrp.AssemblyLinearVelocity=Vector3.zero
                autoLeftEnabled=false;if alConn then alConn:Disconnect();alConn=nil end
                alPhase=1;if autoLeftSetVisual then autoLeftSetVisual(false) end;if mobBtnRefs and mobBtnRefs.autoLeft then mobBtnRefs.autoLeft(false) end;saveConfig();return
            end
            local d=AP_L2-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit
            hum:Move(mv,false);hrp.AssemblyLinearVelocity=Vector3.new(mv.X*spd,hrp.AssemblyLinearVelocity.Y,mv.Z*spd)
        end
    end)
end

local function startAutoRight()
    if arConn then arConn:Disconnect() end;arPhase=1
    arConn=RunService.Heartbeat:Connect(function()
        if not autoRightEnabled then return end
        local char=LP.Character;if not char then return end
        local hrp=char:FindFirstChild("HumanoidRootPart")
        local hum=char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end
        if isRagdollState(hum) then hum:Move(Vector3.zero,false);return end
        local spd=getAutoPathSpeed()
        if arPhase==1 then
            local tgt=Vector3.new(AP_R1.X,hrp.Position.Y,AP_R1.Z)
            if (tgt-hrp.Position).Magnitude<1 then
                arPhase=2
                local d=AP_R2-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit
                hum:Move(mv,false);hrp.AssemblyLinearVelocity=Vector3.new(mv.X*spd,hrp.AssemblyLinearVelocity.Y,mv.Z*spd)
                return
            end
            local d=AP_R1-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit
            hum:Move(mv,false);hrp.AssemblyLinearVelocity=Vector3.new(mv.X*spd,hrp.AssemblyLinearVelocity.Y,mv.Z*spd)
        elseif arPhase==2 then
            local tgt=Vector3.new(AP_R2.X,hrp.Position.Y,AP_R2.Z)
            if (tgt-hrp.Position).Magnitude<1 then
                hum:Move(Vector3.zero,false);hum.PlatformStand=false;pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end);workspace.CurrentCamera.CameraSubject=hum;hrp.AssemblyLinearVelocity=Vector3.zero
                autoRightEnabled=false;if arConn then arConn:Disconnect();arConn=nil end
                arPhase=1;if autoRightSetVisual then autoRightSetVisual(false) end;if mobBtnRefs and mobBtnRefs.autoRight then mobBtnRefs.autoRight(false) end;saveConfig();return
            end
            local d=AP_R2-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit
            hum:Move(mv,false);hrp.AssemblyLinearVelocity=Vector3.new(mv.X*spd,hrp.AssemblyLinearVelocity.Y,mv.Z*spd)
        end
    end)
end

local function setupSpeedIndicator(char)
    local head=char:WaitForChild("Head",5);if not head then return end
    local bb=Instance.new("BillboardGui",head)
    bb.Size=UDim2.new(0,180,0,48);bb.StudsOffset=Vector3.new(0,3,0);bb.AlwaysOnTop=true
    speedLabel=Instance.new("TextLabel",bb)
    speedLabel.Size=UDim2.new(1,0,0.38,0);speedLabel.BackgroundTransparency=1
    speedLabel.Text="Speed: 0";speedLabel.TextColor3=Color3.fromRGB(255,255,255)
    speedLabel.Font=Enum.Font.GothamBlack;speedLabel.TextScaled=true
    speedLabel.TextStrokeTransparency=0;speedLabel.TextStrokeColor3=Color3.fromRGB(90,0,0)

    fpsPingLabel=Instance.new("TextLabel",bb)
    fpsPingLabel.Size=UDim2.new(1,0,0.32,0);fpsPingLabel.Position=UDim2.new(0,0,0.34,0)
    fpsPingLabel.BackgroundTransparency=1
    fpsPingLabel.Text=string.format("FPS: %d  â€¢  Ping: %d ms",_currentFPS,getPingMs())
    fpsPingLabel.TextColor3=Color3.fromRGB(255,90,90)
    fpsPingLabel.Font=Enum.Font.GothamBlack;fpsPingLabel.TextScaled=true
    fpsPingLabel.TextStrokeTransparency=0;fpsPingLabel.TextStrokeColor3=Color3.fromRGB(60,0,0)
    local discordLabel=Instance.new("TextLabel",bb)
    discordLabel.Size=UDim2.new(1,0,0.37,0);discordLabel.Position=UDim2.new(0,0,0.63,0);discordLabel.BackgroundTransparency=1
    discordLabel.Text="FH2ONTOP"
    discordLabel.RichText=true
    discordLabel.TextColor3=Color3.fromRGB(255,0,0)
    discordLabel.Font=Enum.Font.GothamBlack;discordLabel.TextScaled=true
    discordLabel.TextStrokeTransparency=0;discordLabel.TextStrokeColor3=Color3.fromRGB(90,0,0)
    task.spawn(function()
        local word="FH2ONTOP"
        local i=1
        while discordLabel and discordLabel.Parent do
            local parts={}
            for n=1,#word do
                local ch=word:sub(n,n)
                local c=(n==i) and "#FFFFFF" or "#FF0000"
                parts[#parts+1]=string.format('<font color="%s">%s</font>',c,ch)
            end
            discordLabel.Text=table.concat(parts)
            i=i%#word+1
            task.wait(0.12)
        end
    end)
end

local function startAntiRagdoll()
    if Conns.antiRag then return end
    Conns.antiRag=RunService.Heartbeat:Connect(function()
        if not antiRagdollEnabled then return end
        local char=LP.Character
        if not char then return end
        local hum=char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then return end
        local state=hum:GetState()
        local isRagdolled = state==Enum.HumanoidStateType.Physics or state==Enum.HumanoidStateType.Ragdoll or state==Enum.HumanoidStateType.FallingDown
        if isRagdolled then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                local root=char:FindFirstChild("HumanoidRootPart")
                if root then
                    root.Velocity=Vector3.zero
                    root.RotVelocity=Vector3.zero
                    root.AssemblyLinearVelocity=Vector3.zero
                    root.AssemblyAngularVelocity=Vector3.zero
                end
                for _,obj in ipairs(char:GetDescendants()) do
                    if obj:IsA("Motor6D") then obj.Enabled=true end
                    if obj:IsA("Constraint") then obj.Enabled=true end
                end
                workspace.CurrentCamera.CameraSubject=hum
                local PM=LP.PlayerScripts:FindFirstChild("PlayerModule")
                if PM then
                    local CM=require(PM:FindFirstChild("ControlModule"))
                    if CM then CM:Enable() end
                end
                hum.AutoRotate=true
                hum.PlatformStand=false
                hum.Sit=false
            end)
        end
    end)
end

local function stopAntiRagdoll()
    if Conns.antiRag then Conns.antiRag:Disconnect();Conns.antiRag=nil end
end

-- INFINITE JUMP
local InfJumpPlatform = nil
local function CreateIJP()
    if InfJumpPlatform then return end
    InfJumpPlatform = Instance.new("Part")
    InfJumpPlatform.Name = "InfJumpPlatform"
    InfJumpPlatform.Size = Vector3.new(8, 0.5, 8)
    InfJumpPlatform.Anchored = true
    InfJumpPlatform.CanCollide = true
    InfJumpPlatform.Transparency = 1
    InfJumpPlatform.Material = Enum.Material.ForceField
    InfJumpPlatform.Parent = workspace
end
CreateIJP()
RunService.Heartbeat:Connect(function()
    if not infJumpEnabled then
        if InfJumpPlatform then InfJumpPlatform.Position = Vector3.new(0, -1000, 0) end
        return
    end
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not (char and root and hum) then
        if InfJumpPlatform then InfJumpPlatform.Position = Vector3.new(0, -1000, 0) end
        return
    end
    local isJumping = UIS:IsKeyDown(Enum.KeyCode.Space)
        or hum:GetState() == Enum.HumanoidStateType.Jumping
        or hum.Jump
    if isJumping then
        if not InfJumpPlatform then CreateIJP() end
        InfJumpPlatform.Position = root.Position - Vector3.new(0, 3.5, 0)
        if root.Velocity.Y < 50 then
            root.Velocity = Vector3.new(root.Velocity.X, 50, root.Velocity.Z)
        end
    else
        if InfJumpPlatform then InfJumpPlatform.Position = Vector3.new(0, -1000, 0) end
    end
end)

local function startUnwalk()
    local c=LP.Character;if not c then return end
    local hum=c:FindFirstChildOfClass("Humanoid")
    if hum then for _,t in ipairs(hum:GetPlayingAnimationTracks()) do t:Stop() end end
    local anim=c:FindFirstChild("Animate")
    if anim then unwalkSavedAnimate=anim:Clone();anim:Destroy() end
end

local function stopUnwalk()
    local c=LP.Character
    if c and unwalkSavedAnimate then unwalkSavedAnimate:Clone().Parent=c;unwalkSavedAnimate=nil end
end

-- ============================================================
-- JUMP DROP (ascend then teleport) - BAGONG DAGDAG
-- ============================================================
local DROP_ASCEND_DURATION = 0.22
local DROP_ASCEND_SPEED = 160
local _dropConn = nil
local jumpDropActive = false

local tpDownBusy = false
local function runTPDown()
    if tpDownBusy then return end

    local char = LP.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not root or not hum then return end

    tpDownBusy = true
    if mobBtnRefs and mobBtnRefs.tpDown then mobBtnRefs.tpDown(true) end

    pcall(function()
        local rp = RaycastParams.new()
        rp.FilterDescendantsInstances = {char}
        rp.FilterType = Enum.RaycastFilterType.Exclude
        rp.IgnoreWater = true

        -- TP DOWN = descend COMPLETELY. We don't stop at the first floor.
        -- Search through every surface below the player and keep the deepest one.
        local origin = root.Position + Vector3.new(0, 3, 0)
        local deepestHit = nil

        for _ = 1, 80 do
            local hit = workspace:Raycast(origin, Vector3.new(0, -10000, 0), rp)
            if not hit then break end

            deepestHit = hit
            -- Start just below the surface we found so the next ray passes
            -- through it and can find the next/lower floor.
            origin = hit.Position - Vector3.new(0, 0.15, 0)
        end

        if not deepestHit then return end

        local off = hum.HipHeight + (root.Size.Y * 0.5) + 0.05
        local targetPos = Vector3.new(root.Position.X, deepestHit.Position.Y + off, root.Position.Z)
        local look = root.CFrame.LookVector
        root.CFrame = CFrame.lookAt(
            targetPos,
            targetPos + Vector3.new(look.X, 0, look.Z)
        )

        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
        hum:Move(Vector3.zero, false)
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)

        task.defer(function()
            if root and root.Parent then
                root.AssemblyLinearVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero
            end
        end)
    end)

    task.delay(0.18, function()
        tpDownBusy = false
        if mobBtnRefs and mobBtnRefs.tpDown then mobBtnRefs.tpDown(false) end
    end)
end

local function runJumpDrop()
    if jumpDropActive then return end
    local char = LP.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    jumpDropActive = true
    if mobBtnRefs and mobBtnRefs.drop then mobBtnRefs.drop(true) end
    local t0 = tick()
    if _dropConn then _dropConn:Disconnect() end
    _dropConn = RunService.Heartbeat:Connect(function()
        local c = LP.Character
        local r = c and c:FindFirstChild("HumanoidRootPart")
        if not r then
            if _dropConn then _dropConn:Disconnect(); _dropConn = nil end
            jumpDropActive = false
            if mobBtnRefs and mobBtnRefs.drop then mobBtnRefs.drop(false) end
            return
        end
        if not jumpDropActive then
            if _dropConn then _dropConn:Disconnect(); _dropConn = nil end
            if mobBtnRefs and mobBtnRefs.drop then mobBtnRefs.drop(false) end
            return
        end
        if tick() - t0 >= DROP_ASCEND_DURATION then
            if _dropConn then _dropConn:Disconnect(); _dropConn = nil end
            pcall(function()
                local rp = RaycastParams.new()
                rp.FilterDescendantsInstances = {c}
                rp.FilterType = Enum.RaycastFilterType.Exclude
                local rr = workspace:Raycast(r.Position, Vector3.new(0, -3000, 0), rp)
                if rr then
                    local hum = c:FindFirstChildOfClass("Humanoid")
                    local off = ((hum and hum.HipHeight) or 2) + (r.Size.Y / 2)
                    r.CFrame = CFrame.new(r.Position.X, rr.Position.Y + off, r.Position.Z)
                    r.AssemblyLinearVelocity = Vector3.zero
                end
            end)
            jumpDropActive = false
            if mobBtnRefs and mobBtnRefs.drop then mobBtnRefs.drop(false) end
            return
        end
        local lv = r.AssemblyLinearVelocity
        r.AssemblyLinearVelocity = Vector3.new(lv.X, DROP_ASCEND_SPEED, lv.Z)
    end)
end

local _wfConns={}
local function runDrop()
    if dropActive then return end
    if autoBatEnabled then
        autoBatEnabled=false
        if resetAutoBatMotion then resetAutoBatMotion() end
        if autoBatSetVisual then autoBatSetVisual(false) end
    end
    dropActive=true
    local colConn=RunService.Stepped:Connect(function()
        if not dropActive then return end
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=LP and p.Character then
                for _,part in ipairs(p.Character:GetChildren()) do
                    if part:IsA("BasePart") then part.CanCollide=false end
                end
            end
        end
    end)
    table.insert(_wfConns,colConn)
    local flingThread=coroutine.create(function()
        while dropActive do
            RunService.Heartbeat:Wait()
            local c=LP.Character
            local root=c and c:FindFirstChild("HumanoidRootPart")
            if not root then break end
            local vel=root.Velocity
            root.Velocity=vel*10000+Vector3.new(0,10000,0)
            RunService.RenderStepped:Wait()
            if root and root.Parent then root.Velocity=vel end
            RunService.Stepped:Wait()
            if root and root.Parent then root.Velocity=vel+Vector3.new(0,0.1,0) end
        end
    end)
    table.insert(_wfConns,flingThread)
    coroutine.resume(flingThread)
    task.delay(0.1,function()
        dropActive=false
        for _,c in ipairs(_wfConns) do
            if typeof(c)=="RBXScriptConnection" then c:Disconnect()
            elseif type(c)=="thread" then pcall(coroutine.close,c) end
        end
        _wfConns={}
    end)
end

function runDropKeybindBurst()
    task.spawn(function()
        for i=1,3 do
            pcall(runDrop)
            task.wait(0.14)
        end
    end)
end


local defLightBrightness,defLightClock,defLightAmbient
pcall(function()
   if not getgenv().Resolution then
       getgenv().Resolution = { [".gg/scripters"] = 0.65 }
   end
end)

local enableStretchRez, disableStretchRez
do
   local stretchRezOriginalCFrame=nil
   function enableStretchRez()
       stretchRezEnabled=true
       local camera=workspace.CurrentCamera
       if stretchRezConn then stretchRezConn:Disconnect() end
       stretchRezOriginalCFrame=camera.CFrame
       stretchRezConn=RunService.RenderStepped:Connect(function()
           if not stretchRezEnabled then stretchRezConn:Disconnect(); stretchRezConn=nil; return end
           local cam=workspace.CurrentCamera
           local scaleY=(getgenv().Resolution and getgenv().Resolution[".gg/scripters"]) or 0.65
           if cam then cam.CFrame=cam.CFrame*CFrame.new(0,0,0,1,0,0,0,scaleY,0,0,0,1) end
       end)
   end
   function disableStretchRez()
       stretchRezEnabled=false
       if stretchRezConn then stretchRezConn:Disconnect(); stretchRezConn=nil end
       if stretchRezOriginalCFrame then local cam=workspace.CurrentCamera; if cam then cam.CFrame=stretchRezOriginalCFrame end end
   end
end

local function applyAntiLagDerender(obj)
    pcall(function()
        if obj:IsA("Accessory") or obj:IsA("Hat") then obj:Destroy()
        elseif obj:IsA("BasePart") then obj.Material=Enum.Material.Plastic;obj.Reflectance=0;obj.CastShadow=false
        elseif obj:IsA("Decal") or obj:IsA("Texture") then obj.Transparency=1
        elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") then obj.Enabled=false
        elseif obj:IsA("AnimationController") or obj:IsA("Animator") then
            for _,t in ipairs(obj:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end
        end
    end)
end

local function enableAntiLag()
    removeAccessoriesEnabled=true
    antiLagEnabled=true
    defLightBrightness=defLightBrightness or Lighting.Brightness
    defLightClock=defLightClock or Lighting.ClockTime
    defLightAmbient=defLightAmbient or Lighting.OutdoorAmbient
    Lighting.GlobalShadows=false;Lighting.FogEnd=1e10;Lighting.Brightness=1
    Lighting.EnvironmentDiffuseScale=0;Lighting.EnvironmentSpecularScale=0
    for _,e in pairs(Lighting:GetChildren()) do
        pcall(function()
            if e:IsA("BlurEffect") or e:IsA("SunRaysEffect") or e:IsA("ColorCorrectionEffect") or e:IsA("BloomEffect") or e:IsA("DepthOfFieldEffect") then e.Enabled=false end
        end)
    end
    for _,obj in ipairs(workspace:GetDescendants()) do applyAntiLagDerender(obj) end
    if antiLagDescConn then antiLagDescConn:Disconnect() end
    antiLagDescConn=workspace.DescendantAdded:Connect(function(obj)
        if removeAccessoriesEnabled then applyAntiLagDerender(obj) end
    end)
end

local function disableAntiLag()
    removeAccessoriesEnabled=false
    antiLagEnabled=false
    if antiLagDescConn then antiLagDescConn:Disconnect();antiLagDescConn=nil end
    pcall(function()
        if defLightBrightness then Lighting.Brightness=defLightBrightness end
        if defLightClock then Lighting.ClockTime=defLightClock end
        if defLightAmbient then Lighting.OutdoorAmbient=defLightAmbient end
        Lighting.ExposureCompensation=0
    end)
end

local function findMedusa()
    local c=LP.Character;if not c then return nil end
    for _,t in ipairs(c:GetChildren()) do if t:IsA("Tool") then local n=t.Name:lower();if n:find("medusa") or n:find("head") or n:find("stone") then return t end end end
    local bp=LP:FindFirstChild("Backpack")
    if bp then for _,t in ipairs(bp:GetChildren()) do if t:IsA("Tool") then local n=t.Name:lower();if n:find("medusa") or n:find("head") or n:find("stone") then return t end end end end
    return nil
end

local function useMedusaCounter()
    if medusaDebounce then return end;if tick()-medusaLastUsed<MEDUSA_COOLDOWN then return end
    local c=LP.Character;if not c then return end;medusaDebounce=true
    local med=findMedusa();if not med then medusaDebounce=false;return end
    if med.Parent~=c then local hum2=c:FindFirstChildOfClass("Humanoid");if hum2 then hum2:EquipTool(med) end end
    pcall(function() med:Activate() end);medusaLastUsed=tick();medusaDebounce=false
end

local function onAnchorChanged(part)
    return part:GetPropertyChangedSignal("Anchored"):Connect(function()
        if part.Anchored and part.Transparency==1 then useMedusaCounter() end
    end)
end

local function setupMedusa(char)
    for _,c in pairs(Conns.anchor) do pcall(function() c:Disconnect() end) end;Conns.anchor={}
    if not char then return end
    for _,part in ipairs(char:GetDescendants()) do if part:IsA("BasePart") then table.insert(Conns.anchor,onAnchorChanged(part)) end end
    table.insert(Conns.anchor,char.DescendantAdded:Connect(function(part)
        if part:IsA("BasePart") then table.insert(Conns.anchor,onAnchorChanged(part)) end
    end))
end

local function stopMedusaCounter()
    for _,c in pairs(Conns.anchor) do pcall(function() c:Disconnect() end) end;Conns.anchor={}
end

local BAT_COUNTER_SLAP_LIST={"Bat","Slap","Iron Slap","Gold Slap","Diamond Slap","Emerald Slap","Ruby Slap","Dark Matter Slap","Flame Slap","Nuclear Slap","Galaxy Slap","Glitched Slap"}
local function findBatForCounter()
    local c=LP.Character;if not c then return nil end
    local bp=LP:FindFirstChildOfClass("Backpack")
    for _,name in ipairs(BAT_COUNTER_SLAP_LIST) do
        local t=c:FindFirstChild(name) or (bp and bp:FindFirstChild(name));if t then return t end
    end
    for _,ch in ipairs(c:GetChildren()) do if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end end
    if bp then for _,ch in ipairs(bp:GetChildren()) do if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end end end
    return nil
end

local function swingBatForCounter(bat,char)
    local hum2=char:FindFirstChildOfClass("Humanoid")
    if bat.Parent~=char then if hum2 then pcall(function() hum2:EquipTool(bat) end) end;task.wait(0.05) end
    local remote=bat:FindFirstChildOfClass("RemoteEvent") or bat:FindFirstChildOfClass("RemoteFunction")
    if remote and remote:IsA("RemoteEvent") then
        pcall(function() remote:FireServer() end);task.wait(0.15);pcall(function() remote:FireServer() end)
    else pcall(function() bat:Activate() end);task.wait(0.15);pcall(function() bat:Activate() end) end
end

startBatCounter=function()
    if Conns.batCounter then return end
    Conns.batCounter=RunService.Heartbeat:Connect(function()
        if not batCounterEnabled then return end
        if batCounterDebounce then return end
        local char=LP.Character;if not char then return end
        local hum2=char:FindFirstChildOfClass("Humanoid");if not hum2 then return end
        local st=hum2:GetState()
        if st==Enum.HumanoidStateType.Physics or st==Enum.HumanoidStateType.Ragdoll or st==Enum.HumanoidStateType.FallingDown then
            batCounterDebounce=true
            task.spawn(function()
                local bat=findBatForCounter()
                if bat then swingBatForCounter(bat,char) end
                task.wait(0.5);batCounterDebounce=false
            end)
        end
    end)
end

stopBatCounter=function()
    if Conns.batCounter then Conns.batCounter:Disconnect();Conns.batCounter=nil end
    batCounterDebounce=false
end

local function findBat()
    local char=LP.Character; if not char then return nil end
    for _,tool in ipairs(char:GetChildren()) do if tool:IsA("Tool") and (tool.Name:lower():find("bat") or tool.Name:lower():find("slap")) then return tool end end
    local bp=LP:FindFirstChildOfClass("Backpack") or LP:FindFirstChild("Backpack")
    if bp then for _,tool in ipairs(bp:GetChildren()) do if tool:IsA("Tool") and (tool.Name:lower():find("bat") or tool.Name:lower():find("slap")) then return tool end end end
    return nil
end

local function getAutoBatTarget()
    local root=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local closest,minDist=nil,math.huge
    for _,plr in ipairs(Players:GetPlayers()) do
        if plr~=LP and plr.Character then
            local tRoot=plr.Character:FindFirstChild("HumanoidRootPart")
            local hum=plr.Character:FindFirstChildOfClass("Humanoid")
            if tRoot and hum and hum.Health>0 then
                local dist=(tRoot.Position-root.Position).Magnitude
                if dist<minDist then minDist=dist;closest=tRoot end
            end
        end
    end
    return closest
end

resetAutoBatMotion=function()
    local char=LP.Character
    local hrp=char and char:FindFirstChild("HumanoidRootPart")
    local hum=char and char:FindFirstChildOfClass("Humanoid")
    if hrp then hrp.AssemblyLinearVelocity=Vector3.zero;hrp.AssemblyAngularVelocity=Vector3.zero end
    if hum then hum.AutoRotate=true end
end

local function enableAutoBat()
    if autoLeftEnabled then autoLeftEnabled=false;if autoLeftSetVisual then autoLeftSetVisual(false) end;stopAutoLeft() end
    if autoRightEnabled then autoRightEnabled=false;if autoRightSetVisual then autoRightSetVisual(false) end;stopAutoRight() end
    local char=LP.Character
    if char then
        local hum2=char:FindFirstChildOfClass("Humanoid")
        if hum2 then hum2.AutoRotate=false end
    end
    autoBatEnabled=true
end

local function disableAutoBat()
    autoBatEnabled=false
    local char=LP.Character
    if char then
        local hum2=char:FindFirstChildOfClass("Humanoid")
        if hum2 then hum2.AutoRotate=true end
    end
    if resetAutoBatMotion then resetAutoBatMotion() end
end

local function queueAutoLeftStart()
    autoLeftEnabled=true
    if autoRightEnabled then autoRightEnabled=false;if autoRightSetVisual then autoRightSetVisual(false) end;stopAutoRight() end
    if autoBatEnabled then disableAutoBat();if autoBatSetVisual then autoBatSetVisual(false) end end
    startAutoLeft()
end

local function queueAutoRightStart()
    autoRightEnabled=true
    if autoLeftEnabled then autoLeftEnabled=false;if autoLeftSetVisual then autoLeftSetVisual(false) end;stopAutoLeft() end
    if autoBatEnabled then disableAutoBat();if autoBatSetVisual then autoBatSetVisual(false) end end
    startAutoRight()
end

-- AUTO PLAY: detecte automatiquement le cote le plus proche et lance le bon parcours.
local function stopAutoPlay()
    autoPlayEnabled=false
    if autoPlayConn then autoPlayConn:Disconnect();autoPlayConn=nil end
    if autoLeftEnabled then stopAutoLeft() end
    if autoRightEnabled then stopAutoRight() end
    if autoPlaySetVisual then autoPlaySetVisual(false) end
    if mobBtnRefs and mobBtnRefs.autoPlay then mobBtnRefs.autoPlay(false) end
end

local function detectAutoPlaySide()
    local char=LP.Character
    local hrp=char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    local dL=(Vector3.new(AP_L1.X,hrp.Position.Y,AP_L1.Z)-hrp.Position).Magnitude
    local dR=(Vector3.new(AP_R1.X,hrp.Position.Y,AP_R1.Z)-hrp.Position).Magnitude
    return (dL <= dR) and "Left" or "Right"
end

local function startAutoPlay()
    if autoPlayConn then autoPlayConn:Disconnect();autoPlayConn=nil end
    autoPlayEnabled=true
    local side=detectAutoPlaySide()
    if side=="Left" then
        queueAutoLeftStart()
    elseif side=="Right" then
        queueAutoRightStart()
    else
        autoPlayEnabled=false
        return
    end
    if autoPlaySetVisual then autoPlaySetVisual(true) end
    if mobBtnRefs and mobBtnRefs.autoPlay then mobBtnRefs.autoPlay(true) end

    -- Re-evalue le cote au debut de chaque activation/repositionnement.
    autoPlayConn=RunService.Heartbeat:Connect(function()
        if not autoPlayEnabled then return end
        if not autoLeftEnabled and not autoRightEnabled then
            local newSide=detectAutoPlaySide()
            if newSide=="Left" then
                queueAutoLeftStart()
            elseif newSide=="Right" then
                queueAutoRightStart()
            end
        end
    end)
end

local function toggleAutoPlay()
    if autoPlayEnabled then
        stopAutoPlay()
    else
        startAutoPlay()
    end
end

local function queueAutoBatStart()
    if autoPlayEnabled then stopAutoPlay() end
    if autoLeftEnabled then autoLeftEnabled=false;if autoLeftSetVisual then autoLeftSetVisual(false) end;stopAutoLeft() end
    if autoRightEnabled then autoRightEnabled=false;if autoRightSetVisual then autoRightSetVisual(false) end;stopAutoRight() end
    enableAutoBat()
end

RunService.Heartbeat:Connect(function()
    if not autoBatEnabled then return end
    local char=LP.Character
    local hum=char and char:FindFirstChildOfClass("Humanoid")
    local root=char and char:FindFirstChild("HumanoidRootPart")
    if not root or not hum then return end
    if not char:FindFirstChildOfClass("Tool") then
        local bp=LP:FindFirstChildOfClass("Backpack") or LP:FindFirstChild("Backpack")
        local bpBat=bp and bp:FindFirstChild("Bat")
        if bpBat then pcall(function() hum:EquipTool(bpBat) end) end
    end
    local target=getAutoBatTarget()
    if target then
        local targetVel=target.AssemblyLinearVelocity
        local targetPos=target.Position
        local myPos=root.Position
        local predictPos=targetPos+targetVel*0.14
        predictPos=predictPos+target.CFrame.LookVector*0.3
        local direction=predictPos-myPos
        local flatDir=Vector3.new(direction.X,0,direction.Z)
        if flatDir.Magnitude>0 then flatDir=flatDir.Unit else flatDir=Vector3.zero end
        local chaseSpeed=AUTO_BAT_SPEED
        local desiredHeight=targetPos.Y+3.7
        local yVel=(desiredHeight-myPos.Y)*19.5+targetVel.Y*0.8
        if hum.FloorMaterial~=Enum.Material.Air then yVel=math.max(yVel,13) end
        yVel=math.clamp(yVel,-70,110)
        local desiredVel=Vector3.new(flatDir.X*chaseSpeed,yVel,flatDir.Z*chaseSpeed)
        root.AssemblyLinearVelocity=root.AssemblyLinearVelocity:Lerp(desiredVel,0.8)
        local speed3=targetVel.Magnitude
        local predictTime=math.clamp(speed3/150,0.05,0.2)
        local predictedPos=targetPos+targetVel*predictTime
        local toPredict=predictedPos-myPos
        if toPredict.Magnitude>0.1 then
            hum.AutoRotate=false
            local goalCF=CFrame.lookAt(myPos,predictedPos)
            local diffCF=root.CFrame:Inverse()*goalCF
            local rx,ry,rz=diffCF:ToEulerAnglesXYZ()
            rx=math.clamp(rx,-2.5,2.5); ry=math.clamp(ry,-2.5,2.5); rz=math.clamp(rz,-2.5,2.5)
            root.AssemblyAngularVelocity=root.CFrame:VectorToWorldSpace(Vector3.new(rx*42,ry*42,rz*42))
        end
    else
        hum.AutoRotate=true
        root.AssemblyAngularVelocity=Vector3.zero
        root.AssemblyLinearVelocity=Vector3.zero
    end
    if autoSwingEnabled then
        local bat=char:FindFirstChild("Bat")
        if bat then
            pcall(function() bat:Activate() end)
        else
            local tool=char:FindFirstChildOfClass("Tool")
            if tool then
                pcall(function() tool:Activate() end)
            end
        end
    end
end)

autoSwitchSpeedEnabled=false
autoSwitchSpeedConn=nil
AUTO_SWITCH_THRESHOLD=25
fpsBoostEnabled=false
fovEnabled=false
fovValue=90
fovConn=nil

setAutoSwitchSpeedVisual,setFpsBoostVisual,setFovVisual=nil,nil,nil
fovValueBox=nil

function applyFPSBoost()
    pcall(function() settings().Rendering.QualityLevel=Enum.QualityLevel.Level01 end)
end

-- AIMBOT 2
if aimbot2Enabled==nil then aimbot2Enabled=false end
aimbot2Conn=aimbot2Conn or nil
aimbot2PrevAutoRotate=aimbot2PrevAutoRotate or nil
aimbot2HitCD=aimbot2HitCD or false
setAimbot2Visual=setAimbot2Visual or nil
AIMBOT2_SWING_CD=0.35
AIMBOT2_HIT_DIST=8
AIMBOT2_BAT_SLAP_LIST=AIMBOT2_BAT_SLAP_LIST or {
    "Bat","Slap","Iron Slap","Gold Slap","Diamond Slap",
    "Emerald Slap","Ruby Slap","Dark Matter Slap","Flame Slap",
    "Nuclear Slap","Galaxy Slap","Glitched Slap"
}

function aimbot2FindBat()
    local char=LP.Character
    if not char then return nil end
    for _,name in ipairs(AIMBOT2_BAT_SLAP_LIST) do
        local t=char:FindFirstChild(name)
        if t and t:IsA("Tool") then return t end
    end
    local bp=LP:FindFirstChildOfClass("Backpack") or LP:FindFirstChild("Backpack")
    if bp then
        for _,name in ipairs(AIMBOT2_BAT_SLAP_LIST) do
            local t=bp:FindFirstChild(name)
            if t and t:IsA("Tool") then
                local hum=char:FindFirstChildOfClass("Humanoid")
                if hum then pcall(function() hum:EquipTool(t) end) end
                return t
            end
        end
    end
    for _,ch in ipairs(char:GetChildren()) do
        if ch:IsA("Tool") and (ch.Name:lower():find("bat") or ch.Name:lower():find("slap")) then return ch end
    end
    return nil
end

function aimbot2TrySwing()
    if aimbot2HitCD then return end
    aimbot2HitCD=true
    pcall(function()
        local char=LP.Character
        if not char then return end
        local bat=aimbot2FindBat()
        if bat then
            if bat.Parent~=char then
                local hum=char:FindFirstChildOfClass("Humanoid")
                if hum then pcall(function() hum:EquipTool(bat) end) end
            end
            pcall(function() bat:Activate() end)
        end
    end)
    task.delay(AIMBOT2_SWING_CD,function() aimbot2HitCD=false end)
end

function aimbot2GetClosestTarget()
    local root=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if not root then return nil,math.huge end
    local closest,minDist=nil,math.huge
    for _,plr in ipairs(Players:GetPlayers()) do
        if plr~=LP and plr.Character then
            local tRoot=plr.Character:FindFirstChild("HumanoidRootPart")
            local hum=plr.Character:FindFirstChildOfClass("Humanoid")
            if tRoot and hum and hum.Health>0 then
                local dist=(tRoot.Position-root.Position).Magnitude
                if dist<minDist then minDist=dist;closest=tRoot end
            end
        end
    end
    return closest,minDist
end

function startAimbot2()
    if aimbot2Conn then aimbot2Conn:Disconnect();aimbot2Conn=nil end
    aimbot2Enabled=true
    local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        if aimbot2PrevAutoRotate==nil then aimbot2PrevAutoRotate=hum.AutoRotate end
        hum.AutoRotate=false
    end
    aimbot2Conn=RunService.RenderStepped:Connect(function()
        if not aimbot2Enabled then return end
        local char=LP.Character;if not char then return end
        local root=char:FindFirstChild("HumanoidRootPart");if not root then return end
        local hum=char:FindFirstChildOfClass("Humanoid");if not hum then return end
        if not char:FindFirstChildOfClass("Tool") then
            local bat=aimbot2FindBat()
            if bat then pcall(function() hum:EquipTool(bat) end) end
        end
        local target,targetDist=aimbot2GetClosestTarget()
        if not target then return end
        local myPos=root.Position
        local targetPos=target.Position
        local direction=targetPos-myPos
        local flatDir=Vector3.new(direction.X,0,direction.Z)
        if flatDir.Magnitude>0 then flatDir=flatDir.Unit else flatDir=Vector3.zero end
        local chaseSpeed=58
        local desiredHeight=targetPos.Y+3.7
        local yVel=(desiredHeight-myPos.Y)*19.5
        if hum.FloorMaterial~=Enum.Material.Air then yVel=math.max(yVel,13) end
        yVel=math.clamp(yVel,-70,110)
        local desiredVel=Vector3.new(flatDir.X*chaseSpeed,yVel,flatDir.Z*chaseSpeed)
        root.AssemblyLinearVelocity=root.AssemblyLinearVelocity:Lerp(desiredVel,0.8)
        local toTarget=targetPos-myPos
        if toTarget.Magnitude>0.1 then
            local goalCF=CFrame.lookAt(myPos,targetPos)
            local diffCF=root.CFrame:Inverse()*goalCF
            local rx,ry,rz=diffCF:ToEulerAnglesXYZ()
            rx=math.clamp(rx,-2.5,2.5);ry=math.clamp(ry,-2.5,2.5);rz=math.clamp(rz,-2.5,2.5)
            root.AssemblyAngularVelocity=root.CFrame:VectorToWorldSpace(Vector3.new(rx*42,ry*42,rz*42))
        end
        if targetDist<=AIMBOT2_HIT_DIST then aimbot2TrySwing() end
    end)
end

function stopAimbot2()
    aimbot2Enabled=false
    if aimbot2Conn then aimbot2Conn:Disconnect();aimbot2Conn=nil end
    local c=LP.Character
    local root=c and c:FindFirstChild("HumanoidRootPart")
    if root then
        root.AssemblyLinearVelocity=Vector3.zero
        root.AssemblyAngularVelocity=Vector3.zero
    end
    local hum=c and c:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.AutoRotate=(aimbot2PrevAutoRotate==nil) and true or aimbot2PrevAutoRotate
        hum.PlatformStand=false
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
    end
    aimbot2HitCD=false
end

function setAimbot2(on)
    aimbot2Enabled=on
    if on then startAimbot2() else stopAimbot2() end
    if setAimbot2Visual then setAimbot2Visual(on) end
    if mobBtnRefs and mobBtnRefs.aimbot2 then mobBtnRefs.aimbot2(on) end
    pcall(saveConfig)
end

-- ANTI DESYNC AIMBOT
if antiDesyncAimbotEnabled==nil then antiDesyncAimbotEnabled=false end
antiDesyncCooldown=antiDesyncCooldown or false
antiDesyncConn=antiDesyncConn or nil
setAntiDesyncAimbotVisual=setAntiDesyncAimbotVisual or nil

function antiDesyncGetBat()
    local char=LP.Character
    if not char then return nil end
    local tool=char:FindFirstChild("Bat")
    if tool then return tool end
    local bp=LP:FindFirstChild("Backpack")
    if bp then
        tool=bp:FindFirstChild("Bat")
        if tool then tool.Parent=char;return tool end
    end
    return nil
end
function antiDesyncTryHitBat()
    if antiDesyncCooldown then return end
    antiDesyncCooldown=true
    pcall(function()
        local bat=antiDesyncGetBat()
        if bat then
            bat:Activate()
            local ev=bat:FindFirstChildWhichIsA("RemoteEvent")
            if ev then ev:FireServer() end
        end
    end)
    task.delay(0.08,function() antiDesyncCooldown=false end)
end
function antiDesyncClosestPlayer(hrp)
    if not hrp then return nil,math.huge end
    local closest,dist=nil,math.huge
    for _,p in pairs(Players:GetPlayers()) do
        if p~=LP and p.Character then
            local tr=p.Character:FindFirstChild("HumanoidRootPart")
            if tr then
                local d=(hrp.Position-tr.Position).Magnitude
                if d<dist then dist=d;closest=p end
            end
        end
    end
    return closest,dist
end
function startAntiDesyncAimbot()
    if antiDesyncConn then return end
    antiDesyncAimbotEnabled=true
    antiDesyncConn=RunService.Heartbeat:Connect(function()
        if not antiDesyncAimbotEnabled then return end
        local char=LP.Character;if not char then return end
        local hum=char:FindFirstChildOfClass("Humanoid")
        local hrp=char:FindFirstChild("HumanoidRootPart")
        if not hum or not hrp then return end
        local target=antiDesyncClosestPlayer(hrp)
        if target and target.Character then
            local tr=target.Character:FindFirstChild("HumanoidRootPart")
            if tr then
                pcall(function() if sethiddenproperty then sethiddenproperty(hrp,"PhysicsRepRootPart",tr) end end)
                local targetPos=tr.Position+Vector3.new(0,0.9,0)
                if (hrp.Position-targetPos).Magnitude>8 then
                    hrp.CFrame=CFrame.new(targetPos)
                end
                pcall(function()
                    local cam=workspace.CurrentCamera
                    if cam then cam.CFrame=CFrame.new(cam.CFrame.Position,tr.Position) end
                end)
                antiDesyncTryHitBat()
            end
        end
    end)
end
function stopAntiDesyncAimbot()
    antiDesyncAimbotEnabled=false
    if antiDesyncConn then antiDesyncConn:Disconnect();antiDesyncConn=nil end
end
function setAntiDesyncAimbot(on)
    antiDesyncAimbotEnabled=on
    if on then startAntiDesyncAimbot() else stopAntiDesyncAimbot() end
    if setAntiDesyncAimbotVisual then setAntiDesyncAimbotVisual(on) end
    if mobBtnRefs and mobBtnRefs.antiDesync then mobBtnRefs.antiDesync(on) end
    pcall(saveConfig)
end

-- BODY LOCK
if bodyLockEnabled==nil then bodyLockEnabled=false end
bodyLockRadius=bodyLockRadius or 60
bodyLockConn=bodyLockConn or nil
setBodyLockVisual=setBodyLockVisual or nil
bodyLockRadiusBox=bodyLockRadiusBox or nil

function getNearestBodyLockTarget()
    local character=LP.Character
    local root=character and character:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local nearest=nil
    local shortest=math.huge
    for _,plr in ipairs(Players:GetPlayers()) do
        if plr~=LP and plr.Character then
            local tr=plr.Character:FindFirstChild("HumanoidRootPart")
            local hum=plr.Character:FindFirstChildOfClass("Humanoid")
            if tr and hum and hum.Health>0 then
                local d=(tr.Position-root.Position).Magnitude
                if d<=bodyLockRadius and d<shortest then
                    shortest=d
                    nearest=plr
                end
            end
        end
    end
    return nearest
end

function startBodyLock()
    if bodyLockConn then return end
    bodyLockEnabled=true
    bodyLockConn=RunService.Heartbeat:Connect(function()
        if not bodyLockEnabled then return end
        local character=LP.Character
        local myRoot=character and character:FindFirstChild("HumanoidRootPart")
        local humanoid=character and character:FindFirstChildOfClass("Humanoid")
        if not myRoot or not humanoid or humanoid.Health<=0 then return end
        local target=getNearestBodyLockTarget()
        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
            local targetPos=target.Character.HumanoidRootPart.Position
            local myPos=myRoot.Position
            local offset=Vector3.new(targetPos.X,myPos.Y,targetPos.Z)-myPos
            if offset.Magnitude>0.1 then
                humanoid.AutoRotate=false
                local lookDir=offset.Unit
                local currentDir=myRoot.CFrame.LookVector
                local cross=currentDir:Cross(lookDir)
                local currentVel=myRoot.AssemblyAngularVelocity
                myRoot.AssemblyAngularVelocity=Vector3.new(currentVel.X,cross.Y*40,currentVel.Z)
            end
        else
            humanoid.AutoRotate=true
        end
    end)
end

function stopBodyLock()
    bodyLockEnabled=false
    if bodyLockConn then bodyLockConn:Disconnect();bodyLockConn=nil end
    local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.AutoRotate=true end
end

function setBodyLock(on)
    bodyLockEnabled=on
    if on then startBodyLock() else stopBodyLock() end
    if setBodyLockVisual then setBodyLockVisual(on) end
    pcall(saveConfig)
end

LP.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    setupSpeedIndicator(char)
    if medusaCounterEnabled then setupMedusa(char) end
    if batCounterEnabled then startBatCounter() end
    if unwalkEnabled then task.wait(0.5);startUnwalk() end
end)
if LP.Character then setupSpeedIndicator(LP.Character) end

-- MOBILE BUTTONS
if mobileButtonsSize==nil then mobileButtonsSize=100 end
if mobileButtonShape==nil then mobileButtonShape="box" end
if mobileDragSmall==nil then mobileDragSmall=false end
if mobileMovingMode==nil then mobileMovingMode=false end
mobBtnRefs=mobBtnRefs or {}
mobLastLiveSave=mobLastLiveSave or 0
mobGuiRef=mobGuiRef or nil
mobBtnSavedContainerPos=mobBtnSavedContainerPos or nil
mobBtnSavedIndPos=mobBtnSavedIndPos or {}
setMobileDragSmallVisual=setMobileDragSmallVisual or nil

-- Forward declarations: mobile buttons are built before the Lagger helpers are declared.
-- Without these, the button handler resolves them as globals and the click does nothing.
local toggleLaggerMode
local applyLaggerSpeedNow

function saveMobileButtonPositions()
    if not mobGuiRef then return end
    local container=mobGuiRef:FindFirstChild("Buttons")
    if not container then return end
    mobBtnSavedContainerPos={xs=container.Position.X.Scale,xo=container.Position.X.Offset,ys=container.Position.Y.Scale,yo=container.Position.Y.Offset}
    mobBtnSavedIndPos={}
    for _,b in ipairs(container:GetChildren()) do
        if b:IsA("Frame") and b:GetAttribute("Idx") then
            mobBtnSavedIndPos[tostring(b:GetAttribute("Idx"))]={xs=b.Position.X.Scale,xo=b.Position.X.Offset,ys=b.Position.Y.Scale,yo=b.Position.Y.Offset}
        end
    end
end

function saveMobileButtonsConfigOnly()
    pcall(saveMobileButtonPositions)
    pcall(function()
        if not (writefile and HS) then return end
        local cfg={}
        pcall(function()
            if isfile and isfile("exeMobile.json") and readfile then
                local old=HS:JSONDecode(readfile("exeMobile.json"))
                if type(old)=="table" then cfg=old end
            end
        end)
        cfg.mobileButtonsSize=mobileButtonsSize
        cfg.mobileButtonShape=mobileButtonShape
        cfg.mobileDragSmall=mobileDragSmall
        cfg.mobileMovingMode=mobileMovingMode
        cfg.mobBtnSavedContainerPos=mobBtnSavedContainerPos
        cfg.mobBtnSavedIndPos=mobBtnSavedIndPos
        cfg.uiScale=uiScale
        writefile("exeMobile.json",HS:JSONEncode(cfg))
    end)
end

function destroyMobileButtons()
    if mobGuiRef then pcall(saveMobileButtonPositions);pcall(function() mobGuiRef:Destroy() end);mobGuiRef=nil end
    for _,n in ipairs({"ExeMobileButtons","WhiteMobileButtons","AdaptMobileButtons"}) do
        local old=game:GetService("CoreGui"):FindFirstChild(n);if old then old:Destroy() end
        local pg=LP:FindFirstChild("PlayerGui");if pg then local o=pg:FindFirstChild(n);if o then o:Destroy() end end
    end
    mobBtnRefs={}
end

function resetMobileButtonPositions()
    if mobGuiRef then pcall(function() mobGuiRef:Destroy() end);mobGuiRef=nil end
    for _,n in ipairs({"ExeMobileButtons","WhiteMobileButtons","AdaptMobileButtons"}) do
        local old=game:GetService("CoreGui"):FindFirstChild(n);if old then old:Destroy() end
        local pg=LP:FindFirstChild("PlayerGui");if pg then local o=pg:FindFirstChild(n);if o then o:Destroy() end end
    end
    mobBtnSavedContainerPos=nil
    mobBtnSavedIndPos={}
    mobileMovingMode=false
    buildMobileButtons()
    pcall(saveConfig);saveMobileButtonsConfigOnly()
    task.delay(0.2,function() pcall(saveConfig);saveMobileButtonsConfigOnly() end)
end

task.spawn(function()
    while task.wait(0.5) do
        pcall(function()
            saveMobileButtonPositions()
            saveConfig()
            saveMobileButtonsConfigOnly()
        end)
    end
end)

function buildMobileButtons()
    destroyMobileButtons()
    local MB_SIZE=math.floor(56*(mobileButtonsSize or 100)/100)
    local MB_GAP=8
    local COLS=2
    local ROWS=5
    local totalW=COLS*MB_SIZE+(COLS-1)*MB_GAP
    local totalH=ROWS*MB_SIZE+(ROWS-1)*MB_GAP
    local WHITE=Color3.fromRGB(255,255,255)
    local ZEY_RED=Color3.fromRGB(255,0,0)
    local ZEY_BLACK=Color3.fromRGB(150,0,0)
    local BG=ZEY_BLACK
    local OFF=Color3.fromRGB(190,0,0)
    local DIM=Color3.fromRGB(255,80,80)
    local W=Color3.fromRGB(255,255,255)
    local ON_BG=Color3.fromRGB(255,0,0)
    local defs={
        {top="DROP",bot="BRAINROT",key="drop",oneShot=true,layout="stacked"},
        {top="AUTO",bot="LEFT",key="autoLeft",layout="sideBySide"},
        {top="AUTO",bot="RIGHT",key="autoRight",layout="sideBySide"},
        {top="BAT",bot="AIMBOT",key="autoBat",layout="stacked"},

        {top="TP",bot="DOWN",key="tpDown",oneShot=true,layout="sideBySide"},
        {top="CARRY",bot="SPEED",key="carrySpeed",layout="stacked"},
        {top="LAGGER",bot="MODE",key="lagger",layout="stacked"},
        {top="AIMBOT 2",bot="(ANTI BAT BYPASS)",key="aimbot2",layout="stacked"},
        {top="ANTI DESYNC",bot="AIMBOT",key="antiDesync",layout="stacked"},
    }
    local function getCorner()
        if mobileButtonShape=="circle" then return UDim.new(1,0)
        elseif mobileButtonShape=="straight" then return UDim.new(0,0)
        else return UDim.new(0,12) end
    end
    local g=Instance.new("ScreenGui");g.Name="ZeyHubb.vs";g.ResetOnSpawn=false;g.DisplayOrder=20;g.IgnoreGuiInset=true
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(g) end end)
    if not pcall(function() g.Parent=game:GetService("CoreGui") end) then g.Parent=LP:WaitForChild("PlayerGui") end
    mobGuiRef=g
    local container=Instance.new("Frame",g);container.Name="Buttons";container.Size=UDim2.new(0,totalW,0,totalH);container.Position=UDim2.new(1,-(totalW+10),0.5,-totalH/2);container.BackgroundTransparency=1;container.BorderSizePixel=0;container.Active=false
    if mobBtnSavedContainerPos then container.Position=UDim2.new(mobBtnSavedContainerPos.xs,mobBtnSavedContainerPos.xo,mobBtnSavedContainerPos.ys,mobBtnSavedContainerPos.yo) end

    -- TANGGALIN YUNG GROUP DRAGGING - para hindi magalaw lahat

    for i,def in ipairs(defs) do
        local col=(i-1)%COLS;local row=math.floor((i-1)/COLS)
        local b=Instance.new("Frame",container);b:SetAttribute("Idx",i);b.Size=UDim2.new(0,MB_SIZE,0,MB_SIZE);b.Position=UDim2.new(0,col*(MB_SIZE+MB_GAP),0,row*(MB_SIZE+MB_GAP));b.BackgroundColor3=OFF;b.BorderSizePixel=0;b.ClipsDescendants=true;b.Active=false
        if mobBtnSavedIndPos and mobBtnSavedIndPos[tostring(i)] then local sp=mobBtnSavedIndPos[tostring(i)];b.Position=UDim2.new(sp.xs,sp.xo,sp.ys,sp.yo) end
        Instance.new("UICorner",b).CornerRadius=getCorner()

        -- TINANGGAL NA ANG btnBg (LOGO)
        -- local btnBg=Instance.new("ImageLabel",b) ... (REMOVED)

        local st=Instance.new("UIStroke",b);st.Color=Color3.fromRGB(255,0,0);st.Thickness=1.4;st.Transparency=0
        local top=Instance.new("TextLabel",b);top.BackgroundTransparency=1;top.Text=def.top;top.TextColor3=W;top.Font=Enum.Font.GothamBlack;top.TextSize=math.max(8,math.floor(11*mobileButtonsSize/100));top.TextStrokeTransparency=0;top.TextStrokeColor3=Color3.fromRGB(90,0,0);top.ZIndex=3
        local bot=Instance.new("TextLabel",b);bot.BackgroundTransparency=1;bot.Text=def.bot;bot.TextColor3=W;bot.Font=Enum.Font.GothamBlack;bot.TextSize=math.max(7,math.floor(9*mobileButtonsSize/100));bot.TextStrokeTransparency=0;bot.TextStrokeColor3=Color3.fromRGB(90,0,0);bot.ZIndex=3
        if def.key=="aimbot2" then bot.TextScaled=true;bot.TextSize=7 end
        if def.layout=="sideBySide" then
            top.Size=UDim2.new(0.48,0,1,0);top.Position=UDim2.new(0.02,0,0,0);top.TextXAlignment=Enum.TextXAlignment.Center
            bot.Size=UDim2.new(0.48,0,1,0);bot.Position=UDim2.new(0.5,0,0,0);bot.TextXAlignment=Enum.TextXAlignment.Center
        else
            top.Size=UDim2.new(1,-4,0,20);top.Position=UDim2.new(0,2,0.5,-14);top.TextXAlignment=Enum.TextXAlignment.Center
            bot.Size=UDim2.new(1,-4,0,16);bot.Position=UDim2.new(0,2,0.5,2);bot.TextXAlignment=Enum.TextXAlignment.Center
        end
        local on=false
        local function setOn(state)
            on=state
            b.BackgroundColor3=state and ON_BG or OFF
            st.Color=state and WHITE or Color3.fromRGB(255,0,0)
            st.Thickness=state and 2.5 or 1.4
            st.Transparency=state and 0.1 or 0
            top.TextColor3=W
            bot.TextColor3=W
        end
        mobBtnRefs[def.key]=setOn
        if def.key=="autoPlay" then setOn(autoPlayEnabled)
        elseif def.key=="autoBat" then setOn(autoBatEnabled)
        elseif def.key=="carrySpeed" then setOn(speedMode)
        elseif def.key=="lagger" then setOn(laggerToggled)
        elseif def.key=="aimbot2" then setOn(aimbot2Enabled)
        elseif def.key=="antiDesync" then setOn(antiDesyncAimbotEnabled) end
        local hit=Instance.new("TextButton",b)
        hit.Name="Hitbox";hit.Size=UDim2.new(1,0,1,0);hit.Position=UDim2.new(0,0,0,0);hit.BackgroundTransparency=1;hit.Text="";hit.ZIndex=20;hit.AutoButtonColor=false

        -- INDIVIDUAL DRAGGING - ISA-ISA LANG
        local dragging=false
        local dragStart=nil
        local startPos=nil
        local moved=false

        hit.InputBegan:Connect(function(input)
            if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
                if not mobileDragSmall and not mobileMovingMode then return end
                dragging=true
                moved=false
                dragStart=input.Position
                startPos=b.Position
                input.Changed:Connect(function()
                    if input.UserInputState==Enum.UserInputState.End then
                        dragging=false
                    end
                end)
            end
        end)

        hit.InputChanged:Connect(function(input)
            if not dragging then return end
            if input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch then
                local d=input.Position-dragStart
                if math.abs(d.X)>5 or math.abs(d.Y)>5 then moved=true end
                if moved then
                    b.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y)
                    mobBtnSavedIndPos[tostring(i)]={xs=b.Position.X.Scale,xo=b.Position.X.Offset,ys=b.Position.Y.Scale,yo=b.Position.Y.Offset}
                    saveMobileButtonsConfigOnly()
                end
            end
        end)

        -- Reliable Lagger Mode activation on both PC and mobile.
        -- Some mobile executors do not fire Activated reliably, while others
        -- can fire both Activated and InputEnded. Use one shared handler with
        -- a short debounce so the button always toggles exactly once.
        local laggerClickBusy = false
        local function activateLaggerButton()
            if mobileMovingMode or moved or laggerClickBusy then return end
            laggerClickBusy = true

            toggleLaggerMode()
            setOn(laggerToggled)
            if mobBtnRefs.carrySpeed then mobBtnRefs.carrySpeed(speedMode) end
            if mobBtnRefs.lagger then mobBtnRefs.lagger(laggerToggled) end
            saveConfig()
            saveMobileButtonsConfigOnly()

            task.delay(0.15, function()
                laggerClickBusy = false
            end)
        end

        if def.key=="lagger" then
            hit.Active = true
            hit.Activated:Connect(activateLaggerButton)
        end

        hit.InputEnded:Connect(function(input)
            if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
                if not moved and not mobileMovingMode then
                    if def.key=="drop" then
                        -- PALITAN: runDropKeybindBurst -> runJumpDrop
                        runJumpDrop()
                        setOn(true)
                        task.delay(0.45,function() setOn(false) end)

                                        elseif def.key=="tpDown" then
                        runTPDown()

                    elseif def.key=="autoLeft" then
                        if autoLeftEnabled then
                            stopAutoLeft()
                            setOn(false)
                        else
                            queueAutoLeftStart()
                            setOn(true)
                        end
                        saveConfig();saveMobileButtonsConfigOnly()
                    elseif def.key=="autoRight" then
                        if autoRightEnabled then
                            stopAutoRight()
                            setOn(false)
                        else
                            queueAutoRightStart()
                            setOn(true)
                        end
                        saveConfig();saveMobileButtonsConfigOnly()
                    elseif def.key=="autoBat" then if autoBatEnabled then autoBatEnabled=false;disableAutoBat();setOn(false);if autoBatSetVisual then autoBatSetVisual(false) end else queueAutoBatStart();setOn(autoBatEnabled);if autoBatSetVisual then autoBatSetVisual(autoBatEnabled) end;if mobBtnRefs.autoPlay then mobBtnRefs.autoPlay(autoPlayEnabled) end end;saveConfig();saveMobileButtonsConfigOnly()
                    elseif def.key=="carrySpeed" then
                            if laggerToggled then laggerToggled=false;laggerPhase=0;speedMode=true else speedMode=not speedMode end
                            if modeValLbl then modeValLbl.Text=laggerToggled and (laggerPhase==2 and "LAGGER CARRY" or "LAGGER NORMAL") or (speedMode and "CARRY" or "NORMAL") end
                            setOn(speedMode);if mobBtnRefs.lagger then mobBtnRefs.lagger(laggerToggled) end;saveConfig();saveMobileButtonsConfigOnly()
                    elseif def.key=="lagger" then
                            -- Fallback for executors where Activated does not fire.
                            activateLaggerButton()
                    elseif def.key=="aimbot2" then setAimbot2(not aimbot2Enabled);setOn(aimbot2Enabled);saveConfig();saveMobileButtonsConfigOnly()
                    elseif def.key=="antiDesync" then setAntiDesyncAimbot(not antiDesyncAimbotEnabled);setOn(antiDesyncAimbotEnabled);saveConfig();saveMobileButtonsConfigOnly()
                    end
                end
                dragging=false
                moved=false
            end
        end)
    end
end

function saveConfig()
    pcall(saveMobileButtonPositions)
    local function ks(e) return {kb=e.kb and e.kb.Name or nil} end
    local function ps(o) return o and {xs=o.Position.X.Scale,xo=o.Position.X.Offset,ys=o.Position.Y.Scale,yo=o.Position.Y.Offset} or nil end
    local cfg={
        normalSpeed=NS,carrySpeed=CS,
        dropBrainrotKey=ks(KB.DropBrainrot),autoPlayKey=ks(KB.AutoPlay),
        autoBatKey=ks(KB.AutoBat),laggerToggleKey=ks(KB.LaggerToggle),tpFloorKey=ks(KB.TPFloor),instaResetKey=ks(KB.InstaReset),guiHideKey=ks(KB.GuiHide),
        speedToggleKey=ks(KB.SpeedToggle),aimbot2Key=ks(KB.Aimbot2),antiDesyncAimbotKey=ks(KB.AntiDesyncAimbot),laggerPanelKey=exeLaggerPanelKey and exeLaggerPanelKey.Name or nil,
        grabRadius=Steal.StealRadius,stealDuration=Steal.StealDuration,
        antiRagdoll=antiRagdollEnabled,autoStealEnabled=Steal.AutoStealEnabled,
        infiniteJump=infJumpEnabled,medusaCounter=medusaCounterEnabled,
        batCounter=batCounterEnabled,bodyLockEnabled=bodyLockEnabled,bodyLockRadius=bodyLockRadius,
        carryMode=speedMode,laggerMode=laggerToggled,laggerCarryMode=laggerPhase==2,laggerSpeed=LAGGER_SPEED,laggerCarrySpeed=LAGGER_CARRY_SPEED,
        autoBat=autoBatEnabled,autoSwing=autoSwingEnabled,autoBatSpeed=AUTO_BAT_SPEED,aimbot2=aimbot2Enabled,antiDesyncAimbot=antiDesyncAimbotEnabled,
        unwalkEnabled=unwalkEnabled,
        antiLag=antiLagEnabled,stretchRez=stretchRezEnabled,fpsBoostEnabled=fpsBoostEnabled,
        autoSwitchSpeed=autoSwitchSpeedEnabled,autoTurnOffSpeed=autoTurnOffSpeedEnabled,autoSwitchLaggerSpeed=autoSwitchLaggerSpeedEnabled,
        fovEnabled=fovEnabled,fovValue=fovValue,
        tryhardAnimEnabled=(zeyFRHubAnimEnabled==true),
        uiScale=uiScale,uiLocked=uiLocked,skipIntro=(_G.FH2ONTOP_NO_INTRO==true),
        mobileButtonsSize=mobileButtonsSize,mobileButtonShape=mobileButtonShape,mobileDragSmall=mobileDragSmall,mobileMovingMode=mobileMovingMode,
        mobBtnSavedContainerPos=mobBtnSavedContainerPos,mobBtnSavedIndPos=mobBtnSavedIndPos,
        guiPos=ps(exeMainFrame),miniPos=ps(exeMiniButton),grabBarPos=ps(exeGrabBar)
    }
    if writefile then pcall(function() writefile("exeMobile.json",HS:JSONEncode(cfg)) end) end
end

task.spawn(function() while task.wait(1) do pcall(saveConfig) end end)
pcall(function() game:BindToClose(function() pcall(saveConfig) end) end)
pcall(function() LP.AncestryChanged:Connect(function(_,parent) if not parent then pcall(saveConfig) end end) end)

local setInstaGrab,setInfJumpVisual,setAntiRagVisual,setMedusaVisual
local setUnwalkVisual,setAntiLagVisual,setAutoSwingVisual
local normalBox,carryBox,laggerBox,laggerCarryBox,radInput,durationBox,uiScaleBox
local function refreshSpeedModeLabel()
    if modeValLbl then modeValLbl.Text=laggerToggled and (laggerPhase==2 and "LAGGER CARRY" or "LAGGER NORMAL") or (speedMode and "CARRY" or "NORMAL") end
end

local function toggleCarryMode()
    if laggerToggled then
        laggerToggled=false
        laggerPhase=0
        speedMode=true
    else
        speedMode=not speedMode
    end
    refreshSpeedModeLabel()
end

toggleLaggerMode = function()
    if not laggerToggled then
        speedMode=false
        laggerToggled=true
        laggerPhase=1
    elseif laggerPhase==1 then
        speedMode=false
        laggerToggled=true
        laggerPhase=2
    else
        speedMode=false
        laggerToggled=false
        laggerPhase=0
    end
    refreshSpeedModeLabel()
    if laggerToggled then applyLaggerSpeedNow() end
    if mobBtnRefs and mobBtnRefs.lagger then mobBtnRefs.lagger(laggerToggled) end
    if mobBtnRefs and mobBtnRefs.carrySpeed then mobBtnRefs.carrySpeed(speedMode) end
end

local function setModeNormal()
    speedMode=false;laggerToggled=false;laggerPhase=0;refreshSpeedModeLabel()
    if mobBtnRefs and mobBtnRefs.carrySpeed then mobBtnRefs.carrySpeed(false) end
    if mobBtnRefs and mobBtnRefs.lagger then mobBtnRefs.lagger(false) end
end
local function setModeCarry()
    speedMode=true;laggerToggled=false;laggerPhase=0;refreshSpeedModeLabel()
    if mobBtnRefs and mobBtnRefs.carrySpeed then mobBtnRefs.carrySpeed(true) end
    if mobBtnRefs and mobBtnRefs.lagger then mobBtnRefs.lagger(false) end
end

applyLaggerSpeedNow = function()
    local char=LP.Character
    if not char then return end
    local hum=char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local speed=(laggerPhase==2) and LAGGER_CARRY_SPEED or LAGGER_SPEED
    if type(speed)=="number" and speed>0 then
        hum.WalkSpeed=speed
        local hrp=char:FindFirstChild("HumanoidRootPart")
        if hrp then
            local md=hum.MoveDirection
            local lv=hrp.AssemblyLinearVelocity
            if md.Magnitude>0.01 then
                hrp.AssemblyLinearVelocity=Vector3.new(md.X*speed,lv.Y,md.Z*speed)
            end
        end
    end
end

local function setLaggerNormalMode()
    speedMode=false
    laggerToggled=true
    laggerPhase=1
    refreshSpeedModeLabel()
    applyLaggerSpeedNow()
    if mobBtnRefs and mobBtnRefs.carrySpeed then mobBtnRefs.carrySpeed(false) end
    if mobBtnRefs and mobBtnRefs.lagger then mobBtnRefs.lagger(true) end
end

local function setLaggerCarryMode()
    speedMode=false
    laggerToggled=true
    laggerPhase=2
    refreshSpeedModeLabel()
    applyLaggerSpeedNow()
    if mobBtnRefs and mobBtnRefs.carrySpeed then mobBtnRefs.carrySpeed(false) end
    if mobBtnRefs and mobBtnRefs.lagger then mobBtnRefs.lagger(true) end
end

local function stopAutoSwitchSpeed()
    if autoSwitchSpeedConn then autoSwitchSpeedConn:Disconnect();autoSwitchSpeedConn=nil end
end

local function startAutoSwitchSpeed()
    if autoSwitchSpeedConn then return end
    autoSwitchSpeedConn=RunService.Heartbeat:Connect(function()
        if not autoSwitchSpeedEnabled then stopAutoSwitchSpeed();return end
        local char=LP.Character;if not char then return end
        local hum=char:FindFirstChildOfClass("Humanoid");if not hum then return end
        local ws=hum.WalkSpeed or 16
        if ws<=AUTO_SWITCH_THRESHOLD and not speedMode then
            setModeCarry()
        end
    end)
end

local function buildGui()
    local BG    = Color3.fromRGB(150,0,0)
    local BG2   = Color3.fromRGB(190,0,0)
    local CARD  = Color3.fromRGB(14,14,18)
    local HOV   = Color3.fromRGB(240,0,0)
    local WHITE = Color3.fromRGB(255,255,255)
    local WHITEDIM= Color3.fromRGB(200,200,200)
    local STROKE= Color3.fromRGB(255,0,0)
    local W     = Color3.fromRGB(255,255,255)
    local DIM   = Color3.fromRGB(180,180,180)
    local INP   = Color3.fromRGB(190,0,0)
    local OFF   = Color3.fromRGB(120,0,0)
    local old=game:GetService("CoreGui"):FindFirstChild("CursedHub") or game:GetService("CoreGui"):FindFirstChild(".exe");if old then old:Destroy() end
    local pg=LP:FindFirstChild("PlayerGui");if pg then local o=pg:FindFirstChild("CursedHub") or pg:FindFirstChild(".exe");if o then o:Destroy() end end
    local gui=Instance.new("ScreenGui")
    gui.Name="ZeyHubb.vs";gui.ResetOnSpawn=false;gui.DisplayOrder=10;gui.IgnoreGuiInset=true
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
    if not pcall(function() gui.Parent=game:GetService("CoreGui") end) then gui.Parent=LP:WaitForChild("PlayerGui") end
    -- Premium red/black shell
    local shadow=Instance.new("Frame",gui)
    shadow.Size=UDim2.new(0,348,0,498);shadow.Position=UDim2.new(0.5,-174,0.5,-241);exeShadowFrame=shadow
    shadow.BackgroundColor3=Color3.fromRGB(0,0,0);shadow.BackgroundTransparency=1;shadow.BorderSizePixel=0;shadow.ZIndex=0;shadow.Visible=false
    Instance.new("UICorner",shadow).CornerRadius=UDim.new(0,18)

    local main=Instance.new("Frame",gui)
    main.Size=UDim2.new(0,340,0,490);main.Position=UDim2.new(0.5,-170,0.5,-245);exeMainFrame=main
    main.BackgroundColor3=Color3.fromRGB(10,10,13);main.BackgroundTransparency=0;main.BorderSizePixel=0;main.ClipsDescendants=false;main.ZIndex=1
    Instance.new("UICorner",main).CornerRadius=UDim.new(0,16)
    local mainStroke=Instance.new("UIStroke",main);mainStroke.Color=Color3.fromRGB(255,35,45);mainStroke.Thickness=1.6;mainStroke.Transparency=0.03
    local mainGrad=Instance.new("UIGradient",main)
    mainGrad.Color=ColorSequence.new({
        ColorSequenceKeypoint.new(0,Color3.fromRGB(34,7,12)),
        ColorSequenceKeypoint.new(0.18,Color3.fromRGB(18,8,12)),
        ColorSequenceKeypoint.new(0.52,Color3.fromRGB(9,9,13)),
        ColorSequenceKeypoint.new(0.82,Color3.fromRGB(7,7,10)),
        ColorSequenceKeypoint.new(1,Color3.fromRGB(3,3,6))
    })
    mainGrad.Rotation=90

    -- FH2ONTOP BACKGROUND INSIDE THE UI
    local fhBg=Instance.new("Frame",main)
    fhBg.Name="FH2ONTOP_Background"
    fhBg.Size=UDim2.new(1,0,1,0)
    fhBg.Position=UDim2.new(0,0,0,0)
    fhBg.BackgroundColor3=Color3.fromRGB(150,0,0)
    fhBg.BackgroundTransparency=0.18
    fhBg.BorderSizePixel=0
    fhBg.ZIndex=1
    fhBg.Active=false
    Instance.new("UICorner",fhBg).CornerRadius=UDim.new(0,16)

    local fhText=Instance.new("TextLabel",fhBg)
    fhText.Name="FH2ONTOP_Text"
    fhText.Size=UDim2.new(1,0,1,0)
    fhText.Position=UDim2.new(0,0,0,0)
    fhText.BackgroundTransparency=1
    fhText.Text="FH2ONTOP."
    fhText.TextColor3=Color3.fromRGB(255,45,45)
    fhText.TextTransparency=0
    fhText.Font=Enum.Font.GothamBlack
    fhText.TextScaled=true
    fhText.TextWrapped=true
    fhText.TextXAlignment=Enum.TextXAlignment.Center
    fhText.TextYAlignment=Enum.TextYAlignment.Center
    fhText.Rotation=-18
    fhText.ZIndex=1
    fhText.Active=false
    local fhStroke=Instance.new("UIStroke",fhText)
    fhStroke.Color=Color3.fromRGB(255,0,0)
    fhStroke.Thickness=5
    fhStroke.Transparency=0


    -- TINANGGAL NA ANG menuBg (LOGO)
    -- local menuBg=Instance.new("ImageLabel",main) ... (REMOVED)

    local scaleObj=Instance.new("UIScale",main);scaleObj.Scale=0.75

    local function drag(f,lockable)
        local dn,ds,sp,di=false
        f.InputBegan:Connect(function(i)
            if lockable and uiLocked then return end
            if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
                dn=true;ds=i.Position;sp=f.Position
                i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then dn=false;pcall(saveConfig) end end)
            end
        end)
        f.InputChanged:Connect(function(i)
            if i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch then di=i end
        end)
        UIS.InputChanged:Connect(function(i)
            if lockable and uiLocked then dn=false;return end
            if i==di and dn then
                local nX=sp.X.Offset+(i.Position.X-ds.X)
                local nY=sp.Y.Offset+(i.Position.Y-ds.Y)
                f.Position=UDim2.new(sp.X.Scale,nX,sp.Y.Scale,nY)
            end
        end)
    end
    local function syncShadow() end
    drag(main,true)
    local hdr=Instance.new("Frame",main)
    hdr.Size=UDim2.new(1,0,0,60);hdr.BackgroundColor3=Color3.fromRGB(8,8,11);hdr.BackgroundTransparency=0.02;hdr.BorderSizePixel=0;hdr.ZIndex=2
    Instance.new("UICorner",hdr).CornerRadius=UDim.new(0,16)
    local ttl=Instance.new("TextLabel",hdr)
    ttl.Size=UDim2.new(0,190,0,30);ttl.Position=UDim2.new(0,54,0,7)
    ttl.BackgroundTransparency=1;ttl.Text="ZeyHubb.vs";ttl.ZIndex=4
    ttl.TextColor3=WHITE;ttl.Font=Enum.Font.GothamBlack;ttl.TextSize=19
    ttl.TextXAlignment=Enum.TextXAlignment.Left
    local sub=Instance.new("TextLabel",hdr)
    sub.Size=UDim2.new(0,210,0,16);sub.Position=UDim2.new(0,55,0,34)
    sub.BackgroundTransparency=1;sub.Text="RED EDITION  â€¢  FH2ONTOP";sub.ZIndex=4
    sub.TextColor3=Color3.fromRGB(170,170,182);sub.Font=Enum.Font.GothamMedium;sub.TextSize=8
    sub.TextXAlignment=Enum.TextXAlignment.Left
    local accent=Instance.new("Frame",hdr)
    accent.Size=UDim2.new(0,92,0,3);accent.Position=UDim2.new(0,16,1,-3);accent.BackgroundColor3=Color3.fromRGB(255,35,45);accent.BorderSizePixel=0;accent.ZIndex=5
    Instance.new("UICorner",accent).CornerRadius=UDim.new(1,0)

    -- Premium logo badge + live indicator
    local logo=Instance.new("Frame",hdr)
    logo.Size=UDim2.new(0,30,0,30);logo.Position=UDim2.new(0,16,0,10)
    logo.BackgroundColor3=Color3.fromRGB(220,0,20);logo.BorderSizePixel=0;logo.ZIndex=5
    Instance.new("UICorner",logo).CornerRadius=UDim.new(1,0)
    local logoStroke=Instance.new("UIStroke",logo);logoStroke.Color=Color3.fromRGB(255,100,110);logoStroke.Thickness=1.2
    local logoText=Instance.new("TextLabel",logo);logoText.Size=UDim2.new(1,0,1,0);logoText.BackgroundTransparency=1;logoText.Text="Z"
    logoText.TextColor3=WHITE;logoText.Font=Enum.Font.GothamBlack;logoText.TextSize=17;logoText.ZIndex=6
    local live=Instance.new("Frame",hdr)
    live.Size=UDim2.new(0,7,0,7);live.Position=UDim2.new(1,-49,0,12);live.BackgroundColor3=Color3.fromRGB(255,45,55);live.BorderSizePixel=0;live.ZIndex=6
    Instance.new("UICorner",live).CornerRadius=UDim.new(1,0)
    local liveStroke=Instance.new("UIStroke",live);liveStroke.Color=Color3.fromRGB(255,130,140);liveStroke.Thickness=1

    -- FH2ONTOP sparkle effects (UI)
    local function addFH2Sparkles(parent, positions, z)
        for idx,pos in ipairs(positions) do
            local s=Instance.new("TextLabel",parent)
            s.Name="FH2Sparkle_"..idx
            s.Size=UDim2.new(0,92,0,18)
            s.Position=pos
            s.BackgroundTransparency=1
            s.Text="âœ¦ FH2ONTOP"
            s.TextColor3=Color3.fromRGB(255,35,45)
            s.TextStrokeColor3=Color3.fromRGB(90,0,0)
            s.TextStrokeTransparency=0.35
            s.Font=Enum.Font.GothamBlack
            s.TextSize=9
            s.TextXAlignment=Enum.TextXAlignment.Center
            s.ZIndex=z or 15
            s.TextTransparency=1
            task.spawn(function()
                task.wait((idx-1)*0.7)
                while s and s.Parent do
                    TS:Create(s,TweenInfo.new(0.65,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{TextTransparency=0.05,TextStrokeTransparency=0.05}):Play()
                    task.wait(0.85)
                    TS:Create(s,TweenInfo.new(0.75,Enum.EasingStyle.Sine,Enum.EasingDirection.In),{TextTransparency=1,TextStrokeTransparency=1}):Play()
                    task.wait(1.0)
                end
            end)
        end
    end
    addFH2Sparkles(main,{
        UDim2.new(1,-104,0,70),
        UDim2.new(0,7,0,184),
        UDim2.new(1,-104,0,302),
        UDim2.new(0,7,0,410)
    },15)

    -- Bottom Navigation Bar
    local bottomNav=Instance.new("Frame",main)
    bottomNav.Size=UDim2.new(1,-20,0,50);bottomNav.Position=UDim2.new(0,10,1,-60);bottomNav.BackgroundColor3=Color3.fromRGB(7,7,10);bottomNav.BorderSizePixel=0;bottomNav.ZIndex=10
    Instance.new("UICorner",bottomNav).CornerRadius=UDim.new(0,12)
    local navStroke=Instance.new("UIStroke",bottomNav);navStroke.Color=Color3.fromRGB(55,18,24);navStroke.Thickness=1.2
    local navGrad=Instance.new("UIGradient",bottomNav);navGrad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(20,6,10)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(8,8,12)),ColorSequenceKeypoint.new(1,Color3.fromRGB(18,5,9))});navGrad.Rotation=0

    local pages,tabButtons={},{}
    local function selectPage(id)
        for name,page in pairs(pages) do page.Visible=(name==id) end
        for name,btn in pairs(tabButtons) do
            local active=name==id
            TS:Create(btn,TweenInfo.new(0.12),{BackgroundColor3=active and Color3.fromRGB(170,0,0) or Color3.fromRGB(18,18,22),TextColor3=active and WHITE or DIM}):Play()
        end
    end

    local tabs={
        {"menu","MENU"},
        {"lock","LOCK"},
        {"aimbot","AIMBOT"},
        {"keys","KEYBINDS"},
        {"config","CONFIG"}
    }

    for i,t in ipairs(tabs) do
        local btn=Instance.new("TextButton",bottomNav)
        btn.Size=UDim2.new(0,61,0,36);btn.Position=UDim2.new(0,5+(i-1)*65,0.5,-18)
        btn.BackgroundColor3=Color3.fromRGB(18,18,22);btn.BackgroundTransparency=0;btn.BorderSizePixel=0;btn.Text=t[2];btn.TextColor3=DIM
        btn.Font=Enum.Font.GothamBlack;btn.TextSize=8;btn.ZIndex=11;btn.AutoButtonColor=false
        Instance.new("UICorner",btn).CornerRadius=UDim.new(0,8)
        local tabStroke=Instance.new("UIStroke",btn);tabStroke.Color=Color3.fromRGB(52,52,60);tabStroke.Thickness=1
        tabButtons[t[1]]=btn
        btn.MouseEnter:Connect(function() if not pages[t[1]].Visible then TS:Create(btn,TweenInfo.new(0.08),{BackgroundColor3=Color3.fromRGB(220,0,0),TextColor3=WHITE}):Play() end end)
        btn.MouseLeave:Connect(function() if not pages[t[1]].Visible then TS:Create(btn,TweenInfo.new(0.08),{BackgroundColor3=Color3.fromRGB(18,18,22),TextColor3=DIM}):Play() end end)
        btn.Activated:Connect(function() selectPage(t[1]) end)
    end

    -- Mini button
    local miniBtn=Instance.new("TextButton",gui)
    miniBtn.Size=UDim2.new(0,108,0,28);miniBtn.Position=UDim2.new(0,26,0,26);exeMiniButton=miniBtn
    miniBtn.BackgroundColor3=Color3.fromRGB(180,0,0);miniBtn.BorderSizePixel=0
    miniBtn.Text="ZeyHubb.vs";miniBtn.TextColor3=WHITE;miniBtn.Font=Enum.Font.GothamBold;miniBtn.TextSize=11
    miniBtn.ZIndex=20;miniBtn.Visible=false
    Instance.new("UICorner",miniBtn).CornerRadius=UDim.new(0,8)
    local miniStroke=Instance.new("UIStroke",miniBtn);miniStroke.Color=STROKE;miniStroke.Thickness=1.2
    drag(miniBtn,false)
    miniBtn.MouseEnter:Connect(function() TS:Create(miniBtn,TweenInfo.new(0.1),{BackgroundColor3=Color3.fromRGB(255,0,0)}):Play() end)
    miniBtn.MouseLeave:Connect(function() TS:Create(miniBtn,TweenInfo.new(0.1),{BackgroundColor3=Color3.fromRGB(180,0,0)}):Play() end)
    local function showGui()
        main.Visible=true
        if shadow then shadow.Visible=true end
        miniBtn.Visible=false
    end
    local function hideGui()
        main.Visible=false
        if shadow then shadow.Visible=false end
        miniBtn.Visible=true
    end

    -- Close button sa header
    local closeBtn=Instance.new("TextButton",hdr)
    closeBtn.Size=UDim2.new(0,28,0,28);closeBtn.Position=UDim2.new(1,-34,0.5,-14)
    closeBtn.BackgroundColor3=Color3.fromRGB(180,0,0);closeBtn.BackgroundTransparency=1;closeBtn.BorderSizePixel=0;closeBtn.ZIndex=4
    closeBtn.Text="-";closeBtn.TextColor3=WHITEDIM;closeBtn.Font=Enum.Font.GothamBold;closeBtn.TextSize=22
    Instance.new("UICorner",closeBtn).CornerRadius=UDim.new(0,6)
    closeBtn.MouseEnter:Connect(function() TS:Create(closeBtn,TweenInfo.new(0.1),{BackgroundColor3=Color3.fromRGB(32,32,40),TextColor3=WHITEDIM}):Play() end)
    closeBtn.MouseLeave:Connect(function() TS:Create(closeBtn,TweenInfo.new(0.1),{BackgroundColor3=Color3.fromRGB(180,0,0),TextColor3=WHITEDIM}):Play() end)
    closeBtn.MouseButton1Click:Connect(hideGui)
    miniBtn.MouseButton1Click:Connect(showGui)

    local function mkPage(id)
        local sf=Instance.new("ScrollingFrame",main)
        sf.Size=UDim2.new(1,0,1,-112);sf.Position=UDim2.new(0,0,0,58)
        sf.BackgroundTransparency=1;sf.BorderSizePixel=0;sf.ClipsDescendants=true;sf.Visible=false;sf.ZIndex=2
        sf.ScrollBarThickness=2;sf.ScrollBarImageColor3=Color3.fromRGB(235,35,45);sf.ScrollBarImageTransparency=0.15
        sf.CanvasSize=UDim2.new(0,0,0,0);sf.AutomaticCanvasSize=Enum.AutomaticSize.Y
        local ll=Instance.new("UIListLayout",sf);ll.SortOrder=Enum.SortOrder.LayoutOrder;ll.Padding=UDim.new(0,2)
        local pad=Instance.new("UIPadding",sf)
        pad.PaddingLeft=UDim.new(0,7);pad.PaddingRight=UDim.new(0,7)
        pad.PaddingTop=UDim.new(0,7);pad.PaddingBottom=UDim.new(0,7)
        pages[id]=sf
        return sf
    end

    local menuPage,lockPage,aimbotPage,keysPage,configPage=mkPage("menu"),mkPage("lock"),mkPage("aimbot"),mkPage("keys"),mkPage("config")
    local loByPage={}
    local function LO(page) loByPage[page]=(loByPage[page] or 0)+1;return loByPage[page] end
    local function mkSect(page,txt)
        local f=Instance.new("Frame",page);f.Size=UDim2.new(1,0,0,25);f.BackgroundTransparency=1;f.BorderSizePixel=0;f.LayoutOrder=LO(page);f.ZIndex=3
        local l=Instance.new("TextLabel",f);l.Size=UDim2.new(1,-8,1,0);l.Position=UDim2.new(0,8,0,0)
        l.BackgroundTransparency=1;l.Text=txt:upper();l.TextColor3=Color3.fromRGB(255,70,80);l.ZIndex=4
        l.Font=Enum.Font.GothamBlack;l.TextSize=9;l.TextXAlignment=Enum.TextXAlignment.Left
        l.TextStrokeTransparency=0.85;l.TextStrokeColor3=Color3.fromRGB(90,0,0)
    end
    local function mkRow(page,h)
        local f=Instance.new("Frame",page);f.Size=UDim2.new(1,0,0,h or 32)
        f.BackgroundColor3=Color3.fromRGB(12,12,17);f.BackgroundTransparency=0.16;f.BorderSizePixel=0;f.LayoutOrder=LO(page);f.ZIndex=3
        Instance.new("UICorner",f).CornerRadius=UDim.new(0,9)
        local rowStroke=Instance.new("UIStroke",f);rowStroke.Color=Color3.fromRGB(48,30,35);rowStroke.Thickness=0.8;rowStroke.Transparency=0.1
        f.MouseEnter:Connect(function() TS:Create(f,TweenInfo.new(0.12),{BackgroundColor3=Color3.fromRGB(70,10,18),BackgroundTransparency=0.08}):Play() end)
        f.MouseLeave:Connect(function() TS:Create(f,TweenInfo.new(0.12),{BackgroundColor3=Color3.fromRGB(12,12,17),BackgroundTransparency=0.16}):Play() end)
        return f
    end
    local function mkLabel(row,txt)
        local l=Instance.new("TextLabel",row);l.Size=UDim2.new(0.62,0,1,0);l.Position=UDim2.new(0,9,0,0)
        l.BackgroundTransparency=1;l.Text=txt:upper();l.TextColor3=W;l.ZIndex=4
        l.Font=Enum.Font.GothamBlack;l.TextSize=10;l.TextXAlignment=Enum.TextXAlignment.Left
    end
    local function mkPill(row,offset)
        local pill=Instance.new("Frame",row);pill.Size=UDim2.new(0,36,0,19)
        pill.Position=UDim2.new(1,-(offset or 42),0.5,-9.5)
        pill.BackgroundColor3=OFF;pill.BorderSizePixel=0;pill.ZIndex=3
        Instance.new("UICorner",pill).CornerRadius=UDim.new(1,0)
        local dot=Instance.new("Frame",pill);dot.Size=UDim2.new(0,13,0,13);dot.Position=UDim2.new(0,3,0.5,-6.5)
        dot.BackgroundColor3=DIM;dot.BorderSizePixel=0;dot.ZIndex=4
        Instance.new("UICorner",dot).CornerRadius=UDim.new(1,0)
        return pill,dot
    end
    local function animPill(pill,dot,on)
        TS:Create(pill,TweenInfo.new(0.18,Enum.EasingStyle.Quad),{BackgroundColor3=on and ZEY_RED or OFF}):Play()
        TS:Create(dot,TweenInfo.new(0.18,Enum.EasingStyle.Back),{
            Position=on and UDim2.new(1,-16,0.5,-6.5) or UDim2.new(0,3,0.5,-6.5),
            BackgroundColor3=on and WHITE or DIM
        }):Play()
    end
    local function mkToggle(page,txt,cb)
        local row=mkRow(page,32);mkLabel(row,txt)
        local pill,dot=mkPill(row,42)
        local on=false
        local function sv(s) on=s;animPill(pill,dot,s) end
        local clk=Instance.new("TextButton",pill);clk.Size=UDim2.new(1,0,1,0);clk.BackgroundTransparency=1;clk.Text="";clk.ZIndex=5
        clk.Activated:Connect(function() if _anyKeyListening then return end;on=not on;sv(on);cb(on) end)
        pill.ZIndex=3;dot.ZIndex=4
        return sv
    end
    local function mkBox(parent,default,w,xOff,cb)
        local tb=Instance.new("TextBox",parent)
        tb.Size=UDim2.new(0,w or 50,0,22);tb.Position=UDim2.new(1,-(xOff or 56),0.5,-11)
        tb.BackgroundColor3=Color3.fromRGB(34,7,12);tb.BorderSizePixel=0;tb.Text=tostring(default);tb.TextColor3=W
        tb.Font=Enum.Font.GothamBlack;tb.TextSize=10;tb.ClearTextOnFocus=false;tb.ZIndex=5
        Instance.new("UICorner",tb).CornerRadius=UDim.new(0,5)
        local bs=Instance.new("UIStroke",tb);bs.Color=Color3.fromRGB(110,18,28);bs.Thickness=1
        tb.Focused:Connect(function() TS:Create(bs,TweenInfo.new(0.12),{Color=WHITEDIM}):Play() end)
        tb.FocusLost:Connect(function()
            TS:Create(bs,TweenInfo.new(0.12),{Color=Color3.fromRGB(160,0,0)}):Play()
            if cb then local n=tonumber(tb.Text);if n then cb(n) else tb.Text=tostring(default) end end
        end)
        return tb
    end
    local function isGamepadInput(inp) return inp and inp.UserInputType and inp.UserInputType.Name:match("^Gamepad")~=nil end
    local function isBindableInput(inp)
        if not inp or inp.KeyCode==Enum.KeyCode.Unknown then return false end
        if inp.UserInputType==Enum.UserInputType.Keyboard then return true end
        return isGamepadInput(inp)
    end
    local function kbMatch(entry,kc) return kc and (kc==entry.kb) end
    local keyRefs={}
    local function keyLabel(entry) return (entry.kb and entry.kb.Name:upper()) or "NONE" end
    local function refreshKeyRefs(entry)
        for _,r in ipairs(keyRefs) do if r.entry==entry then r.btn.Text=keyLabel(entry) end end
    end
    local function mkKBButton(parent,kbEntry)
        local btn=Instance.new("TextButton",parent)
        btn.Size=UDim2.new(0,70,0,22);btn.Position=UDim2.new(1,-76,0.5,-11)
        btn.BackgroundColor3=Color3.fromRGB(190,0,0);btn.BorderSizePixel=0
        btn.Text=keyLabel(kbEntry);btn.TextColor3=W
        btn.Font=Enum.Font.GothamBlack;btn.TextSize=9;btn.ZIndex=5
        Instance.new("UICorner",btn).CornerRadius=UDim.new(0,5)
        table.insert(keyRefs,{entry=kbEntry,btn=btn})
        local listening=false        local conn=nil
        local previous=btn.Text
        local listenStart=0
        local function stopListen(cancel)
            listening=false
            _anyKeyListening=false
            if conn then conn:Disconnect();conn=nil end
            if cancel then btn.Text=previous else refreshKeyRefs(kbEntry) end
            btn.TextColor3=W
        end
        btn.Activated:Connect(function()
            if listening then stopListen(true);return end
            previous=btn.Text
            listening=true
            _anyKeyListening=true
            listenStart=tick()
            btn.Text="..."
            btn.TextColor3=WHITE
            conn=UIS.InputBegan:Connect(function(inp,gpe)
                if not listening then return end
                if inp.KeyCode==Enum.KeyCode.Escape then stopListen(true);return end
                if inp.KeyCode==Enum.KeyCode.Unknown then return end
                if inp.UserInputType~=Enum.UserInputType.Keyboard and not isGamepadInput(inp) then return end
                kbEntry.kb=inp.KeyCode
                stopListen(false)
                pcall(saveConfig)
                pcall(function() if saveMobileButtonsConfigOnly then saveMobileButtonsConfigOnly() end end)
            end)
        end)
        return btn
    end
    local function mkKeyRow(page,txt,kbEntry)
        local row=mkRow(page,32);mkLabel(row,txt);mkKBButton(row,kbEntry)
    end
    local function mkModeRow(page)
        local row=mkRow(page,32);mkLabel(row,"Mode")
        modeValLbl=Instance.new("TextLabel",row)
        modeValLbl.Size=UDim2.new(0,110,1,0);modeValLbl.Position=UDim2.new(1,-116,0,0)
        modeValLbl.BackgroundTransparency=1;modeValLbl.Text="NORMAL";modeValLbl.TextColor3=WHITE
        modeValLbl.Font=Enum.Font.GothamBlack;modeValLbl.TextSize=10;modeValLbl.TextXAlignment=Enum.TextXAlignment.Right
        refreshSpeedModeLabel()
    end
    local function mkActionButton(page,labelTxt,btnTxt,cb)
        local row=mkRow(page,32);mkLabel(row,labelTxt)
        local btn=Instance.new("TextButton",row)
        btn.Size=UDim2.new(0,70,0,22);btn.Position=UDim2.new(1,-76,0.5,-11)
        btn.BackgroundColor3=Color3.fromRGB(190,0,0);btn.BorderSizePixel=0;btn.Text=btnTxt:upper();btn.TextColor3=WHITE
        btn.Font=Enum.Font.GothamBlack;btn.TextSize=9;btn.ZIndex=5
        Instance.new("UICorner",btn).CornerRadius=UDim.new(0,6)
        local bs=Instance.new("UIStroke",btn);bs.Color=STROKE;bs.Thickness=1
        btn.MouseEnter:Connect(function() TS:Create(btn,TweenInfo.new(0.08),{BackgroundColor3=Color3.fromRGB(255,0,0)}):Play() end)
        btn.MouseLeave:Connect(function() TS:Create(btn,TweenInfo.new(0.08),{BackgroundColor3=Color3.fromRGB(190,0,0)}):Play() end)
        btn.Activated:Connect(cb)
        return btn
    end

    local function stopTryhardSound()
        if CurrentTryhardSound then
            pcall(function() CurrentTryhardSound:Stop() end)
            CurrentTryhardSound=nil
        end
        if CurrentTryhardButton then
            CurrentTryhardButton.Text="PLAY"
            CurrentTryhardButton.BackgroundColor3=Color3.fromRGB(190,0,0)
            CurrentTryhardButton=nil
        end
    end

    local function playTryhardSound(song,button)
        if CurrentTryhardSound and CurrentTryhardSound ~= song then
            pcall(function() CurrentTryhardSound:Stop() end)
            CurrentTryhardSound=nil
        end
        if CurrentTryhardSound == song then
            stopTryhardSound()
            return
        end
        song:Play()
        CurrentTryhardSound=song
        CurrentTryhardButton=button
        button.Text="STOP"
        button.BackgroundColor3=Color3.fromRGB(255,0,0)
    end

    local function addTryhardSound(page,name,id)
        local row=mkRow(page,32)
        mkLabel(row,name)
        local btn=Instance.new("TextButton",row)
        btn.Size=UDim2.new(0,70,0,22)
        btn.Position=UDim2.new(1,-76,0.5,-11)
        btn.BackgroundColor3=Color3.fromRGB(190,0,0)
        btn.BorderSizePixel=0
        btn.Text="PLAY"
        btn.TextColor3=WHITE
        btn.Font=Enum.Font.GothamBlack
        btn.TextSize=9
        btn.ZIndex=5
        Instance.new("UICorner",btn).CornerRadius=UDim.new(0,6)
        local bs=Instance.new("UIStroke",btn)
        bs.Color=STROKE
        bs.Thickness=1

        local sound=Instance.new("Sound")
        sound.Name="FH2ONTOP_"..name:gsub("[^%w]","_")
        sound.SoundId="rbxassetid://"..id
        sound.Volume=0.45
        sound.Looped=true
        sound.Parent=TryhardSoundService

        btn.MouseEnter:Connect(function()
            if CurrentTryhardSound ~= sound then
                TS:Create(btn,TweenInfo.new(0.08),{BackgroundColor3=Color3.fromRGB(255,0,0)}):Play()
            end
        end)
        btn.MouseLeave:Connect(function()
            if CurrentTryhardSound ~= sound then
                TS:Create(btn,TweenInfo.new(0.08),{BackgroundColor3=Color3.fromRGB(190,0,0)}):Play()
            end
        end)
        btn.Activated:Connect(function()
            playTryhardSound(sound,btn)
        end)
    end


    -- ============================================================
    -- FR HUB IMPORTS: TRYHARD ANIM + PLAYLIST
    -- ============================================================
local ZeyFRHubAnims={idle1="rbxassetid://133806214992291",idle2="rbxassetid://94970088341563",walk="rbxassetid://707897309",run="rbxassetid://707861613",jump="rbxassetid://116936326516985",fall="rbxassetid://116936326516985",climb="rbxassetid://116936326516985",swim="rbxassetid://116936326516985",swimidle="rbxassetid://116936326516985"}
local zeyFRHubAnimHBConn=nil; local zeyFRHubAnimCharConn=nil; local zeyFRHubSavedAnimate=nil; local zeyFRHubOriginalAnims=nil
local function isZeyFRHubPackAnim(id) if not id then return false end; for _,v in pairs(ZeyFRHubAnims) do if v==id then return true end end; return false end
local function saveZeyFRHubOriginalAnims(char)
    local an=char:FindFirstChild("Animate"); if not an then return end
    local function g(o) return o and o.AnimationId or nil end
    local ids={idle1=g(an.idle and an.idle.Animation1),idle2=g(an.idle and an.idle.Animation2),walk=g(an.walk and an.walk.WalkAnim),run=g(an.run and an.run.RunAnim),jump=g(an.jump and an.jump.JumpAnim),fall=g(an.fall and an.fall.FallAnim),climb=g(an.climb and an.climb.ClimbAnim),swim=g(an.swim and an.swim.Swim),swimidle=g(an.swimidle and an.swimidle.SwimIdle)}
    if not isZeyFRHubPackAnim(ids.walk) then zeyFRHubOriginalAnims=ids end
end
local function applyZeyFRHubAnimPack(char)
    local an=char:FindFirstChild("Animate"); if not an then return false end
    local function s(o,id) if o then o.AnimationId=id end end
    s(an.idle and an.idle.Animation1,ZeyFRHubAnims.idle1); s(an.idle and an.idle.Animation2,ZeyFRHubAnims.idle2)
    s(an.walk and an.walk.WalkAnim,ZeyFRHubAnims.walk); s(an.run and an.run.RunAnim,ZeyFRHubAnims.run)
    s(an.jump and an.jump.JumpAnim,ZeyFRHubAnims.jump); s(an.fall and an.fall.FallAnim,ZeyFRHubAnims.fall)
    s(an.climb and an.climb.ClimbAnim,ZeyFRHubAnims.climb); s(an.swim and an.swim.Swim,ZeyFRHubAnims.swim)
    s(an.swimidle and an.swimidle.SwimIdle,ZeyFRHubAnims.swimidle)
    return true
end
local function refreshZeyFRHubTryhardAnim(char)
    if not zeyFRHubAnimEnabled or not char then return end
    local hum2=char:FindFirstChildOfClass("Humanoid")
    local an=char:FindFirstChild("Animate")
    if not hum2 or not an then return end
    applyZeyFRHubAnimPack(char)
    -- Force Roblox's Animate controller to reload the new AnimationIds.
    local wasDisabled=an.Disabled
    an.Disabled=true
    task.wait()
    if not zeyFRHubAnimEnabled or LP.Character~=char then
        an.Disabled=wasDisabled
        return
    end
    an.Disabled=wasDisabled
    for _,t in ipairs(hum2:GetPlayingAnimationTracks()) do t:Stop(0) end
    hum2:ChangeState(Enum.HumanoidStateType.Running)
end
local function restoreZeyFRHubOriginalAnims(char)
    if not zeyFRHubOriginalAnims then return end; local an=char:FindFirstChild("Animate"); if not an then return end
    local function s(o,id) if o and id then o.AnimationId=id end end
    s(an.idle and an.idle.Animation1,zeyFRHubOriginalAnims.idle1); s(an.idle and an.idle.Animation2,zeyFRHubOriginalAnims.idle2)
    s(an.walk and an.walk.WalkAnim,zeyFRHubOriginalAnims.walk); s(an.run and an.run.RunAnim,zeyFRHubOriginalAnims.run)
    s(an.jump and an.jump.JumpAnim,zeyFRHubOriginalAnims.jump); s(an.fall and an.fall.FallAnim,zeyFRHubOriginalAnims.fall)
    s(an.climb and an.climb.ClimbAnim,zeyFRHubOriginalAnims.climb); s(an.swim and an.swim.Swim,zeyFRHubOriginalAnims.swim)
    s(an.swimidle and an.swimidle.SwimIdle,zeyFRHubOriginalAnims.swimidle)
    local hum2=char:FindFirstChildOfClass("Humanoid")
    if hum2 then for _,t in ipairs(hum2:GetPlayingAnimationTracks()) do t:Stop(0) end; hum2:ChangeState(Enum.HumanoidStateType.Running) end
end
local function startZeyFRHubTryhardAnim()
    zeyFRHubAnimEnabled=true
    if zeyFRHubAnimHBConn then zeyFRHubAnimHBConn:Disconnect(); zeyFRHubAnimHBConn=nil end
    if zeyFRHubAnimCharConn then zeyFRHubAnimCharConn:Disconnect(); zeyFRHubAnimCharConn=nil end
    local char=LP.Character
    if char then
        saveZeyFRHubOriginalAnims(char)
        task.spawn(refreshZeyFRHubTryhardAnim,char)
    end
    -- Keep the Tryhard Anim active after respawn/reload while the toggle stays ON.
    zeyFRHubAnimCharConn=LP.CharacterAdded:Connect(function(newChar)
        if not zeyFRHubAnimEnabled then return end
        task.spawn(function()
            local an=newChar:WaitForChild("Animate",5)
            if not zeyFRHubAnimEnabled or not an then return end
            saveZeyFRHubOriginalAnims(newChar)
            refreshZeyFRHubTryhardAnim(newChar)
        end)
    end)
    zeyFRHubAnimHBConn=RunService.Heartbeat:Connect(function()
        if not zeyFRHubAnimEnabled then return end
        local c=LP.Character
        if c then
            local an=c:FindFirstChild("Animate")
            if an and not isZeyFRHubPackAnim(an.walk and an.walk.WalkAnim and an.walk.WalkAnim.AnimationId) then
                applyZeyFRHubAnimPack(c)
            end
        end
    end)
end
local function stopZeyFRHubTryhardAnim()
    zeyFRHubAnimEnabled=false
    if zeyFRHubAnimHBConn then zeyFRHubAnimHBConn:Disconnect(); zeyFRHubAnimHBConn=nil end
    if zeyFRHubAnimCharConn then zeyFRHubAnimCharConn:Disconnect(); zeyFRHubAnimCharConn=nil end
    local char=LP.Character; if char then restoreZeyFRHubOriginalAnims(char) end
end

local FRHUB_MUSIC_FOLDER_ZEY = "FRHUBV2_Music"
local FRHUB_MUSIC_TRACKS_ZEY = {
    {name="MUSIC 1", url="https://files.catbox.moe/1gnx94",                       file="music1.mp3"},
    {name="MUSIC 2", url="https://files.catbox.moe/deh4xy",                       file="music2.mp3"},
    {name="MUSIC 3", url="https://files.catbox.moe/e7vb4x",                       file="music3.mp3"},
{name="MUSIC 4", url="https://files.catbox.moe/htn746.mp3", file="music9999.mp3"},
    {name="MUSIC 5", url="https://files.catbox.moe/licyuc",                       file="music5.mp3"},
    {name="MUSIC 6", url="https://files.catbox.moe/inw6gz",                       file="music6.mp3"},
    {name="MUSIC 7", url="https://files.catbox.moe/acr8rq.mp3",                       file="music77.mp3"},
    {name="MUSIC 8", url="https://files.catbox.moe/o2catb.mp3",                       file="music88.mp3"},
    {name="MUSIC 9", url="https://files.catbox.moe/wb4eso.mp3", file="music9.mp3"},
{name="MUSIC 10", url="https://files.catbox.moe/unxh2x.mp3", file="music10.mp3"},
{name="MUSIC 11", url="https://files.catbox.moe/2spai8.mp3", file="music11.mp3"},
{name="MUSIC 12", url="https://files.catbox.moe/jqwicu.mp3", file="music12.mp3"},
{name="MUSIC 13", url="https://files.catbox.moe/b5w9ij.mp3", file="music13.mp3"},
{name="MUSIC 14", url="https://files.catbox.moe/le430v.mp3", file="music14.mp3"},
{name="MUSIC 15", url="https://files.catbox.moe/5vwgq5.mp3", file="music15.mp3"},
{name="MUSIC 16", url="https://files.catbox.moe/9xv9k3.mp3", file="music16.mp3"},
{name="MUSIC 17", url="https://files.catbox.moe/derl1s.mp3", file="music17.mp3"},
{name="MUSIC 18", url="https://files.catbox.moe/z54fyk.mp3", file="music18.mp3"},
{name="MUSIC 19", url="https://files.catbox.moe/q59kbe.mp3", file="music19.mp3"},
{name="MUSIC 20", url="https://files.catbox.moe/l555b9.mp3", file="music20.mp3"},
{name="MUSIC 21", url="https://files.catbox.moe/az9duq.mp3", file="music21.mp3"},
{name="MUSIC 22", url="https://files.catbox.moe/0ftuu3.mp3", file="music22.mp3"},
}
local FRHUB_MusicSound_ZEY   = nil
local FRHUB_MusicActive_ZEY  = nil
local FRHUB_MusicSetters_ZEY = {}

local function stopFRHUBMusic_ZEY()
    FRHUB_MusicActive_ZEY = nil
    if FRHUB_MusicSound_ZEY then
        pcall(function() FRHUB_MusicSound_ZEY:Stop(); FRHUB_MusicSound_ZEY:Destroy() end)
        FRHUB_MusicSound_ZEY = nil
    end
    for _, s in pairs(FRHUB_MusicSetters_ZEY) do pcall(s, false) end
end

local function playFRHUBMusic_ZEY(idx)
    local prev = FRHUB_MusicActive_ZEY
    stopFRHUBMusic_ZEY()
    if prev == idx then return end
    FRHUB_MusicActive_ZEY = idx
    if FRHUB_MusicSetters_ZEY[idx] then pcall(FRHUB_MusicSetters_ZEY[idx], true) end
    local track = FRHUB_MUSIC_TRACKS_ZEY[idx]
    task.spawn(function()
        local assetFunc = getsynasset or getcustomasset
        if not assetFunc then
            warn("PLAYLIST: executor does not support custom assets")
            stopFRHUBMusic_ZEY(); return
        end

        if not isfolder(FRHUB_MUSIC_FOLDER_ZEY) then
            local ok = pcall(makefolder, FRHUB_MUSIC_FOLDER_ZEY)
            if not ok then warn("PLAYLIST: failed to create folder"); stopFRHUBMusic_ZEY(); return end
        end

        local path = FRHUB_MUSIC_FOLDER_ZEY .. "/" .. track.file

        if not isfile(path) then
            local dlOk, dlErr = pcall(function()
                writefile(path, game:HttpGet(track.url))
            end)
            if not dlOk then
                warn("PLAYLIST: download failed for " .. track.name .. " | " .. tostring(dlErr))
                stopFRHUBMusic_ZEY(); return
            end
        end

        if FRHUB_MusicActive_ZEY ~= idx then return end

        local assetId
        local assetOk, assetErr = pcall(function()
            assetId = assetFunc(path)
        end)
        if not assetOk or not assetId then
            warn("PLAYLIST: assetFunc failed for " .. track.name .. " | " .. tostring(assetErr))
            stopFRHUBMusic_ZEY(); return
        end

        local snd = Instance.new("Sound")
        snd.Volume = 1
        snd.SoundId = assetId
        snd.Parent = game:GetService("SoundService")
        snd.Looped = true
        FRHUB_MusicSound_ZEY = snd

        local playOk, playErr = pcall(function() snd:Play() end)
        if not playOk then
            warn("PLAYLIST: play failed | " .. tostring(playErr))
            stopFRHUBMusic_ZEY()
        end
    end)
end

    -- ============================================================
    -- MENU PAGE CONTENTS
    -- ============================================================
    mkSect(menuPage,"Speed Configuration")
    do local row=mkRow(menuPage,32);mkLabel(row,"Normal Speed");normalBox=mkBox(row,NS,55,62,function(v) if v>0 and v<=500 then NS=v end;saveConfig() end) end
    do local row=mkRow(menuPage,32);mkLabel(row,"Carry Speed");carryBox=mkBox(row,CS,55,62,function(v) if v>0 and v<=500 then CS=v end;saveConfig() end) end
    mkKeyRow(menuPage,"Speed Key",KB.SpeedToggle)
    mkModeRow(menuPage)
    mkSect(menuPage,"Tryhard Sounds")
    -- SKIP INTRO toggle â€” inside the menu, directly above the songs
    local setSkipIntroVisual
    setSkipIntroVisual=mkToggle(menuPage,"Skip Intro",function(on)
        _G.FH2ONTOP_NO_INTRO=on
        -- Save into the SAME exeMobile.json used by the rest of the config.
        pcall(saveConfig)
    end)
    if _G.FH2ONTOP_NO_INTRO == true then
        setSkipIntroVisual(true)
    end
    do
        local row=mkRow(menuPage,32)
        mkLabel(row,"Sound Volume")
        local volumeBox=mkBox(row,45,55,62,function(v)
            if v and v>=0 and v<=100 then
                for _,s in ipairs(TryhardSoundService:GetChildren()) do
                    if s:IsA("Sound") and s.Name:sub(1,12)=="FH2ONTOP_" then
                        s.Volume=v/100
                    end
                end
            end
        end)
        volumeBox.Name="TryhardVolumeBox"
    end
    for _,song in ipairs(TryhardSounds) do
        addTryhardSound(menuPage,song.name,song.id)
    end
    mkActionButton(menuPage,"Stop Tryhard Sound","Stop",function() stopTryhardSound() end)

mkSect(menuPage,"ZeyHubb Songs")
for i = 1, #FRHUB_MUSIC_TRACKS_ZEY do
    local _i = i
    FRHUB_MusicSetters_ZEY[_i] = mkToggle(menuPage, FRHUB_MUSIC_TRACKS_ZEY[_i].name, function(on)
        if on then
            playFRHUBMusic_ZEY(_i)
        else
            if FRHUB_MusicActive_ZEY == _i then
                stopFRHUBMusic_ZEY()
            end
        end
    end)
end
mkActionButton(menuPage,"Stop ZeyHubb Song","Stop",function() stopFRHUBMusic_ZEY() end)

    mkSect(menuPage,"Animations")
    local setTryhardAnimVisual
    setTryhardAnimVisual=mkToggle(menuPage,"Tryhard Anim",function(on)
        zeyFRHubAnimEnabled=on
        if on then
            startZeyFRHubTryhardAnim()
        else
            stopZeyFRHubTryhardAnim()
        end
        saveConfig()
    end)
    if setTryhardAnimVisual then setTryhardAnimVisual(zeyFRHubAnimEnabled) end

    mkSect(menuPage,"Auto Speed")
    setAutoSwitchSpeedVisual=mkToggle(menuPage,"Auto Switch Speed",function(on) autoSwitchSpeedEnabled=on;if on then startAutoSwitchSpeed() else stopAutoSwitchSpeed() end;saveConfig() end)
    mkSect(menuPage,"Lagger Speed")
    do local row=mkRow(menuPage,32);mkLabel(row,"Lagger Normal Speed");laggerBox=mkBox(row,LAGGER_SPEED,55,62,function(v) if v>0 and v<=500 then LAGGER_SPEED=v; if laggerToggled and laggerPhase==1 then applyLaggerSpeedNow() end end;saveConfig() end) end
    do local row=mkRow(menuPage,32);mkLabel(row,"Lagger Carry Speed");laggerCarryBox=mkBox(row,LAGGER_CARRY_SPEED,55,62,function(v) if v>0 and v<=500 then LAGGER_CARRY_SPEED=v; if laggerToggled and laggerPhase==2 then applyLaggerSpeedNow() end end;saveConfig() end) end
    mkActionButton(menuPage,"Lagger Normal","Normal",function()
        setLaggerNormalMode()
        saveConfig()
    end)
    mkActionButton(menuPage,"Lagger Carry","Carry",function()
        setLaggerCarryMode()
        saveConfig()
    end)
    mkKeyRow(menuPage,"Lagger Key",KB.LaggerToggle)
    mkSect(menuPage,"Jump")
    setInfJumpVisual=mkToggle(menuPage,"Infinite Jump",function(on) infJumpEnabled=on;saveConfig() end)
    setAntiRagVisual=mkToggle(menuPage,"Anti Ragdoll",function(on) antiRagdollEnabled=on;if on then startAntiRagdoll() else stopAntiRagdoll() end;saveConfig() end)
    setUnwalkVisual=mkToggle(menuPage,"Unwalk",function(on) unwalkEnabled=on;if on then startUnwalk() else stopUnwalk() end;saveConfig() end)

    -- LOCK PAGE (Auto Steal toggle na lang, radius/duration nasa new bar)
    mkSect(lockPage,"Steal Configuration")
    setInstaGrab=mkToggle(lockPage,"Auto Steal",function(on) Steal.AutoStealEnabled=on;if on then if not pcall(startAutoSteal) then Steal.AutoStealEnabled=false;if setInstaGrab then setInstaGrab(false) end end else stopAutoSteal() end;saveConfig() end)
    -- Binalik ko ang Radius at Duration inputs dito para ma-edit pa rin
    do local row=mkRow(lockPage,32);mkLabel(row,"Radius");radInput=mkBox(row,Steal.StealRadius,55,62,function(v) if v>=1 and v<=500 then Steal.StealRadius=v else radInput.Text=tostring(Steal.StealRadius) end;saveConfig() end) end
    do local row=mkRow(lockPage,32);mkLabel(row,"Duration");durationBox=mkBox(row,Steal.StealDuration,55,62,function(v) if v>=0.05 and v<=10 then Steal.StealDuration=v else durationBox.Text=tostring(Steal.StealDuration) end;saveConfig() end) end
    mkSect(lockPage,"Counter")
    setMedusaVisual=mkToggle(lockPage,"Medusa Counter",function(on) medusaCounterEnabled=on;if on then setupMedusa(LP.Character) else stopMedusaCounter() end;saveConfig() end)
    setBatCounterVisual=mkToggle(lockPage,"Bat Counter",function(on) batCounterEnabled=on;if on then startBatCounter() else stopBatCounter() end;saveConfig() end)
    mkSect(lockPage,"Body Lock")
    setBodyLockVisual=mkToggle(lockPage,"Body Lock",function(on) setBodyLock(on) end)
    do local row=mkRow(lockPage,32);mkLabel(row,"Body Lock Radius");bodyLockRadiusBox=mkBox(row,bodyLockRadius,55,62,function(v) if v>=1 and v<=500 then bodyLockRadius=v else bodyLockRadiusBox.Text=tostring(bodyLockRadius) end;saveConfig() end) end

    -- AIMBOT PAGE
    mkSect(aimbotPage,"Bat Aimbot")
    do
        local row=mkRow(aimbotPage,32);mkLabel(row,"Bat Aimbot")
        local pill,dot=mkPill(row,42)
        local abOn=false
        local function svAutoBat(s) abOn=s;animPill(pill,dot,s) end
        autoBatSetVisual=svAutoBat
        local clk=Instance.new("TextButton",pill);clk.Size=UDim2.new(1,0,1,0);clk.BackgroundTransparency=1;clk.Text="";clk.ZIndex=5
        clk.Activated:Connect(function() if _anyKeyListening then return end;abOn=not abOn;svAutoBat(abOn);if abOn then queueAutoBatStart() else autoBatEnabled=false;disableAutoBat() end;saveConfig() end)
    end
    do local row=mkRow(aimbotPage,32);mkLabel(row,"Bat Aimbot Speed");autoBatSpeedBox=mkBox(row,AUTO_BAT_SPEED,55,62,function(v) if v and v>0 and v<=500 then AUTO_BAT_SPEED=v else autoBatSpeedBox.Text=tostring(AUTO_BAT_SPEED) end;saveConfig() end) end
    setAimbot2Visual=mkToggle(aimbotPage,"Aimbot 2 (Anti Bat Bypass)",function(on) setAimbot2(on) end)
    setAntiDesyncAimbotVisual=mkToggle(aimbotPage,"Anti Desync Aimbot",function(on) setAntiDesyncAimbot(on) end)
    setAutoSwingVisual=mkToggle(aimbotPage,"Auto Swing",function(on) autoSwingEnabled=on;saveConfig() end)
    if setAutoSwingVisual then setAutoSwingVisual(autoSwingEnabled) end
    mkSect(aimbotPage,"Auto Path")
    autoLeftSetVisual=mkToggle(aimbotPage,"Auto Left",function(on)
        if on then queueAutoLeftStart() else stopAutoLeft() end
        saveConfig()
    end)
    autoRightSetVisual=mkToggle(aimbotPage,"Auto Right",function(on)
        if on then queueAutoRightStart() else stopAutoRight() end
        saveConfig()
    end)
    if autoLeftSetVisual then autoLeftSetVisual(autoLeftEnabled) end
    if autoRightSetVisual then autoRightSetVisual(autoRightEnabled) end

    -- KEYBINDS PAGE (Binalik ko yung Keybinds tab)
    mkSect(keysPage,"Move Keys")
    mkKeyRow(keysPage,"Speed Key",KB.SpeedToggle)
    mkKeyRow(keysPage,"Lagger Key",KB.LaggerToggle)
    mkKeyRow(keysPage,"Drop Brainrot Key",KB.DropBrainrot)
    mkKeyRow(keysPage,"TP Down Key",KB.TPFloor)
    mkKeyRow(keysPage,"Insta Reset Key",KB.InstaReset)
    mkSect(keysPage,"Combat")
    mkKeyRow(keysPage,"Bat Aimbot Key",KB.AutoBat)
    mkKeyRow(keysPage,"Aimbot 2 Key",KB.Aimbot2)
    mkKeyRow(keysPage,"Anti Desync Aimbot Key",KB.AntiDesyncAimbot)
    mkKeyRow(keysPage,"Auto Play Key",KB.AutoPlay)
    mkSect(keysPage,"Interface")
    mkKeyRow(keysPage,"UI Toggle Key",KB.GuiHide)

    -- CONFIG PAGE
    mkSect(configPage,"Visual")
    setAntiLagVisual=mkToggle(configPage,"Anti Lag",function(on) if on then enableAntiLag() else disableAntiLag() end;saveConfig() end)
    setFpsBoostVisual=mkToggle(configPage,"FPS Boost",function(on) fpsBoostEnabled=on;if on then applyFPSBoost() end;saveConfig() end)
    setStretchRezVisual=mkToggle(configPage,"Stretch Rez",function(on) if on then enableStretchRez() else disableStretchRez() end;saveConfig() end)
    mkSect(configPage,"Camera")
    setFovVisual=mkToggle(configPage,"FOV Change",function(on) setFovEnabled(on);saveConfig() end)
    do local row=mkRow(configPage,32);mkLabel(row,"FOV Value");fovValueBox=mkBox(row,fovValue,55,62,function(v) if v>=30 and v<=120 then fovValue=v;if fovEnabled and workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView=v end else fovValueBox.Text=tostring(fovValue) end;saveConfig() end) end
    mkActionButton(configPage,"Reset FOV","Reset",function() resetFovAndCamera();if setFovVisual then setFovVisual(false) end;saveConfig() end)
    mkSect(configPage,"Mobile Buttons")
    do
        local row=mkRow(configPage,32);mkLabel(row,"Move Buttons")
        local moveBtn=Instance.new("TextButton",row)
        moveBtn.Size=UDim2.new(0,96,0,22);moveBtn.Position=UDim2.new(1,-102,0.5,-11)
        moveBtn.BackgroundColor3=Color3.fromRGB(190,0,0);moveBtn.BorderSizePixel=0;moveBtn.Text=mobileMovingMode and "LOCK BUTTONS" or "MOVE BUTTONS";moveBtn.TextColor3=WHITE
        moveBtn.Font=Enum.Font.GothamBlack;moveBtn.TextSize=8;moveBtn.ZIndex=5
        Instance.new("UICorner",moveBtn).CornerRadius=UDim.new(0,6)
        local mvStroke=Instance.new("UIStroke",moveBtn);mvStroke.Color=STROKE;mvStroke.Thickness=1
        moveBtn.Activated:Connect(function()
            mobileMovingMode=not mobileMovingMode
            moveBtn.Text=mobileMovingMode and "LOCK BUTTONS" or "MOVE BUTTONS"
            buildMobileButtons()
            saveConfig()
        end)
    end
    mkActionButton(configPage,"Reset Buttons","Reset",function() resetMobileButtonPositions() end)
    do
        local row=mkRow(configPage,32);mkLabel(row,"Btn Scale")
        local sizes={60,75,100,125,150}
        local bw=30
        local startX=-6-(#sizes*(bw+3))
        local refs={}
        local function refresh(sel)
            for _,r in ipairs(refs) do
                local a=r.sz==sel
                r.btn.BackgroundColor3=a and ZEY_RED or INP
                r.btn.TextColor3=a and WHITE or W
            end
        end
        for i,sz in ipairs(sizes) do
            local sb=Instance.new("TextButton",row)
            sb.Size=UDim2.new(0,bw,0,20);sb.Position=UDim2.new(1,startX+(i-1)*(bw+3),0.5,-10)
            sb.BackgroundColor3=(mobileButtonsSize==sz) and ZEY_RED or INP;sb.BorderSizePixel=0
            sb.Text=tostring(sz);sb.TextColor3=(mobileButtonsSize==sz) and WHITE or W;sb.Font=Enum.Font.GothamBlack;sb.TextSize=8;sb.ZIndex=5
            Instance.new("UICorner",sb).CornerRadius=UDim.new(0,5);local st=Instance.new("UIStroke",sb);st.Color=STROKE;st.Thickness=1
            table.insert(refs,{btn=sb,sz=sz})
            sb.Activated:Connect(function() mobileButtonsSize=sz;refresh(sz);buildMobileButtons();pcall(saveConfig);saveMobileButtonsConfigOnly() end)
        end
    end
    setMobileDragSmallVisual=mkToggle(configPage,"Drag Small Menu",function(on) mobileDragSmall=on;pcall(saveConfig);saveMobileButtonsConfigOnly() end)
    if mobileDragSmall and setMobileDragSmallVisual then setMobileDragSmallVisual(true) end
    do
        mkSect(configPage,"Btn Shape")
        local shapes={{"circle","Circle"},{"box","Box"},{"straight","Straight"}}
        local row=mkRow(configPage,42)
        for i,sh in ipairs(shapes) do
            local btn=Instance.new("TextButton",row)
            btn.Size=UDim2.new(0,80,0,28);btn.Position=UDim2.new(0,8+(i-1)*88,0.5,-14)
            btn.BackgroundColor3=(mobileButtonShape==sh[1]) and ZEY_RED or INP
            btn.BorderSizePixel=0;btn.Text=sh[2]:upper();btn.TextColor3=(mobileButtonShape==sh[1]) and WHITE or W;btn.Font=Enum.Font.GothamBlack;btn.TextSize=8;btn.ZIndex=5
            Instance.new("UICorner",btn).CornerRadius=sh[1]=="circle" and UDim.new(1,0) or (sh[1]=="straight" and UDim.new(0,0) or UDim.new(0,8))
            local st=Instance.new("UIStroke",btn);st.Color=STROKE;st.Thickness=1
            btn.Activated:Connect(function()
                mobileButtonShape=sh[1]
                for _,sib in ipairs(row:GetChildren()) do
                    if sib:IsA("TextButton") then
                        local active=(sib==btn)
                        sib.BackgroundColor3=active and ZEY_RED or INP
                        sib.TextColor3=active and WHITE or W
                    end
                end
                buildMobileButtons();pcall(saveConfig)
            end)
        end
    end
    mkSect(configPage,"Interface")
    setLockVisual=mkToggle(configPage,"Lock UI",function(on) uiLocked=on;saveConfig() end)
    do
        local row=mkRow(configPage,32);mkLabel(row,"UI Scale")
        local UI_SCALES={75,90,100,110,125,150}
        local uiBtnW=28
        local uiStartX=-6-(#UI_SCALES*(uiBtnW+2))
        local refs={}
        local function refreshBtns(selected)
            for _,ref in ipairs(refs) do
                local active=ref.sz==selected
                ref.btn.BackgroundColor3=active and ZEY_RED or INP
                ref.btn.TextColor3=active and WHITE or W
            end
        end
        local selected=math.floor((uiScale*100)+0.5)
        for i,sz in ipairs(UI_SCALES) do
            local sb=Instance.new("TextButton",row)
            sb.Size=UDim2.new(0,uiBtnW,0,20);sb.Position=UDim2.new(1,uiStartX+(i-1)*(uiBtnW+2),0.5,-10)
            sb.BackgroundColor3=(selected==sz) and ZEY_RED or INP;sb.BorderSizePixel=0
            sb.Text=tostring(sz);sb.TextColor3=(selected==sz) and WHITE or W;sb.Font=Enum.Font.GothamBlack;sb.TextSize=8;sb.ZIndex=5
            Instance.new("UICorner",sb).CornerRadius=UDim.new(0,5)
            local bs=Instance.new("UIStroke",sb);bs.Color=STROKE;bs.Thickness=1
            table.insert(refs,{btn=sb,sz=sz})
            sb.Activated:Connect(function() uiScale=sz/100;scaleObj.Scale=uiScale;refreshBtns(sz);saveConfig() end)
        end
    end

    -- KEYBINDS
    UIS.InputBegan:Connect(function(input,gpe)
        if _anyKeyListening then return end
        if input.UserInputType==Enum.UserInputType.Keyboard then
            if gpe or UIS:GetFocusedTextBox() then return end
        elseif not isGamepadInput(input) then return end
        if not isBindableInput(input) then return end
        local kc=input.KeyCode
        if kbMatch(KB.LaggerToggle,kc) then
            toggleLaggerMode();saveConfig()
        elseif kbMatch(KB.SpeedToggle,kc) then
            toggleCarryMode();saveConfig()
        elseif kbMatch(KB.DropBrainrot,kc) then runJumpDrop()  -- PALITAN: runDropKeybindBurst -> runJumpDrop
        elseif kbMatch(KB.TPFloor,kc) then runTPDown()


        elseif kbMatch(KB.InstaReset,kc) then cursedInstaReset()
        elseif kbMatch(KB.AutoPlay,kc) then
            toggleAutoPlay()
            if autoPlaySetVisual then autoPlaySetVisual(autoPlayEnabled) end
            if mobBtnRefs and mobBtnRefs.autoPlay then mobBtnRefs.autoPlay(autoPlayEnabled) end
            saveConfig()
        elseif kbMatch(KB.AutoBat,kc) then
            if autoBatEnabled then
                autoBatEnabled=false;disableAutoBat()
                if autoBatSetVisual then autoBatSetVisual(false) end
                if mobBtnRefs and mobBtnRefs.autoBat then mobBtnRefs.autoBat(false) end
            else
                queueAutoBatStart()
                if autoBatSetVisual then autoBatSetVisual(autoBatEnabled) end
                if mobBtnRefs and mobBtnRefs.autoBat then mobBtnRefs.autoBat(autoBatEnabled) end
            end
            saveConfig()
        elseif kbMatch(KB.GuiHide,kc) then if main.Visible then hideGui() else showGui() end
        end
    end)
    selectPage("menu")
end

local _savedCfg = nil
local function loadConfigKeys()
    if not(isfile and isfile("exeMobile.json")) then return end
    local ok,cfg=pcall(function() return HS:JSONDecode(readfile("exeMobile.json")) end)
    if not ok or not cfg then return end
    _savedCfg=cfg
    local function lk(e,d) if type(d)~="table" then return end;if d.kb and Enum.KeyCode[d.kb] then e.kb=Enum.KeyCode[d.kb] end end
    lk(KB.DropBrainrot,cfg.dropBrainrotKey);lk(KB.AutoPlay,cfg.autoPlayKey)
    lk(KB.AutoBat,cfg.autoBatKey);lk(KB.LaggerToggle,cfg.laggerToggleKey)
    lk(KB.TPFloor,cfg.tpFloorKey);lk(KB.InstaReset,cfg.instaResetKey);lk(KB.GuiHide,cfg.guiHideKey);lk(KB.SpeedToggle,cfg.speedToggleKey);lk(KB.Aimbot2,cfg.aimbot2Key);lk(KB.AntiDesyncAimbot,cfg.antiDesyncAimbotKey)
    if cfg.laggerPanelKey and Enum.KeyCode[cfg.laggerPanelKey] then exeLaggerPanelKey=Enum.KeyCode[cfg.laggerPanelKey] end
    if cfg.normalSpeed then NS=cfg.normalSpeed end
    if cfg.carrySpeed then CS=cfg.carrySpeed end
    if cfg.grabRadius and type(cfg.grabRadius)=="number" then Steal.StealRadius=cfg.grabRadius else Steal.StealRadius=60 end
    if cfg.stealDuration and type(cfg.stealDuration)=="number" then Steal.StealDuration=cfg.stealDuration else Steal.StealDuration=1.4 end
    if cfg.laggerSpeed and type(cfg.laggerSpeed)=="number" then LAGGER_SPEED=cfg.laggerSpeed end
    if cfg.laggerCarrySpeed and type(cfg.laggerCarrySpeed)=="number" then LAGGER_CARRY_SPEED=cfg.laggerCarrySpeed end
    if cfg.autoSwing~=nil then autoSwingEnabled=cfg.autoSwing==true end
    if cfg.tryhardAnimEnabled~=nil then zeyFRHubAnimEnabled=cfg.tryhardAnimEnabled==true end
    if cfg.autoBatSpeed and type(cfg.autoBatSpeed)=="number" then AUTO_BAT_SPEED=math.clamp(cfg.autoBatSpeed,1,500) end
    if cfg.bodyLockRadius and type(cfg.bodyLockRadius)=="number" then bodyLockRadius=math.clamp(cfg.bodyLockRadius,1,500) end
    -- Always start the main UI at 75%; saved scale is intentionally ignored.
    uiScale=0.75
    if cfg.uiLocked~=nil then uiLocked=cfg.uiLocked==true end
    if cfg.skipIntro~=nil then _G.FH2ONTOP_NO_INTRO=cfg.skipIntro==true end
    if cfg.fovValue and type(cfg.fovValue)=="number" then fovValue=math.clamp(cfg.fovValue,30,120) end
    if cfg.mobileButtonsSize and type(cfg.mobileButtonsSize)=="number" then mobileButtonsSize=cfg.mobileButtonsSize end
    if cfg.mobileButtonShape and type(cfg.mobileButtonShape)=="string" then mobileButtonShape=cfg.mobileButtonShape end
    if cfg.mobileDragSmall~=nil then mobileDragSmall=cfg.mobileDragSmall==true end
    if cfg.mobileMovingMode~=nil then mobileMovingMode=cfg.mobileMovingMode==true end
    if cfg.mobBtnSavedContainerPos and type(cfg.mobBtnSavedContainerPos)=="table" then mobBtnSavedContainerPos=cfg.mobBtnSavedContainerPos end
    if cfg.mobBtnSavedIndPos and type(cfg.mobBtnSavedIndPos)=="table" then mobBtnSavedIndPos=cfg.mobBtnSavedIndPos end
end

local function loadConfigState()
    local cfg=_savedCfg;if not cfg then return end
    if normalBox then normalBox.Text=tostring(NS) end
    if carryBox then carryBox.Text=tostring(CS) end
    if radInput then radInput.Text=tostring(Steal.StealRadius) end
    if durationBox then durationBox.Text=tostring(Steal.StealDuration) end
    if laggerBox then laggerBox.Text=tostring(LAGGER_SPEED) end
    if laggerCarryBox then laggerCarryBox.Text=tostring(LAGGER_CARRY_SPEED) end
    if uiScaleBox then uiScaleBox.Text=tostring(uiScale) end
    if fovValueBox then fovValueBox.Text=tostring(fovValue) end
    if bodyLockRadiusBox then bodyLockRadiusBox.Text=tostring(bodyLockRadius) end
    if autoBatSpeedBox then autoBatSpeedBox.Text=tostring(AUTO_BAT_SPEED) end
    if cfg.guiPos and exeMainFrame then exeMainFrame.Position=UDim2.new(cfg.guiPos.xs or 0.5,cfg.guiPos.xo or -160,cfg.guiPos.ys or 0.5,cfg.guiPos.yo or -235) end
    if cfg.guiPos and exeShadowFrame and exeMainFrame then
        exeShadowFrame.Visible=false
    end
    if cfg.miniPos and exeMiniButton then exeMiniButton.Position=UDim2.new(cfg.miniPos.xs or 0,cfg.miniPos.xo or 26,cfg.miniPos.ys or 0,cfg.miniPos.yo or 26) end
    if cfg.grabBarPos and exeGrabBar then exeGrabBar.Position=UDim2.new(cfg.grabBarPos.xs or 0.5,cfg.grabBarPos.xo or -110,cfg.grabBarPos.ys or 1,cfg.grabBarPos.yo or -50) end
    if setLockVisual then setLockVisual(uiLocked) end
    task.spawn(function()
        task.wait(0.15)
        if cfg.antiRagdoll then antiRagdollEnabled=true;if setAntiRagVisual then setAntiRagVisual(true) end;startAntiRagdoll() end
        if cfg.autoStealEnabled then Steal.AutoStealEnabled=true;if setInstaGrab then setInstaGrab(true) end;pcall(startAutoSteal) end
        if cfg.infiniteJump then infJumpEnabled=true;if setInfJumpVisual then setInfJumpVisual(true) end end
        if cfg.medusaCounter then medusaCounterEnabled=true;if setMedusaVisual then setMedusaVisual(true) end;setupMedusa(LP.Character) end
        if cfg.batCounter then batCounterEnabled=true;if setBatCounterVisual then setBatCounterVisual(true) end;startBatCounter() end
        if cfg.bodyLockEnabled then bodyLockEnabled=true;if setBodyLockVisual then setBodyLockVisual(true) end;startBodyLock() end
        if cfg.laggerMode then laggerToggled=true;speedMode=false;laggerPhase=cfg.laggerCarryMode and 2 or 1;refreshSpeedModeLabel()
        elseif cfg.carryMode then speedMode=false;toggleCarryMode() end
        if setAutoSwingVisual then setAutoSwingVisual(autoSwingEnabled) end
        if cfg.tryhardAnimEnabled then
            zeyFRHubAnimEnabled=true
            if startZeyFRHubTryhardAnim then startZeyFRHubTryhardAnim() end
        end
        if cfg.autoBat then autoBatEnabled=true;if autoBatSetVisual then autoBatSetVisual(true) end;queueAutoBatStart() end
        if cfg.aimbot2 then setAimbot2(true) end
        if cfg.antiDesyncAimbot then setAntiDesyncAimbot(true) end
        if cfg.unwalkEnabled then unwalkEnabled=true;if setUnwalkVisual then setUnwalkVisual(true) end;task.spawn(function() task.wait(0.5);startUnwalk() end) end
        if cfg.autoSwitchSpeed then autoSwitchSpeedEnabled=true;if setAutoSwitchSpeedVisual then setAutoSwitchSpeedVisual(true) end;startAutoSwitchSpeed() end
        if cfg.fpsBoostEnabled then fpsBoostEnabled=true;if setFpsBoostVisual then setFpsBoostVisual(true) end;applyFPSBoost() end
        if cfg.fovEnabled then fovEnabled=true;if setFovVisual then setFovVisual(true) end;setFovEnabled(true) end
        if cfg.antiLag then enableAntiLag();if setAntiLagVisual then setAntiLagVisual(true) end end
        if cfg.stretchRez then enableStretchRez();if setStretchRezVisual then setStretchRezVisual(true) end end
    end)
end

-- ============================================================
-- AUTO STEAL BAR (BAGONG UI) - CLEAN VERSION (NO GEAR, NO LOGO)
-- ============================================================
local StealBarGui = Instance.new("ScreenGui")
StealBarGui.Name = "RiftStealBar"
StealBarGui.IgnoreGuiInset = true
StealBarGui.ResetOnSpawn = false
StealBarGui.DisplayOrder = 999
StealBarGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
StealBarGui.Parent = LP:WaitForChild("PlayerGui")

-- Shadow
local StealBarShadow = Instance.new("Frame")
StealBarShadow.Name = "StealBarShadow"
StealBarShadow.ZIndex = 9
StealBarShadow.Position = UDim2.new(0.5, -139, 0, 131)
StealBarShadow.Size = UDim2.new(0, 285, 0, 32)
StealBarShadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
StealBarShadow.BackgroundTransparency = 1
StealBarShadow.BorderSizePixel = 0
StealBarShadow.Parent = StealBarGui
Instance.new("UICorner", StealBarShadow).CornerRadius = UDim.new(0, 14)

-- Main Bar
local StealBar = Instance.new("TextButton")
StealBar.Name = "StealBar"
StealBar.ZIndex = 10
StealBar.ClipsDescendants = true
StealBar.Position = UDim2.new(0.5, -142, 0, 128)
StealBar.Size = UDim2.new(0, 285, 0, 32)
StealBar.BackgroundColor3 = Color3.fromRGB(160, 0, 0)
StealBar.BackgroundTransparency = 0.04
StealBar.BorderSizePixel = 0
StealBar.Text = ""
StealBar.AutoButtonColor = false
StealBar.Parent = StealBarGui
local barCorner = Instance.new("UICorner", StealBar)
barCorner.CornerRadius = UDim.new(0, 14)

-- Stroke
local barStroke = Instance.new("UIStroke", StealBar)
barStroke.Color = Color3.fromRGB(210, 210, 215)
barStroke.Thickness = 1.4
barStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
barStroke.Transparency = 0.18

-- Gradient
local barGrad = Instance.new("UIGradient", StealBar)
barGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(28, 28, 31)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(9, 9, 11)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
})
barGrad.Rotation = 90

-- Progress Fill
local progressFill = Instance.new("Frame")
progressFill.Name = "ProgressFill"
progressFill.ZIndex = 11
progressFill.Size = UDim2.new(0, 0, 1, 0)
progressFill.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
progressFill.BackgroundTransparency = 0.45
progressFill.BorderSizePixel = 0
progressFill.Parent = StealBar
Instance.new("UICorner", progressFill).CornerRadius = UDim.new(0, 14)

-- Title (Progress Text)
local progressTitle = Instance.new("TextLabel")
progressTitle.Name = "ProgressTitle"
progressTitle.ZIndex = 12
progressTitle.Position = UDim2.new(0, 12, 0, 0)
progressTitle.Size = UDim2.new(1, -42, 1, 0)
progressTitle.BackgroundTransparency = 1
progressTitle.Text = "STEALING  |  0%"
progressTitle.TextColor3 = Color3.fromRGB(255, 0, 0)
progressTitle.TextSize = 12
progressTitle.Font = Enum.Font.GothamBlack
progressTitle.TextStrokeTransparency = 0
progressTitle.Parent = StealBar

-- FH2ONTOP sparkle effects (Grab Bar)
local grabSparkles={
    {text="âœ¦ FH2ONTOP",pos=UDim2.new(0,3,0,-7)},
    {text="FH2ONTOP âœ¦",pos=UDim2.new(1,-91,0,20)}
}
for idx,data in ipairs(grabSparkles) do
    local s=Instance.new("TextLabel",StealBar)
    s.Name="FH2GrabSparkle_"..idx
    s.Size=UDim2.new(0,88,0,14)
    s.Position=data.pos
    s.BackgroundTransparency=1
    s.Text=data.text
    s.TextColor3=Color3.fromRGB(255,40,50)
    s.TextStrokeColor3=Color3.fromRGB(100,0,0)
    s.TextStrokeTransparency=0.2
    s.Font=Enum.Font.GothamBlack
    s.TextSize=8
    s.TextXAlignment=Enum.TextXAlignment.Center
    s.ZIndex=13
    s.TextTransparency=1
    task.spawn(function()
        task.wait((idx-1)*0.55)
        while s and s.Parent do
            TS:Create(s,TweenInfo.new(0.5,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{TextTransparency=0.02,TextStrokeTransparency=0.02}):Play()
            task.wait(0.65)
            TS:Create(s,TweenInfo.new(0.6,Enum.EasingStyle.Sine,Enum.EasingDirection.In),{TextTransparency=1,TextStrokeTransparency=1}):Play()
            task.wait(0.9)
        end
    end)
end

-- TINANGGAL NA ANG SettingsGear AT Dropdown (NO GEAR)

-- ============================================================
-- PROGRESS UPDATE
-- ============================================================
local _lastPct = 0
local _visualSpeed = 0.35
local _decaySpeed = 1.5
RunService.RenderStepped:Connect(function(dt)
    local targetPct = 0
    if isStealing and stealStartTime then
        targetPct=math.clamp((tick()-stealStartTime)/math.max(Steal.StealDuration,0.01),0,1)
        _lastPct=_lastPct+(targetPct-_lastPct)*math.min(dt*_visualSpeed*60,1)
    else
        _lastPct=_lastPct+(0-_lastPct)*math.min(dt*_decaySpeed*60,1)
    end
    local f=math.clamp(_lastPct,0,1)
    progressFill.Size=UDim2.new(f,0,1,0)
    progressTitle.Text="STEALING  |  "..math.floor(f*100+0.5).."%"
end)

-- ============================================================
-- DRAG HANDLING (Tanging bar lang ang nadradrag)
-- ============================================================
local dragging, dragStart, startPos, startShadowPos = false, nil, nil, nil
StealBar.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = inp.Position
        startPos = StealBar.Position
        startShadowPos = StealBarShadow.Position
        inp.Changed:Connect(function()
            if inp.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)

UIS.InputChanged:Connect(function(inp)
    if not dragging then return end
    if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
        local dx = inp.Position.X - dragStart.X
        local dy = inp.Position.Y - dragStart.Y
        local cam = workspace.CurrentCamera
        local vp = cam and cam.ViewportSize or Vector2.new(1000, 1000)
        local sz = StealBar.AbsoluteSize
        local newXScalePx = startPos.X.Scale * vp.X
        local newYScalePx = startPos.Y.Scale * vp.Y
        local newX = newXScalePx + startPos.X.Offset + dx
        local newY = newYScalePx + startPos.Y.Offset + dy
        StealBar.Position = UDim2.new(0, newX, 0, newY)
        StealBarShadow.Position = UDim2.new(0, newX, 0, newY)
    end
end)

-- ============================================================
-- LOAD CONFIG AND BUILD
-- ============================================================
loadConfigKeys()
buildGui()
loadConfigState()
buildMobileButtons()

UIS.InputBegan:Connect(function(input,gpe)
    if _anyKeyListening then return end
    if UIS:GetFocusedTextBox() then return end
    if input.KeyCode==Enum.KeyCode.Unknown then return end
    if input.UserInputType~=Enum.UserInputType.Keyboard and not isGamepadInput(input) then return end
    local kc=input.KeyCode
    local function matches(entry)
        return entry and (kc==entry.kb)
    end
    if matches(KB.Aimbot2) then
        setAimbot2(not aimbot2Enabled)
        pcall(saveConfig)
    elseif matches(KB.AntiDesyncAimbot) then
        setAntiDesyncAimbot(not antiDesyncAimbotEnabled)
        pcall(saveConfig)
    end
end)

function openExeLaggerPanel()
    local cg=game:GetService("CoreGui")
    local old=cg:FindFirstChild("ExeLagger_UI") or cg:FindFirstChild("ExeLaggerPanel")
    if old then old:Destroy();return end
    local laggerScript=[===[
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local ConfigFile = "ExeMobileLaggerConfig.json"

local NIVELES = {
    Low     = { poder = 23 },
    Mid     = { poder = 32 },
    High    = { poder = 70 },
    Crazy   = { poder = 90 }
}

local keybind = Enum.KeyCode.M
local laggerActive = false
local lagThread = nil
local nivelActual = "Low"
local ventanaBloqueada = false

local UI_CONFIG = {
    White        = Color3.fromRGB(255, 255, 255),
    Black        = Color3.fromRGB(180, 0, 0),
    AccentRed    = Color3.fromRGB(255, 0, 0),
    MainBg       = Color3.fromRGB(180, 0, 0),
    TitleColor   = Color3.fromRGB(255, 255, 255),
    TextColor    = Color3.fromRGB(255, 255, 255),
    ButtonInact  = Color3.fromRGB(200, 0, 0),
    ButtonLow    = Color3.fromRGB(220, 25, 35),
    ButtonMid    = Color3.fromRGB(220, 25, 35),
    ButtonHigh   = Color3.fromRGB(220, 25, 35),
    ButtonCrazy  = Color3.fromRGB(220, 25, 35),
    ToggleOff    = Color3.fromRGB(0, 0, 0),
    ToggleOn     = Color3.fromRGB(255, 255, 255),
    LockColor    = Color3.fromRGB(255, 255, 255),
    UnlockColor  = Color3.fromRGB(0, 0, 0),
    Font         = Enum.Font.GothamBlack,
    BorderColor  = Color3.fromRGB(255, 255, 255),
}

local function SaveConfig()
    local data = {
        Nivel = nivelActual,
        Bloqueado = ventanaBloqueada,
        Keybind = keybind and keybind.Name or "M"
    }
    pcall(function() writefile(ConfigFile, HttpService:JSONEncode(data)) end)
end

local function LoadConfig()
    if pcall(isfile, ConfigFile) and isfile(ConfigFile) then
        pcall(function()
            local data = HttpService:JSONDecode(readfile(ConfigFile))
            nivelActual = data.Nivel or "Low"
            if nivelActual == "Ultra" then nivelActual = "Crazy" end
            ventanaBloqueada = data.Bloqueado or false
            if data.Keybind then
                for _,k in ipairs(Enum.KeyCode:GetEnumItems()) do
                    if k.Name == data.Keybind then keybind = k break end
                end
            end
        end)
    end
end
LoadConfig()

local function bomb(poder)
    local main, spam = {}, {{}}
    local z = spam[1]
    for i = 1, 25 do local t = {} table.insert(z, t) z = t end
    local max = math.min(12000, poder * 50)
    for i = 1, max do table.insert(main, spam) end
    pcall(function() game:GetService("RobloxReplicatedStorage").SetPlayerBlockList:FireServer(main) end)
end

local toggleBall, toggleContainer, btnLow, btnMid, btnHigh, btnCrazy, lockButton
local titleLabel, textLagger, keybindTextBox, toggleClick

local function actualizarBotonesNivel()
    if btnLow then
        if nivelActual == "Low" then
            btnLow.BackgroundColor3 = UI_CONFIG.ButtonLow
            btnLow.TextColor3 = UI_CONFIG.Black
            btnLow.BorderSizePixel = 1
            btnLow.BorderColor3 = UI_CONFIG.BorderColor
        else
            btnLow.BackgroundColor3 = UI_CONFIG.ButtonInact
            btnLow.TextColor3 = UI_CONFIG.White
            btnLow.BorderSizePixel = 1
            btnLow.BorderColor3 = UI_CONFIG.BorderColor
        end
    end
    if btnMid then
        if nivelActual == "Mid" then
            btnMid.BackgroundColor3 = UI_CONFIG.ButtonMid
            btnMid.TextColor3 = UI_CONFIG.Black
            btnMid.BorderSizePixel = 1
            btnMid.BorderColor3 = UI_CONFIG.BorderColor
        else
            btnMid.BackgroundColor3 = UI_CONFIG.ButtonInact
            btnMid.TextColor3 = UI_CONFIG.White
            btnMid.BorderSizePixel = 1
            btnMid.BorderColor3 = UI_CONFIG.BorderColor
        end
    end
    if btnHigh then
        if nivelActual == "High" then
            btnHigh.BackgroundColor3 = UI_CONFIG.ButtonHigh
            btnHigh.TextColor3 = UI_CONFIG.Black
            btnHigh.BorderSizePixel = 1
            btnHigh.BorderColor3 = UI_CONFIG.BorderColor
        else
            btnHigh.BackgroundColor3 = UI_CONFIG.ButtonInact
            btnHigh.TextColor3 = UI_CONFIG.White
            btnHigh.BorderSizePixel = 1
            btnHigh.BorderColor3 = UI_CONFIG.BorderColor
        end
    end
    if btnCrazy then
        if nivelActual == "Crazy" then
            btnCrazy.BackgroundColor3 = UI_CONFIG.ButtonCrazy
            btnCrazy.TextColor3 = UI_CONFIG.Black
            btnCrazy.BorderSizePixel = 1
            btnCrazy.BorderColor3 = UI_CONFIG.BorderColor
        else
            btnCrazy.BackgroundColor3 = UI_CONFIG.ButtonInact
            btnCrazy.TextColor3 = UI_CONFIG.White
            btnCrazy.BorderSizePixel = 1
            btnCrazy.BorderColor3 = UI_CONFIG.BorderColor
        end
    end
end

local function actualizarSwitch()
    if toggleContainer then
        toggleContainer.BackgroundColor3 = laggerActive and UI_CONFIG.ToggleOn or UI_CONFIG.ToggleOff
    end
    if toggleBall then
        toggleBall.BackgroundColor3 = laggerActive and UI_CONFIG.Black or UI_CONFIG.White
        if laggerActive then
            toggleBall.Position = UDim2.new(1, -18, 0.5, -8)
        else
            toggleBall.Position = UDim2.new(0, 2, 0.5, -8)
        end
    end
    if toggleClick then
        toggleClick.Text = laggerActive and "ON" or "OFF"
        toggleClick.TextColor3 = laggerActive and UI_CONFIG.Black or UI_CONFIG.White
    end
end

local function actualizarCandado()
    if lockButton then
        lockButton.Text = ventanaBloqueada and "Locked" or "Unlocked"
        if ventanaBloqueada then
            lockButton.BackgroundColor3 = UI_CONFIG.LockColor
            lockButton.TextColor3 = UI_CONFIG.Black
        else
            lockButton.BackgroundColor3 = UI_CONFIG.UnlockColor
            lockButton.TextColor3 = UI_CONFIG.White
        end
    end
end

local function actualizarKeybindTextBox()
    if keybindTextBox then
        keybindTextBox.Text = keybind.Name
    end
end

local function toggleLagger()
    laggerActive = not laggerActive
    local targetPos = laggerActive and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
    if toggleBall then
        TweenService:Create(toggleBall, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = targetPos
        }):Play()
    end
    actualizarSwitch()
    if laggerActive then
        if lagThread then task.cancel(lagThread) end
        lagThread = task.spawn(function()
            while laggerActive do
                pcall(function() game:GetService("NetworkClient"):SetOutgoingKBPSLimit(80000) end)
                bomb(NIVELES[nivelActual].poder)
                task.wait(0.18)
            end
        end)
    else
        if lagThread then task.cancel(lagThread); lagThread = nil end
    end
end

if CoreGui:FindFirstChild("ExeLagger_UI") then CoreGui.ExeLagger_UI:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ExeLagger_UI"
screenGui.Parent = CoreGui
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.ResetOnSpawn = false

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.BackgroundColor3 = UI_CONFIG.MainBg
mainFrame.BackgroundTransparency = 0
mainFrame.BorderSizePixel = 0
mainFrame.Size = UDim2.new(0, 200, 0, 110)
mainFrame.Position = UDim2.new(0.15, 0, 0.5, -55)
mainFrame.Parent = screenGui
mainFrame.ClipsDescendants = true
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 8)

local bgImage = Instance.new("ImageLabel")
bgImage.Name = "BgImage"
bgImage.Size = UDim2.new(1, 0, 1, 0)
bgImage.Position = UDim2.new(0, 0, 0, 0)
bgImage.BackgroundTransparency = 1
bgImage.Image = "rbxthumb://type=Asset&id=97069004530020&w=420&h=420"
bgImage.ImageColor3 = Color3.fromRGB(255, 255, 255)
bgImage.ImageTransparency = 0
bgImage.ScaleType = Enum.ScaleType.Stretch
bgImage.ZIndex = 1
bgImage.Parent = mainFrame
Instance.new("UICorner", bgImage).CornerRadius = UDim.new(0, 8)

local bgOverlay = Instance.new("Frame")
bgOverlay.Name = "BgOverlay"
bgOverlay.Size = UDim2.new(1, 0, 1, 0)
bgOverlay.Position = UDim2.new(0, 0, 0, 0)
bgOverlay.BackgroundColor3 = UI_CONFIG.Black
bgOverlay.BackgroundTransparency = 0.82
bgOverlay.BorderSizePixel = 0
bgOverlay.ZIndex = 1
bgOverlay.Parent = mainFrame
Instance.new("UICorner", bgOverlay).CornerRadius = UDim.new(0, 8)

titleLabel = Instance.new("TextLabel", mainFrame)
titleLabel.BackgroundTransparency = 1
titleLabel.Position = UDim2.new(0, 8, 0, 4)
titleLabel.Size = UDim2.new(0, 140, 0, 25)
titleLabel.Font = UI_CONFIG.Font
titleLabel.Text = ".exe lagger"
titleLabel.TextColor3 = UI_CONFIG.TitleColor
titleLabel.TextSize = 13
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.TextYAlignment = Enum.TextYAlignment.Center
titleLabel.ZIndex = 3

local closeBtn = Instance.new("TextButton", mainFrame)
closeBtn.Name = "CloseButton"
closeBtn.Size = UDim2.new(0, 22, 0, 22)
closeBtn.Position = UDim2.new(1, -26, 0, 4)
closeBtn.BackgroundColor3 = Color3.fromRGB(220, 35, 55)
closeBtn.BorderSizePixel = 0
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = UI_CONFIG.Font
closeBtn.TextSize = 11
closeBtn.ZIndex = 4
closeBtn.AutoButtonColor = false
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(1, 0)
closeBtn.MouseEnter:Connect(function()
    TweenService:Create(closeBtn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(255, 60, 80)}):Play()
end)
closeBtn.MouseLeave:Connect(function()
    TweenService:Create(closeBtn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(220, 35, 55)}):Play()
end)
closeBtn.MouseButton1Click:Connect(function()
    laggerActive = false
    if lagThread then task.cancel(lagThread); lagThread = nil end
    pcall(function() screenGui:Destroy() end)
end)

lockButton = Instance.new("TextButton", mainFrame)
lockButton.BackgroundColor3 = UI_CONFIG.UnlockColor
lockButton.BackgroundTransparency = 0.55
lockButton.BorderSizePixel = 1
lockButton.BorderColor3 = UI_CONFIG.BorderColor
lockButton.Position = UDim2.new(1, -58, 0, 4)
lockButton.Size = UDim2.new(0, 28, 0, 16)
lockButton.Font = UI_CONFIG.Font
lockButton.TextSize = 8
lockButton.TextColor3 = UI_CONFIG.White
lockButton.AutoButtonColor = false
lockButton.ZIndex = 2
Instance.new("UICorner", lockButton).CornerRadius = UDim.new(0, 4)

lockButton.MouseButton1Click:Connect(function()
    ventanaBloqueada = not ventanaBloqueada
    actualizarCandado()
    SaveConfig()
end)
actualizarCandado()

textLagger = Instance.new("TextLabel", mainFrame)
textLagger.BackgroundTransparency = 1
textLagger.Position = UDim2.new(0, 6, 0, 34)
textLagger.Size = UDim2.new(0, 60, 0, 20)
textLagger.Font = UI_CONFIG.Font
textLagger.Text = "LAGGER"
textLagger.TextColor3 = UI_CONFIG.TextColor
textLagger.TextSize = 11
textLagger.TextXAlignment = Enum.TextXAlignment.Left
textLagger.TextYAlignment = Enum.TextYAlignment.Center
textLagger.ZIndex = 2

keybindTextBox = Instance.new("TextBox", mainFrame)
keybindTextBox.Name = "KeybindTextBox"
keybindTextBox.BackgroundColor3 = UI_CONFIG.Black
keybindTextBox.BackgroundTransparency = 0.55
keybindTextBox.BorderSizePixel = 1
keybindTextBox.BorderColor3 = UI_CONFIG.BorderColor
keybindTextBox.Position = UDim2.new(0, 70, 0, 34)
keybindTextBox.Size = UDim2.new(0, 45, 0, 20)
keybindTextBox.Font = UI_CONFIG.Font
keybindTextBox.Text = keybind.Name
keybindTextBox.TextColor3 = UI_CONFIG.White
keybindTextBox.TextSize = 10
keybindTextBox.ClearTextOnFocus = true
keybindTextBox.ZIndex = 2
Instance.new("UICorner", keybindTextBox).CornerRadius = UDim.new(0, 4)

local function actualizarKeybind()
    local text = keybindTextBox.Text
    local cleanText = text:gsub("%s+", ""):upper()
    local foundKey = nil
    for _, item in ipairs(Enum.KeyCode:GetEnumItems()) do
        if item.Name:upper() == cleanText then
            foundKey = item
            break
        end
    end
    if foundKey then
        keybind = foundKey
        SaveConfig()
    end
    keybindTextBox.Text = keybind.Name
end

keybindTextBox.FocusLost:Connect(function(enterPressed)
    actualizarKeybind()
end)

toggleContainer = Instance.new("Frame", mainFrame)
toggleContainer.BackgroundColor3 = UI_CONFIG.ToggleOff
toggleContainer.BackgroundTransparency = 0.55
toggleContainer.BorderSizePixel = 1
toggleContainer.BorderColor3 = UI_CONFIG.BorderColor
toggleContainer.Position = UDim2.new(1, -54, 0, 34)
toggleContainer.Size = UDim2.new(0, 48, 0, 20)
toggleContainer.ZIndex = 2
Instance.new("UICorner", toggleContainer).CornerRadius = UDim.new(1, 0)

toggleBall = Instance.new("Frame", toggleContainer)
toggleBall.BackgroundColor3 = UI_CONFIG.White
toggleBall.BackgroundTransparency = 0.55
toggleBall.BorderSizePixel = 0
toggleBall.Size = UDim2.new(0, 16, 0, 16)
toggleBall.Position = UDim2.new(0, 2, 0.5, -8)
toggleBall.ZIndex = 2
Instance.new("UICorner", toggleBall).CornerRadius = UDim.new(1, 0)

toggleClick = Instance.new("TextButton", toggleContainer)
toggleClick.BackgroundTransparency = 1
toggleClick.Size = UDim2.new(1, 0, 1, 0)
toggleClick.ZIndex = 3
toggleClick.Font = UI_CONFIG.Font
toggleClick.Text = "OFF"
toggleClick.TextSize = 8
toggleClick.TextColor3 = UI_CONFIG.White
toggleClick.TextXAlignment = Enum.TextXAlignment.Center
toggleClick.TextYAlignment = Enum.TextYAlignment.Center
toggleClick.MouseButton1Click:Connect(toggleLagger)
toggleClick.AutoButtonColor = false

local btnY = 75
local btnW = 44
local btnH = 22
local espaciado = 4
local margenIzq = 6

btnLow = Instance.new("TextButton", mainFrame)
btnLow.Size = UDim2.new(0, btnW, 0, btnH)
btnLow.Position = UDim2.new(0, margenIzq, 0, btnY)
btnLow.Font = UI_CONFIG.Font
btnLow.Text = "LOW"
btnLow.TextColor3 = UI_CONFIG.White
btnLow.TextSize = 9
btnLow.AutoButtonColor = false
btnLow.BackgroundColor3 = UI_CONFIG.ButtonInact
btnLow.BackgroundTransparency = 0.55
btnLow.BorderSizePixel = 1
btnLow.BorderColor3 = UI_CONFIG.BorderColor
btnLow.ZIndex = 2
Instance.new("UICorner", btnLow).CornerRadius = UDim.new(0, 6)
btnLow.MouseButton1Click:Connect(function()
    nivelActual = "Low"
    actualizarBotonesNivel()
    SaveConfig()
end)

btnMid = Instance.new("TextButton", mainFrame)
btnMid.Size = UDim2.new(0, btnW, 0, btnH)
btnMid.Position = UDim2.new(0, margenIzq + btnW + espaciado, 0, btnY)
btnMid.Font = UI_CONFIG.Font
btnMid.Text = "MID"
btnMid.TextColor3 = UI_CONFIG.White
btnMid.TextSize = 9
btnMid.AutoButtonColor = false
btnMid.BackgroundColor3 = UI_CONFIG.ButtonInact
btnMid.BackgroundTransparency = 0.55
btnMid.BorderSizePixel = 1
btnMid.BorderColor3 = UI_CONFIG.BorderColor
btnMid.ZIndex = 2
Instance.new("UICorner", btnMid).CornerRadius = UDim.new(0, 6)
btnMid.MouseButton1Click:Connect(function()
    nivelActual = "Mid"
    actualizarBotonesNivel()
    SaveConfig()
end)

btnHigh = Instance.new("TextButton", mainFrame)
btnHigh.Size = UDim2.new(0, btnW, 0, btnH)
btnHigh.Position = UDim2.new(0, margenIzq + (btnW + espaciado) * 2, 0, btnY)
btnHigh.Font = UI_CONFIG.Font
btnHigh.Text = "HIGH"
btnHigh.TextColor3 = UI_CONFIG.White
btnHigh.TextSize = 9
btnHigh.AutoButtonColor = false
btnHigh.BackgroundColor3 = UI_CONFIG.ButtonInact
btnHigh.BackgroundTransparency = 0.55
btnHigh.BorderSizePixel = 1
btnHigh.BorderColor3 = UI_CONFIG.BorderColor
btnHigh.ZIndex = 2
Instance.new("UICorner", btnHigh).CornerRadius = UDim.new(0, 6)
btnHigh.MouseButton1Click:Connect(function()
    nivelActual = "High"
    actualizarBotonesNivel()
    SaveConfig()
end)

btnCrazy = Instance.new("TextButton", mainFrame)
btnCrazy.Size = UDim2.new(0, btnW, 0, btnH)
btnCrazy.Position = UDim2.new(0, margenIzq + (btnW + espaciado) * 4, 0, btnY)
btnCrazy.Font = UI_CONFIG.Font
btnCrazy.Text = "CRAZY"
btnCrazy.TextColor3 = UI_CONFIG.White
btnCrazy.TextSize = 7
btnCrazy.AutoButtonColor = false
btnCrazy.BackgroundColor3 = UI_CONFIG.ButtonInact
btnCrazy.BackgroundTransparency = 0.55
btnCrazy.BorderSizePixel = 1
btnCrazy.BorderColor3 = UI_CONFIG.BorderColor
btnCrazy.ZIndex = 2
Instance.new("UICorner", btnCrazy).CornerRadius = UDim.new(0, 6)
btnCrazy.MouseButton1Click:Connect(function()
    nivelActual = "Crazy"
    actualizarBotonesNivel()
    SaveConfig()
end)

actualizarBotonesNivel()
actualizarSwitch()
actualizarCandado()
actualizarKeybindTextBox()

local isDragging, dragStart, startPos = false, nil, nil
mainFrame.InputBegan:Connect(function(input)
    if ventanaBloqueada then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isDragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if not isDragging or ventanaBloqueada then return end
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

mainFrame.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isDragging = false
    end
end)

UserInputService.InputBegan:Connect(function(input, gp)
    if not screenGui.Parent then return end
    if gp then return end
    if UserInputService:GetFocusedTextBox() then return end
    if input.KeyCode == keybind then
        toggleLagger()
    end
end)
]===]
    local ok,err=pcall(function() loadstring(laggerScript)() end)
    if not ok then warn(".EXE LAGGER ERROR",err) end
end

function openExeInstaResetPanel()
    local cg=game:GetService("CoreGui")
    local old=cg:FindFirstChild("ExeInstaResetPanel");if old then old:Destroy();return end
    local g=Instance.new("ScreenGui");g.Name="ExeInstaResetPanel";g.ResetOnSpawn=false;g.DisplayOrder=30;g.IgnoreGuiInset=true
    if not pcall(function() g.Parent=cg end) then g.Parent=LP:WaitForChild("PlayerGui") end
    local frame=Instance.new("Frame",g);frame.Size=UDim2.new(0,150,0,76);frame.Position=UDim2.new(0.5,-75,0,60);frame.BackgroundColor3=Color3.fromRGB(150,0,0);frame.BorderSizePixel=0;frame.Active=true
    Instance.new("UICorner",frame).CornerRadius=UDim.new(0,10);local st=Instance.new("UIStroke",frame);st.Color=Color3.fromRGB(90,90,100);st.Thickness=1.2
    local top=Instance.new("Frame",frame);top.Size=UDim2.new(1,0,0,24);top.BackgroundColor3=Color3.fromRGB(190,0,0);top.BorderSizePixel=0;Instance.new("UICorner",top).CornerRadius=UDim.new(0,10)
    local title=Instance.new("TextLabel",top);title.Size=UDim2.new(1,-30,1,0);title.Position=UDim2.new(0,8,0,0);title.BackgroundTransparency=1;title.Text=".EXE INSA RESET";title.TextColor3=Color3.fromRGB(255,255,255);title.Font=Enum.Font.GothamBlack;title.TextSize=10;title.TextXAlignment=Enum.TextXAlignment.Left
    local x=Instance.new("TextButton",top);x.Size=UDim2.new(0,18,0,18);x.Position=UDim2.new(1,-22,0.5,-9);x.BackgroundColor3=Color3.fromRGB(28,28,35);x.BorderSizePixel=0;x.Text="X";x.TextColor3=Color3.fromRGB(255,255,255);x.Font=Enum.Font.GothamBlack;x.TextSize=9;Instance.new("UICorner",x).CornerRadius=UDim.new(0,5);x.MouseButton1Click:Connect(function() g:Destroy() end)
    local btn=Instance.new("TextButton",frame);btn.Size=UDim2.new(1,-16,0,24);btn.Position=UDim2.new(0,8,0,30);btn.BackgroundColor3=Color3.fromRGB(14,14,18);btn.BorderSizePixel=0;btn.Text="RESET NOW";btn.TextColor3=Color3.fromRGB(255,255,255);btn.Font=Enum.Font.GothamBlack;btn.TextSize=12;Instance.new("UICorner",btn).CornerRadius=UDim.new(0,7);Instance.new("UIStroke",btn).Color=Color3.fromRGB(90,90,100);btn.MouseButton1Click:Connect(cursedInstaReset)
    local kb=Instance.new("TextButton",frame);kb.Size=UDim2.new(0,64,0,10);kb.Position=UDim2.new(0.5,-32,0,60);kb.BackgroundColor3=Color3.fromRGB(175,0,0);kb.BorderSizePixel=0;kb.Text=(KB.InstaReset.kb and KB.InstaReset.kb.Name:upper()) or "SET KEY";kb.TextColor3=Color3.fromRGB(235,235,235);kb.Font=Enum.Font.GothamBlack;kb.TextSize=6;Instance.new("UICorner",kb).CornerRadius=UDim.new(0,5);Instance.new("UIStroke",kb).Color=Color3.fromRGB(90,90,100)
    kb.MouseButton1Click:Connect(function() exeStartKeyListen(kb,function(key) KB.InstaReset.kb=key;saveConfig() end) end)
    local dragOn,ds,sp=false,nil,nil
    frame.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragOn=true;ds=i.Position;sp=frame.Position;i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then dragOn=false end end) end end)
    UIS.InputChanged:Connect(function(i) if dragOn and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then frame.Position=UDim2.new(sp.X.Scale,sp.X.Offset+i.Position.X-ds.X,sp.Y.Scale,sp.Y.Offset+i.Position.Y-ds.Y) end end)
end

function exeStartKeyListen(btn,onSet)
    if not btn or btn:GetAttribute("Listening") then return end
    btn:SetAttribute("Listening",true)
    _anyKeyListening=true
    local prev=btn.Text
    btn.Text="..."
    btn.TextColor3=Color3.fromRGB(255,255,255)
    local started=tick()
    local conn
    conn=UIS.InputBegan:Connect(function(inp)
        if inp.KeyCode==Enum.KeyCode.Escape then
            if conn then conn:Disconnect() end
            btn:SetAttribute("Listening",false);_anyKeyListening=false;btn.Text=prev
            return
        end
        if inp.UserInputType~=Enum.UserInputType.Keyboard then return end
        if conn then conn:Disconnect() end
        btn:SetAttribute("Listening",false);_anyKeyListening=false
        btn.Text=inp.KeyCode.Name:upper()
        if onSet then onSet(inp.KeyCode) end
    end)
end

function setFovEnabled(on)
    fovEnabled=on
    if on then
        if fovConn then fovConn:Disconnect() end
        fovConn=RunService.RenderStepped:Connect(function()
            if not fovEnabled then if fovConn then fovConn:Disconnect();fovConn=nil end;return end
            if workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView=fovValue end
        end)
    else
        if fovConn then fovConn:Disconnect();fovConn=nil end
        if workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView=70 end
    end
end

function resetFovAndCamera()
    setFovEnabled(false)
    if stretchRezEnabled then disableStretchRez();if setStretchRezVisual then setStretchRezVisual(false) end end
    if workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView=70 end
end

print("ZeyHubb.vs LOADED - ALL FEATURES FIXED")
