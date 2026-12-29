local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")

local myDataStore = DataStoreService:GetDataStore("PlayerStats_v1")

Players.PlayerAdded:Connect(function(player)
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player

	local cash = Instance.new("IntValue")
	cash.Name = "Cash"
	cash.Value = 0
	cash.Parent = leaderstats

	local wins = Instance.new("IntValue")
	wins.Name = "Wins"
	wins.Value = 0
	wins.Parent = leaderstats

	-- Load saved data
	local success, savedData = pcall(function()
		return myDataStore:GetAsync(player.UserId)
	end)

	if success and savedData then
		cash.Value = savedData.Cash or 0
		wins.Value = savedData.Wins or 0
	end
end)

Players.PlayerRemoving:Connect(function(player)
	local leaderstats = player:FindFirstChild("leaderstats")
	if not leaderstats then return end

	local dataToSave = {
		Cash = leaderstats.Cash.Value,
		Wins = leaderstats.Wins.Value
	}

	local success, err = pcall(function()
		myDataStore:SetAsync(player.UserId, dataToSave)
	end)

	if not success then
		warn("Failed to save data for " .. player.Name .. ": " .. tostring(err))
	end
end)
