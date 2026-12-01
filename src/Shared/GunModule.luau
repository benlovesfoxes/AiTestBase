local GunModule = {}

local ItemList = require(game.ReplicatedStorage.ItemList)

local SharedVehicleModule = require(game.ReplicatedStorage.SharedVehicleModule)

local CollectionService = game:GetService("CollectionService")

local GeneralFunctions = require(game.ReplicatedStorage.GeneralFunctions)

local TweenService = game:GetService("TweenService")

local AnimationHandler = require(game.ReplicatedStorage.AnimationHandler)

local Debris = game:GetService("Debris")

local Events = game.ReplicatedStorage.Events

function GunModule:ReloadGun(Player, Tool)
	
	local IsActualPlayer = type(Player) == "userdata"
	
	local Humanoid = Player.Character.Humanoid
	
	local Tool = Player.Character:FindFirstChildOfClass("Tool")

	if not Tool then
		return
	end

	local ItemInfo = ItemList[Tool.Name]

	if ItemInfo.DataType ~= "Ranged" then
		return
	end
	
	Tool.Handle.ClipOut:Play()
	
	if not IsActualPlayer then
		AnimationHandler:Play(ItemInfo.AnimationList.Unload, Humanoid, Tool.Handle.ClipOut.TimeLength)
	end
	

	wait(Tool.Handle.ClipOut.TimeLength)

	Tool.Handle.ClipIn:Play()
	
	if not IsActualPlayer then
		AnimationHandler:Play(ItemInfo.AnimationList.Load, Humanoid, Tool.Handle.ClipIn.TimeLength)
	end

	wait(Tool.Handle.ClipIn.TimeLength)

	Tool.InfoFolder.Ammo.Value = ItemList[Tool.Name].TypeProperties.MaxAmmo
end

local TrailFadeOutTime = 0.4

local Relationships = require(game.ReplicatedStorage.Relationships)

GunModule.BulletHoleMaterials = {
	Default = {
		SmokeParticleAmount = 2,
		
		SparkParticleAmount = 20,
	},
	SmallGlass = {
		SmokeParticleAmount = 1,

		SparkParticleAmount = 10,
	},
	Armor = {
		SmokeParticleAmount = 2,

		SparkParticleAmount = 20,
		
		DontWeld = true,
	},
	Flesh = {
		SmokeParticleAmount = 0,

		SparkParticleAmount = 20,
		
		DontWeld = true,
	},
	Metal = {
		SmokeParticleAmount = 0,

		SparkParticleAmount = 35,
		
		CustomSoundIds = {
			7842407959,
			7842412427,
			7842409616,
			7842407284,
		},
	},
	Wood = {
		SmokeParticleAmount = 0,

		SparkParticleAmount = 25,
	},
	Plastic = {
		SmokeParticleAmount = 2,

		SparkParticleAmount = 0,
		
		ApplyPartColor = true,
	},
	SmoothPlastic = {
		SmokeParticleAmount = 2,

		SparkParticleAmount = 0,

		ApplyPartColor = true,
	},
}

