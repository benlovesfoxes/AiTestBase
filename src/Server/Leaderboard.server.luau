local RunService = game:GetService("RunService")
local DataStoreService = game:GetService("DataStoreService")

local dataStore = DataStoreService:GetDataStore("Cash9") 


local starterCash = 10000000

game.Players.PlayerAdded:Connect(function(player)
	local leaderstats = Instance.new("Folder", player)
	leaderstats.Name = "leaderstats"  
	local cash = Instance.new("IntValue", leaderstats)
	cash.Name = "Cash"  
	cash.Value = dataStore:GetAsync(player.UserId) or starterCash
	dataStore:SetAsync(player.UserId, cash.Value)
	cash.Changed:Connect(function()
		dataStore:SetAsync(player.UserId, cash.Value)
	end)
end)

game.Players.PlayerRemoving:Connect(function(player)
	dataStore:SetAsync(player.UserId, player.leaderstats.Cash.Value)  
end)
