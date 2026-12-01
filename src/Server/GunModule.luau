local GunModule = {}

local WantedHandler = require(game.ServerScriptService.WantedHandler)

local Dispatch = require(game.ServerScriptService.Dispatch)

local ItemList = require(game.ReplicatedStorage.ItemList)

local VehicleList = require(game.ReplicatedStorage.VehicleList)

local VehicleSeating = require(game.ReplicatedStorage.VehicleSeating)

_G.Difficulty = game.ReplicatedStorage.ServerAttributes.Difficulty.Value

local Events = game.ReplicatedStorage.Events

local VehicleClass = require(game.ServerScriptService.VehicleClass)

local CollectionService = game:GetService("CollectionService")

local TweenService = game:GetService("TweenService")

local AnimationHandler = require(game.ReplicatedStorage.AnimationHandler)

local Debris = game:GetService("Debris")



function GunModule:PlaySound(Sound)
	local Clone = Sound:Clone()
	
	Clone.PlaybackSpeed = Sound.PlaybackSpeed * math.random(95, 105) / 100
	
	Clone.Parent = Sound.Parent
	
	Clone:Play()
	
	Debris:AddItem(Clone, Sound.TimeLength / Sound.PlaybackSpeed)
end



function GunModule:ReloadGun(Player)
	
	local IsActualPlayer = type(Player) == "userdata"
	
	local Humanoid = Player.Character.Humanoid
	
	local Tool = Player.Character:FindFirstChildOfClass("Tool")

	if not Tool then
		return
	end
	
	local Handle = Tool.Handle

	local InfoFolder = Tool.InfoFolder

	local ItemInfo = ItemList[Tool.Name]

	if ItemInfo.DataType ~= "Ranged" then
		return
	end
	
	Handle.ClipOut:Play()

	AnimationHandler:Play(ItemInfo.AnimationList.Unload, Humanoid, Handle.ClipOut.TimeLength)

	wait(Handle.ClipOut.TimeLength)

	Handle.ClipIn:Play()

	AnimationHandler:Play(ItemInfo.AnimationList.Load, Humanoid, Handle.ClipIn.TimeLength)

	wait(Handle.ClipIn.TimeLength)

	InfoFolder.Ammo.Value = ItemList[Tool.Name].TypeProperties.MaxAmmo
	
	Events.GunInteraction:FireAllClients(Tool, "OnReloaded", Player)
end

function GunModule:CreateRandomAnglesValue(Maximum)
	
	local RandomObject = Random.new()
	
	return CFrame.Angles(math.rad(RandomObject:NextNumber(-Maximum, Maximum)),math.rad(RandomObject:NextNumber(-Maximum, Maximum)), math.rad(RandomObject:NextNumber(-Maximum, Maximum)))
end


local RagdollHandler = require(game.ReplicatedStorage.RagdollHandler)

GunModule.BodyPartGroups = {
	Head = {
		"Head"
	},
	Torso = {
		"UpperTorso",
		"LowerTorso",
	},
}

function GunModule:GetBodyPartGroup(Part)
	
	for Group, BodyPartList in pairs(GunModule.BodyPartGroups) do
		
		for _, BodyPartName in pairs(BodyPartList) do
			
			if BodyPartName == Part.Name then
				return Group
			end
		end
		
		
	end
	
	return "Limb"
end

local Relationships = require(game.ReplicatedStorage.Relationships)

local GeneralFunctions = require(game.ReplicatedStorage.GeneralFunctions)

