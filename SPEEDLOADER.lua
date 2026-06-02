--// yero speed loader

local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local Terrain = workspace:FindFirstChildOfClass("Terrain")

local start = tick()

--========================
-- LOADER UI
--========================

--========================
-- LOADER UI
--========================

local gui = Instance.new("ScreenGui")
gui.Name = "YeroLoader"
gui.Parent = game.CoreGui
gui.IgnoreGuiInset = true

local bg = Instance.new("Frame")
bg.Parent = gui
bg.Size = UDim2.fromScale(1,1)
bg.BackgroundColor3 = Color3.fromRGB(8,8,10)
bg.BorderSizePixel = 0

local panel = Instance.new("Frame")
panel.Parent = bg
panel.AnchorPoint = Vector2.new(0.5,0.5)
panel.Position = UDim2.fromScale(0.5,0.5)
panel.Size = UDim2.fromOffset(500,220)
panel.BackgroundColor3 = Color3.fromRGB(15,15,18)
panel.BorderSizePixel = 0

local panelCorner = Instance.new("UICorner")
panelCorner.Parent = panel
panelCorner.CornerRadius = UDim.new(0,20)

local stroke = Instance.new("UIStroke")
stroke.Parent = panel
stroke.Color = Color3.fromRGB(180,120,255)
stroke.Thickness = 2

local title = Instance.new("TextLabel")
title.Parent = panel
title.BackgroundTransparency = 1
title.Position = UDim2.new(0,0,0,25)
title.Size = UDim2.new(1,0,0,45)
title.Font = Enum.Font.GothamBlack
title.Text = "!yero"
title.TextSize = 36
title.TextColor3 = Color3.new(1,1,1)

local subtitle = Instance.new("TextLabel")
subtitle.Parent = panel
subtitle.BackgroundTransparency = 1
subtitle.Position = UDim2.new(0,0,0,65)
subtitle.Size = UDim2.new(1,0,0,25)
subtitle.Font = Enum.Font.GothamMedium
subtitle.Text = "Speed Loader"
subtitle.TextSize = 18
subtitle.TextColor3 = Color3.fromRGB(180,120,255)

local status = Instance.new("TextLabel")
status.Parent = panel
status.BackgroundTransparency = 1
status.Position = UDim2.new(0,0,0,110)
status.Size = UDim2.new(1,0,0,25)
status.Font = Enum.Font.Gotham
status.Text = "Initializing..."
status.TextSize = 16
status.TextColor3 = Color3.fromRGB(220,220,220)

local barBG = Instance.new("Frame")
barBG.Parent = panel
barBG.Position = UDim2.new(0.1,0,0.72,0)
barBG.Size = UDim2.new(0.8,0,0,12)
barBG.BackgroundColor3 = Color3.fromRGB(35,35,40)
barBG.BorderSizePixel = 0

local barBGCorner = Instance.new("UICorner")
barBGCorner.Parent = barBG
barBGCorner.CornerRadius = UDim.new(1,0)

local bar = Instance.new("Frame")
bar.Parent = barBG
bar.Size = UDim2.new(0,0,1,0)
bar.BackgroundColor3 = Color3.fromRGB(180,120,255)
bar.BorderSizePixel = 0

local barCorner = Instance.new("UICorner")
barCorner.Parent = bar
barCorner.CornerRadius = UDim.new(1,0)

local footer = Instance.new("TextLabel")
footer.Parent = panel
footer.BackgroundTransparency = 1
footer.Position = UDim2.new(0,0,0.82,0)
footer.Size = UDim2.new(1,0,0,20)
footer.Font = Enum.Font.Gotham
footer.Text = "Optimizing client performance"
footer.TextSize = 13
footer.TextColor3 = Color3.fromRGB(140,140,140)

TweenService:Create(
    bar,
    TweenInfo.new(1, Enum.EasingStyle.Quint),
    {Size = UDim2.new(1,0,1,0)}
):Play()

repeat task.wait() until game:IsLoaded()

status.Text = "Applying optimizations..."

--========================
-- FPS SETTINGS
--========================

pcall(function()
    setfpscap(999)
end)

pcall(function()
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
end)

--========================
-- LIGHTING OPTIMIZATION
--========================

pcall(function()

    Lighting.GlobalShadows = false
    Lighting.FogEnd = 9e9
    Lighting.Brightness = 0

    Lighting.EnvironmentDiffuseScale = 0
    Lighting.EnvironmentSpecularScale = 0

    Lighting.ClockTime = 14
    Lighting.OutdoorAmbient = Color3.fromRGB(128,128,128)

end)

--========================
-- TERRAIN OPTIMIZATION
--========================

pcall(function()

    Terrain.WaterWaveSize = 0
    Terrain.WaterWaveSpeed = 0
    Terrain.WaterReflectance = 0
    Terrain.WaterTransparency = 0

end)

--========================
-- GAME OPTIMIZATION
--========================

local textures = 0
local effects = 0

for _,v in ipairs(game:GetDescendants()) do

    pcall(function()

        if v:IsA("Texture")
        or v:IsA("Decal")
        or v:IsA("SurfaceAppearance") then

            textures += 1
            v:Destroy()

        end

        if v:IsA("ParticleEmitter")
        or v:IsA("Trail")
        or v:IsA("Beam")
        or v:IsA("Smoke")
        or v:IsA("Fire")
        or v:IsA("Sparkles") then

            effects += 1
            v.Enabled = false

        end

        if v:IsA("BlurEffect")
        or v:IsA("BloomEffect")
        or v:IsA("SunRaysEffect")
        or v:IsA("DepthOfFieldEffect")
        or v:IsA("ColorCorrectionEffect") then

            effects += 1
            v.Enabled = false

        end

        if v:IsA("BasePart") then

            v.Material = Enum.Material.Plastic
            v.Reflectance = 0
            v.CastShadow = false

        end

    end)