GunModule.ClientHitFunctions = {
	Player = function(HitInfo, Shooter)
		
		local Character = GeneralFunctions:GetCharacterFromPart(HitInfo.HitPart)
		
		if Relationships:GetRelationship(Shooter.Character.Properties.Team.Value, Character.Properties.Team.Value) == "Like" then
			return
		end
		
		if HitInfo.HitPart.Name == "Armor" then
			GunModule:CreateBulletHole(HitInfo.HitPart, HitInfo.HitOffset, HitInfo.Normal, "Armor")
		else
			GunModule:CreateBulletHole(HitInfo.HitPart, HitInfo.HitOffset, HitInfo.Normal, "Flesh")
		end
	end,
	NPC = function(HitInfo, Shooter)

		local Character = GeneralFunctions:GetNPCFromPart(HitInfo.HitPart)

		if Relationships:GetRelationship(Shooter.Character.Properties.Team.Value, Character.Properties.Team.Value) == "Like" then
			return
		end

		if HitInfo.HitPart.Name == "Armor" then
			GunModule:CreateBulletHole(HitInfo.HitPart, HitInfo.HitOffset, HitInfo.Normal, "Armor")
		else
			GunModule:CreateBulletHole(HitInfo.HitPart, HitInfo.HitOffset, HitInfo.Normal, "Flesh")
		end
	end,
	Vehicle = function(HitInfo, Shooter)
		GunModule:CreateBulletHole(HitInfo.HitPart, HitInfo.HitOffset, HitInfo.Normal, "Metal")
	end,
	Window = function()
		
	end,
	VehicleWindow = function()

	end,
	VehicleTire = function()
		
	end,
	VehicleLight = function(HitInfo, Shooter)
		
		local Vehicle = GeneralFunctions:GetVehicleFromObject(HitInfo.HitPart)
		
		Events.DisableLightSegment:Fire(Vehicle, HitInfo.HitPart.Parent.Parent)
		
		GunModule:CreateBulletHole(HitInfo.HitPart, HitInfo.HitOffset, HitInfo.Normal, "SmallGlass")
	end,
}

function GunModule:ProcessClientHitInfo(HitInfo, Shooter)
	if HitInfo.HitPart then
		if HitInfo.HitType and GunModule.ClientHitFunctions[HitInfo.HitType] then
			GunModule.ClientHitFunctions[HitInfo.HitType](HitInfo, Shooter)
		else
			GunModule:CreateBulletHole(HitInfo.HitPart, HitInfo.HitOffset, HitInfo.Normal, HitInfo.HitPart.Material.Name)
		end
	end
end


