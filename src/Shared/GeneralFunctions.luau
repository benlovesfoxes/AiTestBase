local GeneralFunctions = {}

local CollectionService = game:GetService("CollectionService")

function GeneralFunctions:ClosestPointOnSegment(v,a,b)
	local ab = b - a;
	local av = v - a
	local  i = av:Dot(ab) /(ab.x^2+ab.y^2)
	i = math.clamp(i, 0,1)
	return a + i*ab 
end

function GeneralFunctions:GetVehicleFromObject(Part)

	if not Part then
		return
	end

	for _, Vehicle in pairs(workspace.Vehicles:GetChildren()) do
		if Part:IsDescendantOf(Vehicle) then
			return Vehicle
		end
	end
end

function GeneralFunctions:GetCharacterFromPart(Part)
	for _, Character in pairs(CollectionService:GetTagged("Character")) do
		if Part:IsDescendantOf(Character) then
			return Character
		end
	end
end

function GeneralFunctions:GetNPCFromPart(Part)
	for _, NPC in pairs(workspace.NPCs:GetChildren()) do
		if Part:IsDescendantOf(NPC) then
			return NPC
		end
	end
end

function GeneralFunctions:CopyDictionary(Dictionary)
	local NewDictionary = {}
	
	for Index, Value in pairs(Dictionary) do
		if type(Value) == "table" then
			Value = GeneralFunctions:CopyDictionary(Value)
		end
		
		NewDictionary[Index] = Value
	end
	
	return NewDictionary
end

