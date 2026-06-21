-- Высокий прыжок
local player = game.Players.LocalPlayer

local function setJump(height)
    local character = player.Character or player.CharacterAdded:Wait()
    local humanoid = character:WaitForChild("Humanoid")

    humanoid.UseJumpPower = true
    humanoid.JumpPower = height
end

-- Высота прыжка (50)
setJump(50)

-- Сохранять после смерти
player.CharacterAdded:Connect(function(char)
    local humanoid = char:WaitForChild("Humanoid")
    humanoid.UseJumpPower = true
    humanoid.JumpPower = 50
end)
