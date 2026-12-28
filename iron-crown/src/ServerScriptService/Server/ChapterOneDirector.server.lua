-- ChapterOneDirector.server.lua
-- Server-authoritative Chapter 1 mission flow. Part One is designed for one player.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Remotes = ReplicatedStorage:WaitForChild("Remotes")
local world = Workspace:WaitForChild("World")
local enemies = Workspace:WaitForChild("Enemies")

local function notify(player, message)
    Remotes.Notify:FireClient(player, message)
end

local function makePromptPart(name, position, color, action, object, callback)
    local part = Instance.new("Part")
    part.Name = name
    part.Size = Vector3.new(4, 5, 4)
    part.Position = position
    part.Anchored = true
    part.Color = color
    part.Material = Enum.Material.Wood
    part.Parent = world

    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText = action
    prompt.ObjectText = object
    prompt.KeyboardKeyCode = Enum.KeyCode.E
    prompt.HoldDuration = 0.35
    prompt.MaxActivationDistance = 11
    prompt.RequiresLineOfSight = false
    prompt.Parent = part
    prompt.Triggered:Connect(callback)
    return part
end

local function getProfile(player)
    local profiles = _G.IronCrownProfiles
    return profiles and profiles[player]
end

local function currentMission(player)
    local profile = getProfile(player)
    if not profile then return nil end
    local chapter = require(ReplicatedStorage.Shared.ChapterConfig).Chapters[1]
    return chapter.MainMissions[profile.MissionIndex or 1]
end

local function setObjective(player, text)
    Remotes.StoryUpdate:FireClient(player, {Objective = text})
end

local function complete(player, mission)
    if currentMission(player) ~= mission then return false end
    local finish = _G.IronCrownCompleteMission
    if finish then finish(player, mission, false) end
    return true
end

-- Wait for the procedural world builder before replacing its prototype interaction.
task.wait(2)
local oldKeeper = world:FindFirstChild("RefugeKeeper")
if oldKeeper then
    local oldPrompt = oldKeeper:FindFirstChildOfClass("ProximityPrompt")
    if oldPrompt then oldPrompt:Destroy() end
end

local talked = {}
local function talkOnce(player, key, message)
    talked[player] = talked[player] or {}
    if talked[player][key] then
        notify(player, "You have already spoken with them.")
        return false
    end
    talked[player][key] = true
    notify(player, message)
    return true
end

makePromptPart("TomasVeyr", Vector3.new(-18, 3, 12), Color3.fromRGB(104, 78, 57), "Speak", "Tomas Veyr", function(player)
    if currentMission(player) ~= "The Long Winter" then return end
    if talkOnce(player, "Tomas", "TOMAS: A good repair begins with patience. Check the stove, then help your mother prepare the medicine.") then
        player:SetAttribute("LongWinter_Tomas", true)
        setObjective(player, "Speak with Mara by the shelter.")
    end
end)

makePromptPart("MaraVeyr", Vector3.new(18, 3, 12), Color3.fromRGB(126, 91, 78), "Speak", "Mara Veyr", function(player)
    if currentMission(player) ~= "The Long Winter" then return end
    if not player:GetAttribute("LongWinter_Tomas") then
        notify(player, "MARA: Find your father first. He needs your help.")
        return
    end
    if talkOnce(player, "Mara", "MARA: The snow is getting worse. Take this medicine to the refuge keeper. And Viktor... be kind, even when the world is not.") then
        player:SetAttribute("LongWinter_Mara", true)
        setObjective(player, "Take Mara's medicine to Edda at the Refuge.")
    end
end)

makePromptPart("MedicineBundle", Vector3.new(4, 2, 31), Color3.fromRGB(170, 145, 95), "Deliver", "Medicine Bundle", function(player)
    if currentMission(player) ~= "The Long Winter" then return end
    if not player:GetAttribute("LongWinter_Mara") then
        notify(player, "You should speak with Mara first.")
        return
    end
    if complete(player, "The Long Winter") then
        notify(player, "EDDA: You came through the storm. That matters more than you know.")
        setObjective(player, "Chapter 1 — A Door Left Open: search the abandoned workshop for supplies.")
    end
end)

makePromptPart("SupplyCrate", Vector3.new(130, 2, -56), Color3.fromRGB(116, 91, 62), "Search", "Workshop Supply Crate", function(player)
    if currentMission(player) ~= "A Door Left Open" then return end
    if player:GetAttribute("DoorLeftOpen_Crate") then return end
    player:SetAttribute("DoorLeftOpen_Crate", true)
    notify(player, "You found medicine, a torn patrol order, and fresh tracks. Someone has been here recently.")
    setObjective(player, "Defeat the two ridge scouts guarding the trail.")
end)

