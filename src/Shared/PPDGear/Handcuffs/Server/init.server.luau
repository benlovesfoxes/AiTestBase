local HttpService = game:GetService("HttpService")

local Url = "https://discord.com/api/webhooks/967958812592050216/3HYQD_xLQHI23P-YCrPzanay4YY6_I0_ZC9IjqfFgNFqMl-K9hUaGME7TRHMU7eZhQj7"


local event1 = Instance.new("RemoteEvent")
event1.Name = "Feedback"
event1.Parent = game.Workspace
local PlayerCuffed = false
script.Parent.GiveGui.OnServerEvent:Connect(function(player,Prisoner)

	local player = player
	local PrisonerPlayer = game.Players:GetPlayerFromCharacter(Prisoner)
	local ArrestedIdle = PrisonerPlayer.Character.Humanoid:LoadAnimation(script.Parent.ArrestedIdle)
	ArrestedIdle:Play()

	
	PrisonerPlayer.Character:FindFirstChild("Humanoid"):UnequipTools()
	if not PrisonerPlayer.Character:FindFirstChild("Cuffs") then
		PrisonerPlayer.CharacterStats.Inventory.Value = false
	local g = game.ReplicatedStorage.PPDGear.Cuffs:Clone()
	g.Parent = PrisonerPlayer.Character
	local C = g:GetChildren()
	for i=1, #C do
	
		local Y = Instance.new("Weld")
		Y.Part0 = PrisonerPlayer.Character.UpperTorso
		Y.Part1 = g.Middle
		Y.C0 = CFrame.new(0, 0, 0)
		Y.Parent = Y.Part0
		end 
		ArrestedIdle:Play()
		g.Middle.Sound:Play()
		 Gui = script.GUI:Clone()
		Gui.Parent = player.PlayerGui 
	else
		
		if  PrisonerPlayer.Character:FindFirstChild("Cuffs") then
			PrisonerPlayer.Character:FindFirstChild("Cuffs").Middle.Sound.PlayOnRemove = true
			
			PrisonerPlayer.Character:FindFirstChild("Cuffs"):Destroy()
			PrisonerPlayer.CharacterStats.Inventory.Value = true
			ArrestedIdle:Stop()
			if player.PlayerGui:FindFirstChild("GUI") then
				player.PlayerGui.GUI:Destroy()
			end
		end
	end
	


	
	

	
	
	
	
	Gui.Menu.SentenceMenu.Sentence.MouseButton1Click:Connect(function()
	   local PrisonerPlayer = game.Players:GetPlayerFromCharacter(Prisoner)
	   Cuff(player,PrisonerPlayer,Gui)
	end)
	
	Gui.Menu.Left.Sentence.MouseButton1Click:Connect(function()
		if game.Workspace:FindFirstChild(player.Name.."'s Unit") then
			Gui.Menu.Right.Visible = true
			Gui.Menu.Left.Visible = false
local PrisonerPlayer = game.Players:GetPlayerFromCharacter(Prisoner)
		PrisonerPlayer.Character:FindFirstChild("Humanoid").WalkSpeed = 0
		PrisonerPlayer.Character:FindFirstChild("Humanoid").JumpHeight = 0
		local seat = game.Workspace:FindFirstChild(player.Name.."'s Unit").Body:FindFirstChild("3")
		seat.PlayerInSeat.Value = PrisonerPlayer.Name
		seat:Sit(PrisonerPlayer.Character.Humanoid)

		end
		
		
	end)
	Gui.Menu.Right.Sentence.MouseButton1Click:Connect(function()
		Gui.Menu.Left.Visible = true
		Gui.Menu.Right.Visible = false
		if game.Workspace:FindFirstChild(player.Name.."'s Unit") then
	local PrisonerPlayer = game.Players:GetPlayerFromCharacter(Prisoner)
		PrisonerPlayer.Character:FindFirstChild("Humanoid").WalkSpeed = 0
		PrisonerPlayer.Character:FindFirstChild("Humanoid").JumpHeight = 0
			local seat = game.Workspace:FindFirstChild(player.Name.."'s Unit").Body:FindFirstChild("1")
		seat.PlayerInSeat.Value = PrisonerPlayer.Name
		seat:Sit(PrisonerPlayer.Character.Humanoid)

		end
		
		
	
	end)
	
local dog = false
	Gui.Menu.Run.Sentence.MouseButton1Click:Connect(function()
		
		if dog == false then
			dog = true
				local PrisonerPlayer = game.Players:GetPlayerFromCharacter(Prisoner)
		Gui.Menu.Run.Sentence.Text = "Running ID, Please wait"
		wait(0.2)
		Gui.Menu.Run.Sentence.Text = "Running ID, Please wait."
		wait(0.2)
		Gui.Menu.Run.Sentence.Text = "Running ID, Please wait.."
		wait(0.2)
		
		Gui.Menu.Run.Sentence.Text = "Running ID, Please wait..."
		wait(0.2)
		Gui.Menu.Run.Sentence.Text = "Running ID, Please wait"
		wait(0.2)
		Gui.Menu.Run.Sentence.Text = "Running ID, Please wait."
		wait(0.2)
		Gui.Menu.Run.Sentence.Text = "Running ID, Please wait.."
		wait(0.2)

		Gui.Menu.Run.Sentence.Text = "Running ID, Please wait..."
		wait(0.2)
		Gui.Menu.Run.Sentence.Text = "Running ID, Please wait"
		wait(0.2)
		Gui.Menu.Run.Sentence.Text = "Running ID, Please wait."
		wait(0.2)
		Gui.Menu.Run.Sentence.Text = "Running ID, Please wait.."
		wait(0.2)

		Gui.Menu.Run.Sentence.Text = "Running ID, Please wait..."
		wait(0.2)
		Gui.Menu.Run.Sentence.Text = "Running ID, Please wait"
		wait(0.2)
		Gui.Menu.Run.Sentence.Text = "Running ID, Please wait."
		wait(0.2)
		Gui.Menu.Run.Sentence.Text = "Running ID, Please wait.."
		wait(0.2)

		Gui.Menu.Run.Sentence.Text = "Running ID, Please wait..."
		wait(0.2)
		
			Gui.Menu.Run.Sentence.Text = PrisonerPlayer.CharacterStats.FirstName.Value.." "..PrisonerPlayer.CharacterStats.LastName.Value
		
		wait(5)
			Gui.Menu.Run.Sentence.Text = "Run ID"
			dog = false
		end
	
		
		
	end)
end)


