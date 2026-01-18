--[[
$$$$$$$\  $$\   $$\ $$\   $$\ $$$$$$$$\ $$$$$$$$\ $$$$$$$\  
$$  __$$\ $$ |  $$ |$$$\  $$ |\____$$  |$$  _____|$$  __$$\ 
$$ |  $$ |$$ |  $$ |$$$$\ $$ |    $$  / $$ |      $$ |  $$ |
$$$$$$$\ |$$ |  $$ |$$ $$\$$ |   $$  /  $$$$$\    $$ |  $$ |
$$  __$$\ $$ |  $$ |$$ \$$$$ |  $$  /   $$  __|   $$ |  $$ |
$$ |  $$ |$$ |  $$ |$$ |\$$$ | $$  /    $$ |      $$ |  $$ |
$$$$$$$  |\$$$$$$  |$$ | \$$ |$$$$$$$$\ $$$$$$$$\ $$$$$$$  |
\_______/  \______/ \__|  \__|\________|\________|\_______/ 
]]
-- services
local ServerStorage = game:GetService("ServerStorage")

-- internal
local LibMap = require(ServerStorage.rojo.LibMap)

local Libraries = {
	DataManager = require(LibMap.Internal.Data.DataManager),
	LeaderStats = require(LibMap.Internal.Data.LeaderStats),
	Common = require(LibMap.Templates.Common),
}

-- public

-- private

local module = {}

function module.DebugPrint(player: Player)
	print(Libraries.DataManager.GetProfile(player))
end

function module.InitPlayer(player: Player)
	Libraries.DataManager.LoadPlayerData(player)
	Libraries.LeaderStats.AddLeaderstatsToPlayer(player)
end

function module.ReleasePlayer(player: Player)
	Libraries.DataManager.Release(player)
end

return module
