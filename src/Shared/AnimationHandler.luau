local AnimationHandler = {}

local AnimationList = require(game.ReplicatedStorage.AnimationList)

local WalkSpeeds = require(game.ReplicatedStorage.WalkSpeeds)

local MovementAnimationList = require(game.ReplicatedStorage.MovementAnimationList)

AnimationHandler.Humanoids = {}

local RunService = game:GetService("RunService")

local Events = game.ReplicatedStorage.Events

function AnimationHandler:LoadAnimation(Name, Humanoid)
	
	if not AnimationHandler.Humanoids[Humanoid] or not Name then
		return
	end
	
	local Animation = Instance.new("Animation")
	
	local AnimationId = AnimationList[Name] or MovementAnimationList[Name].Id
	
	Animation.AnimationId = "http://www.roblox.com/asset/?id=" .. AnimationId
	
	Animation.Parent = Humanoid
	
	Animation.Name = Name
	
	local Track = Humanoid:LoadAnimation(Animation)
	
	AnimationHandler.Humanoids[Humanoid].LoadedAnimations[Name] = Track
	
	return Track
end

function AnimationHandler:GetTrackOfName(AnimationName, Humanoid)
	return AnimationHandler.Humanoids[Humanoid].LoadedAnimations[AnimationName]
end

function AnimationHandler:SetTrackTimePosition(AnimationName, Humanoid, TimePosition)
	local Track = AnimationHandler.Humanoids[Humanoid].LoadedAnimations[AnimationName]

	if not Track then
		return
	end
	
	Track.TimePosition = TimePosition
end

function AnimationHandler:AdjustSpeed(AnimationName, Humanoid, Speed)
	local Track = AnimationHandler.Humanoids[Humanoid].LoadedAnimations[AnimationName]
	
	if not Track then
		return
	end
	
	Track:AdjustSpeed(Speed)
end

function AnimationHandler:Play(AnimationName, Humanoid, Speed, ForceServer, FadeTime, Reverse)
	
	local Player = game.Players:GetPlayerFromCharacter(Humanoid.Parent)
	
	if Humanoid.Parent.Properties.Ragdolled.Value or not AnimationName then
		return
	end
	
	local IsActualPlayer = Player ~= nil
	
	if RunService:IsServer() and not ForceServer then
		if IsActualPlayer then
			Events.AnimatorInteract:FireClient(Player, "Play", AnimationName, Humanoid, Speed, ForceServer, FadeTime, Reverse)
		else
			Events.AnimatorInteract:FireAllClients("Play", AnimationName, Humanoid, Speed, ForceServer, FadeTime, Reverse)
		end
		
		return
	end
	
	if not AnimationHandler.Humanoids[Humanoid] then
		return
	end
	
	if Humanoid.Health <= 0 then
		return
	end
	
	if not AnimationHandler.Humanoids[Humanoid].LoadedAnimations[AnimationName] then
		warn(AnimationName)
	end
	
	local Track = AnimationHandler.Humanoids[Humanoid].LoadedAnimations[AnimationName] or AnimationHandler:LoadAnimation(AnimationName, Humanoid)
	
	if Track.Looped and Track.IsPlaying then
		return
	end
	
	if Track.Length > 0 then
		Speed = Speed or Track.Length
	else
		Speed = 1
	end
	
	Track:Play(FadeTime or 0.1, 1, Track.Length / Speed)
	
	if Reverse then
		Track.TimePosition = Track.Length
		
		Track:AdjustSpeed(Track.Length / -Speed)
	end
end

function AnimationHandler:Stop(AnimationName, Humanoid, ForceServer, FadeTime)
	
	if not AnimationName then
		return
	end
	
	local Player = game.Players:GetPlayerFromCharacter(Humanoid.Parent)

	local IsActualPlayer = Player ~= nil

	if RunService:IsServer() and not ForceServer then
		if IsActualPlayer then
			Events.AnimatorInteract:FireClient(Player, "Stop", AnimationName, Humanoid)
		else
			Events.AnimatorInteract:FireAllClients("Stop", AnimationName, Humanoid)
		end
		
		return
	end
	
	if not AnimationHandler.Humanoids[Humanoid] then
		warn("Couldn't find "..AnimationName)
		return
	end
	
	local Track = AnimationHandler.Humanoids[Humanoid].LoadedAnimations[AnimationName]
	
	if not Track then
		return
	end
	
	if Track.Looped and not Track.IsPlaying then
		return
	end
	
	if Track then
	
		Track:Stop(FadeTime or 0.1)
	else
		warn("No Track found for ".. AnimationName)
	end
end

