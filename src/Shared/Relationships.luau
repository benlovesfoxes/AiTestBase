local Relationships = {
	Police = {
		Like = {
			"Police",
			--"Military",
		},
		Dislike = {
			"Hoodian",
		},
	},
	Military = {
		Like = {
			--"Police",
			"Military",
		},
		Dislike = {
			
		},
	},
	Hoodian = {
		Like = {
			"Hoodian",
		},
		Dislike = {
			"Police",
		},
	},
	Player = {
		Like = {
		},
		Dislike = {
			
		},
	},
	Civilian = {
		Like = {
			"Police",
			"Player",
		},
		Dislike = {
		},
	},
	SpecialCharacter = {
		Like = {
			"SpecialCharacter"
		},
		Dislike = {
		},
	},
}

function Relationships:GetRelationship(Team1, Team2)
	local Team1Table = Relationships[Team1]
	
	if not Team1Table then
		return "Neutral"
	end
	
	if table.find(Team1Table.Like, Team2) then
		return "Like"
	end
	
	if table.find(Team1Table.Dislike, Team2) then
		return "Dislike"
	end
	
	return "Neutral"
end

return Relationships
