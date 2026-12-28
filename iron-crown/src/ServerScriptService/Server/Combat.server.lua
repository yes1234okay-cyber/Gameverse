local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Shared.ChapterConfig)
local Remote = ReplicatedStorage.Remotes:WaitForChild("CombatRequest")
local lastAttack = {}

local function nearestEnemy(player, maxRange)
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local folder = workspace:FindFirstChild("Enemies")
    if not folder then return nil end
    local nearest, bestDistance
    for _, model in ipairs(folder:GetChildren()) do
        local humanoid = model:FindFirstChildOfClass("Humanoid")
        local enemyRoot = model:FindFirstChild("HumanoidRootPart")
        if humanoid and enemyRoot and humanoid.Health > 0 then
            local distance = (enemyRoot.Position - root.Position).Magnitude
            if distance <= maxRange and (not bestDistance or distance < bestDistance) then
                nearest, bestDistance = model, distance
            end
        end
    end
    return nearest
end

Remote.OnServerEvent:Connect(function(player, move)
    if move ~= "Strike" and move ~= "ArcPulse" then return end
    local now = os.clock()
    lastAttack[player] = lastAttack[player] or 0
    local cooldown = move == "Strike" and 0.55 or 1.5
    if now - lastAttack[player] < cooldown then return end
    lastAttack[player] = now

    local profile = _G.IronCrownProfiles[player]
    local target = nearestEnemy(player, move == "Strike" and 10 or 38)
    if not target then return end
    local humanoid = target:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end

    local might = profile and profile.Stats.Might or 0
    local focus = profile and profile.Stats.Focus or 0
    local damage = move == "Strike" and (16 + might * 2) or (28 + focus * 3)
    humanoid:TakeDamage(damage)

    if humanoid.Health <= 0 and profile then
        profile.XP += 35
        local leaderstats = player:FindFirstChild("leaderstats")
        if leaderstats then leaderstats.Level.Value = profile.Level end
        ReplicatedStorage.Remotes.Notify:FireClient(player, "Threat defeated. Explore for clues and story opportunities.")
    end
end)

Players.PlayerRemoving:Connect(function(player)
    lastAttack[player] = nil
end)
