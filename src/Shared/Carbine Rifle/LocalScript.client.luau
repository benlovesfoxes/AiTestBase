wait(0.5)

local Player = game.Players.LocalPlayer

local WaistRotation = 40

local Character = Player.Character

local HandleAngle = math.acos( script.Parent.Handle.CFrame.LookVector:Dot(CFrame.lookAt(script.Parent.ToolModel.ShoulderPiece.Position, script.Parent.Handle.Position).LookVector) )


local AnimationHandler = require(game.ReplicatedStorage.AnimationHandler)

local GripShoulderOffset = script.Parent.Handle.CFrame:ToObjectSpace(script.Parent.ToolModel.ShoulderPiece.CFrame)

local FrontGripShoulderOffset = script.Parent.ToolModel.GripPiece.CFrame:ToObjectSpace(script.Parent.ToolModel.ShoulderPiece.CFrame)

FrontGripShoulderOffset = FrontGripShoulderOffset * CFrame.new(script.Parent.ToolModel.GripPiece.CFrame.LookVector * -_G.LimbLengths.Hand)

local FrontGripDistance = FrontGripShoulderOffset.Position.Magnitude


local DistanceLeftShoulderWristPos = math.sqrt(FrontGripDistance ^ 2 + _G.LimbLengths.FullShoulderWidth ^ 2)


GripShoulderOffset = GripShoulderOffset * CFrame.new(0,0,-_G.LimbLengths.Hand)

local WristDistance = GripShoulderOffset.Position.Magnitude

script.Parent.Equipped:Connect(function()
	
	AnimationHandler:Play("CFramePose", Character.Humanoid)
	
	local ElbowAngle = math.rad(180) - math.acos((_G.LimbLengths.LowerArm ^ 2 + _G.LimbLengths.UpperArm ^ 2 - WristDistance ^ 2 ) / (2 * _G.LimbLengths.LowerArm * _G.LimbLengths.UpperArm))
	
	local ShoulderAngle = math.rad(90) - HandleAngle - math.acos((WristDistance ^ 2 + _G.LimbLengths.UpperArm ^ 2 - _G.LimbLengths.LowerArm ^2 ) / (2 * WristDistance * _G.LimbLengths.UpperArm))
	
	local WristAngle = math.rad(450) - (ElbowAngle + ShoulderAngle)
	
	local ShoulderEndDistance = math.sqrt(GripShoulderOffset.Position.Z ^ 2 + _G.LimbLengths.ShoulderWidth ^ 2)
	
	local SideAngle = math.acos(GripShoulderOffset.Position.Z / ShoulderEndDistance)
	
	local LeftSideAngle = - (math.rad(90) - math.acos(_G.LimbLengths.FullShoulderWidth / DistanceLeftShoulderWristPos))
	
	Character.Head.Neck.C0 = _G.AvatarMotorOffsets[Character.Head.Neck] * CFrame.Angles(0,math.rad(WaistRotation),0)
	
	Character.LeftUpperArm.LeftShoulder.C0 = _G.AvatarMotorOffsets[Character.LeftUpperArm.LeftShoulder] * CFrame.Angles(0, LeftSideAngle + math.rad(WaistRotation / 2),0) * CFrame.Angles(math.rad(90),0,0)
	
	Character.UpperTorso.Waist.C0 = _G.AvatarMotorOffsets[Character.UpperTorso.Waist] * CFrame.Angles(0,-math.rad(WaistRotation),0)
	
	Character.RightHand.RightWrist.C0 = _G.AvatarMotorOffsets[Character.RightHand.RightWrist] * CFrame.Angles(WristAngle,0,SideAngle)
	
	Character.RightUpperArm.RightShoulder.C0 = _G.AvatarMotorOffsets[Character.RightUpperArm.RightShoulder] * CFrame.Angles(0, SideAngle + math.rad(WaistRotation),0) * CFrame.Angles(ShoulderAngle, 0,0)
	
	Character.RightLowerArm.RightElbow.C0 = _G.AvatarMotorOffsets[Character.RightLowerArm.RightElbow] * CFrame.Angles(ElbowAngle, 0, 0)
end)