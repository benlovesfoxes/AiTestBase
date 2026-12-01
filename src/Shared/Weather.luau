local Lighting = game.Lighting

local Player = game.Players.LocalPlayer

local WeatherVariables = {
	MaximumRainOffset = 60,

	RainRate = 15,

	RainDirection = Vector3.new(15, -800, 20),
}

local Weather = {
	Sunny = {
		
		Flags = {
			
		},
		
		Duration = {
			Min = 600,
			Max = 900,
		},
		
		Following = {
			"Clear"
		},
		
		SoundsToPlay = {
			
		},
		
		Properties = {
			
		},
	},
	Clear = {
		
		Flags = {

		},
		
		Duration = {
			Min = 400,
			Max = 700,
		},
		
		Following = {
			"Cloudy",
			"Sunny",
		},
		
		SoundsToPlay = {

		},

		Properties = {

		},
	},
	Cloudy = {
		
		Flags = {

		},
		
		Duration = {
			Min = 400,
			Max = 700,
		},
		
		Following = {
			"Overcast",
			"Rainy",
			"Clear",
		},
		
		SoundsToPlay = {

		},

		Properties = {

		},
	},
	Overcast = {
		
		Flags = {

		},
		
		Duration = {
			Min = 400,
			Max = 700,
		},
		
		Following = {
			"Rainy",
			"Foggy",
		},
		
		SoundsToPlay = {

		},

		Properties = {

		},
	},
	Rainy = {
		
		Flags = {
			"Rain",
		},
		
		Duration = {
			Min = 300,
			Max = 400,
		},
		
		Following = {
			"Clearing",
			"Stormy",
			"Foggy",
		},
		
		SoundsToPlay = {

		},

		Properties = {

		},
	},
	Stormy = {
		
		Flags = {
			"Rain",
		},
		
		Duration = {
			Min = 200,
			Max = 300,
		},
		
		Following = {
			"Clearing",
			"Foggy",
		},
		
		SoundsToPlay = {

		},

		Properties = {

		},
	},
	Foggy = {
		
		Flags = {

		},

		Duration = {
			Min = 300,
			Max = 500,
		},
		
		Following = {
			"Clearing"
		},
		
		SoundsToPlay = {

		},

		Properties = {

		},
	},
	Clearing = {
		
		Flags = {
			"Rain",
		},

		Duration = {
			Min = 200,
			Max = 300,
		},
		
		Following = {
			"Clear"
		},
		
		SoundsToPlay = {

		},

		Properties = {

		},
	},
	
	WeatherFunctions = {
		CreateRainDrop = function()
			local Attachment1 = Instance.new("Attachment")

			local CharacterPosition = workspace.CurrentCamera.CFrame.Position + Player.Character.HumanoidRootPart.Velocity

			local AttachmentPosition = Vector3.new(CharacterPosition.X + math.random(-WeatherVariables.MaximumRainOffset, WeatherVariables.MaximumRainOffset), 800, CharacterPosition.Z + math.random(-WeatherVariables.MaximumRainOffset, WeatherVariables.MaximumRainOffset))

			Attachment1.Parent = workspace.Terrain

			Attachment1.WorldPosition = AttachmentPosition

			local Attachment2 = Instance.new("Attachment")

			Attachment2.Parent = workspace.Terrain

			local RainDrop = script.Rain:Clone()

			RainDrop.Attachment0 = Attachment1

			RainDrop.Attachment1 = Attachment2

			local RaycastResult = workspace:Raycast(AttachmentPosition, CFrame.lookAt(AttachmentPosition, AttachmentPosition + WeatherVariables.RainDirection).LookVector * 1200, RaycastParams.new())

			Attachment2.WorldPosition = RaycastResult.Position

			RainDrop.Parent = Attachment1

			local Particles = script.RainDrop:Clone()

			Particles.Parent = Attachment2

			spawn(function()
				for Index = 1, 10 do
					wait(0.5)

					Particles:Emit(8)
				end

				Attachment2:Destroy()

				Attachment1:Destroy()
			end)

			--Debris:AddItem(Attachment1, 5)

			--Debris:AddItem(Attachment2, 5)
		end
	},
}