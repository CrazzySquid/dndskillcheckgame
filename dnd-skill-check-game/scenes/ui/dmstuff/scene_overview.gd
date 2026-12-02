extends Control

@export var games: Array[BaseGame] = []

func _ready():
	populateGameList()
	


func populateGameList():
	for game in games:
		addGameNodeToTree(game)

func addGameNodeToTree(game):
	var scene = load("res://scenes/ui/dmstuff/GameListItem.tscn")
	var instance = scene.instantiate()
	instance.gameName = game.displayName
	$MarginContainer/Layout/ScrollContainer/GameContainer.add_child(instance)
