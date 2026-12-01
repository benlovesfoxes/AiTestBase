local DoorHandler = {}

function DoorHandler:InitiateDoor(DoorModel)
	for _, Panel in pairs(DoorModel.Panels:GetChildren()) do

		local PanelModel = game.ReplicatedStorage.DoorModels[DoorModel.PanelType.Value]:Clone()

		PanelModel.Name = "PanelModel"

		PanelModel.Parent = Panel

		local DoorForce = script.DoorForce:Clone()



		DoorForce.Attachment1 = Panel.ClosedPosition.Attachment

		DoorForce.Attachment0 = PanelModel.ClosedPosition.Attachment

		DoorForce.Parent = Panel

		local DoorHinge = script.DoorHinge:Clone()

		DoorHinge.Attachment0 = Panel.Hinge.Attachment

		DoorHinge.Attachment1 = PanelModel.Hinge.Attachment

		DoorHinge.Parent = Panel

		for _, Part in pairs(PanelModel:GetChildren()) do
			local Weld = Instance.new("WeldConstraint")

			Weld.Part0 = PanelModel.Hinge

			Weld.Part1 = Part

			Weld.Parent = PanelModel

			Part.Anchored = false
		end

		PanelModel.PrimaryPart.CFrame = Panel.Hinge.CFrame
	end
end

return DoorHandler