local WaypointHandler = {}

local WaypointsList = require(game.ServerScriptService.WaypointsList)

function WaypointHandler:GetRandomWaypointInRange(Position, MinRange, MaxRange, FindClosest)

	local PossibleWaypoints = {}

	local LowestDistance = math.huge

	local ClosestIndex = nil

	for Index, WaypointInfo in pairs(WaypointsList.VehiclePaths) do
		local Distance = (Position - WaypointInfo.Position).Magnitude

		if FindClosest then
			if Distance < LowestDistance and Distance > MinRange then
				ClosestIndex = Index
				LowestDistance = Distance
			end
		end

		if math.clamp(Distance, MinRange, MaxRange) == Distance then
			table.insert(PossibleWaypoints, Index)
		end
	end

	if #PossibleWaypoints == 0 then
		return ClosestIndex
	end

	return PossibleWaypoints[math.random(1, #PossibleWaypoints)]
end

return WaypointHandler
