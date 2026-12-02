extends HBoxContainer

var gameName:String
var stats:Array[Stat]
 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Name.text = gameName


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
