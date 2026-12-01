local AvatarModule = {}

local FaceInfo = require(game.ReplicatedStorage.FaceInformation)

function AvatarModule:ChangeGender(Character, Gender, Age)
	local Proportions = {
		BodyDepthScale = {F = 0.75, M = 0.8},
		BodyHeightScale = {F = 0.88, M = 0.95},
		BodyWidthScale = {F = 0.7, M = 0.76},
		HeadScale = {F = 0.9, M = 0.95}
	}

	for PropType, Values in pairs(Proportions) do
		Character.Humanoid[PropType].Value = Values[Gender]
	end

	Character.Head.Eyelashes.Transparency = Gender == "F" and 0 or 1
	
	Character.Head.Wrinkles.Transparency = Age == "O" and 0 or 1
end

function AvatarModule:ChangeFace(Character, Expression)

	for SegmentName, Type in pairs(FaceInfo.Combinations[Expression]) do
		Character.Head:WaitForChild(SegmentName).Texture = FaceInfo.DecalIds[SegmentName][Type]
	end
end

return AvatarModule
