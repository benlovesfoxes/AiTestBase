local NotificationHandler = {}

local RunService = game:GetService("RunService")

local TweenService = game:GetService("TweenService")

local Events = game.ReplicatedStorage.Events

function NotificationHandler:SendNotification(Player, Message, MessagerName)
	
	if RunService:IsServer() then
		Events.SendNotification:FireClient(Player, Message, MessagerName)
		return
	end
	
	MessagerName = MessagerName or "You"
	
	local String = "<b>"..MessagerName .. " :</b> " .. Message
	
	local MainUI = game.Players.LocalPlayer.PlayerGui:WaitForChild("MainUI")
	
	local NotificationLabel = MainUI.NotificationFrame.NotificationText
	
	if NotificationLabel.TextTransparency < 1 then
		return
	end
	
	NotificationLabel.Text = String
	
	NotificationLabel.TextTransparency = 0
	
	TweenService:Create(NotificationLabel, TweenInfo.new(0.5, Enum.EasingStyle.Circular, Enum.EasingDirection.In, 0, false, math.clamp(string.len(String) * 0.05, 1, math.huge)), {TextTransparency = 1}):Play()
end

function NotificationHandler:SendNotificationToAllPlayers(Message, MessagerName)
	if RunService:IsServer() then
		Events.SendNotification:FireAllClients(Message, MessagerName)
	end
end

return NotificationHandler