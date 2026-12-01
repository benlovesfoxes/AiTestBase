distance = 15
local player = game.Players.LocalPlayer

script.Parent.Equipped:connect(function(mouse)
	mouse.Button1Down:Connect(function()
		
		--if PlayerCuffed == false then
			if mouse.Target.Parent:FindFirstChild("Humanoid") and (mouse.Target.Position - script.Parent.Handle.Position).magnitude <distance then
		local Prisoner = mouse.Target.Parent
		if not (Prisoner.Parent.Name == "NPCs") then
					---PlayerCuffed = true
				script.Parent.GiveGui:FireServer(Prisoner)
				
				Prisoner.Humanoid:UnEquipTools()
				
				
				
				
				
				
				
			
				
end
		end
			
	--	end
		
		
		
		end)
end)

script.Parent.Unequipped:Connect(function()

	
	player.PlayerGui.GUI:Destroy()
end)