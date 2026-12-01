return {
	DispatchVehicles = {
		Cruiser = {
			Vehicles = {
				"POLICE1"
			},
			
			Occupants = {
				{
					PedGroup = "CityPolice",
					
					Seat = 1,
					
					ModelInfo = {
						Loadout = "PolicePistol"
					},
					
					ExtraAssets = {},
				},
				{
					PedGroup = "CityPolice",

					Seat = 2,

					ModelInfo = {
						Loadout = "PolicePistol"
					},

					ExtraAssets = {},
				},
			},
		},
		RiskCruiser = {
			Vehicles = {
				"POLICE2"
			},

			Occupants = {
				{
					PedGroup = "CityPolice",

					Seat = 1,

					ModelInfo = {
						Loadout = "PolicePistol"
					},

					ExtraAssets = {"Beige Police Vest"},
				},
				{
					PedGroup = "CityPolice",

					Seat = 2,

					ModelInfo = {
						Loadout = "PoliceShotgun"
					},

					ExtraAssets = {"Beige Police Vest"},
				},
			},
		},
		SecretServiceCruiser = {
			Vehicles = {
				"FBI"
			},

			Occupants = {
				{
					PedGroup = "FbiTactical",

					Seat = 1,

					ModelInfo = {
						Loadout = "PolicePistol"
					},

					ExtraAssets = {},
				},
				{
					PedGroup = "FbiTactical",

					Seat = 2,

					ModelInfo = {
						Loadout = "PoliceRifle"
					},

					ExtraAssets = {},
				},
			},
		},
		SpecialForcesVan = {
			Vehicles = {
				"POLICESUV"
			},

			Occupants = {
				{
					PedGroup = "SpecialForces",

					Seat = 1,

					ModelInfo = {
						Loadout = "PoliceRifle"
					},

					ExtraAssets = {},
				},
				{
					PedGroup = "SpecialForces",

					Seat = 5,

					ModelInfo = {
						Loadout = "PoliceShotgun"
					},

					ExtraAssets = {},
				},
				{
					PedGroup = "SpecialForces",

					Seat = 6,

					ModelInfo = {
						Loadout = "PoliceShotgun"
					},

					ExtraAssets = {},
				},
			},
		},
		SpecialForcesTruck = {
			Vehicles = {
				"SWATTRUCK"
			},

			Occupants = {
				{
					PedGroup = "SpecialForces",

					Seat = 1,

					ModelInfo = {
						Loadout = "PoliceRifle"
					},

					ExtraAssets = {},
				},
				{
					PedGroup = "SpecialForces",

					Seat = 2,

					ModelInfo = {
						Loadout = "PoliceRifle"
					},

					ExtraAssets = {},
				},
				{
					PedGroup = "SpecialForces",

					Seat = 3,

					ModelInfo = {
						Loadout = "PoliceSub"
					},

					ExtraAssets = {"Shield"},
				},
				{
					PedGroup = "SpecialForces",

					Seat = 4,

					ModelInfo = {
						Loadout = "PoliceSub"
					},

					ExtraAssets = {"Shield"},
				},
			},
		},
	},
	
	------------
	
	ResponseSpawns = {
		WantedLevel1 = {
			DispatchVehicles = {
				"Cruiser",
			},
			
			LevelValue = 1,
			
			MinHeat = 0.4,
			
			Behavior = "Arrest",
			
			ResponseTime = 25,
			
			MaxResponsePeds = 4,
		},
		WantedLevel2 = {
			DispatchVehicles = {
				"Cruiser",
			},

			LevelValue = 4,

			MinHeat = 0.8,

			Behavior = "Combat",

			ResponseTime = 13,

			MaxResponsePeds = 2,
		},
		WantedLevel3 = {
			DispatchVehicles = {
				"RiskCruiser",
			},
			
			LevelValue = 3,
			
			MinHeat = 2,
			
			Behavior = "Combat",
			
			ResponseTime = 8,

			MaxResponsePeds = 6,
		},
		WantedLevel4 = {
			DispatchVehicles = {
				"RiskCruiser",
				"SpecialForcesTruck",
				"SecretServiceCruiser",
			},
			
			LevelValue = 4,
			
			MinHeat = 10,
			
			Behavior = "Combat",
			
			ResponseTime = 6,

			MaxResponsePeds = 7,
		},
		WantedLevel5 = {
			DispatchVehicles = {
				"SpecialForcesVan",
				"SpecialForcesTruck",
				"SecretServiceCruiser",
			},
			
			LevelValue = 5,
			
			MinHeat = 25,
			
			Behavior = "Combat",
			
			ResponseTime = 5,

			MaxResponsePeds = 7,
		},
		WantedLevel6 = {
			DispatchVehicles = {
				"SpecialForcesTruck",
			},

			LevelValue = 6,

			MinHeat = math.huge,

			Behavior = "Combat",

			ResponseTime = 4,

			MaxResponsePeds = 10,
		},
	},
}
