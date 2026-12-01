for _, p in pairs(script.Parent:GetDescendants()) do
	if p:IsA("BasePart") then
		local w = Instance.new("WeldConstraint")
		
		w.Parent = script.Parent.Handle
		
		w.Part0 = script.Parent.Handle
		
		w.Part1 = p
		
		p.Anchored = false
	end
end