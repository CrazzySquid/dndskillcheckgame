extends Node


func _ready():
	if OS.has_feature("web"):
		var query_string = JavaScriptBridge.eval("window.location.search")
		
		if query_string != "" and query_string != null:
			var target_scene = _parse_scene_param(query_string)
			if target_scene != "":
				get_tree().change_scene_to_file("res://minigames/" + target_scene + ".tscn")

func _parse_scene_param(query: String) -> String:
	var params = query.trim_prefix("?").split("&")
	for param in params:
		var pair = param.split("=")
		if pair.size() == 2 and pair[0] == "scene":
			return pair[1].uri_decode()
	return ""

func _process(delta: float) -> void:
	pass
