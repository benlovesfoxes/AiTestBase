local RagdollHandler = {}

local Events = game.ReplicatedStorage.Events

local AnimationHandler = require(game.ReplicatedStorage.AnimationHandler)

local RunService = game:GetService("RunService")

function RagdollHandler:Ragdoll(Character, IsEnabled, PushPart, PushDirection, StunTime, RagdollIfSeated)
	
	local Player = game.Players:GetPlayerFromCharacter(Character)
	
	local Humanoid = Character.Humanoid
	
	if not IsEnabled and Humanoid.Health <= 0 then
		return
	end
	
	if not RagdollIfSeated and Humanoid.SeatPart and IsEnabled then
		return
	end
	
	Character.Properties.RagdollIndex.Value += 1
	
	local CurrentRagdollIndex = Character.Properties.RagdollIndex.Value
	
	local function SetRagdoll()
		--Character.Animate.Disabled = IsEnabled
		
		local CurrentState = Humanoid:GetState()
		
		Humanoid.Parent.Properties.Ragdolled.Value = IsEnabled

		if IsEnabled then
			
			if not Player then
				Character.Interactor:Fire("OnDamaged")
			end
			
			if CurrentState ~= Enum.HumanoidStateType.Physics then
				Humanoid:ChangeState(Enum.HumanoidStateType.Physics)
			end
			
			for _,v in pairs(Humanoid:GetPlayingAnimationTracks()) do
				v:Stop()
			end

			if PushPart and PushDirection then
				wait()

				PushPart.Velocity = PushDirection + PushPart.Velocity
			end

			repeat
				task.wait(0.1)
			until Character.Parent == nil or Character.PrimaryPart.Velocity.Magnitude < 1
			
			if Character.Parent then
				delay(StunTime or 1, function()

					if Humanoid:GetState() == Enum.HumanoidStateType.Physics and CurrentRagdollIndex == Character.Properties.RagdollIndex.Value then
						RagdollHandler:Ragdoll(Character, false)
					end
				end)
			end
		else
			
			local AnimationToPlay = Character.PrimaryPart.CFrame.LookVector.Y < 0 and "GetUp_Front" or "GetUp_Back"

			
			if CurrentState ~= Enum.HumanoidStateType.GettingUp and CurrentState ~= Enum.HumanoidStateType.Running then
				Humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
			end
			
			if not Player then
				Character.Interactor:Fire("OnDamaged", true)
			end
			
			AnimationHandler:Play(AnimationToPlay, Humanoid, 1.5, true)
		end
	end
	
	if Player then
		if RunService:IsServer() then
			Events.Ragdoll:FireClient(Player, IsEnabled, PushPart, PushDirection, StunTime)
		else
			SetRagdoll()
		end
	else
		if RunService:IsServer() then
			SetRagdoll()
		end
		
	end
end

return RagdollHandler