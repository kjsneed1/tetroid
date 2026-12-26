extends Node

@export var playspace_scene: PackedScene

var starting_level = 1
var multi_players = 2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$TitleScreen/SinglePlayerButton.grab_focus()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_single_player_button_pressed() -> void:
	$TitleScreen.hide()
	$SinglePlayerScreen.show()
	$SinglePlayerScreen/VBoxContainer/SinglePlayerPlay.grab_focus()


func _on_level_select_value_changed(value: int) -> void:
	starting_level = value


func _on_single_player_play_pressed() -> void:
	$SinglePlayerScreen.hide()
	
	var new_playspace = playspace_scene.instantiate()
	new_playspace.position = Vector2(450,40)
	new_playspace.unit = 30
	new_playspace.level = starting_level
	add_child(new_playspace)


func _on_multi_player_button_pressed() -> void:
	$TitleScreen.hide()
	$MultiPlayerScreen.show()
	$MultiPlayerScreen/VBoxContainer/MultiPlayerPlay.grab_focus()


func _on_multi_player_play_pressed() -> void:
	$MultiPlayerScreen.hide()
	
	var unit = 30
	if multi_players == 3:
		unit = 25
	elif multi_players == 4:
		unit = 18
	
	for i in multi_players:
		var new_playspace = playspace_scene.instantiate()
		new_playspace.position = Vector2(((1280 - (80/(multi_players - 1)))/multi_players) * i + (80/(multi_players - 1)),36 * (multi_players))
		new_playspace.unit = unit
		new_playspace.level = starting_level
		new_playspace.player = i
		add_child(new_playspace)


func _on_back_button_pressed() -> void:
	$SinglePlayerScreen.hide()
	$MultiPlayerScreen.hide()
	$TitleScreen.show()
	$TitleScreen/SinglePlayerButton.grab_focus()
	starting_level = 1
	multi_players = 2


func _on_player_select_value_changed(value: int) -> void:
	multi_players = value