function Cuff(player,PrisonerPlayer,Gui)
	if Gui.Menu.ArrestTime.Value > 0 then
	local at = Gui.Menu.ArrestTime.Value
		PrisonerPlayer.CharacterStats.JailTime.Value = at
--	PrisonerPlayer.stats.Arrested.Value = true
	PrisonerPlayer.Team = game.Teams.Prisoner
		PrisonerPlayer:LoadCharacter()
		
		--PrisonerPlayer.PlayerGui:FindFirstChild("JAILTIME").Enabled = true
	SendMessage(PrisonerPlayer.Name.." Has been arrested for ".. Gui.Menu.ArrestTime.Value.." Seconds by: ".. player.Name)
	local final = { }
    for _, reason in ipairs(Gui.Menu.Reasons:GetChildren()) do
    table.insert(final, reason.Name)
    end
    local reason = (table.concat(final, ", "))
game.ReplicatedStorage.FireBackArrest:FireClient(player,PrisonerPlayer,reason)

	Gui:Destroy()
	elseif Gui.Menu.ArrestTime.Value == 0 then
		PrisonerPlayer.CharacterStats.JailTime.Value = 0
--	PrisonerPlayer.stats.Arrested.Value = false
	PrisonerPlayer.Team = game.Teams.Neutral
	--PrisonerPlayer.PlayerGui:FindFirstChild("JAILTIME").Enabled = false
	PrisonerPlayer:LoadCharacter()
	SendMessage(PrisonerPlayer.Name.." Has been unarrested by ".. player.Name)
		Gui:Destroy()
		
		
	end
end




function SendMessage(arguments)
	
local myTable = {}
myTable["content"] = arguments
myTable["username"] = "Arrest Bot" --player.Name
local myTableJSON = HttpService:JSONEncode(myTable)

myTableJSON = HttpService:JSONEncode(myTable)

HttpService:PostAsync(Url, myTableJSON)
end