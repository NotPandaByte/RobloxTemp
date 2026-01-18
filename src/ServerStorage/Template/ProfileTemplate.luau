local ServerStorage = game:GetService("ServerStorage")
-- Player profile Template

local template = {
	--[[ PLAYER DATA
    Here we keep player-specific data, such as statistics, settings, etc.
    
    ]]
	playerData = {
		general = {
			gold = 50,
			mana = 0,
		},
		upgrades = {
			normal = {},
			premium = {},
		},
		Structures = {},
		Inventory = {
			Structures = {
				Miners = {
					BasicMiner = 1,
					AdvancedMiner = 0,
				},
				Conveyors = {
					BasicConveyor = 0,
				},
				Smelters = {
					BasicSmelter = 0,
				},
				Foundries = {
					BasicFoundry = 0,
				},
			},
			Items = {},
		},
		settings = {
			base = {
				platforms = {},
				safePlatforms = 1,
			},
		},
		social = {
			friends = {},
			blocked = {},
			added = {},
			requests = {},
		},
		statistics = {},
	},
	gameData = {
		petConfig = {},
	},
	sessionData = {
		sessionLength = 0,
		lastLogin = 0,
		loginTimes = 0,
	},
}
return template
