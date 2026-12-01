local Mouse = game.Players.LocalPlayer:GetMouse()

local Tool = script.Parent

local TweenService = game:GetService("TweenService")

local UserInputService = game:GetService("UserInputService")

local AnimationExtras = require(game.ReplicatedStorage.AnimationExtras)

local Player = game.Players.LocalPlayer

local CharacterHandler = require(Player.PlayerGui.ClientScripts.CharacterHandler)

local GunFunctions = require(game.ReplicatedStorage.GunFunctions)

local Character = Player.Character

local ShoulderCamera = require(game.ReplicatedStorage.ShoulderCamera)

local Humanoid = Character:WaitForChild("Humanoid")

local UserInputService = game:GetService("UserInputService")

local AnimationHandler = require(game.ReplicatedStorage.AnimationHandler)

local ItemInfo = require(game.ReplicatedStorage.ItemList)[Tool.Name]

local Offset = ItemInfo.AimingOffset

local Events = game.ReplicatedStorage.Events

local ClientGunModule = require(game.ReplicatedStorage.GunModule)

local MaxShakeOffset = 10
--Events.GunInteraction.OnClientEvent:Connect(function(ServerTool)
--	if ServerTool == Tool and ViewModelTool then
--		GunFunctions.MoveGunPart(ViewModelTool, "Bolt", false, 0.1)
--	end
--end)

function Fire()
	spawn(function()
		ItemInfo.InteractionFunctions.Fire(Tool)
	end)
	
	CharacterHandler:EnableAiming(true)
	
	Tool.InfoFolder.Ammo.Value = Tool.InfoFolder.Ammo.Value - 1
	
	ShoulderCamera:ApplyRecoil(1, 0.05)
	
	AnimationHandler:Play(AnimationExtras:GetGunAnim(Character, Tool.Name, "Fire"), Humanoid)
	
	local MuzzleCFrame = Tool.ToolModel.Main.CFrame
	
	local HandMuzzleDistance = (Player.Character.RightHand.Position - MuzzleCFrame.Position).Magnitude
	
	local OriginPosition = MuzzleCFrame.Position - MuzzleCFrame.LookVector * HandMuzzleDistance

	local HitInfos = ClientGunModule:CalculateFire(Player, Tool, ItemInfo, OriginPosition, (Mouse.Hit.Position - OriginPosition).Unit)

	for Index, HitInfo in pairs(HitInfos) do
		
		ClientGunModule:CreateBulletTrail(Tool, HitInfo.HitPoint)
		
		ClientGunModule:ProcessClientHitInfo(HitInfo, Player)
	end

	Events.GunInteraction:FireServer("FireGun", HitInfos)
	
	_G.RefreshAmmoUI(Tool)
end

local FiringDebounce = false

Mouse.Button1Down:Connect(function()

	if Tool and Tool.Parent == Character then
		if Tool.InfoFolder.Ammo.Value <= 0 then
			
			if not _G.ReloadingTool then
				_G.ReloadingTool = Tool
				Events.GunInteraction:FireServer("ReloadGun")
				
				AnimationHandler:Play(ItemInfo.AnimationList.Unload, Humanoid, Tool.Handle.ClipOut.TimeLength)
				
				wait(Tool.Handle.ClipOut.TimeLength)
				
				AnimationHandler:Play(ItemInfo.AnimationList.Load, Humanoid, Tool.Handle.ClipIn.TimeLength)
			end
		else
			if FiringDebounce == false then
				
				FiringDebounce = true
				
				if ItemInfo.TypeProperties.Firemode == "Auto" then
					while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) and Tool.Parent == Character and Tool.InfoFolder.Ammo.Value > 0 do
						
						
						
						Fire()

						wait(60 / ItemInfo.TypeProperties.Firerate.Player)
					end
				else
					Fire()
					
					wait(60 / (ItemInfo.TypeProperties.Firerate.Player))
				end
				
				FiringDebounce = false
			end
		end

	end
end)