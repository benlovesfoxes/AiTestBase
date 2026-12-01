return {
	CivWeak = {
		MaxHealth = 40,
		
		BleedOutHealthThreshold = 40,
		
		Strength = 0.4,
		
		Accuracy = 1.9,
		
		MeleeAttackChance = 10,
		
		CombatFlags = {},
	},
	CivStrong = {
		MaxHealth = 60,
		
		BleedOutHealthThreshold = 60,

		Strength = 0.8,

		Accuracy = 1.9,

		MeleeAttackChance = 60,

		CombatFlags = {},
	},
	Hoodian = {
		MaxHealth = 100,
		
		BleedOutHealthThreshold = 60,

		Strength = 1,

		Accuracy = 2,

		MeleeAttackChance = 100,

		CombatFlags = {"CanSpam"},
	},
	Cop = {
		MaxHealth = 100,
		
		BleedOutHealthThreshold = 50,

		Strength = 1,

		Accuracy = 1.8,

		MeleeAttackChance = 100,

		CombatFlags = {"ReactToSuppression", "CanFlank"},
	},
	Swat = {
		MaxHealth = 100,
		
		BleedOutHealthThreshold = 50,

		Strength = 1,

		Accuracy = 1.8,

		MeleeAttackChance = 100,

		CombatFlags = {"ReactToSuppression", "CanFlank", "CanReloadWhileWalking"},
	},
	Military = {
		MaxHealth = 100,
		
		BleedOutHealthThreshold = 50,

		Strength = 1,

		Accuracy = 1.8,

		MeleeAttackChance = 100,

		CombatFlags = {"ReactToSuppression", "CanFlank", "CanReloadWhileWalking", "CanSpam"},
	},
	Special = {
		MaxHealth = 200,

		BleedOutHealthThreshold = 50,

		Strength = 1,

		Accuracy = 0.7,

		MeleeAttackChance = 100,

		CombatFlags = {"ReactToSuppression", "CanFlank", "CanReloadWhileWalking", "CanSpam"},
	},
}