--!strict
--[[
	Client Bootstrapper (Single-Script Architecture)
	Discovers all ModuleScripts in Controllers/, runs :Init() on each, then :Start() asynchronously.
]]

local ControllersFolder = script:WaitForChild("Controllers")

type ControllerModule = {
	Name: string?,
	Init: ((self: ControllerModule) -> ())?,
	Start: ((self: ControllerModule) -> ())?,
}

local controllers: { ControllerModule } = {}

for _, descendant in ControllersFolder:GetDescendants() do
	if descendant:IsA("ModuleScript") then
		local ok, result = pcall(require, descendant)
		if ok and type(result) == "table" then
			table.insert(controllers, result :: ControllerModule)
		elseif not ok then
			warn(`[Client] Failed to require controller {descendant:GetFullName()}: {result}`)
		end
	end
end

for _, controller in controllers do
	if controller.Init then
		controller:Init()
	end
end

for _, controller in controllers do
	if controller.Start then
		task.spawn(function()
			controller:Start()
		end)
	end
end

print(`[Client] ThreePiece initialized ({#controllers} controllers loaded).`)
