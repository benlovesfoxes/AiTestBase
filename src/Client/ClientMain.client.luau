local LocalVehicleClass = require(game.ReplicatedStorage.LocalVehicleClass)

local CollectionService = game:GetService("CollectionService")

local ContextActionService = game:GetService("ContextActionService")

local GeneralFunctions = require(game.ReplicatedStorage.GeneralFunctions)

local ExplosionHandler = require(game.ReplicatedStorage.ExplosionHandler)

local NotificationHandler = require(game.ReplicatedStorage.NotificationHandler)

local CharacterMotorHandler = require(game.ReplicatedStorage.CharacterMotorHandler)

local ReplicationValues = require(game.ReplicatedStorage.ReplicationValues)

local UserInputService = game:GetService("UserInputService")

local PedModels = require(game.ReplicatedStorage.PedModels)

local DoorHandler = require(game.ReplicatedStorage.DoorHandler)

--UserInputService.MouseIconEnabled = false

local SharedVehicleModule = require(game.ReplicatedStorage.SharedVehicleModule)

local Events = game.ReplicatedStorage.Events

local ItemList = require(game.ReplicatedStorage.ItemList)

local AnimationHandler = require(game.ReplicatedStorage.AnimationHandler)

local AnimationExtras = require(game.ReplicatedStorage.AnimationExtras)

local GunModule = require(game.ReplicatedStorage.GunModule)

local GunFunctions = require(game.ReplicatedStorage.GunFunctions)

local RagdollHandler = game.ReplicatedStorage:WaitForChild("RagdollProcesser")

local TweenService = game:GetService("TweenService")

local Player = game.Players.LocalPlayer

local Mouse = Player:GetMouse()

require(RagdollHandler)

local function BlinkEyes(Character)
	
	local Eyes = Character.Head.Eyes
	
	local EyesBlink = Character.Head.EyesBlink
	
	local function Toggle(IsOpen)
		Eyes.Transparency = IsOpen and 0 or 1
		
		EyesBlink.Transparency = IsOpen and 1 or 0
	end
	
	Toggle(false)
	
	delay(0.2, function()
		Toggle(true)
	end)
end

function InitiateNPCAnimations(NPC)
	task.spawn(function()
		local NPCHumanoid = NPC:WaitForChild("Humanoid")

		AnimationHandler:LoadHumanoid(NPCHumanoid)

		local RunningConnection = NPCHumanoid.Running:Connect(function(RunningSpeed)

			if Player.Character and (NPC.PrimaryPart.Position - workspace.CurrentCamera.CFrame.Position).Magnitude < 400 then
				local HumanoidInfo = AnimationHandler.Humanoids[NPCHumanoid]
				
				if NPCHumanoid.Sit then
					RunningSpeed = 0
				end

				AnimationHandler:UpdateMovementAnimations(NPCHumanoid, RunningSpeed, HumanoidInfo.IsCrouching, HumanoidInfo.IsAiming)
			end
		end)

		while NPC.Parent == workspace.NPCs and NPCHumanoid.Health > 0 do
			pcall(function()
				BlinkEyes(NPC)
			end)

			wait(math.random(40, 60) / 10)
		end

		RunningConnection:Disconnect()
	end)
end

Events.AnimatorInteract.OnClientEvent:Connect(function(Function, ...)
	AnimationHandler[Function](nil, ...)
end)

workspace.NPCs.ChildAdded:Connect(function(NPC)
	
	InitiateNPCAnimations(NPC)
end)

for _, NPC in pairs(workspace.NPCs:GetChildren()) do
	InitiateNPCAnimations(NPC)
end

Events.SendNotification.OnClientEvent:Connect(function(...)
	NotificationHandler:SendNotification(Player, ...)
end)

game.ReplicatedStorage.Daytime.Changed:Connect(function()
	local Daytime = game.ReplicatedStorage.Daytime.Value
	
	game.Lighting.ClockTime = 24 * (Daytime / 1440)
end)

ReplicationValues.PlayerValues[Player] = GeneralFunctions:CopyDictionary(ReplicationValues.Values)

Events.VisualizeExplosion.OnClientEvent:Connect(function(...)
	ExplosionHandler:VisualizeExplosion(...)
end)

