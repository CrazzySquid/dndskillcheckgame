extends Control

@export var games: Array[BaseGame] = []

var btnMarket
var btnOwn
var btnPresets
var gameContainer

func _ready():
	populateGameList()
	btnMarket = $MarginContainer/Layout/FilterContainer/FilterButtonMarket
	btnOwn = $MarginContainer/Layout/FilterContainer/FilterButtonOwn
	btnPresets = $MarginContainer/Layout/FilterContainer/FilterButtonPresets
	gameContainer = $MarginContainer/Layout/ScrollContainer/GameContainer

func _process(delta: float) -> void:
	applyFilters() #TODO: change this to only be called when a filter btn was pressed, for efficiency!!!!!!!

func applyFilters():
	if (!anyFilterBtnToggled()):
		showAllHiddenGames()
	else:
		hideAllShownGames()
	
	if (btnPresets.button_pressed):
		showAllPresetGames()
	
	if (btnOwn.button_pressed):
		showAllOwnGames()
	
	if (btnMarket.button_pressed):
		showAllMarketGames()

func anyFilterBtnToggled():
	return btnMarket.button_pressed or btnOwn.button_pressed or btnPresets.button_pressed

func showAllHiddenGames():
	for game in gameContainer.get_children():
		if !game.visible: game.show()

func hideAllShownGames():
	for game in gameContainer.get_children():
		if game.visible: game.hide()

func showAllPresetGames():
	for game in gameContainer.get_children():
		if !game.visible and game.category == BaseGame.Category.PREEXISTING: game.show()

func showAllOwnGames():
	for game in gameContainer.get_children():
		if !game.visible and game.category == BaseGame.Category.USERCREATED: game.show()

func showAllMarketGames():
	for game in gameContainer.get_children():
		if !game.visible and game.category == BaseGame.Category.MARKETPLACE: game.show()

func populateGameList():
	for game in games:
		addGameNodeToTree(game)

func addGameNodeToTree(game):
	var scene = load("res://scenes/ui/dmstuff/GameListItem.tscn")
	var instance = scene.instantiate()
	instance.gameName = game.displayName
	instance.stats = game.getUniqueStats()
	instance.category = game.category
	instance.link = game.link
	instance.scene = game.scene
	$MarginContainer/Layout/ScrollContainer/GameContainer.add_child(instance)
