local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CarDealershipSystem = ReplicatedStorage:WaitForChild("Car Dealership System")
local Events = CarDealershipSystem:WaitForChild("Events")
local Settings = require(CarDealershipSystem:WaitForChild("Settings"))
local Players = game:GetService("Players")
local SpawnCarEvent = Events:WaitForChild("SpawnCarEvent")
local Cars = CarDealershipSystem:WaitForChild("cars"):Clone()
local CarOwners = CarDealershipSystem:WaitForChild("CarOwners")

SpawnCarEvent.OnServerEvent:Connect(function(player, carName, CarSpawns, PlayerMode)

	local carOwner = CarOwners:FindFirstChild(player.Name)
	if carOwner and carOwner.Value then
		carOwner.Value:Destroy()
		carOwner:Destroy()
	end


	local carClone = Cars:FindFirstChild(carName):Clone()

	if PlayerMode then
		
		local playerCharacter = player.Character
		if playerCharacter then
			local rootPart = playerCharacter:FindFirstChild("HumanoidRootPart")
			if rootPart then
				local playerPosition = rootPart.Position
				local playerOrientation = rootPart.Orientation
				local spawnPosition = playerPosition + rootPart.CFrame.LookVector * 15
				carClone:SetPrimaryPartCFrame(CFrame.new(spawnPosition.X, spawnPosition.Y, spawnPosition.Z) * CFrame.Angles(math.rad(playerOrientation.X), math.rad(playerOrientation.Y), math.rad(playerOrientation.Z)))
			end
		end
	else
		
		local spawnPads = CarSpawns:GetChildren()
		local spawnPad
		repeat
			spawnPad = spawnPads[math.random(1, #spawnPads)]
		until #spawnPad:GetChildren() == 0 

		carClone:SetPrimaryPartCFrame(spawnPad.CFrame)
	end

	carClone.Parent = workspace

	local owner = Instance.new("StringValue")
	owner.Name = "Owner"
	owner.Value = player.Name
	owner.Parent = carClone


	local newCarOwner = Instance.new("ObjectValue")
	newCarOwner.Name = player.Name
	newCarOwner.Value = carClone
	newCarOwner.Parent = CarOwners
end)


Players.PlayerRemoving:Connect(function(player)

	local carOwner = CarOwners:FindFirstChild(player.Name)
	if carOwner and carOwner.Value then
		carOwner.Value:Destroy()
		carOwner:Destroy()
	end
end)
