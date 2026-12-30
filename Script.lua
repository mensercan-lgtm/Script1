
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local active = {}

local function createGUI(player)
    local gui = Instance.new("ScreenGui")
    gui.Name = "OzelScriptGUI"
    gui.ResetOnSpawn = false

    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromOffset(260, 155)
    frame.Position = UDim2.new(0.5, -130, 0.5, -77)
    frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    frame.BorderSizePixel = 0
    frame.Active = true
    frame.Draggable = true
    frame.Parent = gui

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 50)
    title.BackgroundTransparency = 1
    title.Text = "ÖZEL SCRIPT"
    title.TextColor3 = Color3.new(1, 1, 1)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 22
    title.Parent = frame

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 75)
    button.Position = UDim2.fromOffset(10, 60)
    button.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = "EN YAKINDAKİNE IŞINLAN: KAPALI"
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.TextWrapped = true
    button.Parent = frame

    button.Activated:Connect(function()
        active[player] = not active[player]

        button.Text = active[player]
            and "EN YAKINDAKİNE IŞINLAN: AÇIK"
            or "EN YAKINDAKİNE IŞINLAN: KAPALI"

        button.BackgroundColor3 = active[player]
            and Color3.fromRGB(30, 120, 65)
            or Color3.fromRGB(50, 50, 50)
    end)

    gui.Parent = player:WaitForChild("PlayerGui")
end

Players.PlayerAdded:Connect(createGUI)

for _, player in ipairs(Players:GetPlayers()) do
    task.spawn(createGUI, player)
end

Players.PlayerRemoving:Connect(function(player)
    active[player] = nil
end)

RunService.Heartbeat:Connect(function()
    for player, enabled in pairs(active) do
        if enabled then
            local character = player.Character
            local root = character and character:FindFirstChild("HumanoidRootPart")

            if root then
                local nearest
                local shortest = math.huge

                for _, other in ipairs(Players:GetPlayers()) do
                    if other ~= player and other.Character then
                        local target = other.Character:FindFirstChild("HumanoidRootPart")
                        local humanoid = other.Character:FindFirstChildOfClass("Humanoid")

                        if target and humanoid and humanoid.Health > 0 then
                            local distance = (root.Position - target.Position).Magnitude

                            if distance < shortest then
                                shortest = distance
                                nearest = target
                            end
                        end
                    end
                end

                if nearest then
                    local destination = nearest.CFrame * CFrame.new(0, 0, -3)
                    root.CFrame = CFrame.lookAt(destination.Position, nearest.Position)
                end
            end
        end
    end
end)
