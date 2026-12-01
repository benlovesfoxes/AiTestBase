return {
	SeatLayouts = {
		FourDoor = {
			Seat1 = {

				AnimationPack = "VehicleSmallLeft",
				
				DoorObject = "DoorFL",
				
				MaxToolSize = 1,
				
				OpenDoorWhenFiring = false,
				
				RagdollWhenHit = false,
				
				AmbientSpawnChance = 1,
				
				IKControlTargets = {
					{
						TargetName = "SteeringWheelHandLeft",
						ControlName = "LeftArmRoot"
					},
					{
						TargetName = "SteeringWheelHandRight",
						ControlName = "RightArmRoot"
					},
				}
			},
			Seat2 = {

				AnimationPack = "VehicleSmallRight",

				DoorObject = "DoorFR",

				MaxToolSize = 1,

				OpenDoorWhenFiring = false,
				
				RagdollWhenHit = false,
				
				AmbientSpawnChance = 0.4,
			},
			Seat3 = {

				AnimationPack = "VehicleSmallLeft",

				DoorObject = "DoorRL",

				MaxToolSize = 1,

				OpenDoorWhenFiring = false,
				
				RagdollWhenHit = false,
				
				AmbientSpawnChance = 0.05,
			},
			Seat4 = {
				AnimationPack = "VehicleSmallRight",

				DoorObject = "DoorRR",

				MaxToolSize = 1,

				OpenDoorWhenFiring = false,
				
				RagdollWhenHit = false,
				
				AmbientSpawnChance = 0.05,
			},
		},
		TwoDoor = {
			Seat1 = {

				AnimationPack = "VehicleSmallLeft",

				DoorObject = "DoorFL",

				MaxToolSize = 1,

				OpenDoorWhenFiring = false,

				RagdollWhenHit = false,

				AmbientSpawnChance = 1,

				IKControlTargets = {
					{
						TargetName = "SteeringWheelHandLeft",
						ControlName = "LeftArmRoot"
					},
					{
						TargetName = "SteeringWheelHandRight",
						ControlName = "RightArmRoot"
					},
				}
			},
			Seat2 = {

				AnimationPack = "VehicleSmallRight",

				DoorObject = "DoorFR",

				MaxToolSize = 1,

				OpenDoorWhenFiring = false,

				RagdollWhenHit = false,

				AmbientSpawnChance = 0.4,
			},
		},
		TwoSeatMotorcycle = {
			Seat1 = {

				AnimationPack = "Motorcycle",

				DoorObject = nil,

				MaxToolSize = 1,

				OpenDoorWhenFiring = false,

				RagdollWhenHit = true,

				AmbientSpawnChance = 1,

				IKControlTargets = {
					{
						TargetName = "SteeringWheelHandLeft",
						ControlName = "LeftArmRoot"
					},
					{
						TargetName = "SteeringWheelHandRight",
						ControlName = "RightArmRoot"
					},
				}
			},
			Seat2 = {

				AnimationPack = "Motorcycle",

				DoorObject = nil,

				MaxToolSize = 1,

				OpenDoorWhenFiring = false,

				RagdollWhenHit = true,

				AmbientSpawnChance = 0.1,
			},
		},
		FourDoorSideSteps = {
			Seat1 = {

				AnimationPack = "VehicleSmallLeft",

				DoorObject = "DoorFL",

				MaxToolSize = 1,

				OpenDoorWhenFiring = false,

				RagdollWhenHit = false,

				AmbientSpawnChance = 1,

				IKControlTargets = {
					{
						TargetName = "SteeringWheelHandLeft",
						ControlName = "LeftArmRoot"
					},
					{
						TargetName = "SteeringWheelHandRight",
						ControlName = "RightArmRoot"
					},
				}
			},
			Seat2 = {

				AnimationPack = "VehicleSmallRight",

				DoorObject = "DoorFR",

				MaxToolSize = 1,

				OpenDoorWhenFiring = false,

				RagdollWhenHit = false,

				AmbientSpawnChance = 0.4,
			},
			Seat3 = {

				AnimationPack = "VehicleSmallLeft",

				DoorObject = "DoorRL",

				MaxToolSize = 1,

				OpenDoorWhenFiring = false,

				RagdollWhenHit = false,

				AmbientSpawnChance = 0.2,
			},
			Seat4 = {
				AnimationPack = "VehicleSmallRight",

				DoorObject = "DoorRR",

				MaxToolSize = 1,

				OpenDoorWhenFiring = false,

				RagdollWhenHit = false,

				AmbientSpawnChance = 0.2,
			},
			Seat5 = {
				AnimationPack = "HoldOnto",

				DoorObject = nil,

				MaxToolSize = 1,

				OpenDoorWhenFiring = false,

				RagdollWhenHit = true,

				AmbientSpawnChance = 0,
				
				AlwaysFireAtEnemies = true,
				
				IKControlTargets = {
					{
						TargetName = "RoofBarLeft",
						ControlName = "LeftArmRoot"
					},
					{
						TargetName = "SideStepLeftFootR",
						ControlName = "RightLegRoot"
					},
					{
						TargetName = "SideStepLeftFootL",
						ControlName = "LeftLegRoot"
					},
				},
			},
			Seat6 = {
				AnimationPack = "HoldOnto",

				DoorObject = nil,

				MaxToolSize = 1,

				OpenDoorWhenFiring = false,

				RagdollWhenHit = true,

				AmbientSpawnChance = 0,
				
				AlwaysFireAtEnemies = true,
				
				IKControlTargets = {
					{
						TargetName = "RoofBarRight",
						ControlName = "LeftArmRoot"
					},
					{
						TargetName = "SideStepRightFootR",
						ControlName = "RightLegRoot"
					},
					{
						TargetName = "SideStepRightFootL",
						ControlName = "LeftLegRoot"
					},
				},
			},
		},
	},
	ConvertibleAnimations = {
		CALVANA = {
			Parts = {
				RoofLid = {
					WeldTo = nil,
				},
				PillarWindow = {
					WeldTo = nil,
				},
				TopRoof = {
					WeldTo = "PillarWindow",
				},
			},
			ActionAnimation = {
				Open = {
					{
						Object = "RoofLid",
						Command = "MoveTo",
						Target = "Pos1",
						Time = 1,
					},
					{
						Command = "Wait",
						Time = 1,
					},
					{
						Object = "PillarWindow",
						Command = "MoveTo",
						Target = "Pos1",
						Time = 4,
					},
					{
						Object = "TopRoof",
						Command = "MoveTo",
						Target = "Pos1",
						Time = 4,
					},
					{
						Command = "Wait",
						Time = 4,
					},
					{
						Object = "RoofLid",
						Command = "MoveTo",
						Target = "Hinge",
						Time = 1,
					},
				},
				Close = {
					{
						Object = "RoofLid",
						Command = "MoveTo",
						Target = "Pos1",
						Time = 1,
					},
					{
						Command = "Wait",
						Time = 1,
					},
					{
						Object = "PillarWindow",
						Command = "MoveTo",
						Target = "Hinge",
						Time = 4,
					},
					{
						Object = "TopRoof",
						Command = "MoveTo",
						Target = "Hinge",
						Time = 4,
					},
					{
						Command = "Wait",
						Time = 4,
					},
					{
						Object = "RoofLid",
						Command = "MoveTo",
						Target = "Hinge",
						Time = 1,
					},
				}
				
			}
		},
	},
}