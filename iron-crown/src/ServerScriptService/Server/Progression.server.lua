local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Shared.ChapterConfig)
local Remotes = ReplicatedStorage:WaitForChild("Remotes")
local profiles
repeat
    task.wait()
    profiles = _G.IronCrownProfiles
until profiles

local function syncStats(player, profile)
    local stats = player:FindFirstChild("leaderstats")
    if stats then
        stats.Level.Value = profile.Level
        stats.Insight.Value = profile.Insight
    end
    Remotes.StoryUpdate:FireClient(player, profile)
end

local function award(player, xp, insight)
    local profile = profiles[player]
    if not profile then return end
    profile.XP += xp
    profile.Insight += insight
    local newLevel = math.floor(profile.XP / 250) + 1
    if newLevel > profile.Level then
        local gained = newLevel - profile.Level
        profile.Level = newLevel
        profile.UpgradePoints += gained * 2
        Remotes.Notify:FireClient(player, "LEVEL UP — " .. newLevel .. "  |  Upgrade points +" .. (gained * 2))
    end
    syncStats(player, profile)
end

local function completeMission(player, missionId, optional)
    local profile = profiles[player]
    if not profile then return end
    local chapter = Config.Chapters[profile.ChapterIndex]
    if not chapter then return end
    if not optional and chapter.MainMissions[profile.MissionIndex] ~= missionId then return end
    local key = chapter.Id .. ":" .. missionId
    local completed = optional and profile.CompletedSideStories or profile.CompletedMissions
    if completed[key] then return end
    completed[key] = true
    award(player, optional and 90 or 180, optional and 40 or 75)
    Remotes.Notify:FireClient(player, (optional and "SIDE STORY COMPLETE: " or "CHAPTER MISSION COMPLETE: ") .. missionId)

    if not optional then
        local nextIndex = profile.MissionIndex + 1
        if nextIndex > #chapter.MainMissions then
            if profile.ChapterIndex < #Config.Chapters then
                profile.ChapterIndex += 1
                profile.MissionIndex = 1
                local nextChapter = Config.Chapters[profile.ChapterIndex]
                Remotes.Notify:FireClient(player, "NEW CHAPTER: " .. nextChapter.Name)
            else
                profile.MissionIndex = #chapter.MainMissions
                Remotes.Notify:FireClient(player, "PART ONE COMPLETE — THE LAST HORIZON.")
            end
        else
            profile.MissionIndex = nextIndex
        end
    end
    syncStats(player, profile)
end

_G.IronCrownCompleteMission = completeMission

Remotes.UpgradeRequest.OnServerEvent:Connect(function(player, statName)
    local profile = profiles[player]
    if not profile or type(statName) ~= "string" then return end
    if not profile.Stats[statName] or profile.UpgradePoints < 1 then return end
    profile.Stats[statName] += 1
    profile.UpgradePoints -= 1
    Remotes.Notify:FireClient(player, statName .. " upgraded.")
    syncStats(player, profile)
end)

Players.PlayerAdded:Connect(function(player)
    task.wait(2)
    local profile = profiles[player]
    if profile then syncStats(player, profile) end
end)
