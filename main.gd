extends Node

@export var playspace_scene: PackedScene

var starting_level = 1
var players = 1
var game_overs = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$TitleScreen/PlayButton.grab_focus()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_level_select_value_changed(value: int) -> void:
	starting_level = value

func _on_play_1_pressed() -> void:
	$TitleScreen.hide()
	$GameSetupScreen.show()
	$GameSetupScreen/SetupContainer/PlayButton2.grab_focus()
	starting_level = 1
	players = 1
	$GameSetupScreen/SetupContainer/LevelContainer/LevelSelect.value = 1
	$GameSetupScreen/SetupContainer/PlayersContainer/PlayerSelect.value = 1

func _on_play_2_pressed() -> void:
	$GameSetupScreen.hide()
	
	var unit = 30
	if players == 3:
		unit = 25
	elif players == 4:
		unit = 18
	
	if players == 1:
		var new_playspace = playspace_scene.instantiate()
		new_playspace.position = Vector2(450,40)
		new_playspace.unit = 30
		new_playspace.level = starting_level
		new_playspace.connect("playspace_game_over", _on_playspace_game_over)
		add_child(new_playspace)
	else:
		for i in players:
			var new_playspace = playspace_scene.instantiate()
			new_playspace.position = Vector2(((1280 - (80/(players - 1)))/players) * i + (80/(players - 1)),36 * (players))
			new_playspace.unit = unit
			new_playspace.level = starting_level
			new_playspace.player = i
			new_playspace.background_texture = i + 1
			new_playspace.connect("playspace_game_over", _on_playspace_game_over)
			add_child(new_playspace)

func _on_back_button_pressed() -> void:
	$GameSetupScreen.hide()
	$TitleScreen.show()
	$TitleScreen/PlayButton.grab_focus()

func _on_player_select_value_changed(value: int) -> void:
	players = value
	
func _on_playspace_game_over(player, score):
	game_overs += 1
	
	if game_overs == players:
		if players == 1:
			$GameOverScreen/GameOverContainer/SubTitle.text = "Score: " + str(score)
		else:
			$GameOverScreen/GameOverContainer/SubTitle.text = "WINNER: PLAYER " + str(player + 1)
			
		$GameOverScreen.show()
		$GameOverScreen/GameOverContainer/RetryButton.grab_focus()

func _on_retry_button_pressed() -> void:
	$GameOverScreen.hide()
	var play_spaces = get_tree().get_nodes_in_group("play_spaces")
	game_overs = 0
	
	for ps in play_spaces:
		ps.queue_free()
		
	_on_play_2_pressed()

func _on_quit_button_pressed() -> void:
	$GameOverScreen.hide()
	var play_spaces = get_tree().get_nodes_in_group("play_spaces")
	game_overs = 0
	
	for ps in play_spaces:
		ps.queue_free()
	
	$TitleScreen.show()
	$TitleScreen/PlayButton.grab_focus()
