--!strict
--[[
	WorldConfig
	Core spatial and ocean constants for ThreePiece.
	Sea bounds are centered at (0, 0, 0) to stay well within Roblox floating-point precision limits.
]]

local WorldConfig = table.freeze({
	SEA_SIZE_STUDS = 14000,
	HALF_SEA_SIZE = 7000,
	SEA_LEVEL_Y = 0,
	ORIGIN = Vector3.new(0, 0, 0),
})

return WorldConfig
