--VolcanoINC's Pathfinding Functions
local PathFinder = {}

--Do this ONCE in a globally defined module
local cached = {}
local nodes = {}
do
	local nodesMdl = script.Parent
	
	--Pass 1: Register a new table for each node
	--Modified to also grab a bunch of other info
	nodesMdl = nodesMdl:children()
	local indexedNodes = {}
	local baked = {}
	local node
	for _,node in pairs(nodesMdl) do
		if (string.find(node.Name,"PathNode")) then
			local tbl = {}
			tbl.Value = -1
			tbl.Count = 0			tbl.ScriptedCount = 0
			tbl.Steps = {}			tbl.ScriptedSteps = {}
			tbl.Dists = {}			tbl.ScriptedDists = {}
			tbl.NoStepCount = 0		tbl.ScriptedNoStepCount = 0
			tbl.NoStepSteps = {}	tbl.ScriptedNoStepSteps = {}
			tbl.NoStepDists = {}	tbl.ScriptedNoStepDists = {}
			tbl.NoCalcCount = 0		tbl.ScriptedNoCalcCount = 0
			tbl.NoCalcSteps = {}	tbl.ScriptedNoCalcSteps = {}
			tbl.NoCalcDists = {}	tbl.ScriptedNoCalcDists = {}
			tbl.Part = node
			nodes[node] = tbl
			
			local strindex = string.gsub(node.Name,"PathNode","")
			local index = tonumber(strindex)
			if (index ~= nil) then
				indexedNodes[index] = node
			else
				print(strindex,node.Name)
			end
		end
		if (string.find(node.Name,"BakedPaths")) then
			local strindex = string.gsub(node.Name,"BakedPaths","")
			local index = tonumber(strindex)
			if (index ~= nil) then
				baked[index] = node
			else
				print(strindex,node.Name)
			end
		end
	end
	
	--Pass 2: Gather info about connections
	for index,item in pairs(nodes) do
		local count = 0				local scriptedcount = 0
		local nostepcount = 0		local scriptednostepcount = 0
		local nocalccount = 0		local scriptednocalccount = 0
		for _,step in pairs(index:children()) do
			if (step:IsA("ObjectValue")) then
				if (step.Name == "Step") then
					if (step:findFirstChild("PName")) then
						scriptedcount = scriptedcount + 1
						item.ScriptedSteps[scriptedcount] = { nodes[step.Value], step.PName.Value }
						local mul = 1
						if (step:findFirstChild("Cost")) then mul = step.Cost.Value end
						item.ScriptedDists[scriptedcount] = (index.Position-step.Value.Position).magnitude * mul
					else
						count = count + 1
						item.Steps[count] = nodes[step.Value]
						local mul = 1
						if (step:findFirstChild("Cost")) then mul = step.Cost.Value end
						item.Dists[count] = (index.Position-step.Value.Position).magnitude * mul
					end
				elseif (step.Name == "CalcNoStep") then
					if (step:findFirstChild("PName")) then
						scriptednostepcount = scriptednostepcount + 1
						item.ScriptedNoStepSteps[scriptednostepcount] = { nodes[step.Value], step.PName.Value }
						local mul = 1
						if (step:findFirstChild("Cost")) then mul = step.Cost.Value end
						item.ScriptedNoStepDists[scriptednostepcount] = (index.Position-step.Value.Position).magnitude * mul
					else
						nostepcount = nostepcount + 1
						item.NoStepSteps[nostepcount] = nodes[step.Value]
						local mul = 1
						if (step:findFirstChild("Cost")) then mul = step.Cost.Value end
						item.NoStepDists[nostepcount] = (index.Position-step.Value.Position).magnitude * mul
					end
				elseif (step.Name == "StepNoCalc") then
					if (step:findFirstChild("PName")) then
						scriptednocalccount = scriptednocalccount + 1
						item.ScriptedNoCalcSteps[scriptednocalccount] = { nodes[step.Value], step.PName.Value }
					else
						nocalccount = nocalccount + 1
						item.NoCalcSteps[nocalccount] = nodes[step.Value]
					end
				end
			end
		end
		item.Count = count
		item.NoStepCount = nostepcount
		item.NoCalcCount = nocalccount
		item.ScriptedCount = scriptedcount
		item.ScriptedNoStepCount = scriptednostepcount
		item.ScriptedNoCalcCount = scriptednocalccount
	end
	
	--Pass 3: Retrieve 'baked' paths
	for index,node in pairs(indexedNodes) do
		if (baked[index]) then
			if (cached[node] == nil) then cached[node] = {} end
			local paths = require(baked[index])
			local nodeCache = cached[node]
			for pindex,path in pairs(paths) do
				if (indexedNodes[pindex]) then
					local convertedPath = {}
					for nindex,nodeId in pairs(path[1]) do
						convertedPath[nindex] = indexedNodes[nodeId]
					end
					nodeCache[indexedNodes[pindex]] = {convertedPath,path[2]}
				end
			end
		end
	end
