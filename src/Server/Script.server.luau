game.ReplicatedStorage.SpawnCars.Value = false

local NPCClass = require(game.ServerScriptService.NPCClass)

for _, NPC in pairs(workspace.NPCs:GetChildren()) do
	local NPCInstance = NPCClass.GetNPCClass(NPC)
	
	NPCInstance:ChangeMode("Idling")
	
	repeat
		task.wait()
	until NPCInstance.Task == "Idling"
end

for _, Vehicle in pairs(workspace.Vehicles:GetChildren()) do
	local ChassisHandler = require(Vehicle.Scripts.ChassisHandler)
	
	ChassisHandler:SetAcceleration(0)
	
	ChassisHandler:SetBraking(1)
end