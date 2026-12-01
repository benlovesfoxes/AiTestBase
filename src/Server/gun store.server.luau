game.ReplicatedStorage.GunStore.Draco.OnServerEvent:Connect(function(plr)
	if plr.leaderstats.Money.Value >= 700 then
		plr.leaderstats.Money.Value -= 700
		local c = 	game.ReplicatedStorage.GuiStuff:FindFirstChild("Cash/Rep"):Clone()
		local Debris = game:GetService("Debris")
		c.Parent = plr.PlayerGui.Notify.Frame
		c.Text.Text = "-$700"
		c.Text.TextColor3 = Color3.new(1, 0, 0) ----  #2eff00 for green | #ff0000 for red
		local sClone = script.purchase:Clone()
		sClone.Parent = plr.PlayerGui
		sClone:Play()
		
		Debris:AddItem(c, 2)
		
		local c = 	game.ReplicatedStorage.GuiStuff:FindFirstChild("Cash/Rep"):Clone()
		local Debris = game:GetService("Debris")
		c.Parent = plr.PlayerGui.Notify.Frame
		c.Text.Text = "+Draco"
		c.Text.TextColor3 = Color3.new(0.0156863, 1, 0) ----  #2eff00 for green | #ff0000 for red
		
		Debris:AddItem(c, 2)
		
		game.ServerStorage.GunStorage.Draco:Clone().Parent = plr.Backpack
		
	else
		local eSound = script.errorS:Clone()
		eSound.Parent = plr.PlayerGui
		eSound:Play()
	end
end)

game.ReplicatedStorage.GunStore.Glock.OnServerEvent:Connect(function(plr)
	if plr.leaderstats.Money.Value >= 500 then
		plr.leaderstats.Money.Value -= 500
		local c = 	game.ReplicatedStorage.GuiStuff:FindFirstChild("Cash/Rep"):Clone()
		local Debris = game:GetService("Debris")
		c.Parent = plr.PlayerGui.Notify.Frame
		c.Text.Text = "-$500"
		c.Text.TextColor3 = Color3.new(1, 0, 0) ----  #2eff00 for green | #ff0000 for red
		local sClone = script.purchase:Clone()
		sClone.Parent = plr.PlayerGui
		sClone:Play()

		Debris:AddItem(c, 2)

		local c = 	game.ReplicatedStorage.GuiStuff:FindFirstChild("Cash/Rep"):Clone()
		local Debris = game:GetService("Debris")
		c.Parent = plr.PlayerGui.Notify.Frame
		c.Text.Text = "+Glock"
		c.Text.TextColor3 = Color3.new(0.0156863, 1, 0) ----  #2eff00 for green | #ff0000 for red

		Debris:AddItem(c, 2)

		game.ServerStorage.GunStorage.Glock:Clone().Parent = plr.Backpack

	else
		local eSound = script.errorS:Clone()
		eSound.Parent = plr.PlayerGui
		eSound:Play()
	end
end)

game.ReplicatedStorage.GunStore.M13.OnServerEvent:Connect(function(plr)
	if plr.leaderstats.Money.Value >= 1000 then
		plr.leaderstats.Money.Value -= 1000
		local c = 	game.ReplicatedStorage.GuiStuff:FindFirstChild("Cash/Rep"):Clone()
		local Debris = game:GetService("Debris")
		c.Parent = plr.PlayerGui.Notify.Frame
		c.Text.Text = "-$1000"
		c.Text.TextColor3 = Color3.new(1, 0, 0) ----  #2eff00 for green | #ff0000 for red
		local sClone = script.purchase:Clone()
		sClone.Parent = plr.PlayerGui
		sClone:Play()

		Debris:AddItem(c, 2)

		local c = 	game.ReplicatedStorage.GuiStuff:FindFirstChild("Cash/Rep"):Clone()
		local Debris = game:GetService("Debris")
		c.Parent = plr.PlayerGui.Notify.Frame
		c.Text.Text = "+M13"
		c.Text.TextColor3 = Color3.new(0.0156863, 1, 0) ----  #2eff00 for green | #ff0000 for red

		Debris:AddItem(c, 2)

		game.ServerStorage.GunStorage.M13:Clone().Parent = plr.Backpack

	else
		local eSound = script.errorS:Clone()
		eSound.Parent = plr.PlayerGui
		eSound:Play()
	end
end)

game.ReplicatedStorage.GunStore.Sniper.OnServerEvent:Connect(function(plr)
	if plr.leaderstats.Money.Value >= 1700 then
		plr.leaderstats.Money.Value -= 1700
		local c = 	game.ReplicatedStorage.GuiStuff:FindFirstChild("Cash/Rep"):Clone()
		local Debris = game:GetService("Debris")
		c.Parent = plr.PlayerGui.Notify.Frame
		c.Text.Text = "-$1700"
		c.Text.TextColor3 = Color3.new(1, 0, 0) ----  #2eff00 for green | #ff0000 for red
		local sClone = script.purchase:Clone()
		sClone.Parent = plr.PlayerGui
		sClone:Play()

		Debris:AddItem(c, 2)

		local c = 	game.ReplicatedStorage.GuiStuff:FindFirstChild("Cash/Rep"):Clone()
		local Debris = game:GetService("Debris")
		c.Parent = plr.PlayerGui.Notify.Frame
		c.Text.Text = "+Sniper"
		c.Text.TextColor3 = Color3.new(0.0156863, 1, 0) ----  #2eff00 for green | #ff0000 for red

		Debris:AddItem(c, 2)

		game.ServerStorage.GunStorage.Sniper:Clone().Parent = plr.Backpack

	else
		local eSound = script.errorS:Clone()
		eSound.Parent = plr.PlayerGui
		eSound:Play()
	end
end)