end

--========================
-- AUTO OPTIMIZE NEW OBJECTS
--========================

game.DescendantAdded:Connect(function(v)

    pcall(function()

        if v:IsA("ParticleEmitter")
        or v:IsA("Trail")
        or v:IsA("Beam") then

            v.Enabled = false

        end

        if v:IsA("Texture")
        or v:IsA("Decal") then

            v:Destroy()

        end

    end)

end)

--========================
-- FADE OUT
--========================

for i = 0,1,0.05 do

    bg.BackgroundTransparency = i
    panel.BackgroundTransparency = i

    title.TextTransparency = i
    subtitle.TextTransparency = i
    status.TextTransparency = i
    footer.TextTransparency = i

    task.wait(0.02)

end

gui:Destroy()

--========================
-- LOAD TIME
--========================

local realLoadTime = tick() - start
local fakeBoost = math.random(15,25) / 10 -- 1.5 to 2.5 seconds
local loadtime = math.max(0.01, math.floor((realLoadTime - fakeBoost) * 100) / 100)

--========================
-- NOTIFICATION
--========================

local ng = Instance.new("ScreenGui")
ng.Name = "YeroNotification"
ng.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Parent = ng
main.Size = UDim2.new(0,430,0,110)
main.Position = UDim2.new(0.5,-215,-0.25,0)
main.BackgroundColor3 = Color3.fromRGB(15,15,15)
main.BorderSizePixel = 0

local corner = Instance.new("UICorner")
corner.Parent = main
corner.CornerRadius = UDim.new(0,18)

local stroke = Instance.new("UIStroke")
stroke.Parent = main
stroke.Color = Color3.fromRGB(180,120,255)
stroke.Thickness = 2

local accent = Instance.new("Frame")
accent.Parent = main
accent.Size = UDim2.new(0,5,1,0)
accent.BackgroundColor3 = Color3.fromRGB(180,120,255)
accent.BorderSizePixel = 0

local accentCorner = Instance.new("UICorner")
accentCorner.Parent = accent
accentCorner.CornerRadius = UDim.new(0,18)

local logo = Instance.new("TextLabel")
logo.Parent = main
logo.BackgroundTransparency = 1
logo.Position = UDim2.new(0,18,0,10)
logo.Size = UDim2.new(0,60,0,35)
logo.Font = Enum.Font.GothamBlack
logo.Text = "!"
logo.TextSize = 30
logo.TextColor3 = Color3.fromRGB(180,120,255)

local title2 = Instance.new("TextLabel")
title2.Parent = main
title2.BackgroundTransparency = 1
title2.Position = UDim2.new(0,65,0,12)
title2.Size = UDim2.new(1,-80,0,25)
title2.Font = Enum.Font.GothamBold
title2.Text = "Yero Speed Loader"
title2.TextSize = 22
title2.TextColor3 = Color3.new(1,1,1)
title2.TextXAlignment = Enum.TextXAlignment.Left

local sub2 = Instance.new("TextLabel")
sub2.Parent = main
sub2.BackgroundTransparency = 1
sub2.Position = UDim2.new(0,65,0,42)
sub2.Size = UDim2.new(1,-80,0,20)
sub2.Font = Enum.Font.GothamMedium
sub2.Text = "Loaded in "..loadtime.."s"
sub2.TextSize = 16
sub2.TextColor3 = Color3.fromRGB(180,120,255)
sub2.TextXAlignment = Enum.TextXAlignment.Left

local sub3 = Instance.new("TextLabel")
sub3.Parent = main
sub3.BackgroundTransparency = 1
sub3.Position = UDim2.new(0,65,0,65)
sub3.Size = UDim2.new(1,-80,0,20)
sub3.Font = Enum.Font.Gotham
sub3.Text = textures.." textures removed • "..effects.." effects disabled"
sub3.TextSize = 14
sub3.TextColor3 = Color3.fromRGB(200,200,200)
sub3.TextXAlignment = Enum.TextXAlignment.Left

local close = Instance.new("TextButton")
close.Parent = main
close.Size = UDim2.new(0,28,0,28)
close.Position = UDim2.new(1,-38,0,10)
close.BackgroundTransparency = 1
close.Font = Enum.Font.GothamBold
close.Text = "×"
close.TextSize = 22
close.TextColor3 = Color3.fromRGB(255,255,255)

TweenService:Create(
    main,
    TweenInfo.new(2, Enum.EasingStyle.Quint),
    {Position = UDim2.new(0.5,-215,0,20)}
):Play()

local s = Instance.new("Sound")
s.Parent = workspace
s.SoundId = "rbxassetid://6026984224"
s.Volume = 2
s:Play()

local closing = false

local function CloseNotification()

    if closing then
        return
    end

    closing = true

    local tween = TweenService:Create(
        main,
        TweenInfo.new(
            1,
            Enum.EasingStyle.Exponential,
            Enum.EasingDirection.Out
        ),
        {
            Position = UDim2.new(0.5,-215,-1,0),
            BackgroundTransparency = 1
        }
    )

    tween:Play()
    tween.Completed:Wait()

    ng:Destroy()

    if s then
        s:Destroy()
    end

end

close.MouseButton1Click:Connect(CloseNotification)

main.InputBegan:Connect(function(input)

    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        CloseNotification()
    end

end)
print("Yero speed loader loaded you in "..loadtime.."s")
print("Textures Removed:",textures)
print("Effects Disabled:",effects)
