local ExplosionHandler = {}

local CollectionService = game:GetService("CollectionService")

local Events = game.ReplicatedStorage.Events

local Debris = game:GetService("Debris")

local ExplosionSoundIds = {
	"rbxassetid://2648563122",
	"rbxassetid://1617579644",
	"rbxassetid://4953185522",
}

function ExplosionHandler:VisualizeExplosion(Position, Radius)
	Radius = Radius or 30

	local Part = Instance.new("Part")

	Part.Anchored = true

	Part.CanCollide = false

	Part.CanQuery = false

	Part.Position = Position

	Part.Transparency = 1

	local Explosion = Instance.new("Explosion")

	Explosion.BlastRadius = Radius

	Explosion.DestroyJointRadiusPercent = 0

	Explosion.BlastPressure = 10000

	Explosion.ExplosionType = Enum.ExplosionType.NoCraters

	Explosion.Position = Position

	Part.Parent = workspace.TemporaryIgnore

	Explosion.Parent = Part

	for _, Particle in pairs(script.Particles:GetChildren()) do
		local NewParticle = Particle:Clone()

		NewParticle.Parent = Part

		NewParticle:Emit(NewParticle.Rate)
	end

	local Sound = script.ExplodeSound:Clone()

	Sound.SoundId = ExplosionSoundIds[math.random(1, #ExplosionSoundIds)]

	Sound.Parent = Part

	Sound:Play()

	Debris:AddItem(Part, 10)
end

function ExplosionHandler:ExplosionAtPoint(Position, Radius, Destructive)
	if Destructive then
		
	end
	
	Events.VisualizeExplosion:FireAllClients(Position, Radius)
end

return ExplosionHandler