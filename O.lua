-- STEAL A BRAINROT - SIMPLE DUEL SYSTEM
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid")
local rootPart = char:WaitForChild("HumanoidRootPart")
local playerGui = player:WaitForChild("PlayerGui")

-- State
local duelActive = false
local opponent = nil
local playerHP = 100
local oppHP = 100
local duelTime = 0

-- Create GUI
local gui = Instance.new("ScreenGui")
gui.Name = "DuelGUI"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Name = "MainFrame"
frame.Size = UDim2.new(0, 450, 0, 500)
frame.Position = UDim2.new(0.5, -225, 0.5, -250)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
frame.BorderColor3 = Color3.fromRGB(255, 0, 0)
frame.BorderSizePixel = 2
frame.Parent = gui

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundColor3 = Color3.fromRGB(80, 0, 0)
title.TextColor3 = Color3.fromRGB(255, 100, 100)
title.TextSize = 24
title.Font = Enum.Font.GothamBold
title.Text = "BRAINROT DUEL"
title.BorderSizePixel = 0
title.Parent = frame

-- Status Label
local status = Instance.new("TextLabel")
status.Size = UDim2.new(0.9, 0, 0, 50)
status.Position = UDim2.new(0.05, 0, 0, 50)
status.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
status.TextColor3 = Color3.fromRGB(100, 255, 100)
status.TextSize = 12
status.Font = Enum.Font.Gotham
status.Text = "Ready for Duel"
status.TextWrapped = true
status.BorderColor3 = Color3.fromRGB(255, 0, 0)
status.BorderSizePixel = 1
status.Parent = frame

-- HP Label
local hpLabel = Instance.new("TextLabel")
hpLabel.Size = UDim2.new(0.9, 0, 0, 30)
hpLabel.Position = UDim2.new(0.05, 0, 0, 110)
hpLabel.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
hpLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
hpLabel.TextSize = 11
hpLabel.Font = Enum.Font.Gotham
hpLabel.Text = "You: 100 HP | Opponent: 100 HP"
hpLabel.BorderColor3 = Color3.fromRGB(255, 0, 0)
hpLabel.BorderSizePixel = 1
hpLabel.Parent = frame

-- Input Box
local input = Instance.new("TextBox")
input.Size = UDim2.new(0.6, 0, 0, 35)
input.Position = UDim2.new(0.05, 0, 0, 155)
input.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
input.TextColor3 = Color3.fromRGB(200, 200, 200)
input.TextSize = 12
input.Font = Enum.Font.Gotham
input.PlaceholderText = "Enter player name"
input.BorderColor3 = Color3.fromRGB(255, 0, 0)
input.BorderSizePixel = 1
input.Parent = frame

-- Challenge Button
local challengeBtn = Instance.new("TextButton")
challengeBtn.Size = UDim2.new(0.3, 0, 0, 35)
challengeBtn.Position = UDim2.new(0.65, 0, 0, 155)
challengeBtn.BackgroundColor3 = Color3.fromRGB(80, 0, 0)
challengeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
challengeBtn.TextSize = 12
challengeBtn.Font = Enum.Font.GothamBold
challengeBtn.Text = "CHALLENGE"
challengeBtn.BorderColor3 = Color3.fromRGB(255, 0, 0)
challengeBtn.BorderSizePixel = 1
challengeBtn.Parent = frame

-- Attack Buttons
local attacks = {
    {name = "SWING", damage = 20, color = Color3.fromRGB(80, 20, 20)},
    {name = "SMASH", damage = 35, color = Color3.fromRGB(100, 20, 20)},
    {name = "SPIN", damage = 28, color = Color3.fromRGB(80, 20, 20)},
    {name = "STEAL", damage = 60, color = Color3.fromRGB(100, 50, 0)},
}

