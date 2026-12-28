-- EnemyAI.server.lua
-- Lightweight server-side pursuit and contact combat for the Chapter 1 prototype.
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local folder = Workspace:WaitForChild("Enemies")
local registered = {}

local function register(model)
    if registered[model] then return end
    local humanoid = model:FindFirstChildOfClass("Humanoid")
    local root = model:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root then return end
    registered[model] = {LastHit = 0}
    humanoid.WalkSpeed = 9
    humanoid.AutoRotate = false
end

for _, model in ipairs(folder:GetChildren()) do register(model) end
folder.ChildAdded:Connect(function(model)
    task.wait(0.2)
    register(model)
end)

local accumulator = 0
RunService.Heartbeat:Connect(function(dt)
    accumulator += dt
    if accumulator < 0.25 then return end
    accumulator = 0

    for model, state in pairs(registered) do
        local humanoid = model:FindFirstChildOfClass("Humanoid")
        local root = model:FindFirstChild("HumanoidRootPart")
        if not model.Parent or not humanoid or humanoid.Health <= 0 or not root then
            registered[model] = nil
            continue
        end

        local targetRoot, bestDistance
        for _, player in ipairs(Players:GetPlayers()) do
            local character = player.Character
            local playerRoot = character and character:FindFirstChild("HumanoidRootPart")
            local playerHumanoid = character and character:FindFirstChildOfClass("Humanoid")
            if playerRoot and playerHumanoid and playerHumanoid.Health > 0 then
                local distance = (playerRoot.Position - root.Position).Magnitude
                if distance < 85 and (not bestDistance or distance < bestDistance) then
                    targetRoot, bestDistance = playerRoot, distance
                end
            end
        end

        if targetRoot and bestDistance then
            local offset = targetRoot.Position - root.Position
            local flat = Vector3.new(offset.X, 0, offset.Z)
            if flat.Magnitude > 0.1 then
                root.AssemblyLinearVelocity = flat.Unit * (bestDistance > 6 and 8 or 0) + Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
                root.CFrame = CFrame.lookAt(root.Position, Vector3.new(targetRoot.Position.X, root.Position.Y, targetRoot.Position.Z))
            end
            if bestDistance <= 6 and os.clock() - state.LastHit >= 1.4 then
                state.LastHit = os.clock()
                local character = targetRoot.Parent
                local playerHumanoid = character and character:FindFirstChildOfClass("Humanoid")
                if playerHumanoid then playerHumanoid:TakeDamage(model.Name == "Ridge Captain" and 18 or 8) end
            end
        else
            root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
        end
    end
end)
