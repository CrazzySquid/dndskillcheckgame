class_name Skills
extends RefCounted

static var ATHLETICS := _create("Athletics", Stats.STR)
static var ACROBATICS := _create("Acrobatics", Stats.DEX)
static var SLEIGHT_OF_HAND := _create("Sleight of Hand", Stats.DEX)
static var STEALTH := _create("Stealth", Stats.DEX)
static var ARCANA := _create("Arcana", Stats.INT)
static var HISTORY := _create("History", Stats.INT)
static var INVESTIGATION := _create("Investigation", Stats.INT)
static var NATURE := _create("Nature", Stats.INT)
static var RELIGION := _create("Religion", Stats.INT)
static var ANIMAL_HANDLING := _create("Animal Handling", Stats.WIS)
static var INSIGHT := _create("Insight", Stats.WIS)
static var MEDICINE := _create("Medicine", Stats.WIS)
static var PERCEPTION := _create("Perception", Stats.WIS)
static var SURVIVAL := _create("Survival", Stats.WIS)
static var DECEPTION := _create("Deception", Stats.CHA)
static var INTIMIDATION := _create("Intimidation", Stats.CHA)
static var PERFORMANCE := _create("Performance", Stats.CHA)
static var PERSUASION := _create("Persuasion", Stats.CHA)

static var ALL: Array[Skill] = [
	ATHLETICS, ACROBATICS, SLEIGHT_OF_HAND, STEALTH,
	ARCANA, HISTORY, INVESTIGATION, NATURE, RELIGION,
	ANIMAL_HANDLING, INSIGHT, MEDICINE, PERCEPTION, SURVIVAL,
	DECEPTION, INTIMIDATION, PERFORMANCE, PERSUASION
]

static func _create(skill_name: String, governing_stat: Stat) -> Skill:
	var sk := Skill.new()
	sk.name = skill_name
	sk.stat = governing_stat
	return sk
