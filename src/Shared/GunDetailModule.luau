local ItemList = require(game.ReplicatedStorage.ItemList)

local AnimationHandler = require(game.ReplicatedStorage.AnimationHandler)

local GunFunctions = require(game.ReplicatedStorage.GunFunctions)

local CombinedFunctions = {
	PistolHammerFire = function(Character, Tool)
		local ItemInfo = ItemList[Tool.Name]

		local Handle = Tool.Handle

		GunFunctions.MoveGunPart(Tool, "Hammer", true, 0.02)

		task.wait(0.02)
		
		GunFunctions.PlayFireSound(Tool)

		GunFunctions.MuzzleFlash(Tool)

		GunFunctions.MoveGunPart(Tool, "Bolt", true, 0.03)
		
		GunFunctions.MoveGunPart(Tool, "Hammer", false, 0.03)

		task.wait(0.03)

		GunFunctions.CreateBulletCasing(Tool, ItemInfo.TypeProperties.AmmoType)

		if Tool.InfoFolder.Ammo.Value > 0 then
			GunFunctions.MoveGunPart(Tool, "Bolt", false, 0.03)
		end
	end,
	SemiBoltFire = function(Character, Tool)
		local ItemInfo = ItemList[Tool.Name]

		local Handle = Tool.Handle

		GunFunctions.PlayFireSound(Tool)

		GunFunctions.MuzzleFlash(Tool)

		GunFunctions.MoveGunPart(Tool, "Bolt", true, 0.03)

		task.wait(0.03)

		GunFunctions.CreateBulletCasing(Tool, ItemInfo.TypeProperties.AmmoType)

		if Tool.InfoFolder.Ammo.Value > 0 then
			GunFunctions.MoveGunPart(Tool, "Bolt", false, 0.03)
		end
	end,
	AutoBoltFire = function(Character, Tool)
		local ItemInfo = ItemList[Tool.Name]
		
		local Handle = Tool.Handle
		
		local TimeBetweenShot = 60 / ItemInfo.TypeProperties.Firerate
		
		GunFunctions.PlayFireSound(Tool)

		GunFunctions.MuzzleFlash(Tool)
		
		GunFunctions.MoveGunPart(Tool, "Bolt", true, TimeBetweenShot * 0.5)
		
		task.wait(TimeBetweenShot * 0.5)
		
		GunFunctions.CreateBulletCasing(Tool, ItemInfo.TypeProperties.AmmoType)
		
		GunFunctions.MoveGunPart(Tool, "Bolt", false, TimeBetweenShot * 0.5)
		
		task.wait(TimeBetweenShot * 0.5)
	end,
	BoltActionFire = function(Character, Tool)
		local ItemInfo = ItemList[Tool.Name]

		local Handle = Tool.Handle

		GunFunctions.PlayFireSound(Tool)

		GunFunctions.MuzzleFlash(Tool)

		task.wait(0.4)

		GunFunctions.MoveGunPart(Tool, "Bolt", true, 0.25)

		AnimationHandler:Play("Shotgun_Pump", Character.Humanoid, 0.5)

		GunFunctions.PlaySound(Handle.Bolt)

		task.wait(0.25)

		GunFunctions.CreateBulletCasing(Tool, ItemInfo.TypeProperties.AmmoType)

		GunFunctions.MoveGunPart(Tool, "Bolt", false, 0.25)
	end,
	MagReload = function(Character, Tool)
		local ItemInfo = ItemList[Tool.Name]

		local AnimationList = ItemInfo.AnimationList

		local Handle = Tool.Handle

		local ReloadTime = ItemInfo.TypeProperties.ReloadTime

		AnimationHandler:Play(AnimationList.Unload, Character.Humanoid, ReloadTime * 0.7)

		task.wait(ReloadTime * 0.7)

		AnimationHandler:Play(AnimationList.Load, Character.Humanoid, ReloadTime * 0.3)

		task.wait(ReloadTime * 0.3)
	end,
}

local GunDetailModule = {
	PISTOL = {
		Fire = function(...)
			CombinedFunctions.SemiBoltFire(...)
		end,
		Reload = function(...)
			CombinedFunctions.MagReload(...)
		end,
		ReloadFinished = function(Character, Tool)
			local ItemInfo = ItemList[Tool.Name]
			
			local AnimationList = ItemInfo.AnimationList

			local Handle = Tool.Handle
			
			if Tool.InfoFolder.Ammo.Value == 0 then
				AnimationHandler:Play(AnimationList.Bolt, 0.3)
				GunFunctions.PlaySound(Handle.Bolt)
				
				GunFunctions.MoveGunPart(Tool, "Bolt", false, 0.1)
				
				task.wait(0.3)
			end
		end,
	},
}

return GunDetailModule
