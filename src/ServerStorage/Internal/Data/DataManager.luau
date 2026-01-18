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
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

-- internal
local LibMap = require(ServerStorage.rojo.LibMap)
local profilestore = require(LibMap.External.ProfileStore)

local Libraries = {
	profilestore = profilestore,
	ProfileTemplate = require(ServerStorage.rojo.Template.ProfileTemplate),
}

local dataStores = {
	PlayerData = Libraries.profilestore.New("playerData-V001", Libraries.ProfileTemplate),
}

if RunService:IsStudio() then
	dataStores.PlayerData = dataStores.PlayerData.Mock
	warn("Using mock data store (Studio)")
end

local Profiles: { [Player]: any } = {}

local module = {}

-- private functions

function module.LoadPlayerData(player: Player)
	-- start a profile session for this player's data

	local profile = dataStores.PlayerData:StartSessionAsync(`{player.UserId}`, {
		Cancel = function()
			return player.Parent ~= Players
		end,
	})

	-- Handling new profile session or failure to start it:

	if profile ~= nil then
		profile:AddUserId(player.UserId) -- GDPR compliance
		profile:Reconcile() -- fill in missing data from the template

		profile.OnSessionEnd:Connect(function()
			Profiles[player] = nil
			player:Kick("Your data session has ended. please rejoin.")
		end)

		if player.Parent == Players then
			Profiles[player] = profile
			print(`Profile loaded for {player.DisplayName}!`)
			-- EXAMPLE: Grant the player 100 coins for joining:
			-- You should set "Cash" in PROFILE_TEMPLATE and use "Profile:Reconcile()",
			-- otherwise you'll have to check whether "Data.Cash" is not nil
		else
			-- The player left before we could load their data
			profile:EndSession()
		end
	else
		-- This condition should only happen when the Roblox server is shutting down
		player:Kick("Failed to load your data. Please rejoin the game.")
	end
end

function module.Release(player: Player)
	local profile = Profiles[player]
	if profile ~= nil then
		profile:EndSession()
	end
end

function module.GetProfile(player: Player)
	if Profiles[player] then
		return Profiles[player]
	else
		warn("No Profile found")
		return nil
	end
end

-- public functions

return module
