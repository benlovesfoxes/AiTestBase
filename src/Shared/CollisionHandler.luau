local PhysicsService = game:GetService("PhysicsService")

local RunService = game:GetService("RunService")

local CollisionHandler = {}

function GetCollisionGroup(Name)
	
	local Exists = nil
	
	local Success, Error = pcall(function()
		PhysicsService:GetCollisionGroupId(Name)
	end)
	
	return Success
end

function CreateCollisionGroup(Name)
	if not GetCollisionGroup(Name) then
		PhysicsService:CreateCollisionGroup(Name)
	end
end

if RunService:IsServer() then
	CreateCollisionGroup("Peds")
	CreateCollisionGroup("Players")
	CreateCollisionGroup("Drops")
	CreateCollisionGroup("Temporary")
	CreateCollisionGroup("Buildings")
	CreateCollisionGroup("DoorPanels")
	CreateCollisionGroup("VehicleBodies")
	CreateCollisionGroup("VehicleChassis")
	CreateCollisionGroup("Corpses")
	CreateCollisionGroup("DebrisObjects")
	CreateCollisionGroup("Ragdoll")
	CreateCollisionGroup("Terrain")
	CreateCollisionGroup("Ragdolls")
	CreateCollisionGroup("MapParts")
	CreateCollisionGroup("Roads")

	PhysicsService:CollisionGroupSetCollidable("Players", "DebrisObjects", false)
	PhysicsService:CollisionGroupSetCollidable("VehicleBodies", "DebrisObjects", false)
	PhysicsService:CollisionGroupSetCollidable("VehicleChassis", "DebrisObjects", false)
	PhysicsService:CollisionGroupSetCollidable("Ragdolls", "DebrisObjects", false)
	PhysicsService:CollisionGroupSetCollidable("Players", "Players", false)
	PhysicsService:CollisionGroupSetCollidable("Players", "Drops", false)
	PhysicsService:CollisionGroupSetCollidable("Peds", "Drops", false)
	PhysicsService:CollisionGroupSetCollidable("Peds", "Peds", false)
	PhysicsService:CollisionGroupSetCollidable("Players", "Peds", false)
	PhysicsService:CollisionGroupSetCollidable("Ragdolls", "Drops", false)
	PhysicsService:CollisionGroupSetCollidable("Ragdolls", "Ragdolls", false)
	PhysicsService:CollisionGroupSetCollidable("Players", "Temporary", false)
	PhysicsService:CollisionGroupSetCollidable("VehicleBodies", "DoorPanels", false)
	PhysicsService:CollisionGroupSetCollidable("Corpses", "DoorPanels", false)
	PhysicsService:CollisionGroupSetCollidable("Corpses", "Players", false)
	PhysicsService:CollisionGroupSetCollidable("Ragdolls", "Players", false)
	PhysicsService:CollisionGroupSetCollidable("Ragdolls", "VehicleBodies", false)
	PhysicsService:CollisionGroupSetCollidable("Ragdolls", "VehicleChassis", false)
	PhysicsService:CollisionGroupSetCollidable("Ragdolls", "Corpses", false)
	PhysicsService:CollisionGroupSetCollidable("Corpses", "Corpses", false)
	PhysicsService:CollisionGroupSetCollidable("Corpses", "VehicleBodies", false)
	PhysicsService:CollisionGroupSetCollidable("Corpses", "VehicleChassis", false)
	PhysicsService:CollisionGroupSetCollidable("Buildings", "DoorPanels", false)
	PhysicsService:CollisionGroupSetCollidable("Drops", "DoorPanels", false)
	PhysicsService:CollisionGroupSetCollidable("DoorPanels", "DoorPanels", false)
	PhysicsService:CollisionGroupSetCollidable("MapParts", "DoorPanels", false)
	PhysicsService:CollisionGroupSetCollidable("Roads", "VehicleBodies", false)
	PhysicsService:CollisionGroupSetCollidable("VehicleBodies", "VehicleChassis", false)
	PhysicsService:CollisionGroupSetCollidable("Terrain", "DoorPanels", false)
end


function CollisionHandler:SetModelCollisionGroup(Model, Name)
	if Model==nil then return end
	local DescendantsTable = Model:GetDescendants()
	
	table.insert(DescendantsTable, Model)
	
	for _, Part in pairs(DescendantsTable) do
		if Part:IsA("BasePart") or Part:IsA("MeshPart") or Part:IsA("UnionOperation") then
			PhysicsService:SetPartCollisionGroup(Part, Name)
		end
	end
end

CollisionHandler:SetModelCollisionGroup(workspace.Terrain, "Terrain")

function CollisionHandler:SetBasePartCollisionGroup(BasePart, Name)
	if BasePart~=nil then
		PhysicsService:SetPartCollisionGroup(BasePart, Name)
	end
end


function CollisionHandler:RemoveModelCollisionGroup(Model)
	local DescendantsTable = Model:GetDescendants()

	table.insert(DescendantsTable, #DescendantsTable + 1, Model)
	
	for _, Part in pairs(DescendantsTable) do
		if Part:IsA("BasePart") or Part:IsA("MeshPart") or Part:IsA("UnionOperation") then
			PhysicsService:SetPartCollisionGroup(Part, "Default")
		end
	end
end

return CollisionHandler