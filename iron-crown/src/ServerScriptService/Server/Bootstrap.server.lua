local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DataStoreService = game:GetService("DataStoreService")

local remotes = ReplicatedStorage:FindFirstChild("Remotes") or Instance.new("Folder")
remotes.Name = "Remotes"
remotes.Parent = ReplicatedStorage

local function ensureRemote(name, className)
    local remote = remotes:FindFirstChild(name) or Instance.new(className)
    remote.Name = name
    remote.Parent = remotes
    return remote
end

ensureRemote("Notify", "RemoteEvent")
ensureRemote("CombatRequest", "RemoteEvent")
ensureRemote("StoryUpdate", "RemoteEvent")
ensureRemote("GetProfile", "RemoteFunction")
ensureRemote("UpgradeRequest", "RemoteEvent")

local store = DataStoreService:GetDataStore("IronCrown_PartOne_v1")
local profiles = {}

local function freshProfile()
    return {
        Level = 1,
        XP = 0,
        Insight = 0,
        ChapterIndex = 1,
        MissionIndex = 1,
        CompletedMissions = {},
        CompletedSideStories = {},
        UpgradePoints = 0,
        Stats = {Vitality = 0, Might = 0, Focus = 0, Resolve = 0},
        UnlockedAbilities = {IronStrike = true},
    }
end

local function reconcile(data)
    local defaults = freshProfile()
    if type(data) ~= "table" then return defaults end
    for key, value in pairs(defaults) do
        if data[key] == nil then data[key] = value end
    end
    if type(data.Stats) ~= "table" then data.Stats = defaults.Stats end
    for stat, value in pairs(defaults.Stats) do
        if data.Stats[stat] == nil then data.Stats[stat] = value end
    end
    if type(data.CompletedMissions) ~= "table" then data.CompletedMissions = {} end
    if type(data.CompletedSideStories) ~= "table" then data.CompletedSideStories = {} end
    if type(data.UnlockedAbilities) ~= "table" then data.UnlockedAbilities = {IronStrike = true} end
    return data
end

local function save(player)
    local profile = profiles[player]
    if not profile then return end
    local ok, err = pcall(function()
        store:SetAsync("player_" .. player.UserId, profile)
    end)
    if not ok then warn("[IronCrown] Save failed for " .. player.Name .. ": " .. tostring(err)) end
end

Players.PlayerAdded:Connect(function(player)
    local ok, result = pcall(function()
        return store:GetAsync("player_" .. player.UserId)
    end)
    profiles[player] = reconcile(ok and result or nil)

    local leaderstats = Instance.new("Folder")
    leaderstats.Name = "leaderstats"
    leaderstats.Parent = player

    local level = Instance.new("IntValue")
    level.Name = "Level"
    level.Value = profiles[player].Level
    level.Parent = leaderstats

    local insight = Instance.new("IntValue")
    insight.Name = "Insight"
    insight.Value = profiles[player].Insight
    insight.Parent = leaderstats

    remotes.StoryUpdate:FireClient(player, profiles[player])
    remotes.Notify:FireClient(player, "Your story begins in Frostvale.")
end)

Players.PlayerRemoving:Connect(function(player)
    save(player)
    profiles[player] = nil
end)

game:BindToClose(function()
    for _, player in ipairs(Players:GetPlayers()) do
        save(player)
    end
end)

remotes.GetProfile.OnServerInvoke = function(player)
    return profiles[player] or freshProfile()
end

_G.IronCrownProfiles = profiles
_G.IronCrownFreshProfile = freshProfile
