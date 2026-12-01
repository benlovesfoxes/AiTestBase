-- Speed = (Handling.RedLine) / (Handling.FinalDrive * Handling.GearRatios[GearIndex])

return {
	VULTURE = {
		VehicleGroup = "Sedans",
		
		ModelName = "Vulture",
		
		MakeName = "Gasconade",
		
		DefaultRadioStation = "ClassicHipHop",
		
		Ambient = {
			MaxAmbientOccupants = 4,
			
			DriverPedGroup = nil,
			
			SpawnColors = {
				Color3.fromRGB(136, 62, 62),
				Color3.fromRGB(80, 109, 84),
				Color3.fromRGB(82, 124, 174),
				Color3.fromRGB(159, 161, 172),
				Color3.fromRGB(175, 148, 131),
			},
		},
		
		Flags = {"GradientLights"},
		
		Assets = {
			TireModel = "StreetTire",
			
			RimModel = "SteelRim"
		},
		
		SeatLayout = "FourDoor",
		
		Sounds = {
			EngineDefaultVolume = 0.3,
			
			EngineIdlePitch = 0.8,
			
			MaxSoundPitch = 1.7,
		},
		
		Properties = {
			SteeringWheelAngle = 90,
			
			ExtraCameraOffset = 12,
			
			MaxFuelVolume = 24.5,
			
			FuelConsumption = 1,
			
			Health = 1200,
			
			LicensePlateType = "Default",
		},
		
		Handling = {
			
			-- Motors
			
			TopSpeed = 92,
			
			TopSteerExtraSpeed = -5,
			
			Acceleration = 14,
			
			DrivingTorque = 50000,
			
			DriveBias = 0,
			
			-- Gearbox
			
			BaseRev = 800,
			
			RedLine = 5200,
			
			GearRatios = { -- First is R
				2.39,
				2.92,
				1.57,
				1.00,
				0.71,
			},
			
			ShiftTime = 0.2,
			
			-- SteeringPrismatic
			
			SteerLimit = 1,
			
			SteerSpeed = 3,
			
			SteerRateMin = 0.3,
			
			-- Brakes
			
			BrakingTorque = 6000,
			
			BrakingAcceleration = 8,
			
			-- Suspension
			
			StrutSpringFrontStiffness = 6000,
			
			StrutSpringFrontDamping = 500,
			
			StrutSpringRearStiffness = 5000,
			
			StrutSpringRearDamping = 500,
			
			
			TorsionSpringFrontStiffness = 1500,
			
			TorsionSpringFrontDamping = 100,
			
			TorsionSpringRearStiffness = 1500,
			
			TorsionSpringRearDamping = 100,
			
			-- Wheels
			
			WheelFriction = 1.1,
			
			WheelDensity = 4,
			
			WheelElasticity = 0
		},
	},
	AGGRAND = {
		VehicleGroup = "Compacts",

		ModelName = "Aggrand",

		MakeName = "Scharenkarre",

		DefaultRadioStation = "Pop",

		Ambient = {
			MaxAmbientOccupants = 4,

			DriverPedGroup = nil,

			SpawnColors = {
				Color3.fromRGB(167, 94, 155),
				Color3.fromRGB(5, 155, 158),
				Color3.fromRGB(213, 213, 213),
				Color3.fromRGB(243, 211, 53),
				Color3.fromRGB(151, 170, 111),
			},
		},

		Flags = {"GradientLights"},

		Assets = {
			TireModel = "StreetTire",

			RimModel = "SteelRim"
		},

		SeatLayout = "FourDoor",

		Sounds = {
			EngineDefaultVolume = 0.2,

			EngineIdlePitch = 0.75,

			MaxSoundPitch = 3,
		},

		Properties = {
			SteeringWheelAngle = 90,

			ExtraCameraOffset = 12,

			MaxFuelVolume = 24.5,

			FuelConsumption = 1,

			Health = 1200,

			LicensePlateType = "Default",
		},

		Handling = {

			-- Motors

			TopSpeed = 96,

			TopSteerExtraSpeed = 0,

			Acceleration = 14,

			DrivingTorque = 21000,

			DriveBias = 1,

			-- Gearbox

			BaseRev = 800,

			RedLine = 5200,

			GearRatios = { -- First is R
				2.39,
				2.92,
				1.57,
				1.00,
				0.71,
			},

			ShiftTime = 0.2,

			-- SteeringPrismatic

			SteerLimit = 1,

			SteerSpeed = 3,

			SteerRateMin = 0.3,

			-- Brakes

			BrakingTorque = 4000,

			BrakingAcceleration = 9,

			-- Suspension

			StrutSpringFrontStiffness = 5500,

			StrutSpringFrontDamping = 500,

			StrutSpringRearStiffness = 5500,

			StrutSpringRearDamping = 500,


			TorsionSpringFrontStiffness = 1000,

			TorsionSpringFrontDamping = 100,

			TorsionSpringRearStiffness = 1000,

			TorsionSpringRearDamping = 100,

			-- Wheels

			WheelFriction = 1.1,

			WheelDensity = 4,

			WheelElasticity = 0
		},
	},
	STOWER = {
		VehicleGroup = "Industrial",

		ModelName = "Stower",

		MakeName = "Benevoles",

		DefaultRadioStation = "Country",

		Ambient = {
			MaxAmbientOccupants = 2,

			DriverPedGroup = nil,

			SpawnColors = {
				Color3.fromRGB(136, 62, 62),
				Color3.fromRGB(80, 109, 84),
				Color3.fromRGB(82, 124, 174),
				Color3.fromRGB(159, 161, 172),
				Color3.fromRGB(175, 148, 131),
			},
		},

		Flags = {"GradientLights", "HasReverseBeep"},

		Assets = {
			TireModel = "StreetTire",

			RimModel = "TruckFrontRim"
		},

		SeatLayout = "TwoDoor",

		Sounds = {
			EngineDefaultVolume = 0.2,

			EngineIdlePitch = 0.8,

			MaxSoundPitch = 1.4,
		},

		Properties = {
			SteeringWheelAngle = 90,
			
			ExtraCameraOffset = 25,

			MaxFuelVolume = 24.5,

			FuelConsumption = 1,

			Health = 1900,

			LicensePlateType = "Default",
		},

		Handling = {

			-- Motors

			TopSpeed = 80,

			TopSteerExtraSpeed = 5,

			Acceleration = 8,

			DrivingTorque = 80000,

			DriveBias = 0,

			-- Gearbox

			BaseRev = 600,

			RedLine = 4000,

			GearRatios = { -- First is R
				4,
				4,
				3.5,
				3,
				2.5,
				2,
				1,
			},

			ShiftTime = 0.2,

			-- SteeringPrismatic

			SteerLimit = 1.2,

			SteerSpeed = 3,

			SteerRateMin = 0.3,

			-- Brakes

			BrakingTorque = 7000,

			BrakingAcceleration = 5,

			-- Suspension

			StrutSpringFrontStiffness = 9000,

			StrutSpringFrontDamping = 500,

			StrutSpringRearStiffness = 9000,

			StrutSpringRearDamping = 500,


			TorsionSpringFrontStiffness = 2500,

			TorsionSpringFrontDamping = 100,

			TorsionSpringRearStiffness = 2500,

			TorsionSpringRearDamping = 100,

			-- Wheels

			WheelFriction = 0.7,

			WheelDensity = 4,

			WheelElasticity = 0
		},
	},
	DEVIL = {
		VehicleGroup = "Motorcycle",

		ModelName = "Devil",

		MakeName = "Lousy",

		DefaultRadioStation = "ClassicRock",

		Ambient = {
			MaxAmbientOccupants = 1,

			DriverPedGroup = nil,

			SpawnColors = {
				Color3.fromRGB(136, 62, 62),
				Color3.fromRGB(80, 109, 84),
				Color3.fromRGB(82, 124, 174),
				Color3.fromRGB(159, 161, 172),
				Color3.fromRGB(175, 148, 131),
			},
		},

		Flags = {"GradientLights", "HasSteerGyroscope", "SteerBySteeringWheel"},

		Assets = {
			TireModel = "StreetTire",

			RimModel = "SteelRim"
		},

		SeatLayout = "TwoSeatMotorcycle",

		Sounds = {
			EngineDefaultVolume = 0.3,

			EngineIdlePitch = 0.8,

			MaxSoundPitch = 1.7,
		},

		Properties = {
			SteeringWheelAngle = 25,
			
			ExtraCameraOffset = 12,

			MaxFuelVolume = 24.5,

			FuelConsumption = 1,

			Health = 600,

			LicensePlateType = "Default",
		},
		
		TwoWheelTypeProperties = {
			DefaultGyroPower = 500,
			MaxLeanAngle = 3,
		},

		Handling = {

			-- Motors

			TopSpeed = 120,

			TopSteerExtraSpeed = -20,

			Acceleration = 21,

			DrivingTorque = 19000,

			DriveBias = 0,

			-- Gearbox

			BaseRev = 800,

			RedLine = 7000,

			GearRatios = { -- First is R
				7.39,
				2.92,
				1.57,
				1.00,
				0.71,
			},

			ShiftTime = 0.2,

			-- SteeringPrismatic

			SteerLimit = 0.9,

			SteerSpeed = 2,
			
			SteerRateMin = 0.2,

			-- Brakes

			BrakingTorque = 7000,

			BrakingAcceleration = 5,

			-- Suspension

			StrutSpringFrontStiffness = 15000,

			StrutSpringFrontDamping = 800,

			StrutSpringRearStiffness = 15000,

			StrutSpringRearDamping = 800,


			TorsionSpringFrontStiffness = 1500,

			TorsionSpringFrontDamping = 100,

			TorsionSpringRearStiffness = 1500,

			TorsionSpringRearDamping = 100,

			-- Wheels

			WheelFriction = 1.8,

			WheelDensity = 4,

			WheelElasticity = 0,
			
			WheelFrictionWeight = 10,
		},
	},
	POLICE1 = {
		VehicleGroup = "Emergency",

		ModelName = "Police Cruiser",

		MakeName = "Gasconade",

		DefaultRadioStation = "Off",

		Ambient = {
			MaxAmbientOccupants = 2,

			DriverPedGroup = "CityPolice",
			
			SpawnColors = {
				Color3.fromRGB(0,0,0),
			},
		},

		Flags = {"HasSiren"},

		Assets = {
			TireModel = "StreetTire",

			RimModel = "PoliceRim"
		},

		SeatLayout = "FourDoor",

		Sounds = {
			EngineDefaultVolume = 0.3,
			
			EngineIdlePitch = 0.8,
			
			MaxSoundPitch = 2,
		},
		
		Properties = {
			SteeringWheelAngle = 90,
			
			ExtraCameraOffset = 12,
			
			MaxFuelVolume = 18.5,

			FuelConsumption = 1,

			Health = 1200,
			
			LicensePlateType = "Exempt",
		},

		Handling = {

			-- Motors

			TopSpeed = 140,

			TopSteerExtraSpeed = -15,

			Acceleration = 23,

			DrivingTorque = 62200,

			DriveBias = 0,

			-- Gearbox

			BaseRev = 800,

			RedLine = 6500,

			GearRatios = { -- First is R
				3.16,
				3.59,
				2.19,
				1.41,
				1.00,
				0.83,
			},

			ShiftTime = 0.1,

			-- SteeringPrismatic

			SteerLimit = 1,

			SteerSpeed = 3,
			
			SteerRateMin = 0.3,

			-- Brakes

			BrakingTorque = 6000,

			BrakingAcceleration = 8,

			-- Suspension

			StrutSpringFrontStiffness = 7000,

			StrutSpringFrontDamping = 500,

			StrutSpringRearStiffness = 6500,

			StrutSpringRearDamping = 500,


			TorsionSpringFrontStiffness = 1500,

			TorsionSpringFrontDamping = 100,

			TorsionSpringRearStiffness = 1500,

			TorsionSpringRearDamping = 100,

			-- Wheels

			WheelFriction = 1.1,

			WheelDensity = 4,

			WheelElasticity = 0
		},
	},
	POLICE2 = {
		VehicleGroup = "Emergency",

		ModelName = "Police Cruiser",

		MakeName = "Gasconade",

		DefaultRadioStation = "Off",

		Ambient = {
			MaxAmbientOccupants = 2,

			DriverPedGroup = "CityPolice",

			SpawnColors = {
				Color3.fromRGB(0,0,0),
			},
		},

		Flags = {"HasSiren"},

		Assets = {
			TireModel = "StreetTire",

			RimModel = "PoliceRim"
		},

		SeatLayout = "FourDoor",

		Sounds = {
			EngineDefaultVolume = 0.3,

			EngineIdlePitch = 0.8,

			MaxSoundPitch = 2,
		},

		Properties = {
			SteeringWheelAngle = 90,

			ExtraCameraOffset = 12,

			MaxFuelVolume = 18.5,

			FuelConsumption = 1,

			Health = 1200,

			LicensePlateType = "Exempt",
		},

		Handling = {

			-- Motors

			TopSpeed = 140,

			TopSteerExtraSpeed = -15,

			Acceleration = 23,

			DrivingTorque = 62200,

			DriveBias = 0,

			-- Gearbox

			BaseRev = 800,

			RedLine = 6500,

			GearRatios = { -- First is R
				3.16,
				3.59,
				2.19,
				1.41,
				1.00,
				0.83,
			},

			ShiftTime = 0.1,

			-- SteeringPrismatic

			SteerLimit = 1,

			SteerSpeed = 3,

			SteerRateMin = 0.3,

			-- Brakes

			BrakingTorque = 6000,

			BrakingAcceleration = 8,

			-- Suspension

			StrutSpringFrontStiffness = 7000,

			StrutSpringFrontDamping = 500,

			StrutSpringRearStiffness = 6500,

			StrutSpringRearDamping = 500,


			TorsionSpringFrontStiffness = 1500,

			TorsionSpringFrontDamping = 100,

			TorsionSpringRearStiffness = 1500,

			TorsionSpringRearDamping = 100,

			-- Wheels

			WheelFriction = 1.1,

			WheelDensity = 4,

			WheelElasticity = 0
		},
	},
	SWATTRUCK = {
		VehicleGroup = "Emergency",

		ModelName = "Police Cruiser",

		MakeName = "Gasconade",

		DefaultRadioStation = "Off",

		Ambient = {
			MaxAmbientOccupants = 2,

			DriverPedGroup = "CityPolice",

			SpawnColors = {
				Color3.fromRGB(0,0,0),
			},
		},

		Flags = {"HasSiren"},

		Assets = {
			TireModel = "StreetTire",

			RimModel = "PoliceRim"
		},

		SeatLayout = "FourDoorSteps",

		Sounds = {
			EngineDefaultVolume = 0.3,

			EngineIdlePitch = 0.8,

			MaxSoundPitch = 2,
		},

		Properties = {
			SteeringWheelAngle = 90,

			ExtraCameraOffset = 12,

			MaxFuelVolume = 18.5,

			FuelConsumption = 1,

			Health = 1200,

			LicensePlateType = "Exempt",
		},

		Handling = {

			-- Motors

			TopSpeed = 140,

			TopSteerExtraSpeed = -15,

			Acceleration = 23,

			DrivingTorque = 62200,

			DriveBias = 0,

			-- Gearbox

			BaseRev = 800,

			RedLine = 6500,

			GearRatios = { -- First is R
				3.16,
				3.59,
				2.19,
				1.41,
				1.00,
				0.83,
			},

			ShiftTime = 0.1,

			-- SteeringPrismatic

			SteerLimit = 1,

			SteerSpeed = 3,

			SteerRateMin = 0.3,

			-- Brakes

			BrakingTorque = 6000,

			BrakingAcceleration = 8,

			-- Suspension

			StrutSpringFrontStiffness = 7000,

			StrutSpringFrontDamping = 500,

			StrutSpringRearStiffness = 6500,

			StrutSpringRearDamping = 500,


			TorsionSpringFrontStiffness = 1500,

			TorsionSpringFrontDamping = 100,

			TorsionSpringRearStiffness = 1500,

			TorsionSpringRearDamping = 100,

			-- Wheels

			WheelFriction = 1.1,

			WheelDensity = 4,

			WheelElasticity = 0
		},
	},
	POLICESUV = {
		VehicleGroup = "Emergency",

		ModelName = "Police SUV",

		MakeName = "Gasconade",

		DefaultRadioStation = "Off",

		Ambient = {
			MaxAmbientOccupants = 2,

			DriverPedGroup = "CityPolice",

			SpawnColors = {
				Color3.fromRGB(0,0,0),
			},
		},

		Flags = {"HasSiren"},

		Assets = {
			TireModel = "SlimStreetTire",

			RimModel = "TenSpokeRim"
		},

		SeatLayout = "FourDoor",

		Sounds = {
			EngineDefaultVolume = 1.4,

			EngineIdlePitch = 0.8,

			MaxSoundPitch = 4,
		},

		Properties = {
			SteeringWheelAngle = 90,

			ExtraCameraOffset = 12,

			MaxFuelVolume = 18.5,

			FuelConsumption = 1,

			Health = 1100,

			LicensePlateType = "Default",
		},

		Handling = {

			-- Motors

			TopSpeed = 130,

			TopSteerExtraSpeed = -25,

			Acceleration = 18,

			DrivingTorque = 42000,

			DriveBias = 0,

			-- Gearbox

			BaseRev = 800,

			RedLine = 6500,

			GearRatios = { -- First is R
				3.44,
				3.31,
				1.91,
				1.23,
				0.95,
				0.76,
				0.62,
			},

			ShiftTime = 0.1,

			-- SteeringPrismatic

			SteerLimit = 1,

			SteerSpeed = 3,

			SteerRateMin = 0.4,

			-- Brakes

			BrakingTorque = 6500,

			BrakingAcceleration = 8,

			-- Suspension

			StrutSpringFrontStiffness = 9000,

			StrutSpringFrontDamping = 500,

			StrutSpringRearStiffness = 8500,

			StrutSpringRearDamping = 500,


			TorsionSpringFrontStiffness = 1500,

			TorsionSpringFrontDamping = 100,

			TorsionSpringRearStiffness = 1500,

			TorsionSpringRearDamping = 100,

			-- Wheels

			WheelFriction = 1.1,

			WheelDensity = 4,

			WheelElasticity = 0
		},
	},
	FBI = {
		VehicleGroup = "Emergency",

		ModelName = "Police Cruiser",

		MakeName = "Gasconade",

		DefaultRadioStation = "Off",

		Ambient = {
			MaxAmbientOccupants = 2,

			DriverPedGroup = "FbiOffice",

			SpawnColors = {
				Color3.fromRGB(136, 62, 62),
				Color3.fromRGB(80, 109, 84),
				Color3.fromRGB(82, 124, 174),
				Color3.fromRGB(159, 161, 172),
				Color3.fromRGB(175, 148, 131),
				Color3.fromRGB(255, 0, 0), -- Red
				Color3.fromRGB(0, 255, 0), -- Green
				Color3.fromRGB(0, 0, 255), -- Blue
				Color3.fromRGB(255, 255, 0), -- Yellow
				Color3.fromRGB(0, 255, 255), -- Cyan
				Color3.fromRGB(255, 0, 255), -- Magenta
				Color3.fromRGB(192, 192, 192), -- Silver
				Color3.fromRGB(128, 128, 128), -- Gray
				Color3.fromRGB(128, 0, 0), -- Maroon
				Color3.fromRGB(128, 128, 0), -- Olive
				Color3.fromRGB(0, 128, 0), -- Green (Dark)
				Color3.fromRGB(128, 0, 128), -- Purple
				Color3.fromRGB(0, 128, 128), -- Teal
				Color3.fromRGB(0, 0, 128), -- Navy
				Color3.fromRGB(255, 165, 0), -- Orange
				Color3.fromRGB(255, 192, 203), -- Pink
				Color3.fromRGB(255, 105, 180), -- Hot Pink
				Color3.fromRGB(139, 69, 19), -- Brown
				Color3.fromRGB(255, 255, 255), -- White
				Color3.fromRGB(0, 0, 0) -- Black
			},
		},

		Flags = {"HasSiren"},

		Assets = {
			TireModel = "StreetTire",

			RimModel = "PoliceRim"
		},

		SeatLayout = "FourDoor",

		Sounds = {
			EngineDefaultVolume = 0.3,
			
			EngineIdlePitch = 0.8,

			MaxSoundPitch = 2,
		},

		Properties = {
			SteeringWheelAngle = 90,
			
			ExtraCameraOffset = 12,

			MaxFuelVolume = 18.5,

			FuelConsumption = 1,

			Health = 1200,

			LicensePlateType = "Exempt",
		},

		Handling = {

			-- Motors

			TopSpeed = 140,

			TopSteerExtraSpeed = -15,

			Acceleration = 23,

			DrivingTorque = 62200,

			DriveBias = 0,

			-- Gearbox

			BaseRev = 800,

			RedLine = 6500,

			GearRatios = { -- First is R
				3.16,
				3.59,
				2.19,
				1.41,
				1.00,
				0.83,
			},
			ShiftTime = 0.1,

			-- SteeringPrismatic

			SteerLimit = 1,

			SteerSpeed = 3,
			
			SteerRateMin = 0.3,

			-- Brakes

			BrakingTorque = 6000,

			BrakingAcceleration = 8,

			-- Suspension

			StrutSpringFrontStiffness = 7000,

			StrutSpringFrontDamping = 500,

			StrutSpringRearStiffness = 6500,

			StrutSpringRearDamping = 500,


			TorsionSpringFrontStiffness = 1500,

			TorsionSpringFrontDamping = 100,

			TorsionSpringRearStiffness = 1500,

			TorsionSpringRearDamping = 100,

			-- Wheels

			WheelFriction = 1.1,

			WheelDensity = 4,

			WheelElasticity = 0
		},
	},
	HAMPER = {
		VehicleGroup = "Sedan",

		ModelName = "Hamper",

		MakeName = "Gasconade",

		DefaultRadioStation = "ModernRock",

		Ambient = {
			MaxAmbientOccupants = 4,

			DriverPedGroup = nil,
			
			SpawnColors = {
				Color3.fromRGB(242, 243, 243),
				Color3.fromRGB(27, 42, 53),
				Color3.fromRGB(51, 88, 130),
				Color3.fromRGB(117, 0, 0),
			},
		},

		Flags = {"AlwaysHasAlarm"},

		Assets = {
			TireModel = "SlimStreetTire",

			RimModel = "TenSpokeRim"
		},

		SeatLayout = "FourDoor",

		Sounds = {
			EngineDefaultVolume = 0.3,
			
			EngineIdlePitch = 0.8,

			MaxSoundPitch = 1.8,
		},

		Properties = {
			SteeringWheelAngle = 90,
			
			ExtraCameraOffset = 12,
			
			MaxFuelVolume = 18.5,

			FuelConsumption = 1,

			Health = 1200,
			
			LicensePlateType = "Default",
		},

		Handling = {

			-- Motors

			TopSpeed = 140,

			TopSteerExtraSpeed = -15,

			Acceleration = 21,

			DrivingTorque = 46000,

			DriveBias = 0,

			-- Gearbox

			BaseRev = 800,

			RedLine = 6000,

			GearRatios = { -- First is R
				3.16,
				3.59,
				2.19,
				1.41,
				1.00,
				0.83,
			},

			ShiftTime = 0.1,

			-- SteeringPrismatic

			SteerLimit = 1,

			SteerSpeed = 3,
			
			SteerRateMin = 0.3,

			-- Brakes

			BrakingTorque = 6000,

			BrakingAcceleration = 8,

			-- Suspension

			StrutSpringFrontStiffness = 7000,

			StrutSpringFrontDamping = 500,

			StrutSpringRearStiffness = 6500,

			StrutSpringRearDamping = 500,


			TorsionSpringFrontStiffness = 1500,

			TorsionSpringFrontDamping = 100,

			TorsionSpringRearStiffness = 1500,

			TorsionSpringRearDamping = 100,

			-- Wheels

			WheelFriction = 1.1,

			WheelDensity = 4,

			WheelElasticity = 0
		},
	},
	HAMPER = {
		VehicleGroup = "Sedan",

		ModelName = "Hamper",

		MakeName = "Gasconade",

		DefaultRadioStation = "ModernRock",

		Ambient = {
			MaxAmbientOccupants = 4,

			DriverPedGroup = nil,
			
			SpawnColors = {
				Color3.fromRGB(242, 243, 243),
				Color3.fromRGB(27, 42, 53),
				Color3.fromRGB(51, 88, 130),
				Color3.fromRGB(117, 0, 0),
			},
		},

		Flags = {"AlwaysHasAlarm"},

		Assets = {
			TireModel = "SlimStreetTire",

			RimModel = "TenSpokeRim"
		},

		SeatLayout = "FourDoor",

		Sounds = {
			EngineDefaultVolume = 0.3,
			
			EngineIdlePitch = 0.8,

			MaxSoundPitch = 1.8,
		},

		Properties = {
			SteeringWheelAngle = 90,
			
			ExtraCameraOffset = 12,
			
			MaxFuelVolume = 18.5,

			FuelConsumption = 1,

			Health = 1200,
			
			LicensePlateType = "Default",
		},

		Handling = {

			-- Motors

			TopSpeed = 140,

			TopSteerExtraSpeed = -15,

			Acceleration = 21,

			DrivingTorque = 46000,

			DriveBias = 0,

			-- Gearbox

			BaseRev = 800,

			RedLine = 6000,

			GearRatios = { -- First is R
				3.16,
				3.59,
				2.19,
				1.41,
				1.00,
				0.83,
			},

			ShiftTime = 0.1,

			-- SteeringPrismatic

			SteerLimit = 1,

			SteerSpeed = 3,
			
			SteerRateMin = 0.3,

			-- Brakes

			BrakingTorque = 6000,

			BrakingAcceleration = 8,

			-- Suspension

			StrutSpringFrontStiffness = 7000,

			StrutSpringFrontDamping = 500,

			StrutSpringRearStiffness = 6500,

			StrutSpringRearDamping = 500,


			TorsionSpringFrontStiffness = 1500,

			TorsionSpringFrontDamping = 100,

			TorsionSpringRearStiffness = 1500,

			TorsionSpringRearDamping = 100,

			-- Wheels

			WheelFriction = 1.1,

			WheelDensity = 4,

			WheelElasticity = 0
		},
	},
	HAMPER2 = {
		VehicleGroup = "Sedan",

		ModelName = "Hamper Ace",

		MakeName = "Gasconade",

		DefaultRadioStation = "Dance",

		Ambient = {
			MaxAmbientOccupants = 4,

			DriverPedGroup = nil,

			SpawnColors = {
				Color3.fromRGB(242, 243, 243),
				Color3.fromRGB(27, 42, 53),
				Color3.fromRGB(86, 36, 36),
			},
		},

		Flags = {"AlwaysHasAlarm"},

		Assets = {
			TireModel = "SlimStreetTire",

			RimModel = "TenSpokeRimBlack"
		},

		SeatLayout = "FourDoor",

		Sounds = {
			EngineDefaultVolume = 0.3,

			EngineIdlePitch = 0.55,

			MaxSoundPitch = 1.5,
		},

		Properties = {
			SteeringWheelAngle = 90,

			ExtraCameraOffset = 12,

			MaxFuelVolume = 18.5,

			FuelConsumption = 1,

			Health = 1200,

			LicensePlateType = "Default",
		},

		Handling = {

			-- Motors

			TopSpeed = 150,

			TopSteerExtraSpeed = -35,

			Acceleration = 23,

			DrivingTorque = 54000,

			DriveBias = 0.5,

			-- Gearbox

			BaseRev = 800,

			RedLine = 6000,

			GearRatios = { -- First is R
				3.16,
				3.59,
				2.19,
				1.41,
				1.00,
				0.83,
			},

			ShiftTime = 0.1,

			-- SteeringPrismatic

			SteerLimit = 1,

			SteerSpeed = 3,

			SteerRateMin = 0.35,

			-- Brakes

			BrakingTorque = 8000,

			BrakingAcceleration = 9,

			-- Suspension

			StrutSpringFrontStiffness = 10000,

			StrutSpringFrontDamping = 500,

			StrutSpringRearStiffness = 9500,

			StrutSpringRearDamping = 500,


			TorsionSpringFrontStiffness = 1900,

			TorsionSpringFrontDamping = 100,

			TorsionSpringRearStiffness = 1900,

			TorsionSpringRearDamping = 100,

			-- Wheels

			WheelFriction = 1.3,

			WheelDensity = 4,

			WheelElasticity = 0
		},
	},
	CALVANA = {
		VehicleGroup = "Super",

		ModelName = "Calvana Spyder",

		MakeName = "Andaluza",

		DefaultRadioStation = "Dance",

		Ambient = {
			MaxAmbientOccupants = 2,

			DriverPedGroup = nil,

			SpawnColors = {
				Color3.fromRGB(213, 146, 0),
				Color3.fromRGB(208, 0, 3),
				Color3.fromRGB(255, 255, 255),
			},
		},

		Flags = {"AlwaysHasAlarm", "GradientLights", "IsConvertible"},

		Assets = {
			TireModel = "SlimStreetTire",

			RimModel = "SuperRim1"
		},
		
		ConvertibleAnimation = "CALVANA",

		SeatLayout = "TwoDoor",

		Sounds = {
			EngineDefaultVolume = 1.1,

			EngineIdlePitch = 0.8,

			MaxSoundPitch = 5,
		},

		Properties = {
			SteeringWheelAngle = 90,

			ExtraCameraOffset = 9.5,

			MaxFuelVolume = 18.5,

			FuelConsumption = 1,

			Health = 1100,

			LicensePlateType = "Default",
		},

		Handling = {

			-- Motors

			TopSpeed = 165,

			TopSteerExtraSpeed = -35,

			Acceleration = 27,

			DrivingTorque = 56000,

			DriveBias = 0.3,

			-- Gearbox

			BaseRev = 800,

			RedLine = 9000,

			GearRatios = { -- First is R
				2.73,
				3.09,
				2.10,
				1.56,
				1.24,
				1.06,
				0.94,
			},

			ShiftTime = 0.05,

			-- SteeringPrismatic

			SteerLimit = 1,

			SteerSpeed = 2.5,

			SteerRateMin = 0.37,

			-- Brakes

			BrakingTorque = 7800,

			BrakingAcceleration = 9,

			-- Suspension

			StrutSpringFrontStiffness = 19000,

			StrutSpringFrontDamping = 700,

			StrutSpringRearStiffness = 22000,

			StrutSpringRearDamping = 700,


			TorsionSpringFrontStiffness = 4200,

			TorsionSpringFrontDamping = 500,

			TorsionSpringRearStiffness = 4200,

			TorsionSpringRearDamping = 500,

			-- Wheels

			WheelFriction = 1.3,

			WheelDensity = 4,

			WheelElasticity = 0
		},
	},
	DOMAIN = {
		VehicleGroup = "Sedan",

		ModelName = "Domain",

		MakeName = "Benevoles",

		DefaultRadioStation = "ModernRock",

		Ambient = {
			MaxAmbientOccupants = 4,

			DriverPedGroup = nil,

			SpawnColors = {
				Color3.fromRGB(242, 243, 243),
				Color3.fromRGB(187, 188, 188),
				Color3.fromRGB(90, 81, 70),
				Color3.fromRGB(27, 42, 53),
				Color3.fromRGB(51, 88, 130),
				Color3.fromRGB(117, 0, 0),
			},
		},

		Flags = {"AlwaysHasAlarm", "GradientLights"},

		Assets = {
			TireModel = "SlimStreetTire",

			RimModel = "TenSpokeRim"
		},

		SeatLayout = "FourDoor",

		Sounds = {
			EngineDefaultVolume = 1.4,

			EngineIdlePitch = 0.8,

			MaxSoundPitch = 4,
		},

		Properties = {
			SteeringWheelAngle = 90,
			
			ExtraCameraOffset = 12,

			MaxFuelVolume = 18.5,

			FuelConsumption = 1,

			Health = 1100,

			LicensePlateType = "Default",
		},

		Handling = {

			-- Motors

			TopSpeed = 130,

			TopSteerExtraSpeed = -25,

			Acceleration = 18,

			DrivingTorque = 42000,

			DriveBias = 0,

			-- Gearbox

			BaseRev = 800,

			RedLine = 6500,

			GearRatios = { -- First is R
				3.44,
				3.31,
				1.91,
				1.23,
				0.95,
				0.76,
				0.62,
			},

			ShiftTime = 0.1,

			-- SteeringPrismatic

			SteerLimit = 1,

			SteerSpeed = 3,
			
			SteerRateMin = 0.4,

			-- Brakes

			BrakingTorque = 6500,

			BrakingAcceleration = 8,

			-- Suspension

			StrutSpringFrontStiffness = 9000,

			StrutSpringFrontDamping = 500,

			StrutSpringRearStiffness = 8500,

			StrutSpringRearDamping = 500,


			TorsionSpringFrontStiffness = 1500,

			TorsionSpringFrontDamping = 100,

			TorsionSpringRearStiffness = 1500,

			TorsionSpringRearDamping = 100,

			-- Wheels

			WheelFriction = 1.1,

			WheelDensity = 4,

			WheelElasticity = 0
		},
	},
	FAMMAN = {
		VehicleGroup = "Sedan",

		ModelName = "Famman",

		MakeName = "Massenkarre",

		DefaultRadioStation = "Pop",

		Ambient = {
			MaxAmbientOccupants = 4,

			DriverPedGroup = nil,

			SpawnColors = {
				Color3.fromRGB(242, 243, 243),
				Color3.fromRGB(100, 100, 100),
				Color3.fromRGB(27, 42, 53),
				Color3.fromRGB(94, 30, 24),
				Color3.fromRGB(52, 104, 152),
			},
		},

		Flags = {"AlwaysHasAlarm"},

		Assets = {
			TireModel = "SlimStreetTire",

			RimModel = "TenSpokeRim"
		},

		SeatLayout = "FourDoor",

		Sounds = {
			EngineDefaultVolume = 1.4,

			EngineIdlePitch = 0.8,

			MaxSoundPitch = 3.6,
		},

		Properties = {
			SteeringWheelAngle = 90,

			ExtraCameraOffset = 12,

			MaxFuelVolume = 18.5,

			FuelConsumption = 1,

			Health = 1150,

			LicensePlateType = "Default",
		},

		Handling = {

			-- Motors

			TopSpeed = 125,

			TopSteerExtraSpeed = -20,

			Acceleration = 17,

			DrivingTorque = 38000,

			DriveBias = 1,

			-- Gearbox

			BaseRev = 800,

			RedLine = 6500,

			GearRatios = { -- First is R
				3.61,
				3.78,
				2.12,
				1.32,
				0.92,
				0.76,
			},

			ShiftTime = 0.1,

			-- SteeringPrismatic

			SteerLimit = 1,

			SteerSpeed = 3,

			SteerRateMin = 0.4,

			-- Brakes

			BrakingTorque = 7000,

			BrakingAcceleration = 9,

			-- Suspension

			StrutSpringFrontStiffness = 9000,

			StrutSpringFrontDamping = 500,

			StrutSpringRearStiffness = 10000,

			StrutSpringRearDamping = 500,


			TorsionSpringFrontStiffness = 1500,

			TorsionSpringFrontDamping = 100,

			TorsionSpringRearStiffness = 1500,

			TorsionSpringRearDamping = 100,

			-- Wheels

			WheelFriction = 1.1,

			WheelDensity = 4,

			WheelElasticity = 0
		},
	},
}
