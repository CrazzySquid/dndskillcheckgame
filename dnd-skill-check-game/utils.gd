extends Node

##use with await
func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout


func get_text_file_content(filePath: String):
	var file = FileAccess.open(filePath, FileAccess.READ)
	var content = file.get_as_text()
	return content

func splitString(s: String, delimeters, allow_empty: bool = true) -> Array:
	var parts := []
	
	var start := 0
	var i := 0
	
	while i < s.length():
		if s[i] in delimeters:
			if allow_empty or start < i:
				parts.push_back(s.substr(start, i - start))
			start = i + 1
		i += 1
	
	if allow_empty or start < i:
		parts.push_back(s.substr(start, i - start))
	
	return parts