function GunModule:CreateBulletHole(HitPart, Offset, Surface, MaterialName)

	if not HitPart then
		return
	end

	MaterialName = GunModule.BulletHoleMaterials[MaterialName] ~= nil and MaterialName or "Default"

	local MaterialInfo = GunModule.BulletHoleMaterials[MaterialName]

	local Position = HitPart.Position - Offset

	local BulletHoleAttachment = script.Assets.BulletHoles[MaterialName]:Clone()
	
	BulletHoleAttachment.Name = "BulletHoleAttachment"
	
	Debris:AddItem(BulletHoleAttachment, 60)
	
	if MaterialInfo.ApplyPartColor then
		BulletHoleAttachment.HoleTexture.Color = ColorSequence.new(HitPart.Color)
	end
	
	local CustomSoundIds = MaterialInfo.CustomSoundIds
	
	if CustomSoundIds then
		BulletHoleAttachment.HitSound.SoundId = "rbxassetid://"..CustomSoundIds[math.random(1, #CustomSoundIds)]
	end
	
	BulletHoleAttachment.Parent = HitPart

	BulletHoleAttachment.WorldCFrame = CFrame.lookAt(Position, Surface + Position)
	
	BulletHoleAttachment.Spark:Emit(MaterialInfo.SparkParticleAmount)

	BulletHoleAttachment.Smoke:Emit(MaterialInfo.SmokeParticleAmount)
	
	BulletHoleAttachment.HoleTexture:Emit(1)

	BulletHoleAttachment.HitSound:Play()
end

function GetDataFromMaterial(_Instance,Material)
	local Data=script.Assets.BulletHoles[Material]
	if Data then
		local wo=Data:GetChildren()
		for i=1,#wo do
			local cl=wo[i]:Clone()
			
			cl.Parent=_Instance
		end
	end
end

function Attachment(Parent,CFrame_)
	local At=Instance.new("Attachment")
	At.WorldCFrame=CFrame_
	At.Parent=Parent
		return At
end

function GunModule:CreateArmorHole(HitPart, Offset, Surface)
	if not HitPart then
		return
	end

	local ActualMaterial = HitPart:GetAttribute("ActualMaterial") or "Stone"

	local BulletHole = script.Assets.ArmorHole:Clone()

	local Position = HitPart.Position - Offset

	local Weld = Instance.new("WeldConstraint")

	Weld.Part0 = HitPart

	Weld.Part1 = BulletHole

	Weld.Parent = BulletHole

	BulletHole.CFrame = CFrame.lookAt(Position, Surface + Position)

	BulletHole.Parent = HitPart.Parent

	BulletHole.Spark:Emit(20)

	BulletHole.Smoke:Emit(2)

	BulletHole.HitSound:Play()

	--CollectionService:AddTag(BulletHole, "GunIgnore")

	Debris:AddItem(BulletHole, 60)
end

function GunModule:CreateBulletWound(HitPart, Offset, Surface)

	if not HitPart then
		return
	end

	local ActualMaterial = HitPart:GetAttribute("ActualMaterial") or "Stone"

	local BulletHole = script.Assets.BulletWound:Clone()
	
	local Position = HitPart.Position - Offset
	
	local Weld = Instance.new("WeldConstraint")
	
	Weld.Part0 = HitPart

	Weld.Part1 = BulletHole

	Weld.Parent = BulletHole

	BulletHole.CFrame = CFrame.lookAt(Position, Surface + Position)
	
	BulletHole.Parent = HitPart.Parent

	BulletHole.Blood:Emit(20)
	
	--CollectionService:AddTag(BulletHole, "GunIgnore")

	Debris:AddItem(BulletHole, 60)
end

function GunModule:CreateRandomAnglesValue(Maximum)
	return CFrame.Angles(math.rad(math.random(Maximum * -100, Maximum * 100) / 100),math.rad(math.random(Maximum * -100, Maximum * 100) / 100), math.rad(math.random(Maximum * -100, Maximum * 100) / 100))
end

local BulletFlybyIds = {
	"rbxassetid://418106902",
	"rbxassetid://418106849",
	"rbxassetid://418106803",
	"rbxassetid://418106930",
	"rbxassetid://418106960",
}

function GunModule:PlayFlybySound(Position0, Position1)


	if not game.Players.LocalPlayer.Character or not game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
		return
	end

	local PrimaryPartPosition = game.Players.LocalPlayer.Character.PrimaryPart.Position

	local CameraPosition = workspace.CurrentCamera.CFrame.Position

	local ClosestPoint = GeneralFunctions:ClosestPointOnSegment(CameraPosition, Position0, Position1)

	local DistanceTrailCamera = (ClosestPoint - CameraPosition).Magnitude

	if DistanceTrailCamera > 15 then
		return
	end

	local SoundClone = script.BulletFlyby:Clone()

	SoundClone.SoundId = BulletFlybyIds[math.random(1, #BulletFlybyIds)]

	SoundClone.Parent = workspace.TemporaryIgnore

	--local function GRCOS()

	--	local Max = math.ceil((1 - DistanceTrailCamera / 15) * 10)



	--	return math.random(-Max, Max) / 10
	--end

	--local CameraOffset = Vector3.new(GRCOS(), GRCOS(), GRCOS())

	--TweenService:Create(Humanoid, TweenInfo.new(0.1, Enum.EasingStyle.Bounce, Enum.EasingDirection.InOut), {CameraOffset = CameraOffset}):Play()

	--delay(0.1, function()
	--	TweenService:Create(Humanoid, TweenInfo.new(0.05, Enum.EasingStyle.Bounce, Enum.EasingDirection.InOut), {CameraOffset = Vector3.new(0,0,0)}):Play()
	--end)

	SoundClone.Volume = 0.1 - (DistanceTrailCamera / 15) * 0.1

	SoundClone:Play()

	Debris:AddItem(SoundClone, 1)
end

function GunModule:CalculateFire(Player, Tool, ItemInfo, OriginPosition, Direction)
	
	local IsActualPlayer = type(Player) == "userdata"
	
	local HitInfos = {}
	
	local Params = RaycastParams.new()

	Params.FilterType = Enum.RaycastFilterType.Exclude

	local IgnoreTable = CollectionService:GetTagged("GunIgnore")
	
	local Vehicle = SharedVehicleModule:GetVehicleFromObject(Player.Character.Humanoid.SeatPart)
	
	if Vehicle then
		table.insert(IgnoreTable, Vehicle)
		
		for _, Occupant in pairs(SharedVehicleModule:GetOccupants(Vehicle)) do
			table.insert(IgnoreTable, Occupant)
		end
	else
		table.insert(IgnoreTable, Player.Character)
	end

	for ProjectileIndex = 1, ItemInfo.TypeProperties.Projectiles do
		local NewDirection = GunModule:CreateRandomAnglesValue(ItemInfo.TypeProperties.Accuracy.Min):VectorToWorldSpace(Direction)

		Params.FilterDescendantsInstances = IgnoreTable

		local RaycastResult = workspace:Raycast(OriginPosition, NewDirection * ItemInfo.TypeProperties.Range.MaxRange, Params)

		local HitPoint = RaycastResult ~= nil and RaycastResult.Position or Tool.ToolModel.Main.Position + NewDirection * ItemInfo.TypeProperties.Range.MaxRange

		local HitType

		local Normal = RaycastResult and RaycastResult.Normal or nil

		local HitOffset = RaycastResult and RaycastResult.Instance.Position - HitPoint or nil

		if RaycastResult then
			HitType = GeneralFunctions:GetHitTypeFromPart(RaycastResult.Instance)
		end

		HitInfos[ProjectileIndex] = {HitPoint = HitPoint, HitOffset = HitOffset, Direction = NewDirection, HitType = HitType, HitPart = RaycastResult and RaycastResult.Instance or nil, Normal = Normal}
	end
	
	return HitInfos
end

function GunModule:CreateBulletTrail(Tool, Point1)
	
	local RangeInfo = ItemList[Tool.Name].TypeProperties.Range
	
	local Point0 = Tool.ToolModel.Main.Position
	
	local Distance = (Point0 - Point1).Magnitude
	
	local RangeEffectMultiplier
	
	local Attachment1 = Instance.new("Attachment")

	Attachment1.Parent = workspace.Terrain

	Attachment1.WorldPosition = Point1

	local Attachment0 = Instance.new("Attachment")

	Attachment0.Parent = workspace.Terrain

	Attachment0.WorldCFrame = CFrame.lookAt(Point0, Point1)
	
	local BulletEmitter = script.Assets.BulletEmitter:Clone()
	
	BulletEmitter.Parent = Attachment0

	local Trail = script.Assets.BulletTrail:Clone()
	
	Trail.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.4),
		NumberSequenceKeypoint.new(math.clamp(RangeInfo.FullDamageRange / Distance, 0, 1), 0.4),
		NumberSequenceKeypoint.new(1, 1),
	})

	Trail.Attachment0 = Attachment0

	Trail.Attachment1 = Attachment1

	Trail.Parent = workspace.Terrain
	
	local EmitterLifeTime = Distance / BulletEmitter.Speed.Max
	
	BulletEmitter.Lifetime = NumberRange.new(EmitterLifeTime)
	
	BulletEmitter.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0),
		NumberSequenceKeypoint.new(math.clamp(RangeInfo.FullDamageRange / Distance, 0, 1), 0),
		NumberSequenceKeypoint.new(1, 1),
	})
	
	BulletEmitter:Emit(1)

	Debris:AddItem(Trail, math.clamp(EmitterLifeTime, TrailFadeOutTime, math.huge))

	Debris:AddItem(Attachment0, TrailFadeOutTime)
	Debris:AddItem(Attachment1, TrailFadeOutTime)

	local TrailTween = TweenService:Create(Trail, TweenInfo.new(TrailFadeOutTime), {Width0 = 0, Width1 = 0})

	TrailTween:Play()
end

return GunModule
