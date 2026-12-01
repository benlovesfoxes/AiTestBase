local DataStoreService = game:GetService("DataStoreService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CarDealershipSystem = ReplicatedStorage:WaitForChild("Car Dealership System")
local Settings = require(CarDealershipSystem:WaitForChild("Settings"))
local ownedCarsStore = DataStoreService:GetDataStore("OwnedCars6")
local Events = CarDealershipSystem:WaitForChild("Events")
local BuyCarEvent = Events:WaitForChild("BuyCarEvent")


game.Players.PlayerAdded:Connect(function(player)
	local ownedCars = Instance.new("Folder")
	ownedCars.Name = "ownedCars"
	ownedCars.Parent = player

	for carName, carDetails in pairs(Settings.cars) do

		local carValue = Instance.new("BoolValue")
		carValue.Name = carName
		carValue.Parent = ownedCars

		local success, value = pcall(function()
			return ownedCarsStore:GetAsync(player.UserId .. "_" .. carName)
		end)

		if success then
			carValue.Value = value
		else
			warn("Failed to load data: " .. tostring(value))
		end
	end
end)

BuyCarEvent.OnServerEvent:Connect(function(player, carName)
	local Car = Settings.cars[carName]

	if Car and player.leaderstats.Cash.Value >= Car.price then
	
		player.leaderstats.Cash.Value = player.leaderstats.Cash.Value - Car.price

		local ownedCars = player:FindFirstChild("ownedCars")
		if ownedCars then
			local carValue = ownedCars:FindFirstChild(carName)

			if carValue then
		
				carValue.Value = true

				local success, error = pcall(function()
					ownedCarsStore:SetAsync(player.UserId .. "_" .. carName, carValue.Value)
				end)

				if not success then
					warn("Failed to save data: " .. error)
				end
			end
		end
	end
end)