Events.GunInteraction.OnClientEvent:Connect(function(Tool, Command, HitInfos)
	if Command == "Fire" then
		if not Tool or Tool.Parent == nil then
			return
		end

		local ShooterCharacter = Tool.Parent

		local Shooter = game.Players:GetPlayerFromCharacter(ShooterCharacter)
		
		local ItemInfo = ItemList[Tool.Name]

		spawn(function()
			ItemInfo.InteractionFunctions.Fire(Tool)
		end)

		if not Shooter and ShooterCharacter:FindFirstChild("Humanoid") then
			AnimationHandler:Play(AnimationExtras:GetGunAnim(ShooterCharacter, Tool.Name, "Fire"), ShooterCharacter.Humanoid)
		end

		for Index, HitInfo in pairs(HitInfos) do
			GunModule:CreateBulletTrail(Tool, HitInfo.HitPoint)
			
			GunModule:PlayFlybySound(Tool.ToolModel.Main.Position, HitInfo.HitPoint)

			GunModule:ProcessClientHitInfo(HitInfo, {Character = ShooterCharacter})
		end
	elseif Command == "OnReloaded" then
		
		if Tool == _G.ReloadingTool then
			_G.ReloadingTool = nil
		end
		
		if Tool.Parent == Player.Character then
			_G.RefreshAmmoUI(Tool)
		end
		
		GunFunctions.MoveGunPart(Tool, "Bolt", false, 0.05)
	elseif Command == "HitMarker" then
		Events.InterfaceInteract:Fire("ApplyDamageLabel", HitInfos)
	end
end)

Events.UpdateStreamingPositions.OnClientEvent:Connect(function(StreamingPositions)
	for _, VehicleInfo in pairs(StreamingPositions.Vehicles) do
		
		local AnticipatedParent = (workspace.CurrentCamera.CFrame.Position - VehicleInfo.Position).Magnitude > 500 and game.ReplicatedStorage.StreamingModels or workspace.Vehicles
		
		if AnticipatedParent ~= VehicleInfo.Model.Parent then
			VehicleInfo.Model.Parent = AnticipatedParent
			VehicleInfo.Model.PrimaryPart.TiresOnRoad.Volume = 0
			VehicleInfo.Model:PivotTo(CFrame.new(VehicleInfo.Position))
		end
	end
	
	for _, PedInfo in pairs(StreamingPositions.Peds) do
		
		local IsStreamingIn = (workspace.CurrentCamera.CFrame.Position - PedInfo.Position).Magnitude < 500 
		
		if not IsStreamingIn and PedInfo.Model.Humanoid.SeatPart then
			PedInfo.Model.PrimaryPart.CFrame = CFrame.new(0,0,0)
		end
		--PedInfo.Model.Parent = IsStreamingIn and workspace.NPCs or game.ReplicatedStorage.StreamingModels
		
		--if IsStreamingIn and PedInfo.SeatPart and not PedInfo.Model.Humanoid.SeatPart then
			
			
			
		--	PedInfo.SeatPart:Sit(PedInfo.Model.Humanoid)
		--end
	end
end)

Events.SetVehicleLightsEnabled.Event:Connect(function(Vehicle, GroupName, IsEnabled)
	local VehicleInstance = LocalVehicleClass.GetLocalVehicleClass(Vehicle)
	
	if not VehicleInstance then
		return
	end
	
	if VehicleInstance.LightValues[GroupName].Enabled == IsEnabled then
		return
	end
	
	local PlayerIsController = Player.Character.Humanoid.SeatPart == Vehicle.Seats.Seat1
	
	if PlayerIsController then
		
		if VehicleInstance.LightValues[GroupName].Debounce then
			return
		end
		
		Events.VehicleInteraction:FireServer("ToggleLightGroup", GroupName, IsEnabled)
	end
	
	VehicleInstance:SetLightGroupEnabledByPattern(GroupName, IsEnabled)
end)

Events.UpdateReplicationValues.OnClientEvent:Connect(function(PlayerValues)
	for OtherPlayerName, Values in pairs(PlayerValues) do	
		if Player.Name ~= OtherPlayerName then
			ReplicationValues.PlayerValues[game.Players[OtherPlayerName]] = Values
		end
	end
end)

