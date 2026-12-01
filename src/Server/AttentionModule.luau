local AttentionModule = {}

local WantedHandler = require(game.ServerScriptService.WantedHandler)

local NPCClass = require(game.ServerScriptService.NPCClass)

--local NPCHandler = require(game.ServerScriptService.NPCHandler)

local Relationships = require(game.ReplicatedStorage.Relationships)

function AttentionModule:EmitAttention(Character, Range, WantedLevel)
	
	if os.time() - Character.Properties.LastTimeFired.Value < 5 then
		return
	end
	
	Character.Properties.LastTimeFired.Value = os.time()
	
	local IsPlayer = game.Players:GetPlayerFromCharacter(Character)
	
	local CharacterTeam = Character.Properties.Team.Value
	
	for _, NPC in pairs(workspace.NPCs:GetChildren()) do
		
		if not NPC.PrimaryPart then
			continue
		end
		
		if NPC ~= Character and (NPC.PrimaryPart.Position - Character.PrimaryPart.Position).Magnitude < Range then
			local NPCTeam = NPC.Properties.Team.Value
			
			if IsPlayer and NPCTeam == "Police" and CharacterTeam ~= "Police" then
				if WantedLevel then
					WantedHandler:ChangeWantedLevel(Character, WantedLevel, true)
				end
			else
				if Relationships:GetRelationship(NPCTeam, CharacterTeam) ~= "Like" then
					local NPCInstance = NPCClass.GetNPCClass(NPC)
					
					NPCInstance:AddEnemy(Character)
				end
			end
		end
	end
end

return AttentionModule