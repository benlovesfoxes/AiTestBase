local AnimationExtras = {}

local ItemList = require(game.ReplicatedStorage.ItemList)

local GunAnimTable = {
	Default = {

	},
	Gangster = {
		Hold = {
			Gun_Small_Hold = "OneHanded_Hold",
		},
		Fire = {
			Gun_Small_Fire_Light = "OneHanded_Fire_Light",
			Gun_Small_Fire_Medium = "OneHanded_Fire_Light",
			Gun_Small_Fire_Heavy = "OneHanded_Fire_Heavy",
		},
	},
	Cowboy = {
		Hold = {
			Gun_Small_Hold = "Cowboy_Gun_Hold"
		},
		Fire = {
			Gun_Small_Fire_Light = "Cowboy_Gun_Fire_Light",
			Gun_Small_Fire_Medium = "Cowboy_Gun_Fire_Light",
			Gun_Small_Fire_Heavy = "Cowboy_Gun_Fire_Heavy"
		},
	},
	Shield = {
		Hold = {
			Gun_Small_Hold = "Gun_Shield_Hold"
		},
		Holster = {
			Pistol_Holster = "Gun_Shield_Holster"
		},
		Fire = {
			Gun_Small_Fire_Light = "Gun_Shield_Fire_Light",
			Gun_Small_Fire_Medium = "Gun_Shield_Fire_Light",
			Gun_Small_Fire_Heavy = "Gun_Shield_Fire_Light"
		},
	},
}

AnimationExtras.WalkAnimTable = {
	
}

AnimationExtras.VehicleAnimTable = {
	VehicleSmallLeft = {
		TimeLength = 0.7,
		
		AnimationList = {
			Sit = "VehicleDefault_Sit",
			Enter = "VehicleSmallLeft_Enter",
			Duck = "VehicleDefault_Duck",
		}
	},
	Motorcycle = {
		TimeLength = 0.4,

		AnimationList = {
			Sit = "Motorcycle_Sit",
			Enter = "VehicleSmallLeft_Enter",
			Duck = nil,
		}
	},
	VehicleSmallRight = {
		TimeLength = 0.7,

		AnimationList = {
			Sit = "VehicleDefault_Sit",
			Enter = "VehicleSmallLeft_Enter",
			Duck = "VehicleDefault_Duck",
		}
	},
	HoldOnto = {
		TimeLength = 0.3,

		AnimationList = {
			Sit = nil,
			Enter = nil,
			Duck = nil,
		}
	},
}

function AnimationExtras:GetVehicleAnimAndSpeed(AnimationPack, Type)
	return AnimationExtras.VehicleAnimTable[AnimationPack].AnimationList[Type], AnimationExtras.VehicleAnimTable[AnimationPack].TimeLength
end

function AnimationExtras:GetGunAnim(Character, ToolName, Type)
	
	local AnimationPack = Character.Properties.AnimationPack.Value
	
	local ItemInfo = ItemList[ToolName]
	
	if not ItemInfo then
		return
	end
	
	if Character:FindFirstChild("Shield") then
		AnimationPack = "Shield"
	end
	
	if ItemInfo.ToolSize <= 2 and Character.Humanoid.SeatPart then
		AnimationPack = "Gangster"
	end



	local Array = GunAnimTable[AnimationPack]

	local ActualAnimation = ItemInfo.AnimationList[Type]
	
	return (Array[Type] ~= nil and Array[Type][ActualAnimation]) or ActualAnimation
end

return AnimationExtras