function getCorners(part)	
	local cf = part.CFrame
	local size = part.Size
	local o = part.orientation

	local corners = {}

	-- helper cframes for intermediate steps
	-- before finding the corners cframes.
	-- With corners I only need cframe.Position of corner cframes.

	-- face centers - 2 of 6 faces referenced
	
	local ClampedOffsetX = math.clamp(size.X / 2, 1, 2)
	
	local ClampedOffsetZ = math.clamp(size.Z / 2, 1, 2)
	
	local ProtDist = 1
	
	if size.X >= 2 then
		corners.frontleftCover = ((cf + cf.LookVector * (size.Z / 2 + ProtDist)) + (cf.RightVector * (size.X / 2 - ClampedOffsetX))) * CFrame.Angles(0, math.rad(0), 0)

		corners.frontrightCover = ((cf + cf.LookVector * (size.Z / 2 + ProtDist)) - (cf.RightVector * (size.X / 2 - ClampedOffsetX))) * CFrame.Angles(0, math.rad(0), 0)

		corners.backrightCover = ((cf - cf.LookVector * (size.Z / 2 + ProtDist)) - (cf.RightVector * (size.X / 2 - ClampedOffsetX))) * CFrame.Angles(0, math.rad(180), 0)

		corners.backleftCover = ((cf - cf.LookVector * (size.Z / 2 + ProtDist)) + (cf.RightVector * (size.X / 2 - ClampedOffsetX))) * CFrame.Angles(0, math.rad(180), 0)
		
		if size.X > 9 then
			--corners.frontMiddleCover = ((cf + cf.LookVector * (size.Z + 1.5)/2)) * CFrame.Angles(0, math.rad(0), 0)

			--corners.backMiddleCover = ((cf - cf.LookVector * (size.Z + 1.5)/2)) * CFrame.Angles(0, math.rad(180), 0)
			
			local Range = (size.X - 6)
			
			local MiddleCoverNumber = math.floor(Range / 4)
			
			local HalfRange = Range / 2
			
			local DistanceBetweenCover = Range / (MiddleCoverNumber)
			
			for Index = 0, MiddleCoverNumber do
				--if Index == 1 or Index == MiddleCoverNumber + 2 then
				--	continue
				--end
				
				corners["frontMiddleCover" .. Index] = ((cf + cf.LookVector * (size.Z / 2 + ProtDist)) + (cf.RightVector * (-HalfRange + DistanceBetweenCover * Index))) * CFrame.Angles(0, math.rad(0), 0)

				corners["backMiddleCover" .. Index] = ((cf - cf.LookVector * (size.Z / 2 + ProtDist)) + (cf.RightVector * (-HalfRange + DistanceBetweenCover * Index))) * CFrame.Angles(0, math.rad(180), 0)
			end
		end
	elseif size.X > 2 then
		
		corners.frontCover = ((cf + cf.LookVector * (size.Z / 2 + ProtDist))) * CFrame.Angles(0, math.rad(0), 0)
		
		corners.backCover = ((cf - cf.LookVector * (size.Z / 2 + ProtDist))) * CFrame.Angles(0, math.rad(180), 0)
	end
	
	if size.Z >= 2 then
		corners.leftFrontCover = ((cf - cf.RightVector * (size.X / 2 + ProtDist)) + (cf.LookVector * (size.Z / 2 - ClampedOffsetZ))) * CFrame.Angles(0, math.rad(90), 0)

		corners.rightFrontCover = ((cf - cf.RightVector * (size.X / 2 + ProtDist)) - (cf.LookVector * (size.Z / 2 - ClampedOffsetZ))) * CFrame.Angles(0, math.rad(90), 0)

		corners.rightBackCover = ((cf + cf.RightVector * (size.X / 2 + ProtDist)) - (cf.LookVector * (size.Z / 2 - ClampedOffsetZ))) * CFrame.Angles(0, math.rad(-90), 0)

		corners.leftBackCover = ((cf + cf.RightVector * (size.X / 2 + ProtDist)) + (cf.LookVector * (size.Z / 2 - ClampedOffsetZ))) * CFrame.Angles(0, math.rad(-90), 0)
		
		if size.Z > 9 then
			--corners.leftMiddleCover = ((cf - cf.RightVector * (size.X + 1.5)/2)) * CFrame.Angles(0, math.rad(90), 0)

			--corners.rightMiddleCover = ((cf + cf.RightVector * (size.X + 1.5)/2)) * CFrame.Angles(0, -math.rad(90), 0)
			
			local Range = (size.Z - 6)

			local MiddleCoverNumber = math.floor(Range / 4)

			local HalfRange = Range / 2

			local DistanceBetweenCover = Range / (MiddleCoverNumber)

			for Index = 0, MiddleCoverNumber do
				--if Index == 1 or Index == MiddleCoverNumber + 2 then
				--	continue
				--end

				corners["leftMiddleCover" .. Index] = ((cf + cf.RightVector * (size.X / 2 + ProtDist)) + (cf.LookVector * (-HalfRange + DistanceBetweenCover * Index))) * CFrame.Angles(0, math.rad(-90), 0)

				corners["rightMiddleCover" .. Index] = ((cf - cf.RightVector * (size.X / 2 + ProtDist)) + (cf.LookVector * (-HalfRange + DistanceBetweenCover * Index))) * CFrame.Angles(0, math.rad(90), 0)
			end
		end
	elseif size.Z > 2 then
		corners.leftCover = ((cf - cf.RightVector * (size.X / 2 + ProtDist))) * CFrame.Angles(0, math.rad(90), 0)
		
		corners.rightCover = ((cf + cf.RightVector * (size.X / 2 + ProtDist))) * CFrame.Angles(0, -math.rad(90), 0)
	end

	return corners
end

function GeneralFunctions:IsInFieldOfView(OriginCFrame, Model, DirectionPart, IgnoreTable, MaxDistance, BlindDistance)
	local Linearity = (DirectionPart.Position - OriginCFrame.Position).Unit:Dot(OriginCFrame.LookVector)

	local Distance = (DirectionPart.Position - OriginCFrame.Position).Magnitude
	
	BlindDistance = BlindDistance or 0
	
	if Linearity * 90 > 70 and Distance < MaxDistance then
		if BlindDistance == math.huge then
			return true
		end
		local Params = RaycastParams.new()

		Params.FilterType = Enum.RaycastFilterType.Blacklist

		Params.FilterDescendantsInstances = IgnoreTable

		local Result = workspace:Raycast(OriginCFrame.Position, DirectionPart.Position - OriginCFrame.Position, Params)

		if Result and (Result.Instance:IsDescendantOf(Model) or (Result.Instance.Position - DirectionPart.Position).Magnitude < BlindDistance) then
			return true
		end
	end
	
	return false
