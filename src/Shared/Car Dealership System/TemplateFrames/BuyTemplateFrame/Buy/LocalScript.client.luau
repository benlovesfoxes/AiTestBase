local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CarDealershipSystem = ReplicatedStorage:WaitForChild("Car Dealership System")
local Players = game:GetService("Players")

local Settings = require(CarDealershipSystem:WaitForChild("Settings"))

local CarValue = script.Parent.Parent.Car.Value
local buyframe = script.Parent.Parent.Parent.Parent.Parent.Buy
local button = script.Parent

local Car = Settings.cars[CarValue]

button.MouseButton1Click:Connect(function()
	buyframe.NameLabel.Text = Car.name
	buyframe.Image.Image = Car.Image
	buyframe.TypeLabel.Text = Car.Type
	buyframe.SpeedLabel.Text = "Speed: " .. Car.speed .. " MPH"
	buyframe.PriceLabel.Text = "$: " .. Car.price
	buyframe.Buy.Car.Value = CarValue


	local player = Players.LocalPlayer
	local ownedCars = player:FindFirstChild("ownedCars")
	if ownedCars then
		local carValue = ownedCars:FindFirstChild(CarValue)
		if carValue and carValue.Value == true then

			buyframe.Buy.Text = "Owned"
			buyframe.Buy.LocalScript.Enabled = false
		else
			buyframe.Buy.Text = "Buy"
			buyframe.Buy.LocalScript.Enabled = true
		end
	end
end)