local DataHandler = {
	PlayerData = {}
}

local DataStore = game:GetService("DataStoreService"):GetDataStore("GameMainTurfbound/02-18-23")

local PlayerData = DataHandler.PlayerData

local GeneralFunctions = require(game.ReplicatedStorage.GeneralFunctions)

DataHandler.DataStoreKey = "Turfbound_02-18-23"

DataHandler.DefaultData = {
	Cash = 1500,
	Settings = {},
	Strength = 0.4,
	Backpack = {},
	Playtime = 0,
	GroupId = nil,
	BanInfo = {
		BanKey = "02-18-23",
		Banned = false,
		AdminUserId = nil,
		BanReason = nil,
		BanProof = nil,
	},
	PersonalVehicles = {},
	Locker = {},
	PurchasedProducts = {},
	OwnedPropertyTypes = {},
}

function DataHandler:LoadData(Player)
	PlayerData[Player] = nil
	
	local SettingTable = {}
	
	local DefaultData = GeneralFunctions:CopyDictionary(DataHandler.DefaultData)
	
	local Success, Error = pcall(function()
		local SavedData, KeyInfo = DataStore:GetAsync(Player.UserId .. DataHandler.DataStoreKey)
		
		if SavedData then
			for Index, Value in pairs(DefaultData) do
				SettingTable[Index] = SavedData[Index] or Value
			end
		else 
			SettingTable = DefaultData
		end
	end)
	
	if Success and Player and Player:IsDescendantOf(game.Players) then
		PlayerData[Player] = SettingTable

		warn("Successfully loaded ".. Player.Name .. "'s Data! " ,SettingTable)
	else
		warn("Failed to load" .. Player.Name .. "'s Data, Error : " .. Error)
		PlayerData[Player] = nil
		Player:Kick("Could not load data, most likely due to Roblox server issues. Your data was not overwritten. Try again later. Error : " .. Error)
	end
end

function DataHandler:SaveData(Player)
	local Success, Error = pcall(function()
		if PlayerData[Player] then

			local _, KeyInfo = DataStore:UpdateAsync(Player.UserId .. DataHandler.DataStoreKey, function(OldValue)

				return PlayerData[Player]
			end)
		end
	end)

	if not PlayerData[Player] then
		warn(Player.Name .. " did not have any data, therefore not overwritten.")
	elseif Success then
		warn("Successfully saved ".. Player.Name .. "'s Data! ", PlayerData[Player])
	else
		warn("Failed to save" .. Player.Name .. "'s Data, Error : " .. Error)
	end

	PlayerData[Player] = nil
end

return DataHandler