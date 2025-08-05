local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local LocalPlayer = Players.LocalPlayer

-- === LOADING GUI ===
local loadingGui = Instance.new("ScreenGui")
loadingGui.Name = "EpicLoadingGui"
loadingGui.IgnoreGuiInset = true
loadingGui.ResetOnSpawn = false
loadingGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- === BACKGROUND ===
local bg = Instance.new("Frame")
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
bg.BackgroundTransparency = 0
bg.Parent = loadingGui

local gradient = Instance.new("UIGradient", bg)
gradient.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 35, 35)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(25, 25, 25)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(35, 35, 35))
}
gradient.Rotation = 45

local glow = Instance.new("Frame")
glow.Size = UDim2.new(1, 0, 1, 0)
glow.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
glow.BackgroundTransparency = 0.95
glow.Parent = bg
glow.ZIndex = 0

local glowGradient = Instance.new("UIGradient", glow)
glowGradient.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(240, 240, 240)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
}
glowGradient.Rotation = 45

-- === PARTICLE CONTAINER ===
local particleContainer = Instance.new("Frame")
particleContainer.Size = UDim2.new(1, 0, 1, 0)
particleContainer.BackgroundTransparency = 1
particleContainer.Parent = loadingGui
particleContainer.ZIndex = 1

local particleCount = 80
local particles = {}

for i = 1, particleCount do
	local p = Instance.new("Frame")
	local size = math.random(4, 8)
	p.Size = UDim2.new(0, size, 0, size)
	p.Position = UDim2.new(math.random(), 0, math.random(), 0)
	p.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	p.BackgroundTransparency = 0.4 + math.random() * 0.3
	p.BorderSizePixel = 0
	p.ZIndex = 1
	p.Parent = particleContainer

	local corner = Instance.new("UICorner", p)
	corner.CornerRadius = UDim.new(1, 0)

	local glowFrame = Instance.new("Frame")
	glowFrame.Size = UDim2.new(2, 0, 2, 0)
	glowFrame.Position = UDim2.new(-0.5, 0, -0.5, 0)
	glowFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	glowFrame.BackgroundTransparency = 0.9
	glowFrame.ZIndex = 0
	glowFrame.Parent = p

	local glowCorner = Instance.new("UICorner", glowFrame)
	glowCorner.CornerRadius = UDim.new(1, 0)

	table.insert(particles, p)
end

-- === PANEL ===
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 460, 0, 220)
frame.Position = UDim2.new(0.5, -230, 0.5, -110)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BackgroundTransparency = 0.18
frame.BorderSizePixel = 0
frame.Parent = loadingGui
frame.ZIndex = 10
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 25)

local stroke = Instance.new("UIStroke", frame)
stroke.Color = Color3.fromRGB(255, 255, 255)
stroke.Thickness = 1.4
stroke.Transparency = 0.6

-- === TEXT LABELS ===
local label = Instance.new("TextLabel")
label.Size = UDim2.new(1, 0, 0, 50)
label.Position = UDim2.new(0, 0, 0, 40)
label.BackgroundTransparency = 1
label.Text = ""
label.TextColor3 = Color3.fromRGB(245, 245, 245)
label.Font = Enum.Font.GothamBlack
label.TextSize = 38
label.Parent = frame
label.ZIndex = 11
label.TextStrokeTransparency = 0.85

local subLabel = Instance.new("TextLabel")
subLabel.Size = UDim2.new(1, 0, 0, 24)
subLabel.Position = UDim2.new(0, 0, 0, 90)
subLabel.BackgroundTransparency = 1
subLabel.Text = "Lütfen Bekleyin..."
subLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
subLabel.Font = Enum.Font.Gotham
subLabel.TextSize = 18
subLabel.TextTransparency = 1
subLabel.Parent = frame
subLabel.ZIndex = 11
subLabel.TextStrokeTransparency = 0.9

-- === SPINNER ===
local spinner = Instance.new("Frame")
spinner.Size = UDim2.new(0, 75, 0, 75)
spinner.Position = UDim2.new(0.5, -37, 1, -105)
spinner.BackgroundTransparency = 1
spinner.Parent = frame
spinner.ZIndex = 12

local circle = Instance.new("ImageLabel")
circle.Size = UDim2.new(1, 0, 1, 0)
circle.BackgroundTransparency = 1
circle.Image = "rbxassetid://3570695787"
circle.ImageColor3 = Color3.fromRGB(255, 255, 255)
circle.ImageTransparency = 0.45
circle.Parent = spinner

local neonRing = Instance.new("ImageLabel")
neonRing.Size = UDim2.new(1, 0, 1, 0)
neonRing.BackgroundTransparency = 1
neonRing.Image = "rbxassetid://6023426915"
neonRing.ImageColor3 = Color3.fromRGB(255, 255, 255)
neonRing.ImageTransparency = 0.6
neonRing.Parent = spinner