task.spawn(function()
	while true do
		task.wait(0.1)

		Events.UpdateReplicationValues:FireServer(ReplicationValues.PlayerValues[Player])
	end
end)

game.Players.PlayerRemoving:Connect(function(OtherPlayer)
	ReplicationValues.PlayerValues[OtherPlayer] = nil
end)

Events.VehicleInteraction.OnClientEvent:Connect(function(Command, ...)
	
	if Command == "ToggleLightGroup" then
		
		local Vehicle, GroupName, IsEnabled = ...
		
		local VehicleInstance = LocalVehicleClass.GetLocalVehicleClass(Vehicle)

		if not VehicleInstance then
			return
		end
		
		VehicleInstance:SetLightGroupEnabledByPattern(GroupName, IsEnabled)
	elseif Command == "ToggleSiren" then
		local Vehicle, IsEnabled = ...

		local VehicleInstance = LocalVehicleClass.GetLocalVehicleClass(Vehicle)

		if not VehicleInstance then
			return
		end

		VehicleInstance:SetLightGroupEnabledByPattern("Siren", IsEnabled)
		
		Vehicle.PrimaryPart.SirenMain.Playing = IsEnabled
	elseif Command == "ToggleHorn" then
		
		local Vehicle, IsEnabled = ...
		
		Vehicle.PrimaryPart.Horn.Playing = IsEnabled
	elseif Command == "OnVehicleRepaired" then
		
		local Vehicle = ...
		
		local VehicleInstance = LocalVehicleClass.GetLocalVehicleClass(Vehicle)
		
		if not VehicleInstance then
			return
		end
		
		VehicleInstance:FixAllLightSegments()
		
		VehicleInstance:RemoveBulletHoles()
	elseif Command == "OnVehicleExploded" then
		local Vehicle = ...

		local VehicleInstance = LocalVehicleClass.GetLocalVehicleClass(Vehicle)
		
		if not VehicleInstance then
			return
		end
		
		VehicleInstance:BreakAllLightSegments()
	
	elseif Command == "ToggleSirenSound" then
		
		local Vehicle, IsEnabled = ...
		
		if IsEnabled then
			Vehicle.PrimaryPart.SirenMain:Play()
		else
			Vehicle.PrimaryPart.SirenMain:Stop()
		end
	elseif Command == "SetVehicleIKControls" then
		local Character, Vehicle = ...
		
		SharedVehicleModule:SetVehicleIKControls(Character, Vehicle)
	elseif Command == "OnVehicleLocked" then
		local Vehicle, IsLocked = ...
		
		local VehicleInstance = LocalVehicleClass.GetLocalVehicleClass(Vehicle)

		if not VehicleInstance then
			return
		end
		
		VehicleInstance:SetLightGroupEnabledByPattern("Lock", true)
		
		Vehicle.PrimaryPart.CarLock:Play()
	elseif Command == "SoundAlarm" then
		
		local Vehicle = ...

		local VehicleInstance = LocalVehicleClass.GetLocalVehicleClass(Vehicle)

		if not VehicleInstance then
			return
		end
		
		VehicleInstance:SoundAlarm()
	elseif Command == "PlayHornPattern" then
		local Vehicle, Pattern = ...
		
		if not Vehicle or not Vehicle.PrimaryPart then
			return
		end
		
		local HornSound = Vehicle.PrimaryPart.Horn
		
		for _, Value in pairs(Pattern) do
			if Value == "P" then
				HornSound.Playing = true
			elseif Value == "S" then
				HornSound.Playing = false
			else
				task.wait(Value)
			end
		end
	end
end)

local VehicleList = require(game.ReplicatedStorage.VehicleList)

local SteeringWheelTweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)

function InitiateOtherCharacter(OtherCharacter)

	local Humanoid = OtherCharacter:WaitForChild("Humanoid")

	local function OnSeatPartChanged(SeatPart)
		local Vehicle = SharedVehicleModule:GetVehicleFromObject(SeatPart)

		if Vehicle then
			SharedVehicleModule:SetVehicleIKControls(OtherCharacter, Vehicle)
		else
			SharedVehicleModule:SetVehicleIKControls(OtherCharacter, nil)
		end
	end

	OtherCharacter.Humanoid:GetPropertyChangedSignal("SeatPart"):Connect(function()
		OnSeatPartChanged(Humanoid.SeatPart)
	end)

	OnSeatPartChanged(Humanoid.SeatPart)
