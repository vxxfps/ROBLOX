--==================================================
-- ULTRA CINEMATIC REALISM
-- TEXTURE FIX / NO FAKE SUN
-- Created by VXX
--==================================================

-- SERVICES
local Lighting = game:GetService("Lighting")
local Terrain = workspace.Terrain
local UserSettings = UserSettings()
local GameSettings = UserSettings:GetService("UserGameSettings")

--==================================================
-- FORCE GRAPHICS TO ABSOLUTE MAX (CLIENT)
--==================================================

pcall(function()
    GameSettings.SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel10
    GameSettings.GraphicsQualityLevel = 10
end)

--==================================================
-- CORE RENDER (PESA MUITO)
--==================================================

Lighting.Technology = Enum.Technology.Future
Lighting.GlobalShadows = true
Lighting.ShadowSoftness = 0.65
Lighting.ExposureCompensation = -0.08
Lighting.Brightness = 2

Lighting.EnvironmentDiffuseScale = 1.35
Lighting.EnvironmentSpecularScale = 1.35

--==================================================
-- VISIBILITY / RENDER DISTANCE
--==================================================

Lighting.FogStart = 0
Lighting.FogEnd = 450000

--==================================================
-- GARANTIR QUE NÃO EXISTE SOL FAKE
--==================================================

for _,v in pairs(Lighting:GetChildren()) do
    if v:IsA("SunRaysEffect") then
        v:Destroy()
    end
end

--==================================================
-- ATMOSPHERE (USA SOMENTE O SOL DO JOGO)
--==================================================

local atmosphere = Lighting:FindFirstChild("Ultra_Atmosphere")
if not atmosphere then
    atmosphere = Instance.new("Atmosphere")
    atmosphere.Name = "Ultra_Atmosphere"
    atmosphere.Parent = Lighting
end

atmosphere.Density = 0.28
atmosphere.Offset = 0.1
atmosphere.Color = Color3.fromRGB(255, 240, 220)
atmosphere.Decay = Color3.fromRGB(120, 105, 90)
atmosphere.Glare = 0.18
atmosphere.Haze = 0.45

--==================================================
-- CINEMATIC COLOR GRADING (FILM LOOK)
--==================================================

local colorCorrection = Lighting:FindFirstChild("Cinema_Color")
if not colorCorrection then
    colorCorrection = Instance.new("ColorCorrectionEffect")
    colorCorrection.Name = "Cinema_Color"
    colorCorrection.Parent = Lighting
end

colorCorrection.TintColor = Color3.fromRGB(255, 235, 215)
colorCorrection.Saturation = 0.10
colorCorrection.Contrast = 0.26
colorCorrection.Brightness = -0.04

Lighting.Ambient = Color3.fromRGB(100, 95, 90)
Lighting.OutdoorAmbient = Color3.fromRGB(165, 160, 150)

--==================================================
-- CINEMATIC BLOOM (CONTROLADO)
--==================================================

local bloom = Lighting:FindFirstChild("Cinema_Bloom")
if not bloom then
    bloom = Instance.new("BloomEffect")
    bloom.Name = "Cinema_Bloom"
    bloom.Parent = Lighting
end

bloom.Intensity = 0.14
bloom.Size = 20
bloom.Threshold = 0.9

--==================================================

--==================================================
-- WATER (REALISTA / PESADA)
--==================================================

Terrain.WaterTransparency = 0.9
Terrain.WaterReflectance = 3
Terrain.WaterWaveSize = 0.15
Terrain.WaterWaveSpeed = 10


local Lighting = game:GetService("Lighting")

-- Remove outros SunRays duplicados
for _,v in pairs(Lighting:GetChildren()) do
    if v:IsA("SunRaysEffect") and v.Name ~= "Custom_SunRays" then
        v:Destroy()
    end
end

-- Cria ou reutiliza SunRays
local sunRays = Lighting:FindFirstChild("Custom_SunRays")
if not sunRays then
    sunRays = Instance.new("SunRaysEffect")
    sunRays.Name = "Custom_SunRays"
    sunRays.Parent = Lighting
end

--==================================================
-- CONFIGURAÇÃO DOS RAIOS DE SOL
--==================================================

sunRays.Intensity = 0.100   -- força do raio
sunRays.Spread = 1.18      -- espalhamento