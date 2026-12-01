local AnimationHandler = require(game.ReplicatedStorage.AnimationHandler)

local GunFunctions = require(game.ReplicatedStorage.GunFunctions)

local RunService = game:GetService("RunService")

return {
	["PISTOL"] = {
		DataType = "Ranged",
		
		InventorySlotGroup = "SECONDARY",
		
		AnimationList = {
			Unload = "Pistol_Unload",
			Load = "Pistol_Load",
			Bolt = "Pistol_Bolt",
			Holster = "Pistol_Holster",
			Fire = "Gun_Small_Fire_Medium",
			FireFPS = "Gun_Small_Fire_FPS_Medium",
			Hold = "Gun_Small_Hold",
			CoverAim = "Gun_Small_Aim",
		},
		
		ToolSize = 1,
		
		
		TypeProperties = {
			
			AI = {
				BurstAmounts = {
					Far = 3,
					Near = 8,
				},
			},
			
			Firemode = "Semi",
			
			Accuracy = {
				Min = 0.3,
				Max = 1,
			},
			
			Damage = {
				Head = 26,
				Torso = 20,
				Limb = 15,
				NonPlayerMulti = 0.5,
				Vehicle = 4,
			},
			
			MaxAmmo = 16,
			
			Projectiles = 1,
			
			ProjectileType = "Bullet",
			
			RecoverTime = 0.5,
			
			Firerate = {
				Player = 280, 
				NonPlayer = 170,
			},
			
			AmmoType = "Pistol",
			
			ReloadTime = 1,
			
			Range = {
				FullDamageRange = 80,
				MaxRange = 250,
			},
			
			
		},
		
		InteractionFunctions = {
			Fire = function(Tool)
				
				local Handle = Tool.Handle
				
				GunFunctions.MoveGunPart(Tool, "Hammer", true, 0.02)
				
				task.wait(0.02)
				
				GunFunctions.MoveGunPart(Tool, "Bolt", true, 0.03)
				
				task.wait(0.03)
				
				GunFunctions.MoveGunPart(Tool, "Hammer", false, 0.03)
				
				GunFunctions.PlayFireSound(Tool)
				
				GunFunctions.MuzzleFlash(Tool)

				task.wait(0.03)
				
				GunFunctions.CreateBulletCasing(Tool, "Pistol")
				
				if Tool.InfoFolder.Ammo.Value > 0 then
					GunFunctions.MoveGunPart(Tool, "Bolt", false, 0.03)
				end
				
			end,
		},
	},
	["COMBATPISTOL"] = {
		DataType = "Ranged",

		InventorySlotGroup = "SECONDARY",
		
		AnimationList = {
			Unload = "Pistol_Unload",
			Load = "Pistol_Load",
			Bolt = "Pistol_Bolt",
			Holster = "Pistol_Holster",
			Fire = "Gun_Small_Fire_Medium",
			FireFPS = "Gun_Small_Fire_FPS_Medium",
			Hold = "Gun_Small_Hold",
			CoverAim = "Gun_Small_Aim",
		},
		
		ToolSize = 1,
		
		TypeProperties = {
			
			AI = {
				BurstAmounts = {
					Far = 3,
					Near = 8,
				},
			},
			
			Firemode = "Semi",

			Accuracy = {
				Min = 0.3,
				Max = 1,
			},

			Damage = {
				Head = 26,
				Torso = 20,
				Limb = 15,
				NonPlayerMulti = 0.5,
				Vehicle = 4,
			},

			MaxAmmo = 16,

			Projectiles = 1,

			ProjectileType = "Bullet",

			RecoverTime = 0.5,

			Firerate = {
				Player = 280, 
				NonPlayer = 170,
			},

			AmmoType = "Pistol",

			ReloadTime = 1,

			Range = {
				FullDamageRange = 80,
				MaxRange = 250,
			},


		},
		
		InteractionFunctions = {
			Fire = function(Tool)

				local Handle = Tool.Handle

				GunFunctions.MoveGunPart(Tool, "Hammer", true, 0.02)

				task.wait(0.02)

				GunFunctions.MoveGunPart(Tool, "Bolt", true, 0.03)

				task.wait(0.03)

				GunFunctions.MoveGunPart(Tool, "Hammer", false, 0.03)

				GunFunctions.PlayFireSound(Tool)

				GunFunctions.MuzzleFlash(Tool)

				task.wait(0.03)

				GunFunctions.CreateBulletCasing(Tool, "Pistol")

				if Tool.InfoFolder.Ammo.Value > 0 then
					GunFunctions.MoveGunPart(Tool, "Bolt", false, 0.03)
				end

			end,
		},
	},
	["MICROSMG"] = {
		DataType = "Ranged",
		
		InventorySlotGroup = "SECONDARY",

		AnimationList = {
			Unload = "Pistol_Unload",
			Load = "Pistol_Load",
			Bolt = "Pistol_Bolt",
			Holster = "Pistol_Holster",
			Fire = "Gun_Short_Fire_Light",
			FireFPS = "Gun_Small_Fire_FPS",
			Hold = "Gun_Short_Hold",
			CoverAim = "Gun_Large_Aim",
		},
		
		ToolSize = 1,
		
		TypeProperties = {
			
			AI = {
				BurstAmounts = {
					Far = 5,
					Near = 15,
				},
			},
			
			Firemode = "Auto",

			Accuracy = {
				Min = 0.4,
				Max = 1,
			},

			Damage = {
				Head = 19,
				Torso = 15,
				Limb = 9,
				NonPlayerMulti = 0.5,
				Vehicle = 4,
			},

			MaxAmmo = 30,

			Projectiles = 1,

			ProjectileType = "Bullet",

			RecoverTime = 0.2,

			Firerate = {
				Player = 760, 
				NonPlayer = 760,
			},

			AmmoType = "Pistol",

			ReloadTime = 1,

			Range = {
				FullDamageRange = 80,
				MaxRange = 250,
			},


		},
		
		InteractionFunctions = {
			Fire = function(Tool)

				GunFunctions.MoveGunPart(Tool, "Bolt", true, 0.02)

				GunFunctions.PlayFireSound(Tool)

				GunFunctions.MuzzleFlash(Tool)

				task.wait(0.02)

				GunFunctions.CreateBulletCasing(Tool, "Pistol")

				GunFunctions.MoveGunPart(Tool, "Bolt", false, 0.02)
			end,
		},
	},
	["CARBINERIFLE"] = {
		DataType = "Ranged",
		
		InventorySlotGroup = "PRIMARY",
		
		AnimationList = {
			Unload = "Gun_Large_Unload",
			Load = "Gun_Large_Load",
			Bolt = "AR_Bolt",
			Holster = "Rifle_CombatHolster",
			Fire = "Gun_Large_Fire_Light",
			FireFPS = "Gun_Large_Fire_FPS",
			Hold = "Gun_Large_Hold",
			CoverAim = "Rifle_Aim",
		},
		
		ToolSize = 3,
		
		TypeProperties = {
			
			AI = {
				BurstAmounts = {
					Far = 4,
					Near = 11,
				},
			},
			
			Firemode = "Auto",

			Accuracy = {
				Min = 0.4,
				Max = 1,
			},

			Damage = {
				Head = 26,
				Torso = 22,
				Limb = 16,
				NonPlayerMulti = 0.6,
				Vehicle = 7,
			},

			MaxAmmo = 30,

			Projectiles = 1,

			ProjectileType = "Bullet",

			RecoverTime = 0.1,

			Firerate = {
				Player = 570,  --510
				NonPlayer = 570,
			},

			AmmoType = "Rifle",

			ReloadTime = 1.4,

			Range = {
				FullDamageRange = 140,
				MaxRange = 600,
			},


		},
		
		InteractionFunctions = {
			Fire = function(Tool)

				GunFunctions.MoveGunPart(Tool, "Bolt", true, 0.02)

				GunFunctions.PlayFireSound(Tool)

				GunFunctions.MuzzleFlash(Tool)

				task.wait(0.02)

				GunFunctions.CreateBulletCasing(Tool, "Rifle")

				GunFunctions.MoveGunPart(Tool, "Bolt", false, 0.02)
			end,
		},
	},
	["ASSAULTRIFLE"] = {
		DataType = "Ranged",

		InventorySlotGroup = "PRIMARY",

		AnimationList = {
			Unload = "Gun_Large_Unload",
			Load = "Gun_Large_Load",
			Bolt = "AR_Bolt",
			Holster = "Rifle_CombatHolster",
			Fire = "Gun_Large_Fire_Light",
			FireFPS = "Gun_Large_Fire_FPS",
			Hold = "Gun_Large_Hold",
			CoverAim = "Rifle_Aim",
		},
		
		ToolSize = 3,

		TypeProperties = {
			
			AI = {
				BurstAmounts = {
					Far = 4,
					Near = 11,
				},
			},
			
			Firemode = "Auto",

			Accuracy = {
				Min = 0.4,
				Max = 1,
			},

			Damage = {
				Head = 31,
				Torso = 25,
				Limb = 15,
				NonPlayerMulti = 0.6,
				Vehicle = 7,
			},

			MaxAmmo = 30,

			Projectiles = 1,

			ProjectileType = "Bullet",

			RecoverTime = 0.1,

			Firerate = {
				Player = 480, --480
				NonPlayer = 480,
			},

			AmmoType = "Rifle",

			ReloadTime = 1.4,

			Range = {
				FullDamageRange = 140,
				MaxRange = 600,
			},


		},
		
		InteractionFunctions = {
			Fire = function(Tool)

				GunFunctions.MoveGunPart(Tool, "Bolt", true, 0.02)

				GunFunctions.PlayFireSound(Tool)
				
				GunFunctions.MuzzleFlash(Tool)

				task.wait(0.02)

				GunFunctions.CreateBulletCasing(Tool, "Rifle")

				GunFunctions.MoveGunPart(Tool, "Bolt", false, 0.02)
			end,
		},
	},
	["SMG"] = {
		DataType = "Ranged",

		InventorySlotGroup = "PRIMARY",

		AnimationList = {
			Unload = "Gun_Large_Unload",
			Load = "Gun_Large_Load",
			Bolt = "AR_Bolt",
			Holster = "Rifle_CombatHolster",
			Fire = "Gun_Large_Fire_Light",
			FireFPS = "Gun_Large_Fire_FPS",
			Hold = "Gun_Large_Hold",
			CoverAim = "Rifle_Aim",
		},
		
		ToolSize = 3,

		TypeProperties = {
			
			AI = {
				BurstAmounts = {
					Far = 4,
					Near = 11,
				},
			},
			
			Firemode = "Auto",

			Accuracy = {
				Min = 0.4,
				Max = 1,
			},

			Damage = {
				Head = 23,
				Torso = 19,
				Limb = 16,
				NonPlayerMulti = 0.6,
				Vehicle = 5,
			},

			MaxAmmo = 30,

			Projectiles = 1,

			ProjectileType = "Bullet",

			RecoverTime = 0.1,

			Firerate = {
				Player = 600, 
				NonPlayer = 600,
			},

			AmmoType = "Pistol",

			ReloadTime = 1.4,

			Range = {
				FullDamageRange = 140,
				MaxRange = 600,
			},


		},
		
		InteractionFunctions = {
			Fire = function(Tool)

				GunFunctions.MoveGunPart(Tool, "Bolt", true, 0.02)

				GunFunctions.PlayFireSound(Tool)

				GunFunctions.MuzzleFlash(Tool)

				task.wait(0.02)

				GunFunctions.CreateBulletCasing(Tool, "Rifle")

				GunFunctions.MoveGunPart(Tool, "Bolt", false, 0.02)
			end,
		},
	},
	["PUMPSHOTGUN"] = {
		DataType = "Ranged",
		
		InventorySlotGroup = "PRIMARY",
		
		AnimationList = {
			Unload = "Gun_Large_Unload",
			Load = "Gun_Large_Load",
			Bolt = "Shotgun_Pump",
			Holster = "Rifle_CombatHolster",
			Fire = "Gun_Large_Fire_Heavy",
			FireFPS = "Gun_Large_Fire_FPS",
			Hold = "Gun_Large_Hold",
			CoverAim = "Rifle_Aim",
		},
		
		ToolSize = 3,

		TypeProperties = {
			
			AI = {
				BurstAmounts = {
					Far = 2,
					Near = 4,
				},
			},
			
			Firemode = "Semi",

			Accuracy = {
				Min = 0.9,
				Max = 1,
			},

			Damage = {
				Head = 19,
				Torso = 15,
				Limb = 10,
				NonPlayerMulti = 0.6,
				Vehicle = 3,
			},

			MaxAmmo = 8,

			Projectiles = 6,

			ProjectileType = "Bullet",

			RecoverTime = 0.1,

			Firerate = {
				Player = 80, 
				NonPlayer = 68,
			},

			AmmoType = "Shotgun",

			ReloadTime = 1.4,

			Range = {
				FullDamageRange = 80,
				MaxRange = 160,
			},


		},
		
		InteractionFunctions = {
			Fire = function(Tool)
				
				local Handle = Tool.Handle
				
				local Humanoid = Tool.Parent.Humanoid

				GunFunctions.PlayFireSound(Tool)

				GunFunctions.MuzzleFlash(Tool)

				task.wait(0.4)
				
				GunFunctions.MoveGunPart(Tool, "Bolt", true, 0.25)
				
				AnimationHandler:Play("Shotgun_Pump", Humanoid, 0.5)
				
				GunFunctions.PlaySound(Handle.Bolt)
				
				task.wait(0.25)

				GunFunctions.CreateBulletCasing(Tool, "Shotgun")

				GunFunctions.MoveGunPart(Tool, "Bolt", false, 0.25)
			end,
		},
	},
	["AUTOSHOTGUN"] = {
		DataType = "Ranged",

		InventorySlotGroup = "PRIMARY",

		AnimationList = {
			Unload = "Gun_Large_Unload",
			Load = "Gun_Large_Load",
			Bolt = "Shotgun_Pump",
			Holster = "Rifle_CombatHolster",
			Fire = "Gun_Large_Fire_Light",
			FireFPS = "Gun_Large_Fire_FPS",
			Hold = "Gun_Large_Hold",
			CoverAim = "Rifle_Aim",
		},
		
		ToolSize = 3,

		TypeProperties = {
			
			AI = {
				BurstAmounts = {
					Far = 1,
					Near = 6,
				},
			},
			
			Firemode = "Auto",

			Accuracy = {
				Min = 1.2,
				Max = 1,
			},

			Damage = {
				Head = 19,
				Torso = 15,
				Limb = 10,
				NonPlayerMulti = 0.6,
				Vehicle = 3,
			},

			MaxAmmo = 20,

			Projectiles = 6,

			ProjectileType = "Bullet",

			RecoverTime = 0.2,

			Firerate = {
				Player = 280, 
				NonPlayer = 280,
			},

			AmmoType = "Shotgun",

			ReloadTime = 1.4,

			Range = {
				FullDamageRange = 15,
				MaxRange = 100,
			},


		},
		
		InteractionFunctions = {
			Fire = function(Tool)

				GunFunctions.MoveGunPart(Tool, "Bolt", true, 0.02)

				GunFunctions.PlayFireSound(Tool)

				GunFunctions.MuzzleFlash(Tool)

				task.wait(0.02)

				GunFunctions.CreateBulletCasing(Tool, "Shotgun")

				GunFunctions.MoveGunPart(Tool, "Bolt", false, 0.02)
			end,
		},
	},
	["FISTS"] = {
		DataType = "Melee",
		
		IntimidationLevel = 1,

		ToolCombatLevel = 1,

		InventorySlotGroup = "FISTS",

		Damage = {
			Head = 19,
			Torso = 15,
			Limb = 9,
			NonPlayerMulti = 1,
			Vehicle = 3,
		},

		AnimationList = {
			Unload = "Pistol_Unload",
			Load = "Pistol_Load",
			Holster = "Pistol_Holster",
			Fire = "Gun_Small_Fire_Light",
			FireFPS = "Gun_Small_Fire_FPS",
			Hold = "Gun_Small_Hold",
			CoverAim = "Gun_Small_Aim",
		},
	},
	["KNIFE"] = {
		DataType = "Melee",
		
		IntimidationLevel = 2,

		ToolCombatLevel = 1,

		InventorySlots = {1,2,3,4,5,6,7,8,9},

		Damage = {
			Head = 19,
			Torso = 15,
			Limb = 9,
			NonPlayerMulti = 1,
			Vehicle = 3,
		},

		AnimationList = {
			Unload = "Pistol_Unload",
			Load = "Pistol_Load",
			Holster = "Pistol_Holster",
			Fire = "Gun_Small_Fire_Light",
			FireFPS = "Gun_Small_Fire_FPS",
			Hold = "Gun_Small_Hold",
			CoverAim = "Gun_Small_Aim",
		},
	},
	["NIGHTSTICK"] = {
		DataType = "Melee",

		IntimidationLevel = 2,

		ToolCombatLevel = 1,

		InventorySlots = {1,2,3,4,5,6,7,8,9},

		Damage = {
			Head = 19,
			Torso = 15,
			Limb = 9,
			NonPlayerMulti = 1,
			Vehicle = 3,
		},

		AnimationList = {
			Unload = "Pistol_Unload",
			Load = "Pistol_Load",
			Holster = "Pistol_Holster",
			Fire = "Gun_Small_Fire_Light",
			FireFPS = "Gun_Small_Fire_FPS",
			Hold = "Gun_Small_Hold",
			CoverAim = "Gun_Small_Aim",
		},
	},
}