end

game.Players.PlayerAdded:Connect(function(OtherPlayer)
	OtherPlayer.CharacterAdded:Connect(InitiateOtherCharacter)
end)

for _, OtherPlayer in pairs(game.Players:GetPlayers()) do
	if OtherPlayer.Character then
		InitiateOtherCharacter(OtherPlayer.Character)
	end
	
	OtherPlayer.CharacterAdded:Connect(InitiateOtherCharacter)
end

workspace.NPCs.ChildAdded:Connect(function(NPC)
	InitiateOtherCharacter(NPC)
end)

for _, NPC in pairs(workspace.NPCs:GetChildren()) do
	InitiateOtherCharacter(NPC)
end

spawn(function()
	while true do
		task.wait(0.05)
		
		for _, OtherCharacter in pairs(CollectionService:GetTagged("Character")) do
			if OtherCharacter ~= Player.Character then
				local Success, Error = pcall(function()

					local SeatPart = OtherCharacter.Humanoid.SeatPart
					
					local IsAiming = OtherCharacter.Properties.IsAiming.Value

					CharacterMotorHandler:SetCharacterLookDirection(OtherCharacter, OtherCharacter.Properties.MousePosition.Value, IsAiming, SeatPart ~= nil and 1 or 3 , IsAiming and SeatPart == nil, 0.2)
					
					
					
				end)

				if Error then
					warn(Error)
				end
			end
		end

		for _, NPC in pairs(workspace.NPCs:GetChildren()) do

			local Success, Error = pcall(function()
				
				
				
				local CurrentTarget = NPC.Properties.CurrentTarget.Value
				
				local LookPosition = nil
				
				local IsAiming = NPC.Properties.IsAiming.Value
				
				if CurrentTarget and CurrentTarget.Parent ~= nil then
					LookPosition = CurrentTarget.Head.Position
				end
				
				local SeatPart = NPC.Humanoid.SeatPart
				
				CharacterMotorHandler:SetCharacterLookDirection(NPC, LookPosition, IsAiming, SeatPart ~= nil and 1 or 3 , CurrentTarget ~= nil and SeatPart == nil, 0.2)
				
				--local HeightAngle = 0

				--local HeightDifference = 0

				--local CurrentTarget = NPC.Properties.CurrentTarget.Value

				--if CurrentTarget and CurrentTarget.Parent ~= nil then
				--	local TargetCFrame = CurrentTarget.Head.CFrame

				--	local NPCCFrame = NPC.Head.CFrame

				--	HeightDifference = TargetCFrame.Y - NPCCFrame.Y

				--	local Distance = (TargetCFrame.Position -  NPCCFrame.Position).Magnitude

				--	HeightAngle = math.asin(HeightDifference / Distance)
				--end




				--local AimingMulti = NPC.Properties.IsAiming.Value == true and 1 or 0

				--local function TweenMotorToAngle(Motor, Multi)
				--	TweenService:Create(Motor, TweenInfo.new(0.4), {C0 = CFrame.new(Motor.C0.Position) * CFrame.Angles(HeightAngle * Multi * AimingMulti,0,0)}):Play()
				--end



				--TweenMotorToAngle(NPC.LeftUpperArm.LeftShoulder, 0.6)
				--TweenMotorToAngle(NPC.RightUpperArm.RightShoulder, 0.6)
				--TweenMotorToAngle(NPC.UpperTorso.Waist, 0.4)
				--TweenMotorToAngle(NPC.Head.Neck, 0.4)
			end)

			if Error then
				warn(Error)
			end
		end
	end
end)