local AnimationsByWalkSpeed = {
	Idle = "Male_Idle",
	Walk = "Male_Walk",
	Run = "Male_Run",
	Sprint = "Male_Sprint",
	CrouchWalk = "Male_SneakWalk",
	Crouch = "Crouch_Prio",
	Duck = "Vehicle_Duck",
	AimWalk = "Aim_Walk",
	AimRun = "Aim_Run",
	CrouchAim = "Aim_Crouch_Idle",
} -- change later in module

function AnimationHandler:UpdateMovementAnimations(...)
	
	if RunService:IsServer() then
		Events.AnimatorInteract:FireAllClients("UpdateMovementAnimations", ...)
		return
	end
	
	local Humanoid, RunningSpeed, IsCrouching, IsAiming, IsSeated = ...
	
	if IsSeated then
		RunningSpeed = 0
	else
		RunningSpeed = RunningSpeed or AnimationHandler.Humanoids[Humanoid].RunningSpeed
	end
	
	local AnimationTypeToPlay = nil
	
	local SpeedThreshold = 0.75

	local SmallestTypeDifference = 100
	
	local CurrentMovementType = AnimationHandler.Humanoids[Humanoid].CurrentMovementType

	if IsCrouching then
		if IsSeated then
			AnimationTypeToPlay = "Duck"
		else
			if RunningSpeed < SpeedThreshold then
				if IsAiming then
					AnimationTypeToPlay = "CrouchAim"
				else
					AnimationTypeToPlay = "Crouch"
				end
			else
				if IsAiming then
					AnimationTypeToPlay = "AimWalk"
				else
					AnimationTypeToPlay = "CrouchWalk"
				end
			end
		end
	else
		
		local RunningSpeedThreshold = RunningSpeed - SpeedThreshold
		
		if RunningSpeed < SpeedThreshold then
			AnimationTypeToPlay = "Idle"
		elseif RunningSpeedThreshold < WalkSpeeds.Walk then
			if IsAiming then
				AnimationTypeToPlay = "AimWalk"
			else
				AnimationTypeToPlay = "Walk"
			end
		elseif RunningSpeedThreshold < WalkSpeeds.Run then
			if IsAiming then
				AnimationTypeToPlay = "AimRun"
			else
				AnimationTypeToPlay = "Run"
			end
		else
			AnimationTypeToPlay = "Sprint"
		end
	end

	local AnimationName = AnimationsByWalkSpeed[AnimationTypeToPlay]

	if AnimationTypeToPlay ~= CurrentMovementType then

		local CurrentlyPlayingAnimation = AnimationsByWalkSpeed[CurrentMovementType]

		local TimePosition = AnimationHandler:GetTrackOfName(CurrentlyPlayingAnimation, Humanoid).TimePosition
		
		local FadeTimeCurrentlyPlaying = MovementAnimationList[CurrentlyPlayingAnimation].FadeTime
		
		local FadeTimeAnimation = MovementAnimationList[AnimationName].FadeTime

		AnimationHandler:Stop(CurrentlyPlayingAnimation, Humanoid, nil, FadeTimeCurrentlyPlaying)

		AnimationHandler:Play(AnimationName, Humanoid, nil, nil, FadeTimeAnimation)

		AnimationHandler:SetTrackTimePosition(AnimationName, Humanoid, TimePosition)

		AnimationHandler.Humanoids[Humanoid].CurrentMovementType = AnimationTypeToPlay
		
		AnimationHandler.Humanoids[Humanoid].IsAiming = IsAiming
		
		AnimationHandler.Humanoids[Humanoid].IsCrouching = IsCrouching
	end
	
	if RunningSpeed then
		AnimationHandler.Humanoids[Humanoid].RunningSpeed = RunningSpeed
	end

	local SpeedScale = MovementAnimationList[AnimationName].SpeedScale

	if SpeedScale then
		AnimationHandler:AdjustSpeed(AnimationName, Humanoid, RunningSpeed / SpeedScale)
	end
end

function AnimationHandler:LoadHumanoid(Humanoid)
	
	local Player = game.Players:GetPlayerFromCharacter(Humanoid.Parent)

	local IsActualPlayer = Player ~= nil
	
	AnimationHandler.Humanoids[Humanoid] = {LoadedAnimations = {}, CurrentMovementType = "Idle", IsAiming = false, IsCrouching = false, RunningSpeed = 0}
	
	for Name, _ in pairs(MovementAnimationList) do
		AnimationHandler:LoadAnimation(Name, Humanoid)
	end
	
	for Name, _ in pairs(AnimationList) do
		AnimationHandler:LoadAnimation(Name, Humanoid)
	end
	
	if Humanoid.Parent == nil then
		AnimationHandler.Humanoids[Humanoid] = nil
		return
	end
	
	Humanoid.Destroying:Connect(function()
		AnimationHandler.Humanoids[Humanoid] = nil
	end)
end

return AnimationHandler