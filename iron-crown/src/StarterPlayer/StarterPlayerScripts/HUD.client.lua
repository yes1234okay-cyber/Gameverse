local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local remotes = ReplicatedStorage:WaitForChild("Remotes")

local gui = Instance.new("ScreenGui")
gui.Name = "IronCrownHUD"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local function makeLabel(name, text, position, size, color)
    local label = Instance.new("TextLabel")
    label.Name = name
    label.Position = position
    label.Size = size
    label.BackgroundColor3 = Color3.fromRGB(10, 17, 24)
    label.BackgroundTransparency = 0.12
    label.BorderSizePixel = 0
    label.Text = text
    label.TextColor3 = color or Color3.fromRGB(235, 239, 242)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.TextWrapped = true
    label.Parent = gui
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = label
    return label
end

local title = makeLabel("GameTitle", "IRON CROWN  •  RISE OF THE IRON SOVEREIGN", UDim2.fromScale(.02,.025), UDim2.fromScale(.64,.052), Color3.fromRGB(150,224,194))
local chapter = makeLabel("Chapter", "CHAPTER 1  •  ASHES IN THE SNOW", UDim2.fromScale(.02,.09), UDim2.fromScale(.55,.052))
local mission = makeLabel("Mission", "The Long Winter", UDim2.fromScale(.02,.15), UDim2.fromScale(.55,.052))
local objective = makeLabel("Objective", "OBJECTIVE  •  Speak with Tomas near the Refuge hall.", UDim2.fromScale(.02,.215), UDim2.fromScale(.70,.065), Color3.fromRGB(255,220,155))
local notice = makeLabel("Notice", "", UDim2.fromScale(.16,.30), UDim2.fromScale(.68,.065), Color3.fromRGB(255,220,155))
local controls = makeLabel("Controls", "E  INTERACT     F  ARC PULSE     CLICK  STRIKE", UDim2.fromScale(.10,.92), UDim2.fromScale(.80,.05))

local function notify(message)
    notice.Text = tostring(message)
    task.delay(4, function()
        if notice.Parent and notice.Text == tostring(message) then notice.Text = "" end
    end)
end

local function updateStory(data)
    if type(data) ~= "table" then return end
    if data.Objective then
        objective.Text = "OBJECTIVE  •  " .. tostring(data.Objective)
        return
    end
    local config = require(ReplicatedStorage.Shared.ChapterConfig)
    local current = config.Chapters[data.ChapterIndex or 1]
    if current then
        chapter.Text = "CHAPTER " .. current.Number .. "  •  " .. string.upper(current.Name)
        mission.Text = current.MainMissions[data.MissionIndex or 1] or current.Summary
        if data.ChapterComplete then
            objective.Text = "CHAPTER COMPLETE  •  Explore Frostvale and finish optional stories."
        end
    end
end

remotes.Notify.OnClientEvent:Connect(notify)
remotes.StoryUpdate.OnClientEvent:Connect(updateStory)

local function strike() remotes.CombatRequest:FireServer("Strike") end
local function pulse() remotes.CombatRequest:FireServer("ArcPulse") end
local function upgrade(statName) remotes.UpgradeRequest:FireServer(statName) end

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.F then pulse()
    elseif input.UserInputType == Enum.UserInputType.MouseButton1 then strike()
    elseif input.KeyCode == Enum.KeyCode.One then upgrade("Vitality")
    elseif input.KeyCode == Enum.KeyCode.Two then upgrade("Might")
    elseif input.KeyCode == Enum.KeyCode.Three then upgrade("Focus")
    elseif input.KeyCode == Enum.KeyCode.Four then upgrade("Resolve") end
end)

if UserInputService.TouchEnabled then
    local function touchButton(text, x, y, callback, width)
        local button = Instance.new("TextButton")
        button.Size = UDim2.fromScale(width or .20,.075)
        button.Position = UDim2.fromScale(x,y)
        button.BackgroundColor3 = Color3.fromRGB(26,54,50)
        button.TextColor3 = Color3.new(1,1,1)
        button.Text = text
        button.TextScaled = true
        button.Font = Enum.Font.GothamBold
        button.Parent = gui
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0,12)
        corner.Parent = button
        button.Activated:Connect(callback)
    end
    touchButton("STRIKE", .55, .79, strike)
    touchButton("ARC PULSE", .77, .79, pulse)
    touchButton("VITALITY +", .02, .79, function() upgrade("Vitality") end, .23)
    touchButton("MIGHT +", .02, .875, function() upgrade("Might") end, .23)
end

local ok, profile = pcall(function() return remotes.GetProfile:InvokeServer() end)
if ok then updateStory(profile) end
