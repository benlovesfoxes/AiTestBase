local TweenService = game:GetService("TweenService")

local SoundHandler = require(game.SoundService.SoundHandler)

local Debris = game:GetService("Debris")

local function CloneSound(Sound)
	local Clone = Sound:Clone()
	
	Clone.Parent = Sound.Parent
	
	return Clone
end

local function PlaySound(Sound)
	
	local Clone = Sound:Clone()
	
	Clone.PlaybackSpeed = Sound.PlaybackSpeed * math.random(95, 105) / 100

	Clone.Parent = Sound.Parent
	
	--Clone.Volume = Clone.Volume - ((Sound.Parent.Position - workspace.CurrentCamera.CFrame.Position).Magnitude / Clone.RollOffMaxDistance) * Clone.Volume
	
	SoundHandler:ApplyDistantEffects(Clone)
	
	Clone:Play()

	Debris:AddItem(Clone, Sound.TimeLength / Clone.PlaybackSpeed + 1.5)
end

local GunFunctions = {
	WeldTool = function(Tool)
		
		local WeldFolder = Instance.new("Folder")
		
		WeldFolder.Name = "WeldFolder"
		
		WeldFolder.Parent = Tool.ToolModel.MainPart
		
		local MotorFolder = Instance.new("Folder")

		MotorFolder.Name = "MotorFolder"

		MotorFolder.Parent = Tool.ToolModel.MainPart
		
		local function WeldToMainPart(Part, OptionalPart)
			local Weld = Instance.new("WeldConstraint")
			
			Weld.Part0 = OptionalPart or Part.Parent.MainPart
			
			Weld.Part1 = Part
			
			Weld.Parent = WeldFolder
			
			Part.Anchored = false
		end
		
		WeldToMainPart(Tool.ToolModel.MainPart, Tool.Handle)
		
		local function GraduallyWeld(Model)
			for _, Object in pairs(Model:GetChildren()) do
				if Object:IsA("BasePart") then
					WeldToMainPart(Object)
				elseif Object:IsA("Model") then
					GraduallyWeld(Object)
				end
			end
		end
		
		GraduallyWeld(Tool.ToolModel)
		
		for _, Model in pairs(Tool.ToolModel:GetChildren()) do
			if Model:IsA("Model") then
				local Motor = Instance.new("Motor6D")
				
				
				Motor.C0 = Tool.ToolModel.MainPart.CFrame:Inverse() * Model.MainPart.CFrame
				
				Motor.Part0 = Tool.ToolModel.MainPart
				
				Motor.Part1 = Model.MainPart
				
				Motor.Name = Model.Name
				
				Motor.Parent = MotorFolder
			end
		end
		
		
	end,
	MoveGunPart = function(Tool, PartName, ToTarget, Time)
		
		
		
		if not Tool or Tool.Parent == nil then
			return
		end
		
		local ToolModel = Tool.ToolModel
		
		local MainPart = ToolModel.MainPart
		
		local Motor = MainPart.MotorFolder:FindFirstChild(PartName)
		
		if not Motor then
			return
		end
		
		local TargetAttachment = MainPart[PartName .. (ToTarget and "Target" or "Start")]
		
		local Tween = TweenService:Create(Motor, TweenInfo.new(Time, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), { C0 = MainPart.CFrame:Inverse() * TargetAttachment.WorldCFrame})

		Tween:Play()
	end,
	CreateBulletCasing = function(Tool, CasingModelName)
		
		if Tool.Parent == nil then
			return
		end

		local Casing = script.Casings[CasingModelName]:Clone()

		Debris:AddItem(Casing, 4)

		local ToolModel = Tool.ToolModel

		Casing.CFrame = ToolModel.CasingPosition.CFrame

		Casing.Parent = workspace.TemporaryIgnore

		Casing.Transparency = 0

		Casing.CanCollide = true

		Casing.Velocity = ToolModel.CasingEjectDirection.Velocity + ToolModel.CasingEjectDirection.CFrame.LookVector * math.random(30, 40)
		local RandomNumber = math.random(-40, 40)
		Casing.RotVelocity = Vector3.new(RandomNumber, RandomNumber, RandomNumber)
		
		local Connection
		

		Connection = Casing.Touched:Connect(function(Touching)
			
			if not Touching:IsDescendantOf(game.Players.LocalPlayer.Character) then
				
				Casing.CasingHitSound:Play()
				Connection:Disconnect()
				Connection = nil
			end
		end)

		delay(3, function()

			local Tween = TweenService:Create(Casing:WaitForChild("Mesh"), TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {Scale = Vector3.new(0,0,0)})

			Tween:Play()
		end)
	end,
	PlaySound = function(Sound)
		PlaySound(Sound)
	end,
	PlayFireSound = function(Tool)
		
		local FireSound = CloneSound(Tool.Handle.Shot)
		
		local SourceDistance = (workspace.CurrentCamera.CFrame.Position - Tool.Handle.Position).Magnitude
		
		local DistanceFactor = math.clamp((SourceDistance - FireSound.RollOffMinDistance) / (500 - FireSound.RollOffMinDistance), 0, 1)
		
		for _, EffectObject in pairs(FireSound.SoundGroup:GetChildren()) do
			for Property, ValuesTable in pairs(SoundHandler.DistantEffectGroups[FireSound.SoundGroup.Name][EffectObject.Name]) do
				EffectObject[Property] = ValuesTable.Near + (ValuesTable.Far - ValuesTable.Near) * DistanceFactor
			end
		end
		
		if DistanceFactor > 0 then
			
			local DistantSound = CloneSound(Tool.Handle.Distant)
			
			DistantSound.Volume = DistantSound.Volume * DistanceFactor
			
			DistantSound:Play()
			
			Debris:AddItem(DistantSound, DistantSound.TimeLength / DistantSound.PlaybackSpeed + 1.5)
		end
		
		FireSound:Play()
		
		Debris:AddItem(FireSound, FireSound.TimeLength / FireSound.PlaybackSpeed + 1.5)
	end,
	MuzzleFlash = function(Tool)

		if (Tool.Handle.Position - workspace.Camera.CFrame.Position).Magnitude > 100 then
			return
		end

		spawn(function()

			if not Tool or Tool.Parent == nil then
				return
			end

			local Main = Tool.ToolModel.Main

			Main.Smoke:Emit(1)
			
			local UseBeam = math.abs(workspace.CurrentCamera.CFrame.LookVector:Dot(Main.CFrame.LookVector)) < 0.85
			
			local InstanceToAffect = UseBeam and Main.MuzzleBeam or Main.MuzzleFlash
			
			local TweenInProperties = UseBeam and {Width0 = 1.8, Width1 = 1.8,} or {Size = UDim2.new(2.5, 0, 2.5 ,0)}
			
			local TweenOutProperties = UseBeam and {Width0 = 0, Width1 = 0,} or {Size = UDim2.new(0, 0, 0 ,0)}

			local TweenIn = TweenService:Create(InstanceToAffect, TweenInfo.new(0.05, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), TweenInProperties)

			local TweenOut = TweenService:Create(InstanceToAffect, TweenInfo.new(0.04, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), TweenOutProperties)
			Main.Spark:Emit(6)

			Main.MuzzleLight.Enabled = true

			TweenIn:Play()

			wait(0.05)

			TweenOut:Play()

			Main.MuzzleLight.Enabled = false
		end)
	end,
}

return GunFunctions
