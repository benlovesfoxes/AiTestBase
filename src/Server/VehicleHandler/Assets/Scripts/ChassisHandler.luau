local ChassisHandler = {}

local VehicleList = require(game.ReplicatedStorage.VehicleList)

local Events = game.ReplicatedStorage.Events

local Vehicle = script.Parent.Parent

local VehicleInfo = VehicleList[Vehicle.Name]

if not VehicleInfo then
	return
end

local EngineRunning = Vehicle.InfoFolder.EngineRunning

local WheelFloorRayParams = RaycastParams.new()

local HasGyroscope = table.find(VehicleInfo.Flags, "HasSteerGyroscope") ~= nil

local SteerBySteeringWheel = table.find(VehicleInfo.Flags, "SteerBySteeringWheel") ~= nil

WheelFloorRayParams.FilterDescendantsInstances = {workspace.Vehicles}

WheelFloorRayParams.FilterType = Enum.RaycastFilterType.Exclude

ChassisHandler.CurrentGear = 2

ChassisHandler.CurrentRev = 0

ChassisHandler.CurrentRevByVelocity = 0

ChassisHandler.Clutched = false

ChassisHandler.Shifting = false

ChassisHandler.ClutchTorqueMultiplier = 0

local Handling = VehicleInfo.Handling

local GearCount = #Handling.GearRatios

local DriverSeat = Vehicle.Seats.Seat1

local ConstraintsFolder = Vehicle.Constraints

local SteeringPrismatic = ConstraintsFolder.SteeringPrismatic

local Sounds = {}

ChassisHandler.Motors = {}

ChassisHandler.Brakes = {}

ChassisHandler.ParkingBrakes = {}

ChassisHandler.PoweredMotors = {}

ChassisHandler.PoweredMotorsTorque = {}

ChassisHandler.CurrentRotationalSpeed = 0

ChassisHandler.CurrentAcceleration = 0

ChassisHandler.ParkingBrakesEnabled = false

ChassisHandler.GearRotationalSpeeds = {}

local MinTorqueMultiplier = Handling.BaseRev / Handling.RedLine

local function SortConstraints()
	
	local PoweredMotorsRear = {}

	local PoweredMotorsFront = {}
	
	for _, Constraint in pairs(ConstraintsFolder:GetChildren()) do
		if Constraint:IsA("CylindricalConstraint") then
			if Constraint.Name == "ParkingBrake" then
				table.insert(ChassisHandler.ParkingBrakes, Constraint)
			elseif string.find(Constraint.Name, "Brake") then
				table.insert(ChassisHandler.Brakes, Constraint)
			else
				table.insert(ChassisHandler.Motors, Constraint)
				
				local IsFrontMotor = Constraint.Name == "MotorFront"

				local TorqueMultiplier = IsFrontMotor and Handling.DriveBias or 1 - Handling.DriveBias

				if TorqueMultiplier ~= 0 then
					
					table.insert(IsFrontMotor and PoweredMotorsFront or PoweredMotorsRear, Constraint)
					
					table.insert(ChassisHandler.PoweredMotors, Constraint)
				end
			end
		end
	end
	
	local function InsertMotorTorque(Motor, IsFront)
		ChassisHandler.PoweredMotorsTorque[Motor] = (
			Handling.DrivingTorque *
			
			(IsFront and Handling.DriveBias or 1 - Handling.DriveBias) /
				
			#(IsFront and PoweredMotorsFront or PoweredMotorsRear)
		)
	end
	
	for _, Motor in pairs(PoweredMotorsFront) do
		InsertMotorTorque(Motor, true)
	end
	
	for _, Motor in pairs(PoweredMotorsRear) do
		InsertMotorTorque(Motor, false)
	end
end

SortConstraints()

for _, Sound in pairs(Vehicle.PrimaryPart:GetChildren()) do
	if Sound:IsA("Sound") then
		Sounds[Sound.Name] = Sound
	end
end

local TotalRadiusSum = 0

local WheelModels = Vehicle.WheelModels:GetChildren()

for _, Wheel in pairs(WheelModels) do
	TotalRadiusSum += Wheel.TireModel.Tire.Size.Y / 2
end

ChassisHandler.WheelRadius = TotalRadiusSum / #WheelModels

