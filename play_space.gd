extends Node

@export var tetroid_scene: PackedScene

signal playspace_game_over(player, score)

var num_pieces = 0

var unit: float = 30.0

var tetroid_types = ["I","L","J","O","T","S","Z"]

var tetroid_bag = []

var piece_matrix = [
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false]
]

var full_row = [true,true,true,true,true,true,true,true,true,true]

var future_tetroids = []

var score = 0

var combo = -1

var level = 1

var level_lines = 0

var player = 0

var time = 0
var run_time = true

var background_texture = 0
var backgrounds = [
	'res://images/UITextures/playSpaceBackDefault.png',
	'res://images/UITextures/playSpaceBackRed.png',
	'res://images/UITextures/playSpaceBackBlue.png',
	'res://images/UITextures/playSpaceBackGreen.png',
	'res://images/UITextures/playSpaceBackYellow.png',
]

func addScore(s):
	score += s
	$Score.text = str(score)
	
func checkLevelUp():
	if level_lines >= 10 and level != 30:
		level_lines = 0
		level += 1
		$Level.text = str(level)

func drop_new_tetroid():
	var contPosition = $Container.position
	var new_tetroid = tetroid_scene.instantiate()
	new_tetroid.connect("tetroid_stopped", _on_tetroid_stopped)
	new_tetroid.connect("soft_drop", _on_soft_drop)
	new_tetroid.connect("hard_drop", _on_hard_drop)
	new_tetroid.position = Vector2(contPosition.x + (unit * 3), contPosition.y)
	new_tetroid.chosen_piece = future_tetroids.pop_front()
	new_tetroid.player = str(player)
	
	var future_tetroid = tetroid_bag.pick_random()
	future_tetroids.append(future_tetroid)
	tetroid_bag.erase(future_tetroid)
	if tetroid_bag == []:
		tetroid_bag = tetroid_types.duplicate()
	renderFutures()
	add_child(new_tetroid)
	new_piece = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var contPosition = $Container.position
	$Container.size = Vector2(unit * 10, unit * 20)
	
	$ContainerTexture.size = Vector2(unit * 11.7, unit * 21.6)
	$ContainerTexture.position = Vector2(contPosition.x + (unit * -0.88), contPosition.y + (unit * -0.73))
	$ContainerTexture.texture = load(backgrounds[background_texture])
	
	$FutureContainer.size = Vector2(unit * 3.25, unit * 8)
	$FutureContainer.position = Vector2(contPosition.x + (unit * 10.5), contPosition.y)
	
	$FutureTetroid.position = Vector2(contPosition.x + (unit * 10.75), contPosition.y + (unit * 0.25))
	$FutureTetroid2.position = Vector2(contPosition.x + (unit * 10.75), contPosition.y + (unit * 1.75))
	$FutureTetroid3.position = Vector2(contPosition.x + (unit * 10.75), contPosition.y + (unit * 3.25))
	$FutureTetroid4.position = Vector2(contPosition.x + (unit * 10.75), contPosition.y + (unit * 4.75))
	$FutureTetroid5.position = Vector2(contPosition.x + (unit * 10.75), contPosition.y + (unit * 6.25))
	
	$ScoreContainer.size = Vector2(unit * 5, unit * 2)
	$ScoreContainer.position = Vector2(contPosition.x + (unit * 10.5), contPosition.y + (unit * 8.5))
	$ScoreLabel.size = Vector2($ScoreContainer.size.x, unit)
	$ScoreLabel.position = $ScoreContainer.position
	$ScoreLabel.add_theme_font_size_override("font_size", (unit/2) + 1)
	$Score.size = Vector2($ScoreContainer.size.x, unit)
	$Score.position = Vector2($ScoreContainer.position.x, $ScoreContainer.position.y + unit)
	$Score.add_theme_font_size_override("font_size", (unit/2) + 1)
	
	$LevelContainer.size = Vector2(unit * 5, unit * 2)
	$LevelContainer.position = Vector2(contPosition.x + (unit * 10.5), contPosition.y + (unit * 11))
	$LevelLabel.size = Vector2($LevelContainer.size.x, unit)
	$LevelLabel.position = $LevelContainer.position
	$LevelLabel.add_theme_font_size_override("font_size", (unit/2) + 1)
	$Level.size = Vector2($LevelContainer.size.x, unit)
	$Level.position = Vector2($LevelContainer.position.x, $LevelContainer.position.y + unit)
	$Level.text = str(level)
	$Level.add_theme_font_size_override("font_size", (unit/2) + 1)
	
	$TimeContainer.size = Vector2(unit * 5, unit * 2)
	$TimeContainer.position = Vector2(contPosition.x + (unit * 10.5), contPosition.y + (unit * 13.5))
	$TimeLabel.size = Vector2($TimeContainer.size.x, unit)
	$TimeLabel.position = $TimeContainer.position
	$TimeLabel.add_theme_font_size_override("font_size", (unit/2) + 1)
	$Time.size = Vector2($TimeContainer.size.x, unit)
	$Time.position = Vector2($TimeContainer.position.x, $TimeContainer.position.y + unit)
	$Time.text = "00:00:00"
	$Time.add_theme_font_size_override("font_size", (unit/2) + 1)
	
	tetroid_bag = tetroid_types.duplicate()
	
	for i in 5:
		var future_tetroid = tetroid_bag.pick_random()
		future_tetroids.append(future_tetroid)
		tetroid_bag.erase(future_tetroid)
	drop_new_tetroid()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if run_time:
		time += _delta
		var seconds = floori(time) % 60
		var minutes = floori(time / 60)
		var milliseconds = floori((time - seconds - (minutes * 60)) * 100)
		
		milliseconds = str(milliseconds)
		if milliseconds.length() == 1: milliseconds = "0" + milliseconds
		seconds = str(seconds)
		if seconds.length() == 1: seconds = "0" + seconds
		minutes = str(minutes)
		if minutes.length() == 1: minutes = "0" + minutes
		
		$Time.text = minutes + ":" + seconds + ":" + milliseconds

