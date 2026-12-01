local T = script.Time.Value

script.Parent.MouseButton1Click:Connect(function()
	if script.IsOn.Value == false then
		script.IsOn.Value = true
		script.Parent.ImageLabel.Visible = true
		script.Parent.Parent.Parent.ArrestTime.Value = script.Parent.Parent.Parent.ArrestTime.Value + T
		local rat = Instance.new("BoolValue")
		rat.Name = "Avaiding Police"
		rat.Parent = script.Parent.Parent.Parent.Reasons
	else
	if script.IsOn.Value == true then
	script.IsOn.Value = false
    script.Parent.ImageLabel.Visible = false
    script.Parent.Parent.Parent.ArrestTime.Value = script.Parent.Parent.Parent.ArrestTime.Value - T
    script.Parent.Parent.Parent.Reasons:FindFirstChild("Avaiding Police"):Destroy()
	end
	end
end)