class_name BaseGame
extends Resource

enum Category {
	PREEXISTING,
	USERCREATED,
	MARKETPLACE
}

enum StatType { STR, DEX, CON, INT, WIS, CHA }

enum SkillType {
	ATHLETICS, ACROBATICS, SLEIGHT_OF_HAND, STEALTH,
	ARCANA, HISTORY, INVESTIGATION, NATURE, RELIGION,
	ANIMAL_HANDLING, INSIGHT, MEDICINE, PERCEPTION, SURVIVAL,
	DECEPTION, INTIMIDATION, PERFORMANCE, PERSUASION
}

@export var displayName: String
@export var scene: PackedScene
@export var stat_types: Array[StatType]
@export var skill_types: Array[SkillType]
@export var link: String
@export_multiline var description: String
@export var category: Category
@export var tags: Array[Tag]

func get_skills() -> Array[Skill]:
	var result: Array[Skill] = []
	for t in skill_types:
		result.append(Skills.ALL[t])
	return result

func get_stats() -> Array[Stat]:
	var result: Array[Stat] = []
	for t in stat_types:
		result.append(Stats.ALL[t])
	return result

func getUniqueStats() -> Array[Stat]:
	var uniqueStats: Array[Stat] = get_stats()
	for skill in get_skills():
		if not uniqueStats.has(skill.stat):
			uniqueStats.append(skill.stat)
	return uniqueStats
	
	
