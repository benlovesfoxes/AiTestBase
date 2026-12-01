local SharedVehicleModule = {}

local VehicleList = require(game.ReplicatedStorage.VehicleList)

local VehicleSeating = require(game.ReplicatedStorage.VehicleSeating)


function SharedVehicleModule:GetVehicleFromObject(Part)

	if not Part then
		return
	end

	for _, Vehicle in pairs(workspace.Vehicles:GetChildren()) do
		if Part:IsDescendantOf(Vehicle) then
			return Vehicle
		end
	end
end

--function SharedVehicleModule:GetIdealClosestSeat(Vehicle, Position)
	
--	local LowestSeatRow = math.huge
	
--	local HasFoundSeat = false
	
--	for _, Seat in pairs(Vehicle.Seats:GetChildren()) do
--		local SeatRow = tonumber(string.sub(Seat.Name, 8, string.len(Seat.Name)))
		
--		if not Seat.Occupant and SeatRow < LowestSeatRow then
--			LowestSeatRow = SeatRow
--			HasFoundSeat = true
--		end
--	end
	
--	if not HasFoundSeat then
--		return
--	end
	
--	local SmallestDistance = math.huge
	
--	local ChosenSeat = nil
	
--	for _, Seat in pairs(Vehicle.Seats:GetChildren()) do
		
--		if Seat.Name == "SeatRow"..LowestSeatRow and not Seat.Occupant then
--			local Distance = (Seat.ExitPosition.WorldPosition - Position).Magnitude
			
--			if Distance < SmallestDistance then
--				SmallestDistance = Distance
				
--				ChosenSeat = Seat
--			end
--		end
--	end
	
--	local ClosestEnterableSeat = nil
	
--	local SmallestEnterableDistance = math.huge
	
--	if ChosenSeat then
--		local EnterableSeats = {ChosenSeat}

--		for _, EnterOver in pairs(ChosenSeat.EnterOver:GetChildren()) do
--			if not EnterOver.Value.Occupant then
--				table.insert(EnterableSeats, EnterOver.Value)
--			end
--		end

--		for _, EnterOver in pairs(EnterableSeats) do
			
--			local Distance = (EnterOver.ExitPosition.WorldPosition - Position).Magnitude


--			if Distance < SmallestEnterableDistance then
--				SmallestEnterableDistance = Distance

--				ClosestEnterableSeat = EnterOver
--			end
--		end
--	end
	
--	return ChosenSeat, ClosestEnterableSeat
--end

local LicensePlateLayouts = require(game.ReplicatedStorage.LicensePlateLayouts)

function SharedVehicleModule:GenerateLicensePlateText(Vehicle)
	local Layout = VehicleList[Vehicle.Name].Properties.LicensePlateType
	
	local Pool = {}
	
	local LayoutInfo = LicensePlateLayouts[Layout]
	
	local String = ""
	
	for Index = 1, LayoutInfo.TextLength do
		local RandomMin = 0

		local RandomMax = 0



		if LayoutInfo.TextPool == "Letters" then
			RandomMin = 65
			RandomMax = 90
		elseif LayoutInfo.TextPool == "Digits" then
			RandomMin = 48
			RandomMax = 57
		else
			if math.random(0, 2) == 0 then
				RandomMin = 48
				RandomMax = 57
			else
				RandomMin = 65
				RandomMax = 90
			end
		end
		
		String = String .. string.char(math.random(RandomMin, RandomMax))
	end
	
	return String
end

function SharedVehicleModule:SetVehicleIKControls(Character, Vehicle)
	
	local SeatPart = Character.Humanoid.SeatPart
	
	local IsEnabled = SeatPart ~= nil and Vehicle ~= nil
	
	local IKControlsFolder = Character:FindFirstChild("IKControls")
	
	if not IKControlsFolder then
		return
	end
	
	
	if IsEnabled then
		
		local VehicleInfo = VehicleList[Vehicle.Name]

		local SeatingInfo = VehicleSeating.SeatLayouts[VehicleInfo.SeatLayout][SeatPart.Name]
		
		if not SeatingInfo.IKControlTargets then
			return
		end
		
		for _, TargetInfo in pairs(SeatingInfo.IKControlTargets) do

			local Control = IKControlsFolder[TargetInfo.ControlName]

			Control.Target = Vehicle.Chassis.IKControlTargets[TargetInfo.TargetName]

			Control.Enabled = true
		end
	else
		for _, Control in pairs(IKControlsFolder:GetChildren()) do
			Control.Enabled = false
		end
	end
end

function SharedVehicleModule:InitiateConstraints(Vehicle)
	local VehicleInfo = VehicleList[Vehicle.Name]
	
	if not VehicleInfo then
		return
	end
	
	local Handling = VehicleInfo.Handling
	
	local ConstraintsFolder = Vehicle.Constraints
	
	for _, Constraint in pairs(ConstraintsFolder:GetChildren()) do
		if Constraint.Name == "StrutSpringFront" then
			Constraint.MaxForce = Handling.StrutSpringFrontStiffness
			Constraint.Stiffness = Handling.StrutSpringFrontStiffness
			Constraint.Damping = Handling.StrutSpringFrontDamping
		elseif Constraint.Name == "StrutSpringRear" then
			Constraint.MaxForce = Handling.StrutSpringRearStiffness
			Constraint.Stiffness = Handling.StrutSpringRearStiffness
			Constraint.Damping = Handling.StrutSpringRearDamping
		elseif Constraint.Name == "TorsionSpringRear" then
			Constraint.MaxForce = Handling.TorsionSpringRearStiffness
			Constraint.Stiffness = Handling.TorsionSpringRearStiffness
			Constraint.Damping = Handling.TorsionSpringRearDamping
		elseif Constraint.Name == "TorsionSpringFront" then
			Constraint.MaxForce = Handling.TorsionSpringFrontStiffness
			Constraint.Stiffness = Handling.TorsionSpringFrontStiffness
			Constraint.Damping = Handling.TorsionSpringFrontDamping
		elseif Constraint.Name == "SteeringPrismatic" then
			Constraint.UpperLimit = Handling.SteerLimit
			Constraint.LowerLimit = -Handling.SteerLimit
			Constraint.Speed = Handling.SteerSpeed
		end
	end
	
	for _, Wheel in pairs(Vehicle.Chassis:GetDescendants()) do
		if Wheel.Name == "Wheel" then
			Wheel.CustomPhysicalProperties = PhysicalProperties.new(Handling.WheelDensity, Handling.WheelFriction, Handling.WheelElasticity, Handling.WheelFrictionWeight or 1, 1)
		end
	end
end

function SharedVehicleModule:GetOccupants(Vehicle)

	local Characters = {}

	for _, Seat in pairs(Vehicle.Seats:GetChildren()) do
		if Seat.Occupant then
			table.insert(Characters, Seat.Occupant.Parent)
		end
	end

	return Characters
end

return SharedVehicleModule
