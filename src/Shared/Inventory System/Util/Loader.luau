local Loader = {}

function Loader.LoadDirectory(dir, descendants)
	if (not dir or typeof(dir) ~= "Instance") then return end
	
	local modules = {}
	for _, v in ipairs(descendants and dir:GetDescendants() or dir:GetChildren()) do
		if (v:IsA("ModuleScript")) then
			modules[v.Name] = require(v)
		end
	end
	
	return modules
end

return Loader