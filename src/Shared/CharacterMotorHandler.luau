local CharacterMotorHandler = {}

local TweenService = game:GetService("TweenService")



function TweenMotor(Motor, Angles, TweenTime)
	TweenService:Create(Motor, TweenInfo.new(TweenTime, Enum.EasingStyle.Circular, Enum.EasingDirection.InOut), {C0 = Angles}):Play()
end

function GetAnglesForMotor(Character, Motor, Position, HeightOnly, LerpMulti)
	
	local CharacterCFrame = Character.PrimaryPart.CFrame * CFrame.new(0, 2, 0)
	
	return LerpMulti == 1 and CFrame.new(Motor.C0.Position) or CFrame.new(Motor.C0.Position) * ((CharacterCFrame.Rotation:Inverse() * CFrame.lookAt(CharacterCFrame.Position, Position).Rotation):Lerp(CFrame.new(), LerpMulti))
end

function MoveMotor(Character, Motor, Position, HeightOnly, LerpMulti, TweenTime)
	
	if Position == nil then
		LerpMulti = 1
	end
	
	local Angles = GetAnglesForMotor(Character, Motor, Position, HeightOnly, LerpMulti)
	
	if TweenTime ~= 0 then
		TweenMotor(Motor, Angles, TweenTime)
	else
		Motor.C0 = Angles
	end
end

function CharacterMotorHandler:SetCharacterLookDirection(Character, Position, IsAiming, MaxToolSize, HeightOnly, TweenTime)
	
	local CharacterCFrame = Character.PrimaryPart.CFrame * CFrame.new(0, 2, 0)
	
	Position = Position or CharacterCFrame.Position + CharacterCFrame.LookVector
	
	if HeightOnly then
		
		local OldY = Position.Y
		
		local Distance = (Vector3.new(CharacterCFrame.Position.X, 0, CharacterCFrame.Position.Z) - Vector3.new(Position.X, 0, Position.Z)).Magnitude
		
		Position = CharacterCFrame.Position + CharacterCFrame.LookVector * Distance
		
		Position = Vector3.new(Position.X, OldY, Position.Z)
	end
	
	if IsAiming then
		if MaxToolSize <= 2 then
			
			local ObjectSpace = CharacterCFrame:ToObjectSpace(CFrame.new(Position))
			
			local WaistMulti = 0.8
			--local HeadMulti = 0.5
			local ShoulderMulti = 0.2
			
			if ObjectSpace.X < 0 then
				WaistMulti = 0.4
				ShoulderMulti = 0.6
				--HeadMulti = 0.5
			end
			
			--MoveMotor(Character, Character.RightLowerArm.RightElbow, Position, HeightOnly, ElbowMulti, TweenTime)
			
			MoveMotor(Character, Character.RightUpperArm.RightShoulder, Position, HeightOnly, ShoulderMulti, TweenTime)
			
			MoveMotor(Character, Character.LeftUpperArm.LeftShoulder, Position, HeightOnly, 1, TweenTime)
			
			MoveMotor(Character, Character.UpperTorso.Waist, Position, HeightOnly, WaistMulti, TweenTime)
			
			MoveMotor(Character, Character.Head.Neck, Position, HeightOnly, 0.5, TweenTime)
			
		else
			--MoveMotor(Character, Character.RightLowerArm.RightElbow, Position, HeightOnly, 1, TweenTime)
			
			MoveMotor(Character, Character.RightUpperArm.RightShoulder, Position, HeightOnly, 0.4, TweenTime)
			
			MoveMotor(Character, Character.LeftUpperArm.LeftShoulder, Position, HeightOnly, 0.4, TweenTime)
			
			MoveMotor(Character, Character.UpperTorso.Waist, Position, HeightOnly, 0.6, TweenTime)
			
			MoveMotor(Character, Character.Head.Neck, Position, HeightOnly, 0.4, TweenTime)
			
		end
	else
		--MoveMotor(Character, Character.RightLowerArm.RightElbow, Position, HeightOnly, 1, TweenTime)
		
		MoveMotor(Character, Character.RightUpperArm.RightShoulder, Position, HeightOnly, 1, TweenTime)

		MoveMotor(Character, Character.LeftUpperArm.LeftShoulder, Position, HeightOnly, 1, TweenTime)

		MoveMotor(Character, Character.UpperTorso.Waist, Position, HeightOnly, 0.8, TweenTime)

		MoveMotor(Character, Character.Head.Neck, Position, HeightOnly, 0.6, TweenTime)
	end
end

return CharacterMotorHandler
