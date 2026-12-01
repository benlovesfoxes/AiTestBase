local EquipmentHandler = {}

local Debris = game:GetService("Debris")

local CollisionHandler = require(game.ReplicatedStorage.CollisionHandler)

function EquipmentHandler:CreateTool(ItemName)
	local Tool = game.ServerStorage.ItemStorage[ItemName]:Clone()
	
	return Tool
end

function EquipmentHandler:DropTool(Tool, OriginPosition)
	
	if not Tool or Tool.Parent == nil then
		return
	end
	
	local ToolModel = Tool.ToolModel
	
	local Handle = Tool.Handle
	
	Handle.Parent = ToolModel
	
	ToolModel.PrimaryPart = ToolModel.Hitbox
	
	ToolModel.Hitbox.CanCollide = true
	
	if OriginPosition then
		ToolModel:PivotTo(CFrame.new(OriginPosition))
	end
	
	ToolModel.Parent = workspace.Drops
	
	Tool:Destroy()
	
	local Particles = script.Assets.DropParticles:Clone()
	
	Particles.Parent = ToolModel.Hitbox
	
	local Prompt = script.Assets.ToolPrompt:Clone()
	
	Prompt.ObjectText = Tool.Name
	
	Prompt.Parent = ToolModel.Hitbox
	
	Prompt.Triggered:Connect(function(Player)

		local NewTool = EquipmentHandler:CreateTool(Tool.Name)

		NewTool.Parent = Player.Backpack

		ToolModel:Destroy()
	end)
	
	Debris:AddItem(ToolModel, 120)
	
	CollisionHandler:SetModelCollisionGroup(ToolModel, "Drops")
end

return EquipmentHandler