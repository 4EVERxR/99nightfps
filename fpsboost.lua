local map = workspace:WaitForChild("Map")

local function clearMap()
    for _, folderName in ipairs({"Landmarks", "Foliage"}) do
        local folder = map:FindFirstChild(folderName)
        if folder then
            for _, obj in ipairs(folder:GetChildren()) do
                obj:Destroy()
            end
        end
    end
end

local function cleanObject(obj)
    if obj:IsA("BasePart") then
        obj.CastShadow = false
        obj.Material = Enum.Material.SmoothPlastic
        obj.Reflectance = 0
        obj.Color = Color3.new(0.8, 0.8, 0.8)
    elseif obj:IsA("Texture") or obj:IsA("Decal") or obj:IsA("SurfaceAppearance") then
        obj:Destroy()
    end
end

local function deepClean(parent)
    for _, obj in ipairs(parent:GetDescendants()) do
        cleanObject(obj)
    end
end

local Lighting = game:GetService("Lighting")
Lighting.GlobalShadows = false
Lighting.FogEnd = 100000
Lighting.Brightness = 1
Lighting.EnvironmentDiffuseScale = 0
Lighting.EnvironmentSpecularScale = 0
Lighting.Ambient = Color3.new(1, 1, 1)
Lighting.OutdoorAmbient = Color3.new(1, 1, 1)

for _, obj in ipairs(Lighting:GetChildren()) do
    if obj:IsA("Atmosphere") or obj:IsA("BloomEffect") or obj:IsA("SunRaysEffect") or obj:IsA("ColorCorrectionEffect") then
        obj:Destroy()
    end
end

clearMap()
deepClean(workspace)

workspace.DescendantAdded:Connect(cleanObject)