var new_piece = true

func _on_tetroid_stopped(x1,y1,x2,y2,x3,y3,x4,y4) -> void:
	if new_piece:
		piece_matrix[y1][x1] = true
		piece_matrix[y2][x2] = true
		piece_matrix[y3][x3] = true
		piece_matrix[y4][x4] = true
		
		$DropSound.pitch_scale = [1.0,1.1,1.2,1.3].pick_random()
		$DropSound.play()
		
		var num_rows = 0
		if piece_matrix.has(full_row):
			$ScoreSound.play()
			
			
			var full_rows_indexes = []
			var curr = 0
			while piece_matrix.find(full_row,curr) != -1:
				var i = piece_matrix.find(full_row,curr)
				full_rows_indexes.push_back(i)
				curr = i + 1
				
			num_rows = full_rows_indexes.size()
			
			Input.start_joy_vibration(player, (0.125 * num_rows) + 0.5, 0, 0.75)
			
			var current_pieces = get_tree().get_nodes_in_group("pieces").filter(func(piece): return piece.get_parent().get_parent() == self)
			
			for x in 10:
				for y in full_rows_indexes:
					var piece = current_pieces.filter(func(p): return p.c.x == x and p.c.y == y)[0]
					piece.queue_free()
					current_pieces.erase(piece)
				await get_tree().create_timer(0.025).timeout
				
			for i in full_rows_indexes:
				current_pieces = get_tree().get_nodes_in_group("pieces").filter(func(piece): return piece.get_parent().get_parent() == self)
				var above_pieces = current_pieces.filter(func(piece): return piece.c.y < i)
				above_pieces.map(func(piece): piece.move_down())
				piece_matrix.remove_at(i)
					
				while piece_matrix.size() < 20:
					piece_matrix.push_front([false,false,false,false,false,false,false,false,false,false])
			
		
		if num_rows == 1:
			addScore(100 * level)
		elif num_rows == 2:
			addScore(300 * level)
		elif num_rows == 3:
			addScore(500 * level)
		elif num_rows == 4:
			addScore(800 * level)
			
		if num_rows > 0:
			combo += 1
		else:
			combo = -1	
		
		if combo > 0:
			addScore(combo * 50 * (level + 1))	
		
		level_lines += num_rows
		checkLevelUp()
		
		new_piece = false
		
		if piece_matrix[0][3] || piece_matrix[0][4] || piece_matrix[0][5] || piece_matrix[0][6]:
			gameOver()
		else:
			drop_new_tetroid()

func _on_soft_drop() -> void:
	addScore(1)
	
func _on_hard_drop() -> void:
	addScore(2)

func renderFutures():
	$FutureTetroid.setShape(future_tetroids[0])
	$FutureTetroid2.setShape(future_tetroids[1])
	$FutureTetroid3.setShape(future_tetroids[2])
	$FutureTetroid4.setShape(future_tetroids[3])
	$FutureTetroid5.setShape(future_tetroids[4])
	
func gameOver():
	run_time = false
	
	var current_pieces = get_tree().get_nodes_in_group("pieces").filter(func(piece): return piece.get_parent().get_parent() == self)
	
	for r in 20: 
		var pieces = current_pieces.filter(func(py): return py.c.y == r)
		for p in pieces:
			p.darken()
		
		await get_tree().create_timer(0.02).timeout
	
	$FutureTetroid.darken()
	$FutureTetroid2.darken()
	$FutureTetroid3.darken()
	$FutureTetroid4.darken()
	$FutureTetroid5.darken()
	
	var dimmed_font_color = Color("757575ff")
	
	$Score.add_theme_color_override("font_color", dimmed_font_color)
	$ScoreLabel.add_theme_color_override("font_color", dimmed_font_color)
	$Level.add_theme_color_override("font_color", dimmed_font_color)
	$LevelLabel.add_theme_color_override("font_color", dimmed_font_color)
	$Time.add_theme_color_override("font_color", dimmed_font_color)
	$TimeLabel.add_theme_color_override("font_color", dimmed_font_color)
	
	$ContainerTexture.modulate = Color("#404040")
	
	playspace_game_over.emit(player, score)
