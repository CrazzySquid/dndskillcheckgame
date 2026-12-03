extends HBoxContainer

#IMPORTANT: init all of these in scene_overview
var gameName:String
var stats:Array[Stat]
var category: BaseGame.Category
var link: String
var scene: PackedScene
 
func _ready() -> void:
	$Name.text = gameName
	$Stats.text = buildStatDisplayString(stats)


func buildStatDisplayString(actualStats: Array[Stat]):
	stats = actualStats.duplicate()
	if stats.is_empty(): return "-"
	
	var display = ""
	for stat in stats:
		if stat == stats.back():
			display = str(display, stat.short)
		else:
			display = str(display, stat.short, ", ")
	
	return display


func _on_copy_button_pressed() -> void:
	OS.shell_open(link)

func _on_run_button_pressed() -> void:
	get_tree().change_scene_to_packed(scene)
