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
local SS = game:GetService("ServerStorage")

-- functions

local module = {
	External = {
		ProfileStore = SS.rojo.External.Packages.profilestore,
	},
	Internal = {
		Data = {
			DataManager = SS.rojo.Internal.Data.DataManager,
			PlayerManager = SS.rojo.Internal.Data.PlayerManager,
			LeaderStats = SS.rojo.Internal.Data.LeaderStats,
		},
	},
	Templates = {
		ProfileTemplate = SS.rojo.Template.ProfileTemplate,
		Common = SS.rojo.Template.Common,
	},
}

return module
