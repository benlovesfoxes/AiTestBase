local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CarDealershipSystem = ReplicatedStorage:WaitForChild("Car Dealership System")
local Events = CarDealershipSystem:WaitForChild("Events")
local Players = game:GetService("Players")
local SpawnCarEvent = Events:WaitForChild("SpawnCarEvent")

local Settings = require(CarDealershipSystem:WaitForChild("Settings"))
local button = script.Parent
local player = Players.LocalPlayer
local PlayerMode = button.PlayerMode.Value

button.MouseButton1Click:Connect(function()
	local Parkinglot = button.Parkinglot.Value
	if PlayerMode == false then
	local CarValue = button.Car.Value
	local CarSpawns = game.workspace[Parkinglot].CarSpawns
		SpawnCarEvent:FireServer(CarValue, CarSpawns, PlayerMode)
	else
		
		local CarValue = button.Car.Value
		SpawnCarEvent:FireServer(CarValue, CarSpawns, PlayerMode)
	end
end)
