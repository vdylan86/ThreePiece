--!strict
--[[
	GameTypes
	Shared Luau type definitions used across server, client, and shared modules.
]]

export type Lifecycle = {
	Init: ((self: Lifecycle) -> ())?,
	Start: ((self: Lifecycle) -> ())?,
}

return {}
