local LocalVehicleClass = {}

LocalVehicleClass.__index = LocalVehicleClass

LocalVehicleClass.Vehicles = {}

local VehicleSeating = require(game.ReplicatedStorage.VehicleSeating)

local VehicleList = require(game.ReplicatedStorage.VehicleList)

local LightTweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Circular, Enum.EasingDirection.Out)

local SharedVehicleModule = require(game.ReplicatedStorage.SharedVehicleModule)

local TweenService = game:GetService("TweenService")

local LightPatterns = {
	Head = {
		Pattern = "Static",
		DebounceTime = 0,
	},
	Brake = {
		Pattern = "Static",
		DebounceTime = 0,
	},
	Daytime = {
		Pattern = "Static",
		DebounceTime = 0,
	},
	Reverse = {
		Pattern = "StaticReverse",
		DebounceTime = 0,
	},
	Interior = {
		Pattern = "Static",
		DebounceTime = 0,
	},
	Left = {
		Pattern = "Blink",
		DebounceTime = 0.6,
	},
	Right = {
		Pattern = "Blink",
		DebounceTime = 0.6,
	},
	Hazard = {
		Pattern = "Hazard",
		DebounceTime = 0.6,
	},
	Lock = {
		Pattern = "Lock",
		DebounceTime = 0.6,
	},
	Siren = {
		Pattern = "Siren",
		DebounceTime = 1,
	},
	Siren1 = {
		Pattern = "Siren",
		DebounceTime = 0,
	},
	Siren2 = {
		Pattern = "Siren",
		DebounceTime = 0,
	},
}

function LocalVehicleClass:InitiateVehicle()
	for GroupName, GroupInfo in pairs(self.LightValues) do
		self:SetLightGroupEnabledByPattern(GroupName, GroupInfo.Enabled)
	end
	
	if self.Vehicle and self.Vehicle.Parent ~= nil then
		if self.LightValues.Siren.Enabled then
			self.Vehicle.PrimaryPart.SirenMain.Playing = true
		end
	end
	
	local SeatsFolder = self.Vehicle:WaitForChild("Seats")

	for _, Seat in pairs(SeatsFolder:GetChildren()) do
		if Seat.Occupant then
			SharedVehicleModule:SetVehicleIKControls(Seat.Occupant.Parent, self.Vehicle)
		end
	end
end

function LocalVehicleClass:RemoveBulletHoles()
	for _, Object in pairs(self.Vehicle:GetDescendants()) do
		if Object.Name == "BulletHoleAttachment" then
			Object:Destroy()
		end
	end
end

function LocalVehicleClass:FixAllLightSegments()
	for Index, SegmentInfo in pairs(self.LightSegments) do
		if SegmentInfo.IsBroken then
			SegmentInfo.IsBroken = false

			for _, VisibleSegment in pairs(SegmentInfo.VisibleSegments) do
				VisibleSegment.Transparency = VisibleSegment:GetAttribute("OriginalTransparency")
				VisibleSegment.CanQuery = true
			end
		end
	end
	
	self:InitiateVehicle()
end

function LocalVehicleClass:BreakAllLightSegments()
	for Index, SegmentInfo in pairs(self.LightSegments) do
		SegmentInfo.IsBroken = true

		for _, VisibleSegment in pairs(SegmentInfo.VisibleSegments) do
			VisibleSegment.Transparency = 1
			VisibleSegment.CanQuery = false
		end

		self:SetLightSegmentEnabled(SegmentInfo.LightSegment, false)
	end
end

function LocalVehicleClass:SetVehicleIKControls(Character, Vehicle)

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

function LocalVehicleClass.new(Vehicle, VehicleTable)
	
	local VehicleInfo = VehicleList[Vehicle.Name]
	
	local self = setmetatable(VehicleTable,LocalVehicleClass)
	

	LocalVehicleClass.Vehicles[Vehicle] = self
	
	local DestroyConnection = nil

	DestroyConnection = Vehicle.Destroying:Connect(function()
		DestroyConnection:Disconnect()
		self:Destroy()
	end)
	
	self.VehicleInfo = VehicleInfo
	
	self.HasSteeringWheel = table.find(VehicleInfo.Flags, "NoSteeringWheel") == nil
	
	self:InitiateVehicle()
end

function LocalVehicleClass:SetLightPartEnabled(LightPart, IsEnabled)
	
	local TargetTransparency = IsEnabled and 0 or 1
	
	if table.find(self.Flags, "GradientLights") then
		TweenService:Create(LightPart, LightTweenInfo, {Transparency = TargetTransparency}):Play()
	else
		LightPart.Transparency = TargetTransparency
	end
	
	local LightObject = LightPart:FindFirstChild("VehicleLight")
	
	if LightObject then
		LightObject.Enabled = IsEnabled
	end
end

function LocalVehicleClass:BreakLightSegment(LightSegment)
	local SegmentIndex = nil

	for Index, SegmentInfo in pairs(self.LightSegments) do
		if SegmentInfo.LightSegment == LightSegment then
			SegmentIndex = Index
			break
		end
	end

	if not SegmentIndex then
		return
	end

	self.LightSegments[SegmentIndex].IsBroken = true

	for _, VisibleSegment in pairs(self.LightSegments[SegmentIndex].VisibleSegments) do
		VisibleSegment.Transparency = 1
		VisibleSegment.CanQuery = false
	end

	self:SetLightSegmentEnabled(LightSegment, false)
end