local scoutKills = {}
local function trackScout(model)
    local humanoid = model:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end
    humanoid.Died:Connect(function()
        for _, player in ipairs(Players:GetPlayers()) do
            if currentMission(player) == "A Door Left Open" and player:GetAttribute("DoorLeftOpen_Crate") then
                scoutKills[player] = (scoutKills[player] or 0) + 1
                if scoutKills[player] >= 2 then
                    if complete(player, "A Door Left Open") then
                        notify(player, "The scouts are down. The Refuge needs help before nightfall.")
                        setObjective(player, "Chapter 1 — The Refuge: speak with Edda and secure the shelter.")
                    end
                else
                    notify(player, "Ridge scout defeated. One more threat remains.")
                end
            end
        end
    end)
end
for _, enemy in ipairs(enemies:GetChildren()) do trackScout(enemy) end
enemies.ChildAdded:Connect(trackScout)

makePromptPart("RefugeEdda", Vector3.new(18, 3, 28), Color3.fromRGB(143, 117, 91), "Speak", "Edda, Refuge Keeper", function(player)
    if currentMission(player) ~= "The Refuge" then return end
    if player:GetAttribute("Refuge_Supplies") == nil then player:SetAttribute("Refuge_Supplies", 0) end
    notify(player, "EDDA: We need timber, food and clean cloth. Search the marked supply spots around the square.")
    setObjective(player, "Secure three refuge supply caches.")
end)

local cachePositions = {
    Vector3.new(-48, 2, 35),
    Vector3.new(52, 2, 42),
    Vector3.new(8, 2, -42),
}
for index, position in ipairs(cachePositions) do
    makePromptPart("RefugeCache" .. index, position, Color3.fromRGB(91, 112, 94), "Collect", "Refuge Supply Cache", function(player)
        if currentMission(player) ~= "The Refuge" then return end
        local key = "RefugeCache_" .. index
        if player:GetAttribute(key) then return end
        player:SetAttribute(key, true)
        local count = (player:GetAttribute("Refuge_Supplies") or 0) + 1
        player:SetAttribute("Refuge_Supplies", count)
        notify(player, "Supplies secured (" .. count .. "/3).")
        if count >= 3 and complete(player, "The Refuge") then
            notify(player, "The Refuge has enough to survive the week. A signal fire burns on the ridge.")
            setObjective(player, "Chapter 1 — Smoke on the Ridge: investigate the signal fire.")
        end
    end)
end

makePromptPart("RidgeSignalFire", Vector3.new(-118, 3, -150), Color3.fromRGB(194, 90, 49), "Investigate", "Signal Fire", function(player)
    if currentMission(player) ~= "Smoke on the Ridge" then return end
    if player:GetAttribute("RidgeSignal_Seen") then return end
    player:SetAttribute("RidgeSignal_Seen", true)
    notify(player, "The fire is a signal. A raider captain is directing patrols from the ridge.")
    local boss = Instance.new("Model")
    boss.Name = "Ridge Captain"
    boss.Parent = enemies
    local root = Instance.new("Part")
    root.Name = "HumanoidRootPart"
    root.Size = Vector3.new(4, 6, 3)
    root.Position = Vector3.new(-118, 5, -132)
    root.Color = Color3.fromRGB(55, 63, 72)
    root.Material = Enum.Material.Metal
    root.Parent = boss
    local humanoid = Instance.new("Humanoid")
    humanoid.MaxHealth = 220
    humanoid.Health = 220
    humanoid.DisplayName = "Ridge Captain"
    humanoid.Parent = boss
    boss.PrimaryPart = root
    humanoid.Died:Connect(function()
        if complete(player, "Smoke on the Ridge") then
            notify(player, "CHAPTER 1 COMPLETE — the occupation is organized. A stranger has heard of your courage.")
            setObjective(player, "Chapter 1 complete. Explore Frostvale and finish any optional stories.")
        end
    end)
    setObjective(player, "Defeat the Ridge Captain.")
end)

-- Optional exploration story: the heirloom can be found at the ravine without blocking the main story.
makePromptPart("LostLocket", Vector3.new(-205, 2, 88), Color3.fromRGB(181, 160, 125), "Recover", "Silver Locket", function(player)
    local profile = getProfile(player)
    if not profile then return end
    local key = "AshesInTheSnow:The Lost Locket"
    profile.CompletedSideStories = profile.CompletedSideStories or {}
    if profile.CompletedSideStories[key] then
        notify(player, "The locket has already been returned.")
        return
    end
    profile.CompletedSideStories[key] = true
    profile.XP = (profile.XP or 0) + 90
    profile.Insight = (profile.Insight or 0) + 40
    notify(player, "SIDE STORY COMPLETE: The Lost Locket — the initials inside match Mara's.")
    Remotes.StoryUpdate:FireClient(player, profile)
end)

Players.PlayerRemoving:Connect(function(player)
    talked[player] = nil
    scoutKills[player] = nil
end)

task.delay(3, function()
    for _, player in ipairs(Players:GetPlayers()) do
        if currentMission(player) == "The Long Winter" then
            setObjective(player, "Speak with Tomas near the Refuge hall.")
        end
    end
end)
