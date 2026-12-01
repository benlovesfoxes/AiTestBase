-- scratchify blox runner for local player.
if plugin then return end

local Remote: RemoteEvent = game.ReplicatedStorage:WaitForChild("remote.sbr") 
Remote.Parent = game.ReplicatedStorage
Remote.Name = "remote.sbr"

local UserInputService = game:GetService("UserInputService")
UserInputService.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Keyboard then
		Remote:FireServer("Input", input.KeyCode.Name)
	else
		--	Remote:FireServer("Input", input.UserInputType.Name)
	end
end)

Remote.OnClientEvent:Connect(function(e, ...)
	local module = game.ReplicatedStorage:FindFirstChild(e)
	if module then
		require(module).new(...) 
	end
end)