end

function GeneralFunctions:GetRandomWaypointInRange(Folder, Position, MinRange, MaxRange, FindClosest)
	
	local PossibleWaypoints = {}
	
	local LowestDistance = math.huge
	
	local ClosestWaypoint = nil
	
	for _, Waypoint in pairs(Folder:GetChildren()) do
		local Distance = (Position - Waypoint.Position).Magnitude
		
		if FindClosest then
			if Distance < LowestDistance and Distance > MinRange then
				ClosestWaypoint = Waypoint
				LowestDistance = Distance
			end
		end
		
		if math.clamp(Distance, MinRange, MaxRange) == Distance then
			table.insert(PossibleWaypoints, Waypoint)
		end
	end
	
	for Index, Waypoint in pairs(PossibleWaypoints) do
		for _, Vehicle in pairs(workspace.Vehicles:GetChildren()) do
			if Vehicle.PrimaryPart then
				if (Vehicle.PrimaryPart.Position - Waypoint.Position).Magnitude < 20 then
					PossibleWaypoints[Index] = nil
					break
				end
			end
		end
	end
	
	if #PossibleWaypoints == 0 then
		return ClosestWaypoint
	end
	
	return PossibleWaypoints[math.random(1, #PossibleWaypoints)]
end

function GeneralFunctions:CreateHitbox(Tool)

	local OfficialToolModel = Tool:WaitForChild("ToolModel")

	local ToolModel = Instance.new("Model")

	local ChildrenTable = OfficialToolModel:GetChildren()

	for _, Part in pairs(ChildrenTable) do
		if Part:IsA("Model") or Part.Transparency ~= 1 then
			Part.Parent = ToolModel
		end
	end

	local HitboxSize = ToolModel:GetExtentsSize()

	local HitboxCFrame = ToolModel:GetModelCFrame()

	for _, Part in pairs(ChildrenTable) do
		Part.Parent = OfficialToolModel
	end

	ToolModel:Destroy()

	local Hitbox = Instance.new("Part")

	Hitbox.Anchored = true

	Hitbox.CanCollide = false

	Hitbox.CFrame = HitboxCFrame

	Hitbox.Transparency = 1

	Hitbox.Name = "Hitbox"

	Hitbox.Size = HitboxSize

	Hitbox.Parent = OfficialToolModel
	
	return Hitbox
end

function GeneralFunctions:GetHitTypeFromPart(Part)
	
	if not Part then
		return
	end

	if Part.Name == "Window" then
		if Part:IsDescendantOf(workspace.Vehicles) then
			return "VehicleWindow"
		else
			return "Window"
		end
	end
	
	if Part.Parent.Parent.Name == "LightSegment" then
		return "VehicleLight"
	end
	
	if Part:IsDescendantOf(workspace.Vehicles) then
		
		if Part.Name == "Tire" then
			return "VehicleTire"
		end
		
		return "Vehicle"
	end

	for _, Character in pairs(CollectionService:GetTagged("Character")) do
		if Part:IsDescendantOf(Character) then
			return "Player"
		end
	end

	for _, NPC in pairs(workspace.NPCs:GetChildren()) do
		if Part:IsDescendantOf(NPC) then
			return "NPC"
		end
	end
end

local GlassSounds = {"rbxassetid://516789356", "rbxassetid://260496290"}

function GeneralFunctions:FixWindow(Window)

	for Property, Value in pairs(Window:GetAttributes()) do
		Window[Property] = Value
		Window:SetAttribute(Property, nil)
	end

	CollectionService:RemoveTag(Window, "BrokenWindow")
end

function GeneralFunctions:BreakWindow(Window, Regenerate)
	
	if CollectionService:HasTag(Window, "BrokenWindow") then
		return
	end
	
	local Shards = script.GlassParticleEmitter:Clone()
	
	Shards.Color = ColorSequence.new(Window.Color)
	
	Shards.Transparency = NumberSequence.new(Window.Transparency)
	
	Shards.Parent = Window
	
	Shards:Emit(50)


	CollectionService:AddTag(Window, "BrokenWindow")

	local Sound = game.ReplicatedStorage.GunModule.BulletFlyby:Clone()

	Sound.SoundId = GlassSounds[math.random(1, #GlassSounds)]

	Sound.Parent = Window

	Sound.Volume = 0.2

	Sound:Play()

	delay(4, function()
		Shards:Destroy()
	end)

	local OriginalTransparency = Window.Transparency

	Window:SetAttribute("Transparency", Window.Transparency)

	Window:SetAttribute("CanCollide", Window.CanCollide)

	Window:SetAttribute("CanQuery", Window.CanQuery)

	Window.Transparency = 1

	Window.CanCollide = false

	Window.CanQuery = false

	Window.Transparency = 1

	if Regenerate then
		delay(30, function()
			GeneralFunctions:FixWindow(Window)
		end)
	end
end


function GeneralFunctions:CreateCluster()
	local Spacing = 100
	
	local RadiusCount = 15
	
	for XIndex = -(RadiusCount * Spacing), RadiusCount * Spacing, Spacing do
		for ZIndex = -(RadiusCount * Spacing), RadiusCount * Spacing, Spacing do
			local Part = Instance.new("Part")
			
			Part.Anchored = true
			
			Part.Name = "CoverCluster"
			
			Part.Size = Vector3.new(1,1,1)
			
			Part.CanCollide = false
			
			Part.CanTouch = false
			
			Part.CanQuery = false
			
			Part.Transparency = 1
			
			Part.Position = Vector3.new(XIndex, 0, ZIndex)
			
			Part.Parent = workspace.CoverClusters
			
			CollectionService:AddTag(Part, "CoverCluster")
		end
	end
end

function TestAndCreateCover(PartOrTable,CornerName, Position, SideMulti, LongLowCover)
	
	local Attachment = Instance.new("Attachment")
	
	local ClosestCluster = nil

	local ClosestDistance = math.huge

	for _, Cluster in pairs(workspace.CoverClusters:GetChildren()) do
		
		local Distance = (Cluster.Position - Position.Position).Magnitude
		
		if Distance < ClosestDistance then
			ClosestCluster = Cluster
			
			ClosestDistance = Distance
		end
	end
	
	CollectionService:AddTag(Attachment, "CoverAttachment")

	Attachment.Parent = ClosestCluster

	Attachment.WorldCFrame = Position

	local HeightRaycastResult = workspace:Raycast(Position.Position, Vector3.new(0, -100, 0))

	if HeightRaycastResult then -- and (HeightRaycastResult.Position - Position.Position).Magnitude > 1.5
		Attachment.WorldPosition = HeightRaycastResult.Position + Vector3.new(0, 1, 0)

		local SideRaycastResult = workspace:Raycast(Attachment.WorldPosition + Vector3.new(0, 4, 0), Attachment.WorldCFrame.LookVector * -4)

		if SideRaycastResult and SideRaycastResult.Instance.Transparency ~= 0 then
			SideRaycastResult = nil
		end

		Attachment.Name = SideRaycastResult == nil and "LowCover" or "HighCover"

		local Value = Instance.new("ObjectValue")

		Value.Name = "Occupant"

		Value.Parent = Attachment

		local DValue = Instance.new("Vector3Value")

		DValue.Name = "FirePosition"
		--local SideMulti = ((Attachment.WorldPosition + Attachment.WorldCFrame.RightVector) - PartOrTable.CFrame.Position).Magnitude > (Attachment.WorldPosition - PartOrTable.CFrame.Position).Magnitude and 1 or -1
		
		local CameraRaycastResult = workspace:Raycast(Attachment.WorldPosition, Attachment.WorldCFrame.RightVector * -5)
		
		local LowCoverSideMulti = LongLowCover and 5.5 or 0.5
		
		if SideRaycastResult == nil then
			DValue.Value = Vector3.new(SideMulti * (CameraRaycastResult ~= nil and -LowCoverSideMulti or LowCoverSideMulti), 3, -2)
		else

			DValue.Value = Vector3.new(SideMulti * (CameraRaycastResult ~= nil and -4.5 or 4.5), 3, -1)
		end

		DValue.Parent = Attachment
		
		local FireAttachmentWorldPosition = Attachment.WorldCFrame:PointToWorldSpace(DValue.Value)
		
		for Offset = -1.5, 1.5, 1.5 do
			local SpaceRaycastResult = workspace:Raycast(Attachment.WorldPosition, Attachment.WorldCFrame.LookVector * 1.5)

			if SpaceRaycastResult then
				
				if PartOrTable.Name == "Covert" then
					warn("Space")
				end
				
				Attachment:Destroy()
				return
			end
		end

		if SideRaycastResult and string.find(CornerName, "Middle") then
			Attachment:Destroy()
			
			if PartOrTable.Name == "Covert" then
				warn("Sideray")
			end
			
			return
		end

		local FiringPositionRaycastResult = workspace:Raycast(Attachment.WorldPosition, FireAttachmentWorldPosition - Attachment.WorldPosition)

		if FiringPositionRaycastResult then
			Attachment:Destroy()

			if PartOrTable.Name == "firepos" then
				warn("Sideray")
			end

			return
		end

		local FireAbilityRaycastResult = workspace:Raycast(FireAttachmentWorldPosition, Attachment.WorldCFrame.LookVector * - 7)

		if FireAbilityRaycastResult then
			Attachment:Destroy()
			
			if PartOrTable.Name == "Covert" then
				warn("ability")
			end
			
			return
		end

		for _, OtherCover in pairs(CollectionService:GetTagged("CoverAttachment")) do
			if OtherCover ~= Attachment and (OtherCover.WorldPosition - Attachment.WorldPosition).Magnitude < 2 then
				Attachment:Destroy()
				
				if PartOrTable.Name == "Covert" then
					warn("too close")
				end
				
				return
			end
		end
		
		local Params = RaycastParams.new()
		
		Params.FilterType = Enum.RaycastFilterType.Blacklist
		
		Params.FilterDescendantsInstances = CollectionService:GetTagged("GunIgnore")

		local ProtectionRaycastResult = workspace:Raycast(Attachment.WorldPosition + Vector3.new(0, 1.5, 0), Attachment.WorldCFrame.LookVector * -3, Params)

		if not ProtectionRaycastResult then
			Attachment:Destroy()
			
			if PartOrTable.Name == "Covert" then
				warn("no protect")
			end
			
			return
		end

		local FakePart = Instance.new("Part")

		FakePart.Size = Vector3.new(.05,.05,.05)

		FakePart.CFrame = Attachment.WorldCFrame

		FakePart.Anchored = true

		FakePart.Parent = workspace.TemporaryIgnore

		if #FakePart:GetTouchingParts() ~= 0 then
			
			if PartOrTable.Name == "Covert" then
				warn("insidepart")
			end
			
			Attachment:Destroy()
		end
		
		--if Attachment.Parent ~= nil then
		--	local P = Instance.new("Part")

		--	P.Anchored = true

		--	P.Size = Vector3.new(.5,.5,.5)

		--	P.Position = FireAttachmentWorldPosition

		--	P.Parent = workspace
		--end

		FakePart:Destroy()
	else
		Attachment:Destroy()
	end
end

function GeneralFunctions:BuildCover(PartOrTable)
	
	task.wait()
	
	local Corners = getCorners(PartOrTable)

	for CornerName, Position in pairs(Corners) do
		TestAndCreateCover(PartOrTable, CornerName, Position, -0.8)

		TestAndCreateCover(PartOrTable, CornerName, Position, 1)

		TestAndCreateCover(PartOrTable, CornerName, Position, -0.8, true)

		TestAndCreateCover(PartOrTable, CornerName, Position, 1, true)
	end
end



return GeneralFunctions