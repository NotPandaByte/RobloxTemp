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
local Players = game:GetService("Players")
local ServerStorage = game:GetService("ServerStorage")

-- internal
local LibMap = require(ServerStorage.rojo.LibMap)
local Libraries = {
	PlayerManager = require(LibMap.Internal.Data.PlayerManager),
}

Players.PlayerAdded:Connect(function(player: Player)
	Libraries.PlayerManager.InitPlayer(player)
	Libraries.PlayerManager.DebugPrint(player)
end)

Players.PlayerRemoving:Connect(function(player: Player)
	Libraries.PlayerManager.ReleasePlayer(player)
end)
