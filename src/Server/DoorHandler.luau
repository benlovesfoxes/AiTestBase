local DoorHandler = {}

local TweenService = game:GetService("TweenService")

local CollectionService = game:GetService("CollectionService")

function DoorHandler:ToggleDoor(Door, IsOpen)
	
	if Door.Properties.IsOpen.Value == IsOpen then
		return
	end
	
	Door.Properties.IsOpen.Value = IsOpen
	
	local MoveTime = Door.Properties.MoveTime.Value
	
	for _, Panel in pairs(Door.Panels:GetChildren()) do
		TweenService:Create(Panel.PanelModel.PrimaryPart, TweenInfo.new(MoveTime, Enum.EasingStyle.Circular), {CFrame = Panel["Hinge" .. (IsOpen and "Open" or "Closed")].CFrame}):Play()
	end
	
	local Prompt = Door.DoorPrompt.Options["1"]
	
	Prompt.Value = IsOpen and "Close" or "Open"
	
	local Sound = Door.Base[(IsOpen and "Open" or "Close") .. "Sound"]
	
	Sound.PlaybackSpeed = Sound.TimeLength / MoveTime
	
	Sound:Play()
end

function DoorHandler:ToggleDoorByPlayer(Door, IsOpen)
	if Door.Properties.Locked.Value then
		Door.Base.DoorLocked:Play()
		return
	end
	
	DoorHandler:ToggleDoor(Door, IsOpen)
end

function DoorHandler:InitiateDoor(Door)
	
	CollectionService:AddTag(Door, "Door")
	
	for _, Panel in pairs(Door.Panels:GetChildren()) do
		
		local PanelPrimaryPart = Panel.PanelModel.PrimaryPart
		
		for _, Object in pairs(Panel.PanelModel:GetDescendants()) do
			if Object:IsA("BasePart") and Object ~= PanelPrimaryPart then
				local Weld = Instance.new("WeldConstraint")
				
				Weld.Part0 = PanelPrimaryPart
				
				Weld.Part1 = Object
				
				Weld.Parent = PanelPrimaryPart
				
				Object.Anchored = false
			end
		end
	end
end

return DoorHandler