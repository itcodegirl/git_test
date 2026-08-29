-- WinPad
-- Paste this into the final "winner" part as a child Script
-- (right-click the part > Insert Object > Script).
-- Touching the pad awards bonus coins and flashes the pad green.

local Players = game:GetService("Players")

local pad = script.Parent
local alreadyWon = {}

pad.Touched:Connect(function(hit)
	local player = Players:GetPlayerFromCharacter(hit.Parent)
	if player and not alreadyWon[player.UserId] then
		alreadyWon[player.UserId] = true
		player.leaderstats.Coins.Value += 25

		local originalColor = pad.BrickColor
		pad.BrickColor = BrickColor.new("Lime green")
		task.wait(1)
		pad.BrickColor = originalColor
	end
end)

-- Let players win again if they rejoin
Players.PlayerRemoving:Connect(function(player)
	alreadyWon[player.UserId] = nil
end)
