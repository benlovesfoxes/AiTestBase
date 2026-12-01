
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CarDealershipSystem = ReplicatedStorage:WaitForChild("Car Dealership System")
local Settings = require(CarDealershipSystem:WaitForChild("Settings"))

local CarValue = script.Parent.Parent.Car.Value
local buyframe = script.Parent.Parent.Parent.Parent.Parent.Spawn
local button = script.Parent

local Car = Settings.cars[CarValue]


button.MouseButton1Click:Connect(function()
	buyframe.NameLabel.Text = Car.name
	buyframe.Image.Image = Car.Image
	buyframe.TypeLabel.Text = Car.Type
	buyframe.SpeedLabel.Text = "Speed: " .. Car.speed .. " MPH"
	buyframe.PriceLabel.Text = "$: " .. Car.price
	buyframe.Spawn.Car.Value = Car.name	
end)