end

local function resetValues()
	for _,n in pairs(nodes) do
		n.Value = -1
	end
end

PathFinder.ScriptPathCallback = function(pathName,scriptedParameter)
	--This is a function intended for the user to set externally. It should return
	--a boolean stating whether or not the path is valid at this given moment, based
	--on the path name and the scripted parameter (which is passed to the pathfinder
	--by the user).
	
	--Let's print out a notice for the User
	warn("Your node system includes scripted paths. Set PathFinder.ScriptedPathCallback "
	   .. "to a function with parameters PathName,ScriptedParameter to use this feature.")
end

local function getScriptedPathResponse(scriptedPathResponses,name,scriptedParameter)
	if (scriptedPathResponses[name] ~= nil) then
		return scriptedPathResponses[name][1]
	else
		local ret = false
		if (scriptedParameter == true) then
			ret = true
		elseif (scriptedParameter == false) then
			ret = false
		else
			ret = PathFinder.ScriptPathCallback(name,scriptedParameter)
		end
		
		--This is a temporary cache that is cleared for every new path.
		scriptedPathResponses[name] = {ret}
		return ret
	end
end

local function calcValues(startNode,sDist,scriptedPathResponses,scriptedParameter)
	startNode.Value = sDist
	
	for a = 1,startNode.NoStepCount do
		local b = startNode.NoStepSteps[a]
		if (b and b.Value == -1 or sDist+startNode.NoStepDists[a] < b.Value) then
			calcValues(b,sDist+startNode.NoStepDists[a],scriptedPathResponses,scriptedParameter)
		end
	end
	
	for a = 1,startNode.Count do
		local b = startNode.Steps[a]
		if (b and b.Value == -1 or sDist+startNode.Dists[a] < b.Value) then
			calcValues(b,sDist+startNode.Dists[a],scriptedPathResponses,scriptedParameter)
		end
	end
	
	if (scriptedPathResponses ~= nil) then		
		for a = 1,startNode.ScriptedNoStepCount do
			local info = startNode.ScriptedNoStepSteps[a]
			if (getScriptedPathResponse(scriptedPathResponses,info[2],scriptedParameter)) then
				local b = info[1]
				if (b and b.Value == -1 or sDist+startNode.ScriptedNoStepDists[a] < b.Value) then
					calcValues(b,sDist+startNode.ScriptedNoStepDists[a],scriptedPathResponses,scriptedParameter)
				end
			end
		end
		
		for a = 1,startNode.ScriptedCount do
			local info = startNode.ScriptedSteps[a]
			if (getScriptedPathResponse(scriptedPathResponses,info[2],scriptedParameter)) then
				local b = info[1]
				if (b and b.Value == -1 or sDist+startNode.ScriptedDists[a] < b.Value) then
					calcValues(b,sDist+startNode.ScriptedDists[a],scriptedPathResponses,scriptedParameter)
				end
			end
		end
	end
end

local function findPathFrom(sNode,includeScripted,scriptedPathResponses,scriptedParameter)
	local cNode = sNode
	local path = {cNode.Part}
	
	if (sNode.Value == -1) then return path,false end
	
	local cDist = sNode.Value
	local canCache = true
	while true do
		local best = nil
		local dist = math.huge
		
		local count = cNode.Count
		local steps = cNode.Steps
		for a = 1,count do
			if (steps[a].Value < dist) then
				best = steps[a]
				dist = steps[a].Value
			end
		end
		
		local count = cNode.NoCalcCount
		local steps = cNode.NoCalcSteps
		for a = 1,count do
			if (steps[a].Value < dist) then
				best = steps[a]
				dist = steps[a].Value
			end
		end
		
		--If we want to include scripted paths, consider them last. We only want them to set
		--canCache to false if the regular paths are worse.
		if (includeScripted) then
			local count = cNode.ScriptedCount
			local steps = cNode.ScriptedSteps
			for a = 1,count do
				if (steps[a][1].Value < dist and getScriptedPathResponse(scriptedPathResponses,steps[a][2],scriptedParameter)) then
					best = steps[a][1]
					dist = steps[a][1].Value
					canCache = false
				end
			end
			
			local count = cNode.ScriptedNoCalcCount
			local steps = cNode.ScriptedNoCalcSteps
			for a = 1,count do
				if (steps[a][1].Value < dist and getScriptedPathResponse(scriptedPathResponses,steps[a][2],scriptedParameter)) then
					best = steps[a][1]
					dist = steps[a][1].Value
					canCache = false
				end
			end
		end
		
		if (best) then
			cNode = best
			table.insert(path,cNode.Part)
			if (cNode.Value == 0) then return path,true,canCache end
			
			--Exit because we went back (no path)
			--This is to fix a crash caused by one-way connects. The fact
			--that they could only be traversed in one direction caused the
			--path finder to infinitely jump back and forth between the two
			--closest nodes to the target that it could reach.
			if (cNode.Value >= cDist) then return {},false,not includeScripted end 
			cDist = cNode.Value
		end
	end
