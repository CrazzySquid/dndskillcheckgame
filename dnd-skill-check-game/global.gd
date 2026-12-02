extends Node

class Stat:
	var name: String
	var short: String
	var skills: Array[String]
	
	func _init(name: String):
		self.name = name
		initShort(self.name)
		initSkills(self.short)
	
	func initShort(statName: String):
		match statName:
			"Strength" : short = "str"
			"Dexterity" : short = "dex"
			"Constitution" : short = "con"
			"Intelligence" : short = "int"
			"Wisdom" : short = "wis"
			"Charisma" : short = "cha"
	
	func initSkills(statShort: String):
		var path = str("res://data/dndskills/", statShort, "Skills.txt")
		skills = Utils.splitString(Utils.get_text_file_content(path), " ,", false)

class DndScene:
	var name: String
	var description: String
	var link: String
	var stats: Array[Stat]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