task.spawn(function()
	while true do
		task.wait()
		
		for _, Vehicle in pairs(workspace.Vehicles:GetChildren()) do
			
			local Body = Vehicle:WaitForChild("Body")
			
			local TiresOnRoadSound = Vehicle.PrimaryPart.TiresOnRoad
			
			if (Vehicle.PrimaryPart.Position - workspace.CurrentCamera.CFrame.Position).Magnitude < TiresOnRoadSound.RollOffMaxDistance then
				local TiresOnRoadSound = Vehicle.PrimaryPart.TiresOnRoad

				local VehicleVelocity = Vehicle.PrimaryPart.Velocity.Magnitude

				local EmitterRate = VehicleVelocity < 5 and 4 or 0

				if _G.CurrentVehicle ~= Vehicle then
					for _, EmitterPart in pairs(Body:WaitForChild("ExhaustEmitters"):GetChildren()) do
						EmitterPart.Emitter.Rate = EmitterRate
					end
				end

				local VehicleInstance = LocalVehicleClass.GetLocalVehicleClass(Vehicle)

				if VehicleInstance then
					VehicleInstance:AlignSteeringWheelToSteer()
				end


				TiresOnRoadSound.Volume = math.clamp(VehicleVelocity * 0.002, 0, 0.2)

				TiresOnRoadSound.PlaybackSpeed = math.clamp(VehicleVelocity / 80, 0.95, 1.1)
			end
		end
	end
end)

local InitiatedPromptInfos = {}

function RefreshPrompt(PromptInfo)
	
	if PromptInfo.Parent == nil then
		return
	end
	
	local Prompt = PromptInfo.PromptGui.Value
	
	Prompt.Title.Text = PromptInfo.Title.Value

	local OptionCount = #PromptInfo.Options:GetChildren()
	
	local function SetOptionEnabled(Label)
		
		for _, OtherLabel in pairs(Prompt.OptionsFrame:GetChildren()) do
			if OtherLabel:IsA("TextButton") then
				OtherLabel.TextColor3 = (OtherLabel == Label) and Color3.new(1,1,1) or Color3.fromRGB(120,120,120)
			end
			
		end
	end

	for _, Option in pairs(PromptInfo.Options:GetChildren()) do
		
		local ExistingLabel = Prompt.OptionsFrame:FindFirstChild(Option.Name)
		
		local Label = ExistingLabel or script.Option:Clone()
		
		Label.Name = Option.Name

		Label.Text = Option.Value
		
		if not ExistingLabel then
			Label.Parent = Prompt.OptionsFrame

			Label.MouseEnter:Connect(function()
				SetOptionEnabled(Label)
			end)

			Label.MouseLeave:Connect(function()
				SetOptionEnabled(nil)
			end)

			Label.MouseButton1Click:Connect(function()
				Events.Interaction:FireServer(PromptInfo, Option.Value)
			end)
		end
	end
	
	Prompt.Adornee = PromptInfo.Adornee.Value
	
	PromptInfo.Highlight.Adornee = PromptInfo.BoundsModel.Value

	Prompt.Size = UDim2.new(4,0,0.6 * OptionCount, 0)
end

function InitiatePrompt(PromptInfo)
	local Prompt = script.Prompt:Clone()
	
	PromptInfo:WaitForChild("PromptGui").Value = Prompt
	
	for _, Descendant in pairs(PromptInfo:GetDescendants()) do
		Descendant.Changed:Connect(function()
			RefreshPrompt(PromptInfo)
		end)
	end
	
	
	
	Prompt.Parent = Player.PlayerGui:WaitForChild("PromptGuis")
	
	RefreshPrompt(PromptInfo)
	
	table.insert(InitiatedPromptInfos, PromptInfo)
	
	return Prompt
end

for _, PromptInfo in pairs(CollectionService:GetTagged("PromptInfos")) do
	InitiatePrompt(PromptInfo)
end

CollectionService:GetInstanceAddedSignal("PromptInfos"):Connect(InitiatePrompt)

local CurrentPromptInfo = nil

local CurrentPrompt = nil

CollectionService:GetInstanceRemovedSignal("PromptInfos"):Connect(function(PromptInfo)
	
	if PromptInfo == CurrentPromptInfo then
		CurrentPrompt:Destroy()
		CurrentPromptInfo = nil
		CurrentPrompt = nil
	end
	table.remove(InitiatedPromptInfos, table.find(InitiatedPromptInfos, PromptInfo))
end)

