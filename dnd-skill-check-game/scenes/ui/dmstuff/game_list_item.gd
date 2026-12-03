extends HBoxContainer

var gameName:String
var stats:Array[Stat]
var category: BaseGame.Category
 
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
