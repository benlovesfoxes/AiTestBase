local UserInputService = game:GetService("UserInputService")

local Mouse = game.Players.LocalPlayer:GetMouse()

local PreviousPoint = nil

_G.Button1Down = Mouse.Button1Down:Connect(function()
	local Target = Mouse.Target
	
	local NewSelectedWayPoint = nil
	
	if Target then
		if Target:IsDescendantOf(workspace.Paths) then
			if PreviousPoint then
				warn("Connected Current Path to new Point")
				NewSelectedWayPoint = Target
			else
				warn("Started Path At Point")
				PreviousPoint = Target
			end
		else
			
			local Position = Mouse.Hit.Position
			
			local NewWayPoint = game.ReplicatedStorage.Waypoint:Clone()
			
			NewWayPoint.Position = Position
			
			NewWayPoint.MaxSpeed.Value = game.ServerStorage.MaxSpeed.Value
			
			NewWayPoint.Parent = workspace.Paths.VehiclePaths
			
			NewSelectedWayPoint = NewWayPoint
		end
	end
	
	if PreviousPoint and NewSelectedWayPoint then
		
		local Beam = Instance.new("Beam")

		Beam.Attachment0 = PreviousPoint.BeamAttachment

		Beam.Attachment1 = NewSelectedWayPoint.BeamAttachment

		Beam.Parent = PreviousPoint
	end
	
	if NewSelectedWayPoint then
		PreviousPoint = NewSelectedWayPoint
	end
end)

_G.InputBegan = UserInputService.InputBegan:Connect(function(InputObject)
	if InputObject.UserInputType == Enum.UserInputType.Keyboard then
		if InputObject.KeyCode == Enum.KeyCode.Space then
			warn("Ended Path")
			PreviousPoint = nil
		elseif InputObject.KeyCode == Enum.KeyCode.M then
			warn("Pathmaker Disabled")
			

			_G.InputBegan:Disconnect()

			_G.InputBegan = nil

			_G.Button1Down:Disconnect()

			_G.Button1Down = nil
		end
	end
end)

------------------------
local UserInputService = game:GetService("UserInputService")

local NPCHandler = require(game.ServerScriptService.NPCHandler) 

local Camera = workspace.CurrentCamera

_G.InputBegan = UserInputService.InputBegan:Connect(function(InputObject)
	if InputObject.UserInputType == Enum.UserInputType.Keyboard then
		if InputObject.KeyCode == Enum.KeyCode.Space then
			_G.Connection2:Disconnect()
			
			_G.Connection1:Disconnect()
		elseif InputObject.KeyCode == Enum.KeyCode.M then
			local NPC = NPCHandler:SpawnNPCFromGroup("Marines")

			NPC.PrimaryPart.CFrame = Camera.CFrame
			
			NPC.Controller.Enabled = true
		elseif InputObject.KeyCode == Enum.KeyCode.G then
			local NPC = NPCHandler:SpawnNPCFromGroup("SpecialForces")

			NPC.PrimaryPart.CFrame = Camera.CFrame
			
			NPC.Controller.Enabled = true
		end
	end
end)