local pulse = Instance.new("Frame")
pulse.Size = UDim2.new(0, 38, 0, 38)
pulse.Position = UDim2.new(0.5, -19, 0.5, -19)
pulse.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
pulse.BackgroundTransparency = 0.7
pulse.Parent = spinner
Instance.new("UICorner", pulse).CornerRadius = UDim.new(1, 0)
pulse.ZIndex = 13

-- Pulse animasyonu
local pulseTweenInfo = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
local pulseTween = TweenService:Create(pulse, pulseTweenInfo, {Size = UDim2.new(0, 58, 0, 58), BackgroundTransparency = 1})
pulseTween:Play()

-- === MUSIC ===
local music = Instance.new("Sound")
music.SoundId = "rbxassetid://1843520514"
music.Volume = 0
music.Looped = true
music.Parent = SoundService
music:Play()
TweenService:Create(music, TweenInfo.new(3), {Volume = 0.3}):Play()

-- Animation vars
local rotation = 0
local particleSpeed = 0.02

-- Panel start small & transparent (for fade-in)
frame.Size = UDim2.new(0, 0, 0, 0)
frame.BackgroundTransparency = 1
label.TextTransparency = 1
subLabel.TextTransparency = 1
spinner.Rotation = 0

-- Fade in animation
TweenService:Create(frame, TweenInfo.new(1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
	Size = UDim2.new(0, 460, 0, 220),
	BackgroundTransparency = 0.18,
}):Play()
TweenService:Create(label, TweenInfo.new(1), {TextTransparency = 0}):Play()
TweenService:Create(subLabel, TweenInfo.new(1), {TextTransparency = 0}):Play()

-- Typewriter effect
local textToShow = "Yükleniyor..."
task.spawn(function()
	for i = 1, #textToShow do
		label.Text = string.sub(textToShow, 1, i)
		task.wait(0.04)
	end
end)

local connection
connection = RunService.RenderStepped:Connect(function(dt)
	rotation = (rotation + dt * 220) % 360
	spinner.Rotation = rotation

	local color = Color3.fromRGB(255, 255, 255)
	stroke.Color = color
	neonRing.ImageColor3 = color
	pulse.BackgroundColor3 = color
	label.TextColor3 = color
	subLabel.TextColor3 = color

	-- Move particles upward
	for _, p in pairs(particles) do
		local pos = p.Position
		local newY = pos.Y.Scale - dt * particleSpeed
		if newY < 0 then
			newY = 1
			p.Position = UDim2.new(math.random(), 0, newY, 0)
		else
			p.Position = UDim2.new(pos.X.Scale, 0, newY, 0)
		end
	end
end)

-- === WELCOME GUI (hidden initially) ===
local welcomeGui = Instance.new("ScreenGui")
welcomeGui.Name = "WelcomeGui"
welcomeGui.IgnoreGuiInset = true
welcomeGui.ResetOnSpawn = false
welcomeGui.Enabled = false
welcomeGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local finalText = Instance.new("TextLabel")
finalText.Size = UDim2.new(1, 0, 1, 0)
finalText.Position = UDim2.new(0, 0, 0, 0)
finalText.BackgroundTransparency = 1
finalText.Text = "HOŞ GELDİNİZ!"
finalText.TextColor3 = Color3.fromRGB(245, 245, 245)
finalText.Font = Enum.Font.GothamBlack
finalText.TextSize = 90
finalText.TextStrokeColor3 = Color3.fromRGB(180, 180, 180)
finalText.TextStrokeTransparency = 0
finalText.AnchorPoint = Vector2.new(0.5, 0.5)
finalText.Position = UDim2.new(0.5, 0, 0.5, 0)
finalText.ZIndex = 20
finalText.TextTransparency = 1
finalText.Parent = welcomeGui

-- MAIN SCRIPT URL
local mainScriptURL = "https://raw.githubusercontent.com/Salakege31/main/refs/heads/main/anamaişn.lua" -- burayı kendi script URL'n ile değiştir

-- Close animation & load main script
task.delay(5, function()
	local tween1 = TweenService:Create(frame, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Size = UDim2.new(0, 0, 0, 0),
		BackgroundTransparency = 1,
	})
	local tween2 = TweenService:Create(bg, TweenInfo.new(1.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1})
	local tweenMusic = TweenService:Create(music, TweenInfo.new(2), {Volume = 0})

	tween1:Play()
	tween2:Play()
	tweenMusic:Play()

	task.wait(1.4)

	loadingGui:Destroy()
	welcomeGui.Enabled = true

	TweenService:Create(finalText, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
	TweenService:Create(finalText, TweenInfo.new(2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {TextSize = 160}):Play()
	
	-- Main scripti yüklüyoruz
	local success, err = pcall(function()
		local code = game:HttpGet(mainScriptURL)
		loadstring(code)()
	end)
	if not success then
		warn("Main script yüklenirken hata oluştu:", err)
	end
end)

-- Welcome GUI 3 saniye açık kalıp kapanacak
task.delay(8, function()
	local fadeOutTween = TweenService:Create(finalText, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 1})
	fadeOutTween:Play()
	fadeOutTween.Completed:Wait()
	welcomeGui:Destroy()
end)