function LocalVehicleClass:SetLightSegmentEnabled(LightSegment, IsEnabled)
	
	local SegmentIndex = nil
	
	if self.Vehicle.Parent == nil then
		return
	end

	for Index, SegmentInfo in pairs(self.LightSegments) do
		if SegmentInfo.LightSegment == LightSegment then
			SegmentIndex = Index
			break
		end
	end
	
	for _, LightInfo in pairs(self.LightSegments[SegmentIndex].LightParts) do
		self:SetLightPartEnabled(LightInfo.LightPart, IsEnabled)
	end
end

function LocalVehicleClass:SoundAlarm()
	
	local PrimaryPart = self.Vehicle.PrimaryPart

	PrimaryPart.AlarmSound:Play()
	
	self:SetLightGroupEnabledByPattern("Hazard", true)
	
	while PrimaryPart.AlarmSound.Playing do
		task.wait(.1)
	end
	
	PrimaryPart.CarLock:Play()
	
	self:SetLightGroupEnabledByPattern("Hazard", false)
end

function LocalVehicleClass:AlignSteeringWheelToSteer()
	if self.HasSteeringWheel then
		
		local PrismaticPosition = self.Vehicle.Constraints.SteeringPrismatic.CurrentPosition / self.VehicleInfo.Handling.SteerLimit
		
		local NewSteeringWheelAngle = self.VehicleInfo.Properties.SteeringWheelAngle * -PrismaticPosition

		self.Vehicle.Constraints.SteeringWheelMotor.C0 = CFrame.Angles(0, 0, math.rad(NewSteeringWheelAngle))
	end
end

function LocalVehicleClass:SetLightGroupEnabledByPattern(LightGroupName, IsEnabled)
	
	local Pattern = LightPatterns[LightGroupName].Pattern
	
	self.LightValues[LightGroupName].Enabled = IsEnabled
	
	if self.Vehicle.Parent == nil then
		return
	end
	
	if Pattern == "Static" then
		self:SetLightGroupEnabled(LightGroupName, IsEnabled)
	elseif Pattern == "StaticReverse" then
		
		if table.find(self.Flags, "HasReverseBeep") then
			self.Vehicle.PrimaryPart.Reverse.Playing = IsEnabled
		end
		
		self:SetLightGroupEnabled(LightGroupName, IsEnabled)
	
	elseif Pattern == "Lock" then
		
		if IsEnabled then
			self.LightValues[LightGroupName].Debounce = true

			task.spawn(function()
				for Index = 1, 2 do
					if self.Vehicle.Parent == nil then
						return
					end

					self:SetLightGroupEnabled("Right", true)
					self:SetLightGroupEnabled("Left", true)

					task.wait(0.2)

					self:SetLightGroupEnabled("Right", false)
					self:SetLightGroupEnabled("Left", false)

					task.wait(0.2)
				end

				self.LightValues[LightGroupName].Debounce = false

				self.LightValues[LightGroupName].Enabled = false
			end)
		end
		
	elseif Pattern == "Hazard" then
		task.spawn(function()
			while self.LightValues[LightGroupName].Enabled and self.Vehicle.Parent ~= nil do
				self:SetLightGroupEnabled("Right", true)
				self:SetLightGroupEnabled("Left", true)
				
				task.wait(0.3)

				self:SetLightGroupEnabled("Right", false)
				self:SetLightGroupEnabled("Left", false)

				task.wait(0.3)
			end
		end)

		self.LightValues[LightGroupName].Debounce = true

		task.delay(LightPatterns[LightGroupName].DebounceTime, function()
			self.LightValues[LightGroupName].Debounce = false
		end)
	elseif Pattern == "Blink" then
		task.spawn(function()
			while self.LightValues[LightGroupName].Enabled and self.Vehicle.Parent ~= nil do
				self:SetLightGroupEnabled(LightGroupName, true)

				task.wait(0.3)

				self:SetLightGroupEnabled(LightGroupName, false)

				task.wait(0.3)
			end
		end)
		
		self.LightValues[LightGroupName].Debounce = true
		
		task.delay(LightPatterns[LightGroupName].DebounceTime, function()
			self.LightValues[LightGroupName].Debounce = false
		end)
	elseif Pattern == "Siren" then
		task.spawn(function()
			while self.LightValues[LightGroupName].Enabled and self.Vehicle.Parent ~= nil do
				
				for i = 1, 2 do
					self:SetLightGroupEnabled("Siren1", true)

					task.wait(0.1)

					self:SetLightGroupEnabled("Siren1", false)

					task.wait(0.1)
				end
				
				for i = 1, 2 do
					self:SetLightGroupEnabled("Siren2", true)

					task.wait(0.1)

					self:SetLightGroupEnabled("Siren2", false)

					task.wait(0.1)
				end
			end
		end)

		self.LightValues[LightGroupName].Debounce = true

		task.delay(LightPatterns[LightGroupName].DebounceTime, function()
			self.LightValues[LightGroupName].Debounce = false
		end)
	end
end

function LocalVehicleClass:SetLightGroupEnabled(LightGroupName, IsEnabled)
	
	for _, SegmentInfo in pairs(self.LightSegments) do		
		
		if not SegmentInfo.IsBroken then
			for _, LightPartInfo in pairs(SegmentInfo.LightParts) do	
				if LightPartInfo.LightType == LightGroupName then
					self:SetLightPartEnabled(LightPartInfo.LightPart, IsEnabled)
				end
			end
		end
	end
end

function LocalVehicleClass.GetLocalVehicleClass(Vehicle)
	return LocalVehicleClass.Vehicles[Vehicle]
end

function LocalVehicleClass:Destroy()

	LocalVehicleClass.Vehicles[self.Vehicle] = nil

	self = nil

	return nil
end

return LocalVehicleClass