function SetPromptEnabled(PromptInfo, IsEnabled)
	
	local Prompt = PromptInfo.PromptGui.Value
	
	if not Prompt or Prompt.Parent == nil then
		Prompt = InitiatePrompt(PromptInfo)
	end
	
	if PromptInfo.Parent == nil then
		CurrentPromptInfo = nil
		CurrentPrompt = nil
		Prompt:Destroy()
		return
	end
	
	Prompt.Enabled = IsEnabled
	
	if IsEnabled then
		CurrentPromptInfo = PromptInfo
		CurrentPrompt = Prompt
	else
		
		CurrentPromptInfo = nil
		CurrentPrompt = nil
	end
	
	PromptInfo.Highlight.Enabled = IsEnabled
end

Events.DisableLightSegment.Event:Connect(function(Vehicle, LightSegment)
	local VehicleInstance = LocalVehicleClass.GetLocalVehicleClass(Vehicle)
	
	if not VehicleInstance then
		return
	end

	VehicleInstance:BreakLightSegment(LightSegment)
end)

spawn(function()
	while true do
		wait(0.1)

		local Success, Error = pcall(function()
			local NewPromptInfo = nil

			if CurrentPromptInfo then
				local Prompt = CurrentPromptInfo.PromptGui.Value
				
				if not Prompt or Prompt.Parent == nil then
					Prompt = InitiatePrompt(CurrentPromptInfo)
				end

				local HoveringGuis = Player.PlayerGui:GetGuiObjectsAtPosition(Mouse.X, Mouse.Y)

				for _, Gui in pairs(HoveringGuis) do
					if Gui:IsDescendantOf(Prompt) then
						NewPromptInfo = CurrentPromptInfo
					end
				end
			end

			if not NewPromptInfo then
				for _, PromptInfo in pairs(InitiatedPromptInfos) do
					
					if PromptInfo.Parent == nil then
						table.remove(InitiatedPromptInfos, table.find(InitiatedPromptInfos, PromptInfo))
						continue
					end

					local BoundsModel = PromptInfo.BoundsModel.Value

					if BoundsModel and Mouse.Target and (workspace.CurrentCamera.CFrame.Position - Mouse.Hit.Position).Magnitude < 10 then
						if Mouse.Target:IsDescendantOf(BoundsModel) then
							NewPromptInfo = PromptInfo
							break
						end
					end
				end
			end

			if NewPromptInfo and not _G.IsAiming then
				if CurrentPromptInfo and CurrentPromptInfo ~= NewPromptInfo then
					SetPromptEnabled(CurrentPromptInfo, false)
				end

				if CurrentPromptInfo ~= NewPromptInfo then
					SetPromptEnabled(NewPromptInfo, true)
				end
			else
				if CurrentPromptInfo then
					SetPromptEnabled(CurrentPromptInfo, false)
				end
			end

		--	UserInputService.MouseIconEnabled = CurrentPromptInfo ~= nil
		end)
		
		NotificationHandler:SendNotification(Player, "Press 1 for gun, CTRL to crouch, F to enter vehicle", "Test Game Master")
		
		if Error then
			warn(Error)
		end
	end
end)

workspace.PersistentLoaded:Wait()

workspace.Vehicles.ChildAdded:Connect(function(Vehicle)
	
	local VehicleInstance = LocalVehicleClass.GetLocalVehicleClass(Vehicle)
	
	if VehicleInstance then
		
		VehicleInstance:InitiateVehicle()
		
		return
	end
	
	local Data = Events.SendVehicleClass:InvokeServer(Vehicle)
	
	LocalVehicleClass.new(Vehicle, Data)
end)

--workspace.Vehicles.ChildRemoved:Connect(function(Vehicle)
--	for _, Seat in pairs(Vehicle.Seats:GetChildren()) do
--		if Seat.Occupant then
--			Seat.Occupant.Parent.PrimaryPart.CFrame = CFrame.new()
--		end
--	end
--end)

local VehicleData = Events.SendVehicleClass:InvokeServer()

for _, Data in pairs(VehicleData) do
	
	if not Data.Vehicle then
		continue
	end
	
	LocalVehicleClass.new(Data.Vehicle, Data)
end

for _, Door in pairs(CollectionService:GetTagged("Door")) do

	DoorHandler:InitiateDoor(Door)
end