for i, attack in ipairs(attacks) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.4, 0, 0, 30)
    local row = math.floor((i - 1) / 2)
    local col = (i - 1) % 2
    btn.Position = UDim2.new(0.05 + col * 0.5, 0, 0, 205 + row * 35)
    btn.BackgroundColor3 = attack.color
    btn.TextColor3 = Color3.fromRGB(255, 150, 150)
    btn.TextSize = 11
    btn.Font = Enum.Font.GothamBold
    btn.Text = attack.name
    btn.BorderColor3 = Color3.fromRGB(255, 0, 0)
    btn.BorderSizePixel = 1
    btn.Parent = frame
    
    btn.MouseButton1Click:Connect(function()
        if duelActive and opponent then
            if attack.name == "STEAL" and oppHP > 30 then
                status.TextColor3 = Color3.fromRGB(255, 100, 100)
                status.Text = "STEAL only at 30% HP!"
                return
            end
            
            oppHP = math.max(0, oppHP - attack.damage)
            status.TextColor3 = Color3.fromRGB(255, 200, 100)
            status.Text = attack.name .. " for " .. attack.damage .. " damage!"
            
            if oppHP <= 0 then
                status.TextColor3 = Color3.fromRGB(100, 255, 100)
                status.Text = "YOU WIN! " .. opponent.Name .. " defeated!"
                duelActive = false
            end
        end
    end)
end

-- Forfeit Button
local forfeitBtn = Instance.new("TextButton")
forfeitBtn.Size = UDim2.new(0.4, 0, 0, 30)
forfeitBtn.Position = UDim2.new(0.05, 0, 0, 415)
forfeitBtn.BackgroundColor3 = Color3.fromRGB(100, 0, 0)
forfeitBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
forfeitBtn.TextSize = 11
forfeitBtn.Font = Enum.Font.GothamBold
forfeitBtn.Text = "FORFEIT"
forfeitBtn.BorderColor3 = Color3.fromRGB(255, 0, 0)
forfeitBtn.BorderSizePixel = 1
forfeitBtn.Parent = frame

-- Reset Button
local resetBtn = Instance.new("TextButton")
resetBtn.Size = UDim2.new(0.4, 0, 0, 30)
resetBtn.Position = UDim2.new(0.55, 0, 0, 415)
resetBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 80)
resetBtn.TextColor3 = Color3.fromRGB(100, 150, 255)
resetBtn.TextSize = 11
resetBtn.Font = Enum.Font.GothamBold
resetBtn.Text = "RESET"
resetBtn.BorderColor3 = Color3.fromRGB(0, 150, 255)
resetBtn.BorderSizePixel = 1
resetBtn.Parent = frame

-- Info
local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, 0, 0, 50)
info.Position = UDim2.new(0, 0, 1, -50)
info.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
info.TextColor3 = Color3.fromRGB(200, 150, 150)
info.TextSize = 9
info.Font = Enum.Font.Gotham
info.Text = "Enter opponent name and click CHALLENGE | Use attacks to damage"
info.TextWrapped = true
info.BorderColor3 = Color3.fromRGB(255, 0, 0)
info.BorderSizePixel = 1
info.Parent = frame

-- Button Handlers
challengeBtn.MouseButton1Click:Connect(function()
    local name = input.Text
    if name == "" then
        status.TextColor3 = Color3.fromRGB(255, 100, 100)
        status.Text = "Enter a player name!"
        return
    end
    
    opponent = Players:FindFirstChild(name)
    if not opponent then
        status.TextColor3 = Color3.fromRGB(255, 100, 100)
        status.Text = "Player not found!"
        return
    end
    
    duelActive = true
    playerHP = 100
    oppHP = 100
    duelTime = 0
    
    status.TextColor3 = Color3.fromRGB(100, 255, 100)
    status.Text = "DUEL STARTED vs " .. name
end)

forfeitBtn.MouseButton1Click:Connect(function()
    if duelActive then
        status.TextColor3 = Color3.fromRGB(255, 100, 100)
        status.Text = "YOU FORFEITED!"
        duelActive = false
    end
end)

resetBtn.MouseButton1Click:Connect(function()
    duelActive = false
    playerHP = 100
    oppHP = 100
    status.TextColor3 = Color3.fromRGB(100, 255, 100)
    status.Text = "Ready for Duel"
    hpLabel.Text = "You: 100 HP | Opponent: 100 HP"
end)

-- Update Loop
RunService.Heartbeat:Connect(function()
    if duelActive then
        duelTime = duelTime + 1
        hpLabel.Text = "You: " .. playerHP .. " HP | Opponent: " .. oppHP .. " HP"
    end
end)

print("Duel System Loaded!")
