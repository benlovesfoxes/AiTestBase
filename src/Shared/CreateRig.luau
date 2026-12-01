local valid = {};

local CollisionHandler = require(game.ReplicatedStorage.CollisionHandler)

RemainingParts = {
	UpperTorso = {
		"Waist"
	},
	Head = {
		"Neck"
	},
	LowerTorso = {
	},
	LeftUpperArm = {
		"LeftShoulder"
	},
	Humanoid = {},
	LeftLowerArm = {
		"LeftElbow"
	},
	LeftHand = {
		"LeftWrist"
	},
	RightUpperArm = {
		"RightShoulder"
	},
	RightLowerArm = {
		"RightElbow"
	},
	RightHand = {
		"RightWrist",
		"RightGripAttachment"
	},
}

function createRig(realCharacter)	
	
	local last = realCharacter.Archivable;
	
	realCharacter.Archivable = true;
	
	repeat
		wait()
	until _G.AvatarMotorOffsets
	
	local character = nil
	
	local humanoid = nil
	
	repeat
		
		realCharacter = game.Players.LocalPlayer.Character
		
		character = realCharacter:Clone();

		humanoid = character:WaitForChild("Humanoid", 2);
		
		if not humanoid then
			character:Destroy()
			
			character = nil
		end
	until character
	
	local Head = character:WaitForChild("Head")
	
	for ObjectName, Table in pairs(RemainingParts) do
		local Object = character:WaitForChild(ObjectName)
		
		for _, ChildName in pairs(Table) do
			Object:WaitForChild(ChildName)
		end
	end

	RemainingParts["Body Colors"] = character:FindFirstChild("Body Colors");
	RemainingParts["Shirt"] = character:FindFirstChild("Shirt");
	
	for _, Child in pairs(character:GetChildren()) do
		if not RemainingParts[Child.Name] then
			Child:Destroy()
		end
	end
	
	for _, Descendant in pairs(character:GetDescendants()) do
		if Descendant:IsA("Motor6D") then
			Descendant.C0 = _G.AvatarMotorOffsets[Descendant.Name]
		end
	end
	
	local CameraPart = Instance.new("Part")
	
	CameraPart.Size = Vector3.new(.5,.5,.5)
	
	CameraPart.Transparency = 1
	
	CameraPart.Parent = character
	
	CameraPart.CFrame = Head.CFrame
	
	CameraPart.CanCollide = false
	
	local CameraAttachmentPart = CameraPart:Clone()
	
	local OffsetMotor = Instance.new("Motor6D")
	
	CameraPart.Anchored = true
	
	CameraPart.Name = "CameraPart"
	
	CameraAttachmentPart.Name = "CameraAttachmentPart"
	
	CameraPart.Parent = character
	
	CameraAttachmentPart.Parent = character
	
	OffsetMotor.Part0 = CameraAttachmentPart
	
	OffsetMotor.Part1 = CameraPart
	
	OffsetMotor.Name = "CameraMotor"
	
	OffsetMotor.Parent = CameraPart
	
	local Weld = Instance.new("WeldConstraint")
	
	Weld.Part0 = CameraAttachmentPart
	
	Weld.Part1 = character.LowerTorso
	
	Weld.Parent = CameraAttachmentPart
	
	Head.Transparency = 1;
	
	if (humanoid.RigType == Enum.HumanoidRigType.R15) then
		character.UpperTorso.Transparency = 1;
	else
		character.Torso.Transparency = 1;
	end	

	humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
	character.Name = "ViewModel";
	
	character.PrimaryPart = CameraPart
	
	CollisionHandler:SetModelCollisionGroup(character, "ViewModel")
	
	realCharacter.Archivable = last;
	return character;
end

return createRig;