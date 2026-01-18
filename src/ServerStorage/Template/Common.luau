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

local module = {}

function module.AbbreviateMoney(n: number, decimals: number?): string
	-- cap decimals to [0..5], default 0
	decimals = tonumber(decimals) or 0
	if decimals < 0 then
		decimals = 0
	elseif decimals > 5 then
		decimals = 5
	end

	local abs = math.abs(n)

	-- 1) <= 999 → return direct
	if abs <= 999 then
		return tostring(n)
	end

	-- 2) 1,000 … 9,999 → cu virgulă între mii (fără zecimale)
	if abs < 10000 then
		local sign = n < 0 and "-" or ""
		local v = math.floor(abs)
		return sign .. string.format("%d,%03d", math.floor(v / 1000), v % 1000)
	end

	-- 3) 10,000 … 99,999 → zecimale după cum s-a cerut + 'k'
	if abs < 100000 then
		local fmt = "%." .. decimals .. "f"
		return string.format(fmt, n / 1e3) .. "k"
	end

	-- 4) >= 100,000 → folosește sufixe + nr. de zecimale cerut
	local suffixes = {
		{ 1e33, "Dc" },
		{ 1e30, "No" },
		{ 1e27, "Oc" },
		{ 1e24, "Sp" },
		{ 1e21, "Sx" },
		{ 1e18, "Qi" },
		{ 1e15, "Qa" },
		{ 1e12, "T" },
		{ 1e9, "B" },
		{ 1e6, "M" },
		{ 1e3, "k" },
	}

	for i = 1, #suffixes do
		local scale, suf = suffixes[i][1], suffixes[i][2]
		if abs >= scale then
			local fmt = "%." .. decimals .. "f"
			return string.format(fmt, n / scale) .. suf
		end
	end

	return tostring(n)
end

return module
