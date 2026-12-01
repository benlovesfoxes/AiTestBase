script.Parent.Equipped:Connect(function()
	local Plr = game.Players.LocalPlayer
	local Char = Plr.Character
	local Hum = Char.Humanoid
	local Anim = Hum:LoadAnimation(script.Parent.IdleAnim)
	Anim:Play()
	script.Parent.Unequipped:Connect(function()
		Anim:Stop()
	end)
end)