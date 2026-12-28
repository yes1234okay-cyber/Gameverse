local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local world = Workspace:FindFirstChild("World") or Instance.new("Folder")
world.Name = "World"
world.Parent = Workspace
world:ClearAllChildren()

local enemies = Workspace:FindFirstChild("Enemies") or Instance.new("Folder")
enemies.Name = "Enemies"
enemies.Parent = Workspace
enemies:ClearAllChildren()

local function part(parent, name, size, position, color, material)
    local p = Instance.new("Part")
    p.Name = name
    p.Size = size
    p.Position = position
    p.Anchored = true
    p.Color = color
    p.Material = material or Enum.Material.Slate
    p.TopSurface = Enum.SurfaceType.Smooth
    p.BottomSurface = Enum.SurfaceType.Smooth
    p.Parent = parent
    return p
end

local function label(adornee, text)
    local gui = Instance.new("BillboardGui")
    gui.Size = UDim2.fromOffset(230, 48)
    gui.StudsOffset = Vector3.new(0, 4, 0)
    gui.AlwaysOnTop = true
    gui.Parent = adornee
    local t = Instance.new("TextLabel")
    t.Size = UDim2.fromScale(1, 1)
    t.BackgroundTransparency = 1
    t.Font = Enum.Font.GothamBold
    t.Text = text
    t.TextColor3 = Color3.fromRGB(235, 239, 242)
    t.TextStrokeTransparency = 0.35
    t.TextScaled = true
    t.Parent = gui
end

local snow = Color3.fromRGB(204, 218, 226)
local stone = Color3.fromRGB(67, 77, 88)
local pine = Color3.fromRGB(29, 75, 61)
local iron = Color3.fromRGB(32, 42, 52)

part(world, "FrostvaleTerrain", Vector3.new(620, 10, 620), Vector3.new(0, -7, 0), snow, Enum.Material.Snow)
part(world, "RefugeSquare", Vector3.new(110, 2, 90), Vector3.new(0, -1, 25), Color3.fromRGB(133, 148, 154), Enum.Material.Cobblestone)

local hall = part(world, "RefugeHall", Vector3.new(48, 22, 34), Vector3.new(0, 11, 0), stone)
part(world, "RefugeRoof", Vector3.new(55, 5, 40), Vector3.new(0, 24, 0), iron, Enum.Material.Metal)
label(hall, "FROSTVALE REFUGE")

local workshop = part(world, "AbandonedWorkshop", Vector3.new(42, 18, 38), Vector3.new(130, 8, -85), iron, Enum.Material.Metal)
label(workshop, "ABANDONED WORKSHOP")

for i = 1, 16 do
    local x = ((i - 1) % 4) * 62 - 105
    local z = -85 - math.floor((i - 1) / 4) * 64
    part(world, "PineTrunk", Vector3.new(5, 27, 5), Vector3.new(x, 7, z), Color3.fromRGB(78, 58, 43), Enum.Material.Wood)
    local crown = part(world, "PineCanopy", Vector3.new(24, 27, 24), Vector3.new(x, 23, z), pine, Enum.Material.Grass)
    crown.Shape = Enum.PartType.Ball
end

local elder = part(world, "RefugeKeeper", Vector3.new(3, 6, 3), Vector3.new(18, 3, 28), Color3.fromRGB(170, 143, 112), Enum.Material.SmoothPlastic)
label(elder, "REFUGE KEEPER")
local prompt = Instance.new("ProximityPrompt")
prompt.ActionText = "Speak"
prompt.ObjectText = "Refuge Keeper"
prompt.KeyboardKeyCode = Enum.KeyCode.E
prompt.HoldDuration = 0.25
prompt.MaxActivationDistance = 12
prompt.Parent = elder
prompt.Triggered:Connect(function(player)
    ReplicatedStorage.Remotes.Notify:FireClient(player, "REFUGE KEEPER: The ridge fires are back. Find out who is watching the valley.")
    local complete = _G.IronCrownCompleteMission
    if complete then complete(player, "The Long Winter", false) end
end)

local function makeEnemy(name, position, health)
    local model = Instance.new("Model")
    model.Name = name
    model.Parent = enemies
    local root = Instance.new("Part")
    root.Name = "HumanoidRootPart"
    root.Size = Vector3.new(3, 5, 2)
    root.Position = position
    root.Anchored = false
    root.Color = Color3.fromRGB(93, 65, 59)
    root.Material = Enum.Material.Metal
    root.Parent = model
    local humanoid = Instance.new("Humanoid")
    humanoid.MaxHealth = health
    humanoid.Health = health
    humanoid.DisplayName = name
    humanoid.Parent = model
    model.PrimaryPart = root
    label(root, name)
    humanoid.Died:Connect(function()
        task.delay(3, function()
            if model.Parent then model:Destroy() end
        end)
    end)
    return model
end

for i = 1, 5 do
    makeEnemy("Ridge Scout", Vector3.new(-45 + i * 19, 4, -55 - i * 13), 65)
end

local spawn = Instance.new("SpawnLocation")
spawn.Name = "FrostvaleSpawn"
spawn.Size = Vector3.new(12, 1, 12)
spawn.Position = Vector3.new(0, 2, 58)
spawn.Anchored = true
spawn.Neutral = true
spawn.Parent = world

local lighting = game:GetService("Lighting")
lighting.ClockTime = 16.7
lighting.Brightness = 2
lighting.Ambient = Color3.fromRGB(105, 116, 130)
lighting.OutdoorAmbient = Color3.fromRGB(132, 145, 158)
lighting.FogColor = Color3.fromRGB(173, 191, 204)
lighting.FogEnd = 460