end
  
PathFinder.findPath = function(from,to,forceRecalc,includeScripted,scriptedParameter)
	if (from == to) then return {from},true,false end
	if (forceRecalc == nil) then forceRecalc = false end
	if (includeScripted == nil) then includeScripted = true end
	if (cached[from] and cached[from][to] and not forceRecalc) then return cached[from][to][1],cached[from][to][2],true end

	local sNode = nodes[from]
	
	--Find the nearest node to the start node
	local best = nil
	local dist = math.huge
	local count = sNode.Count
	local steps = sNode.Steps
	local dists = sNode.Dists
	for a = 1,count do
		if (dists[a] < dist) then
			best = steps[a]
			dist = dists[a]
		end
	end
	
	if (best == nil) then
		if (cached[from] == nil) then cached[from] = {} end
		cached[from][to] = {{},false}
		return
	end
	
	--Generate a fake start node
	local fNode = {}
	fNode.Value = -1
	fNode.Count = 2
	fNode.Steps = {sNode,best}
	fNode.Dists = {2,dist+1}
	fNode.NoStepCount = 0
	fNode.NoStepSteps = {}
	fNode.NoStepDists = {}
	fNode.NoCalcCount = 0
	fNode.NoCalcSteps = {}
	fNode.NoCalcDists = {}
	fNode.ScriptedCount = 0
	fNode.ScriptedSteps = {}
	fNode.ScriptedDists = {}
	fNode.ScriptedNoStepCount = 0
	fNode.ScriptedNoStepSteps = {}
	fNode.ScriptedNoStepDists = {}
	fNode.ScriptedNoCalcCount = 0
	fNode.ScriptedNoCalcSteps = {}
	fNode.ScriptedNoCalcDists = {}
	fNode.Part = sNode.Part
	
	--Register the node temporarily
	sNode.Count = sNode.Count + 1
	sNode.Steps[sNode.Count] = fNode
	sNode.Dists[sNode.Count] = 2
	best.Count = best.Count + 1
	best.Steps[best.Count] = fNode
	best.Dists[best.Count] = dist+1
	
	--Find the path
	local path,success,canCache
	resetValues()
	if (includeScripted) then
		local responses = {}
		calcValues(nodes[to],0,responses,scriptedParameter)
		path,success,canCache = findPathFrom(fNode,true,responses,scriptedParameter)
	else
		calcValues(nodes[to],0,nil,nil)
		path,success,canCache = findPathFrom(fNode,false,nil,nil)
	end
	
	--Clean everything up
	sNode.Steps[sNode.Count] = nil
	sNode.Dists[sNode.Count] = nil
	best.Steps[best.Count] = nil
	best.Dists[best.Count] = nil
	best.Count = best.Count - 1
	sNode.Count = sNode.Count - 1
	
	--Finalize the path by removing duplicate nodes at the start
	if (path[1] == path[2]) then table.remove(path,1) end
	
	if (canCache) then
		if (cached[from] == nil) then cached[from] = {} end
		cached[from][to] = {path,success}
	end
	
	return path,success,false
end

PathFinder.preCalc = function()
	local nodes = script.Parent
	
	if (nodes) then
		nodes = nodes:children()
		local actualnodes = {}
		
		for _,b in pairs(nodes) do
			if (string.find(b.Name,"PathNode")) then
				table.insert(actualnodes,b)
			end
		end
		
		local t = tick()
		local total = (#actualnodes)^2
		local done = 0
		
		for _,node1 in pairs(actualnodes) do
			if (string.find(node1.Name,"PathNode")) then
				for _,node2 in pairs(actualnodes) do
					if (string.find(node2.Name,"PathNode")) then
						PathFinder.findPath(node1,node2)
						done = done + 1
						if (tick()-t > 0.01) then
							t = tick()
							wait()
						end
					end
				end
			end
		end
	end
end

PathFinder.findClosestNode = function(from)
	local nodes = script.Parent
	
	if (nodes) then
		nodes = nodes:children()
		local node
		local mDist = math.huge
		local close = nil
		
		for _,node in pairs(nodes) do
			if (string.find(node.Name,"PathNode")) then
				local d = (from - node.Position).magnitude
				if (d < mDist) then
					close = node
					mDist = d
				end
			end
		end
		
		return close,mDist
	end
end

return PathFinder