GunModule.HitFunctions = {
	Player = function(HitPart, Shooter, Tool, Direction, HitOffset, Normal)
		local Character = GeneralFunctions:GetCharacterFromPart(HitPart)
		
		local ShooterIsPlayer = type(Shooter) == "userdata"
		
		if not Character or Character.Humanoid.Health <= 0 then
			return
		end
		
		local BodyPartGroup = GunModule:GetBodyPartGroup(HitPart)
		
		
		if Relationships:GetRelationship(Shooter.Character.Properties.Team.Value, Character.Properties.Team.Value) == "Like" then
			return
		end
		
		local Damage = 0
		
		local HitArmor = false
		
		Damage = ItemList[Tool.Name].TypeProperties.Damage[BodyPartGroup]
		
		if ShooterIsPlayer then

			local ImageId = (Character.Humanoid.Health <= 0 and "rbxassetid://2421576431") or (HitArmor and "rbxassetid://6239485537") or nil

			Events.GunInteraction:FireClient(Shooter, "HitMarker", {
				Damage = Damage, 
				Color = (BodyPartGroup == "Head" and Color3.new(0.666667, 0, 0)) or (HitArmor and Color3.new(0.509804, 0.509804, 0.509804)) or Color3.new(1, 1, 1),
				ImageId = ImageId,
				ImageVisible = ImageId ~= nil
			})
		else
			Damage = Damage * ItemList[Tool.Name].TypeProperties.Damage.NonPlayerMulti
		end
		
		Character.Humanoid:TakeDamage(Damage)
		
		if Character.Humanoid.Health <= 0 then
			--
		end
		
		return BodyPartGroup == "Head" and Color3.new(1,0,0) or Color3.new(1, 1, 1)
	end,
	NPC = function(HitPart, Shooter, Tool, Direction, HitOffset, Normal)
		
		local ShooterIsPlayer = type(Shooter) == "userdata"
		
		local Character = GeneralFunctions:GetNPCFromPart(HitPart)
		
		if not Character then
			return
		end
		
		local SeatPart = Character.Humanoid.SeatPart
		
		local RagdollThroughSeat = false
		
		if SeatPart then
			local Vehicle = GeneralFunctions:GetVehicleFromObject(SeatPart)
			
			if Vehicle then
				if VehicleSeating.SeatLayouts[VehicleList[Vehicle.Name].SeatLayout][SeatPart.Name].RagdollWhenHit then
					RagdollThroughSeat = true
				end
			end
		end
		
		local ShooterTeam = Shooter.Character.Properties.Team.Value
		
		local TargetTeam = Character.Properties.Team.Value
		
		local BodyPartGroup = GunModule:GetBodyPartGroup(HitPart)
		
		if Relationships:GetRelationship(ShooterTeam, TargetTeam) == "Like" then
			return
		end
		
		if Character.Properties.Invincible.Value then
			return
		end
		
		local HitArmor = HitPart.Name == "Armor"
		
		spawn(function()
			RagdollHandler:Ragdoll(Character, true, HitPart, Direction * 50, 1.3, RagdollThroughSeat)
		end)
		
		local Damage = 0
		
		local IsAlive = Character.Humanoid.Health > 0
		
		if IsAlive then
			if not HitArmor then

				Damage = ItemList[Tool.Name].TypeProperties.Damage[BodyPartGroup]

				if BodyPartGroup == "Head" then
					Damage = math.huge
				end

				Character.Humanoid:TakeDamage(Damage)
			end

			if ShooterIsPlayer then

				local ImageId = (Character.Humanoid.Health <= 0 and "rbxassetid://2421576431") or (HitArmor and "rbxassetid://6239485537") or nil

				Events.GunInteraction:FireClient(Shooter, nil, "HitMarker", {
					Adornee = HitPart,
					Damage = Damage, 
					Color = (BodyPartGroup == "Head" and Color3.new(0.666667, 0, 0)) or (HitArmor and Color3.new(0.509804, 0.509804, 0.509804)) or Color3.new(1, 1, 1),
					ImageId = ImageId,
					ImageVisible = ImageId ~= nil
				})
			end

			if ShooterIsPlayer then

				if TargetTeam == "Police" then
					WantedHandler:ChangeWantedLevel(Shooter.Character, 3, true)
				end
			end

			if Character.Humanoid.Health <= 0 then
				
				task.spawn(function()
					RagdollHandler:Ragdoll(Character, true, HitPart, Direction * 50, 1.3)
				end)
				
				if ShooterIsPlayer and Shooter.Character.Properties.WantedLevel.Value > 0 then

					local PoliceHeatValue = Shooter.Character.Properties.PoliceHeat

					PoliceHeatValue.Value += (TargetTeam == "Police" and 1 or 0.1)

					for _, WantedLevelInfo in pairs(Dispatch.ResponseSpawns) do
						
						warn(PoliceHeatValue.Value, WantedLevelInfo.MinHeat)
						
						if WantedLevelInfo.MinHeat < PoliceHeatValue.Value and WantedLevelInfo.LevelValue > Shooter.Character.Properties.WantedLevel.Value then
							WantedHandler:ChangeWantedLevel(Shooter.Character, WantedLevelInfo.LevelValue, true)
							break
						end
					end
				end
			end
		end
	end,
	Window = function(HitPart, Shooter, Tool, Direction)
		GeneralFunctions:BreakWindow(HitPart, true)
	end,
	VehicleWindow = function(HitPart, Shooter, Tool, Direction)
		local Vehicle = GeneralFunctions:GetVehicleFromObject(HitPart)

		local VehicleInstance = VehicleClass.GetVehicleClass(Vehicle)

		VehicleInstance:SoundAlarm()
		
		GeneralFunctions:BreakWindow(HitPart, false)
	end,
	Vehicle = function(HitPart, Shooter, Tool, Direction)
		local Vehicle = GeneralFunctions:GetVehicleFromObject(HitPart)

		local VehicleInstance = VehicleClass.GetVehicleClass(Vehicle)
		
		VehicleInstance:DamageVehicle(ItemList[Tool.Name].TypeProperties.Damage.Vehicle)
	end,
	VehicleTire = function(HitPart, Shooter, Tool, Direction)
		
		local Vehicle = GeneralFunctions:GetVehicleFromObject(HitPart)
		
		local VehicleInstance = VehicleClass.GetVehicleClass(Vehicle)
		
		VehicleInstance:PopTire(HitPart)
	end,
	VehicleLight = function(HitPart, Shooter, Tool, Direction)
		
		local Vehicle = GeneralFunctions:GetVehicleFromObject(HitPart)

		local VehicleInstance = VehicleClass.GetVehicleClass(Vehicle)
		
		VehicleInstance:BreakLightSegment(HitPart.Parent.Parent)
	end,
}

