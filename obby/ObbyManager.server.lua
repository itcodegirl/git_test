-- ObbyManager
-- Paste this into ServerScriptService as a Script (right-click ServerScriptService > Insert Object > Script).
--
-- It expects three Folders inside Workspace, named exactly:
--   KillBricks   (parts that reset the player when touched)
--   Checkpoints  (parts named "1", "2", "3", ... in order)
--   Coins        (parts the player can collect)

local Players = game:GetService("Players")

local killBricks = workspace:WaitForChild("KillBricks")
local checkpoints = workspace:WaitForChild("Checkpoints")
local coins = workspace:WaitForChild("Coins")

-- Give every player a leaderboard with Stage and Coins,
-- and respawn them at their latest checkpoint.
Players.PlayerAdded:Connect(function(player)
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player

	local stage = Instance.new("IntValue")
	stage.Name = "Stage"
	stage.Value = 1
	stage.Parent = leaderstats

	local coinCount = Instance.new("IntValue")
	coinCount.Name = "Coins"
	coinCount.Value = 0
	coinCount.Parent = leaderstats

	player.CharacterAdded:Connect(function(character)
		local checkpoint = checkpoints:FindFirstChild(tostring(stage.Value))
		if checkpoint then
			-- Small wait so the character is fully loaded before we move it
			task.wait(0.2)
			character:PivotTo(checkpoint.CFrame + Vector3.new(0, 4, 0))
		end
	end)
end)

-- Kill bricks: touching one resets the player to their checkpoint
for _, brick in killBricks:GetChildren() do
	brick.Touched:Connect(function(hit)
		local humanoid = hit.Parent and hit.Parent:FindFirstChild("Humanoid")
		if humanoid and humanoid.Health > 0 then
			humanoid.Health = 0
		end
	end)
end

-- Checkpoints: touching one saves your progress (only ever moves forward)
for _, checkpoint in checkpoints:GetChildren() do
	checkpoint.Touched:Connect(function(hit)
		local player = Players:GetPlayerFromCharacter(hit.Parent)
		if player then
			local stage = player.leaderstats.Stage
			local number = tonumber(checkpoint.Name)
			if number and number > stage.Value then
				stage.Value = number
			end
		end
	end)
end

-- Coins: touching one collects it
for _, coin in coins:GetChildren() do
	local taken = false
	coin.Touched:Connect(function(hit)
		local player = Players:GetPlayerFromCharacter(hit.Parent)
		if player and not taken then
			taken = true
			player.leaderstats.Coins.Value += 1
			coin:Destroy()
		end
	end)
end
