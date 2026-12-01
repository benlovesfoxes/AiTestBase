local CurrentPoint = script.Parent.CurrentPoint.Value

local MaxSpeedAddition = math.random(-3, 8)

local PreviousWayPoint = nil

local Vehicle = script.Parent.Parent

local OriginalForce = script.Parent.AlignPosition.MaxForce

for _, Part in pairs(Vehicle:GetDescendants()) do
	if Part:IsA("BasePart") then
		
		Part:SetNetworkOwner(nil)
	end
end

local CollectionService = game:GetService("CollectionService")

local CurrentBrakeSpeed = nil

script.Parent.CurrentPoint.Changed:Connect(function()
	CurrentPoint = script.Parent.CurrentPoint.Value
end)

local BlockedStreak = 0

local PreviousBlockingPart = nil

local VehicleWidth = script.Parent.Size.X

local BrakeLights = {}

for _, Part in pairs(Vehicle:GetDescendants()) do
	if Part.Name == "BrakeLight" then
		table.insert(BrakeLights, Part)
	end
end

function ToggleBrakeLights(IsEnabled)
	for _, Part in pairs(BrakeLights) do
		Part.Material = IsEnabled and Enum.Material.Neon or Enum.Material.SmoothPlastic
	end
end

while true do
	wait(0.15)
	
	local PointPosition = Vector3.new(CurrentPoint.Position.X, 0, CurrentPoint.Position.Z)
	
	local RootPosition = Vector3.new(script.Parent.Position.X, 0, script.Parent.Position.Z)
	
	local BlockingPart = nil
	
	local AngleOffset = CFrame.Angles(0,0,0)
	
	if PreviousWayPoint then
		
		local BeamCFrame = CFrame.lookAt(PreviousWayPoint.Position, CurrentPoint.Position)
		
		AngleOffset = math.acos(BeamCFrame.LookVector:Dot(script.Parent.CFrame.LookVector))
		
		AngleOffset = AngleOffset * math.sign(script.Parent.CFrame:ToObjectSpace(BeamCFrame).X)
		
		AngleOffset = CFrame.Angles(0, AngleOffset, 0)
	end
	
	local BlockingPartDistance = math.huge
	
	for _, Part in pairs(CollectionService:GetTagged("Obstacle")) do
		
		if (script.Parent.Position - Part.Position).Magnitude < 300 and not Part:IsDescendantOf(Vehicle) then
			local ObjectSpace = (script.Parent.Parent.FrontPart.CFrame * AngleOffset):ToObjectSpace(Part.CFrame)

			local SideDifference = math.sign(ObjectSpace.X) * ObjectSpace.X
			
			local PartVelocity = Part.Velocity.Magnitude
			
			local VelocityDifference = PartVelocity - script.Parent.Velocity.Magnitude
			
			if -ObjectSpace.Z >= 0 and SideDifference < VehicleWidth / 2 + Part.Size.X and -ObjectSpace.Z * 0.8 < script.Parent.Velocity.Magnitude + 5 + Part.Size.Z and -ObjectSpace.Z < BlockingPartDistance then
				
				BlockingPart = Part
				
				BlockingPartDistance = -ObjectSpace.Z
			end
		end
	end
	
	if BlockingPart then
		
		if not CurrentBrakeSpeed then
			CurrentBrakeSpeed = script.Parent.Velocity.Magnitude
		end
		
		PreviousBlockingPart = BlockingPart
		
		--local NewVelocity = script.Parent.AlignPosition.MaxVelocity + (math.clamp(-BlockingPartDistance - 5,0,100) - script.Parent.AlignPosition.MaxVelocity) * 5 / BlockingPartDistance ^ 1.1
		
		local NewVelocity = math.clamp(BlockingPartDistance * 0.8 - BlockingPart.Size.Z / 2 - 5, 0, CurrentBrakeSpeed)
		
		if PreviousBlockingPart ~= nil then
			if BlockingPart ~= PreviousBlockingPart then
				CurrentBrakeSpeed = nil
			end
		end
		
		if NewVelocity > script.Parent.AlignPosition.MaxVelocity then
			ToggleBrakeLights(false)
		else
			ToggleBrakeLights(true)
		end
		
		script.Parent.AlignPosition.MaxVelocity = NewVelocity
		
		
		
		
	else
		script.Parent.AlignPosition.MaxVelocity = math.clamp(script.Parent.AlignPosition.MaxVelocity + 3, 0, CurrentPoint.MaxSpeed.Value + MaxSpeedAddition)
		
		ToggleBrakeLights(false)
		
		if script.Parent.AlignPosition.MaxVelocity / script.Parent.Velocity.Magnitude > 3 then
			script.Parent.AlignPosition.MaxForce = 100000
		else
			script.Parent.AlignPosition.MaxForce = OriginalForce
		end
		
		CurrentBrakeSpeed = nil
	end
	
	if (PointPosition - RootPosition).Magnitude < math.clamp(script.Parent.Velocity.Magnitude / 8,6, 15) then
		
		local Beams = {}
		
		for _, Beam in pairs(CurrentPoint:GetChildren()) do
			if Beam:IsA("Beam") then
				table.insert(Beams, Beam)
			end
		end
		
		if #Beams == 0 then
			Vehicle:Destroy()
			
			return
		end
		
		PreviousWayPoint = CurrentPoint
		
		script.Parent.CurrentPoint.Value = Beams[math.random(1, #Beams)].Attachment1.Parent
	end
	
	script.Parent.AlignPosition.Attachment1 = CurrentPoint.Attachment
end