function GunModule:OnGunFired(Player, HitInfos)
	
	if Player.Character.Humanoid.Health <= 0 then
		return
	end
	
	local Tool = Player.Character:FindFirstChildOfClass("Tool")
	
	if not Tool then
		return
	end
	
	local IsActualPlayer = type(Player) == "userdata"
	
	local ItemInfo = ItemList[Tool.Name]
	
	if ItemInfo.DataType ~= "Ranged" then
		return
	end
	
	if #HitInfos > ItemInfo.TypeProperties.Projectiles then
		return
	end
	
	if Tool.InfoFolder.Ammo.Value <= 0 then
		GunModule:PlaySound(Tool.Handle.GunEmpty)
	else
		
		Events.EmitAttention:Fire(Player.Character, 150, 2)
		
		if IsActualPlayer then
			
			local CheckingAmmo = math.floor(ItemInfo.TypeProperties.MaxAmmo * 0.75)
			
			if Tool.InfoFolder.Ammo.Value == ItemInfo.TypeProperties.MaxAmmo then
				Tool.InfoFolder.LastFirstFired.Value = tick()
				
			elseif Tool.InfoFolder.Ammo.Value == math.floor(ItemInfo.TypeProperties.MaxAmmo * 0.75) then
				local MinPassedTime = (ItemInfo.TypeProperties.MaxAmmo - CheckingAmmo) * (60 / ItemInfo.TypeProperties.Firerate.Player)
				
				if MinPassedTime > (tick() - Tool.InfoFolder.LastFirstFired.Value) then
					Tool:Destroy()
				end
			end
		end

		Tool.InfoFolder.Ammo.Value -= 1

		--local FiringAnimationName = Player.Character.Properties.Ragdolled.Value and "RagdolledFire" or ItemInfo.AnimationList.Fire
		--AnimationHandler:Play(FiringAnimationName, Player.Character.Humanoid, ItemInfo.RecoverTime)
		
		
		
		for ProjectileIndex, HitInfo in pairs(HitInfos) do
			local HitType = GeneralFunctions:GetHitTypeFromPart(HitInfo.HitPart)

			if HitType then
				
				if IsActualPlayer and (HitType == "Player" or HitType == "NPC") then
					local Params = RaycastParams.new()

					Params.FilterDescendantsInstances = {workspace.Buildings, workspace.Props, workspace.Terrain, workspace.Vegetation, workspace.Roads}

					Params.FilterType = Enum.RaycastFilterType.Include

					local OriginPosition = Tool.ToolModel.Main.Position

					local RaycastResult = workspace:Raycast(OriginPosition, HitInfo.HitPoint - OriginPosition, Params)
					
					if RaycastResult and RaycastResult.Instance.Name ~= "GunIgnore" then
						return
					end
				end
				
				GunModule.HitFunctions[HitType](HitInfo.HitPart, Player, Tool, HitInfo.Direction, HitInfo.HitOffset, HitInfo.Normal)
			end
			
			Events.ProjectileFired:Fire(Player.Character, HitInfo.HitPoint)
		end

		

		for _, OtherPlayer in pairs(game.Players:GetPlayers()) do
			if OtherPlayer ~= Player then
				Events.GunInteraction:FireClient(OtherPlayer, Tool, "Fire", HitInfos)
			end
		end
	end
end

function GunModule:SimulateGunFire()
	
end

return GunModule