Handling.FinalDrive = (Handling.RedLine * ChassisHandler.WheelRadius) / (Handling.GearRatios[#Handling.GearRatios] * Handling.TopSpeed)

function ChassisHandler:CalculateRevForGearIndex(GearIndex)
	return math.abs(Handling.FinalDrive * ChassisHandler.CurrentRotationalSpeed * Handling.GearRatios[GearIndex])
end

function ChassisHandler:CalculateRotationalSpeedForGearIndex(GearIndex)
	return (Handling.RedLine) / (Handling.FinalDrive * Handling.GearRatios[GearIndex])
end

function ChassisHandler:CalculateRevForRotationalSpeed()
	return math.abs(Handling.FinalDrive * ChassisHandler.CurrentRotationalSpeed * Handling.GearRatios[ChassisHandler.CurrentGear])
end

for GearIndex, Ratio in pairs(Handling.GearRatios) do
	table.insert(ChassisHandler.GearRotationalSpeeds, ChassisHandler:CalculateRotationalSpeedForGearIndex(GearIndex))
end

local RotationalTopSpeed = ChassisHandler.GearRotationalSpeeds[#VehicleInfo.Handling.GearRatios]

function ChassisHandler:ChangeToGear(GearIndex)
	
	spawn(function()
		if math.clamp(GearIndex, 1, GearCount) ~= GearIndex then
			return
		end

		if ChassisHandler.CurrentGear == GearIndex then
			return
		end

		if ChassisHandler.Shifting then
			return
		end

		ChassisHandler.Shifting = true
		
		ChassisHandler.CurrentGear = GearIndex

		task.wait(Handling.ShiftTime)

		ChassisHandler.Shifting = false
	end)
end

function ChassisHandler:GetMotorStats()
	
	local MotorStats = {}
	
	local VehicleLookVector = Vehicle.PrimaryPart.CFrame.LookVector
	
	local VehicleVelocity = Vehicle.PrimaryPart.Velocity
	
	local RelativeDot = math.abs(VehicleVelocity.Unit:Dot(VehicleLookVector))
	
	for _, Motor in pairs(ChassisHandler.Motors) do
		
		local RotationalSpeed = ChassisHandler:GetRotationalVelocityForMotor(Motor)
		
		local Wheel = Motor.Attachment1.Parent
		
		local WheelRadius = Wheel.Size.Y / 2
		
		local MotorVelocity = Wheel.Velocity
		
		local AirSpeed = Motor.Attachment0.Parent.Velocity.Magnitude
		
		local FloorResult = workspace:Raycast(Motor.Attachment1.WorldPosition, Vector3.new(0, -ChassisHandler.WheelRadius - 0.1, 0), WheelFloorRayParams)
		
		local FloorMaterial = nil
		
		local Slip = AirSpeed - math.abs(RotationalSpeed) * WheelRadius
		
		if FloorResult then
			FloorMaterial = FloorResult.Material
		end
		
		MotorStats[Motor] = {
			FloorMaterial = FloorMaterial,
			ForwardSlip = Slip * RelativeDot,
			SidewaySlip = math.abs(Slip) * 1 - RelativeDot,
			TotalSlip = Slip,
			RotationalSpeed = RotationalSpeed,
		}
	end

	return MotorStats
end

function ChassisHandler:UpdateEngineRev()
	local TargetRev = Handling.BaseRev
	
	local RevByVelocity = ChassisHandler:CalculateRevForRotationalSpeed()
	
	if RevByVelocity < Handling.BaseRev and ChassisHandler.CurrentGear <= 2 then
		ChassisHandler.Clutched = true
	else
		ChassisHandler.Clutched = false
	end
	
	local AbsoluteAcceleration = math.abs(ChassisHandler.CurrentAcceleration)
	
	if not ChassisHandler.Clutched then
		TargetRev = RevByVelocity
		
		ChassisHandler.ClutchTorqueMultiplier = math.clamp(ChassisHandler.ClutchTorqueMultiplier - 0.02, 0, 1)
	else
		TargetRev = math.clamp((AbsoluteAcceleration - 0.3) * 2000 + ChassisHandler.CurrentRev, Handling.BaseRev, Handling.RedLine)
		
		ChassisHandler.ClutchTorqueMultiplier = TargetRev / Handling.RedLine
	end
	
	local EmitterRate = ChassisHandler.CurrentRotationalSpeed * ChassisHandler.WheelRadius < 10 and 4 + AbsoluteAcceleration * 6 or 0

	for _, EmitterPart in pairs(Vehicle.Body.ExhaustEmitters:GetChildren()) do
		EmitterPart.Emitter.Rate = EmitterRate
	end
	
	ChassisHandler.CurrentRevByVelocity = ChassisHandler.CurrentRevByVelocity + (RevByVelocity - ChassisHandler.CurrentRevByVelocity) * 0.1
	
	ChassisHandler.CurrentRev = ChassisHandler.CurrentRev + (TargetRev - ChassisHandler.CurrentRev) * 0.1
	
	local RevRatio = (Handling.BaseRev - math.clamp(ChassisHandler.CurrentRev, Handling.BaseRev, Handling.RedLine)) / (Handling.BaseRev - Handling.RedLine)
	
	local PlaybackSpeed = VehicleInfo.Sounds.EngineIdlePitch + (RevRatio * VehicleInfo.Sounds.MaxSoundPitch)
	
	Sounds.EngineIdle.Volume = math.clamp(AbsoluteAcceleration, 0.7, 1) * VehicleInfo.Sounds.EngineDefaultVolume
	
	Sounds.EngineIdle.PlaybackSpeed = PlaybackSpeed
end

function ChassisHandler:GetAngularAcceleration(Speed, TargetSpeed, Distance)
	
	if TargetSpeed > Speed then
		return 0
	end	
	
	if Distance <= 0 then
		return math.huge
	end
	
	return (((TargetSpeed - Speed) ^ 2) / Distance) / ChassisHandler.WheelRadius
end

function ChassisHandler:GetRotationalVelocityForMotor(Motor)
	return Motor.Attachment1.WorldAxis:Dot(Motor.Attachment1.Parent.RotVelocity)
end

function ChassisHandler:GetRotationalVelocity()
	
	local TotalSpeed = 0
	
	for _, Motor in pairs(ChassisHandler.PoweredMotors) do
		TotalSpeed += ChassisHandler:GetRotationalVelocityForMotor(Motor)
	end
	
	TotalSpeed = TotalSpeed / #ChassisHandler.PoweredMotors
	
	ChassisHandler.CurrentRotationalSpeed = TotalSpeed
	
	return TotalSpeed
end

function ChassisHandler:GetLinearVelocity()
	return ChassisHandler:GetRotationalVelocity() * ChassisHandler.WheelRadius
end

function ChassisHandler:SetBraking(Braking, Acceleration)
	
	Events.SetVehicleLightsEnabled:Fire(Vehicle, "Brake", Braking > 0 and Acceleration ~= 0 and EngineRunning.Value)
	
	for _, Brake in pairs(ChassisHandler.Brakes) do
		Brake.MotorMaxAngularAcceleration = Acceleration or math.huge
		Brake.MotorMaxTorque = Braking * Handling.BrakingTorque
	end
end

function ChassisHandler:SetParkingBrakes(IsEnabled)
	
	for _, Brake in pairs(ChassisHandler.ParkingBrakes) do
		Brake.Enabled = IsEnabled
	end
	
	ChassisHandler.ParkingBrakesEnabled = IsEnabled
end

function ChassisHandler:SetAcceleration(AccelerationRate, OptionalSpeed, OptionalTorque, ConsiderGearTorque)

	local AccelerationDirection = math.sign(AccelerationRate)
	
	if OptionalSpeed then
		OptionalSpeed = math.clamp(OptionalSpeed / ChassisHandler.WheelRadius, -20, RotationalTopSpeed)
	end
	
	ChassisHandler.CurrentAcceleration = AccelerationRate
	
	local Acceleration = Handling.Acceleration
	
	local TorqueMultiplier = math.abs(AccelerationRate)
	
	if ConsiderGearTorque then
		
		local RevRatio = ChassisHandler.CurrentRev / Handling.RedLine -- (Handling.BaseRev - math.clamp(ChassisHandler.CurrentRev, Handling.BaseRev, Handling.RedLine)) / (Handling.BaseRev - Handling.RedLine)
		
		local RateMultiplicator = Handling.GearRatios[ChassisHandler.CurrentGear] / Handling.GearRatios[2]
		
		--TorqueMultiplier = RateMultiplicator * TorqueMultiplier -- + (ChassisHandler.ClutchTorqueMultiplier * Torque)
		
		
		
		TorqueMultiplier = TorqueMultiplier * RevRatio -- MinTorqueMultiplier + (1 - MinTorqueMultiplier) * RevRatio
		
		Acceleration = Acceleration * RateMultiplicator * math.abs(AccelerationRate)
		
	end
	
	TorqueMultiplier = math.clamp(TorqueMultiplier, MinTorqueMultiplier, 1)

	for Motor, MaxTorque in pairs(ChassisHandler.PoweredMotorsTorque) do
		
		Motor.AngularVelocity = AccelerationDirection * (OptionalSpeed or ChassisHandler.GearRotationalSpeeds[ChassisHandler.CurrentGear])
		Motor.MotorMaxAngularAcceleration = Acceleration
		
		Motor.MotorMaxTorque = OptionalTorque or TorqueMultiplier * MaxTorque
	end
end

function ChassisHandler:SetSteer(Steer, AirSpeed, ImmediateSteer)
	SteeringPrismatic.TargetPosition = Steer * Handling.SteerLimit
	
	if HasGyroscope then
		
		AirSpeed = AirSpeed or 0
		
		Vehicle.Chassis.Gyroscope.GyroMotor.DesiredAngle = Steer * (AirSpeed / Handling.TopSpeed) * VehicleInfo.TwoWheelTypeProperties.MaxLeanAngle
	end
	
	if SteerBySteeringWheel and ImmediateSteer then
		local NewSteeringWheelAngle = VehicleInfo.Properties.SteeringWheelAngle * -Steer

		Vehicle.Constraints.SteeringWheelMotor.C0 = CFrame.Angles(0, 0, math.rad(NewSteeringWheelAngle))
	end
end

return ChassisHandler