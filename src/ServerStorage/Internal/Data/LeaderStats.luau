local ServerStorage = game:GetService("ServerStorage")
local LibMap = require(ServerStorage.rojo.LibMap)

local Libraries = {
	DataManager = require(LibMap.Internal.Data.DataManager),
}

local LeaderStats = {}

function LeaderStats.AddLeaderstatsToPlayer(player: Player)
	local LeaderStatsFolder = Instance.new("Folder")
	LeaderStatsFolder.Name = "leaderstats"

	local profile = Libraries.DataManager.GetProfile(player)
	if not profile then
		warn("No profile found for player:", player.Name)
		return
	end

	-- safe access with defaults
	local gold = 0
	if
		profile.Data
		and profile.Data.playerData
		and profile.Data.playerData.general
		and profile.Data.playerData.general.gold
	then
		gold = profile.Data.playerData.general.gold
	end

	local Gold = Instance.new("NumberValue")
	Gold.Name = "Gold"
	Gold.Value = gold
	Gold.Parent = LeaderStatsFolder

	LeaderStatsFolder.Parent = player
end

return LeaderStats
