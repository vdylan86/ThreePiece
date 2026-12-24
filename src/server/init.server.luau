--!strict
--[[
	Server Bootstrapper (Single-Script Architecture)
	Discovers all ModuleScripts in Services/, runs :Init() on each, then :Start() asynchronously.
]]

local ServicesFolder = script:WaitForChild("Services")

type ServiceModule = {
	Name: string?,
	Init: ((self: ServiceModule) -> ())?,
	Start: ((self: ServiceModule) -> ())?,
}

local services: { ServiceModule } = {}

for _, descendant in ServicesFolder:GetDescendants() do
	if descendant:IsA("ModuleScript") then
		local ok, result = pcall(require, descendant)
		if ok and type(result) == "table" then
			table.insert(services, result :: ServiceModule)
		elseif not ok then
			warn(`[Server] Failed to require service {descendant:GetFullName()}: {result}`)
		end
	end
end

for _, service in services do
	if service.Init then
		service:Init()
	end
end

for _, service in services do
	if service.Start then
		task.spawn(function()
			service:Start()
		end)
	end
end

print(`[Server] ThreePiece initialized ({#services} services loaded).`)
