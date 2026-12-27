extends Node2D

signal tetroid_stopped(x1,y1,x2,y2,x3,y3,x4,y4)
signal soft_drop()
signal hard_drop()

var falling = true
var piece_matrix
var chosen_piece
var unit
var can_move_down = true
var can_move_side = true
var can_play_move_sound = true

var current_rotation = 0

var tetroid_types = ["I","L","J","O","T","S","Z"]

var tetroid_type_positions = {
	"I":[
		[Vector2(0,1), Vector2(1,1), Vector2(2,1), Vector2(3,1)],
		[Vector2(2,0), Vector2(2,1), Vector2(2,2), Vector2(2,3)],
		[Vector2(0,2), Vector2(1,2), Vector2(2,2), Vector2(3,2)],
		[Vector2(1,0), Vector2(1,1), Vector2(1,2), Vector2(1,3)],
		],
	"L":[
		[Vector2(0,1), Vector2(1,1), Vector2(2,1), Vector2(2,0)],
		[Vector2(1,0), Vector2(1,1), Vector2(1,2), Vector2(2,2)],
		[Vector2(0,1), Vector2(1,1), Vector2(2,1), Vector2(0,2)],
		[Vector2(0,0), Vector2(1,0), Vector2(1,1), Vector2(1,2)],
		],
	"J":[
		[Vector2(0,0), Vector2(0,1), Vector2(1,1), Vector2(2,1)],
		[Vector2(1,0), Vector2(2,0), Vector2(1,1), Vector2(1,2)],
		[Vector2(0,1), Vector2(1,1), Vector2(2,1), Vector2(2,2)],
		[Vector2(1,0), Vector2(1,1), Vector2(0,2), Vector2(1,2)],
		],
	"O":[
		[Vector2(1,0), Vector2(2,0), Vector2(1,1), Vector2(2,1)],
		[Vector2(1,0), Vector2(2,0), Vector2(1,1), Vector2(2,1)],
		[Vector2(1,0), Vector2(2,0), Vector2(1,1), Vector2(2,1)],
		[Vector2(1,0), Vector2(2,0), Vector2(1,1), Vector2(2,1)],
		],
	"T":[
		[Vector2(1,0), Vector2(0,1), Vector2(1,1), Vector2(2,1)],
		[Vector2(1,0), Vector2(1,1), Vector2(2,1), Vector2(1,2)],
		[Vector2(0,1), Vector2(1,1), Vector2(2,1), Vector2(1,2)],
		[Vector2(1,0), Vector2(0,1), Vector2(1,1), Vector2(1,2)],
		],
	"S":[
		[Vector2(1,0), Vector2(2,0), Vector2(0,1), Vector2(1,1)],
		[Vector2(1,0), Vector2(1,1), Vector2(2,1), Vector2(2,2)],
		[Vector2(1,1), Vector2(2,1), Vector2(0,2), Vector2(1,2)],
		[Vector2(0,0), Vector2(0,1), Vector2(1,1), Vector2(1,2)],
		],
	"Z":[
		[Vector2(0,0), Vector2(1,0), Vector2(1,1), Vector2(2,1)],
		[Vector2(2,0), Vector2(1,1), Vector2(2,1), Vector2(1,2)],
		[Vector2(0,1), Vector2(1,1), Vector2(1,2), Vector2(2,2)],
		[Vector2(1,0), Vector2(0,1), Vector2(1,1), Vector2(0,2)],
		],
}

var tetroid_type_colors = {
	"I": 'res://images/pieceTextures/Piece texture teal.png',
	"L": 'res://images/pieceTextures/Piece texture orange.png',
	"J": 'res://images/pieceTextures/Piece texture blue.png',
	"O": 'res://images/pieceTextures/Piece texture yellow.png',
	"T": 'res://images/pieceTextures/Piece texture purple.png',
	"S": 'res://images/pieceTextures/Piece texture green.png',
	"Z": 'res://images/pieceTextures/Piece texture red.png',
}

var turn_left_tests = [
	[[0,0],[+1,0],[+1,-1],[0,+2],[+1,+2]],
	[[0,0],[+1,0],[+1,+1],[0,-2],[+1,-2]],
	[[0,0],[-1,0],[-1,-1],[0,+2],[-1,+2]],
	[[0,0],[-1,0],[-1,+1],[0,-2],[-1,-2]]

]
var turn_left_i_tests = [
	[[0,0],[-1,0],[+2,0],[-1,-2],[+2,+1]],
	[[0,0],[+2,0],[-1,0],[+2,-1],[-1,+2]],
	[[0,0],[+1,0],[-2,0],[+1,+2],[-2,-1]],
	[[0,0],[-2,0],[+1,0],[-2,+1],[+1,-2]]

]
var turn_right_tests = [
	[[0,0],[-1,0],[-1,-1],[0,+2],[-1,+2]],
	[[0,0],[+1,0],[+1,+1],[0,-2],[+1,-2]],
	[[0,0],[+1,0],[+1,-1],[0,+2],[+1,+2]],
	[[0,0],[-1,0],[-1,+1],[0,-2],[-1,-2]]
]
var turn_right_i_tests = [
	[[0,0],[-2,0],[+1,0],[-2,+1],[+1,-2]],
	[[0,0],[-1,0],[+2,0],[-1,-2],[+2,+1]],
	[[0,0],[+2,0],[-1,0],[+2,-1],[-1,+2]],
	[[0,0],[+1,0],[-2,0],[+1,+2],[-2,-1]]
]

var level = 0
var level_fall_time = [1.252,1.398,1.582,1.821,2.146,2.613,3.339,4.623,7.512,10.016,12.02,12.02,12.02,15.025,15.025,15.025,20.033,20.033,20.033,30.049,30.049,30.049,30.049,30.049,30.049,30.049,30.049,30.049,30.049,60.099]

var player = "1"

func _ready() -> void:
	
	unit = get_parent().unit
	level = get_parent().level
	
	$FallTime.wait_time = 1/level_fall_time[level]
	$FallTime.start()
	
	$FinalInputTimer.wait_time = [$FallTime.wait_time * 0.8,0.25].max()
	
	if chosen_piece == "I":
		turn_left_tests = turn_left_i_tests
		turn_right_tests = turn_right_i_tests
	
	var chosen_piece_positions = tetroid_type_positions[chosen_piece]

	for i in chosen_piece_positions[0][0].x:
		$Piece.move_right()
	for i in chosen_piece_positions[0][0].y:
		$Piece.move_down()
		
	for i in chosen_piece_positions[0][1].x:
		$Piece2.move_right()
	for i in chosen_piece_positions[0][1].y:
		$Piece2.move_down()
		
	for i in chosen_piece_positions[0][2].x:
		$Piece3.move_right()
	for i in chosen_piece_positions[0][2].y:
		$Piece3.move_down()
		
	for i in chosen_piece_positions[0][3].x:
		$Piece4.move_right()
	for i in chosen_piece_positions[0][3].y:
		$Piece4.move_down()
	
	var chosen_piece_color = tetroid_type_colors[chosen_piece]
		
	var texture = load(chosen_piece_color)
	$Piece/TextureSprite.texture = texture
	$Piece2/TextureSprite.texture = texture
	$Piece3/TextureSprite.texture = texture
	$Piece4/TextureSprite.texture = texture
	
	piece_matrix = get_parent().piece_matrix
	
func check_left():
	return $Piece.c.x > 0 and !piece_matrix[$Piece.c.y][$Piece.c.x-1] and $Piece2.c.x > 0 and !piece_matrix[$Piece2.c.y][$Piece2.c.x-1] and $Piece3.c.x > 0 and !piece_matrix[$Piece3.c.y][$Piece3.c.x-1] and $Piece4.c.x > 0 and !piece_matrix[$Piece4.c.y][$Piece4.c.x-1]

func check_right():
	return $Piece.c.x < 9 and !piece_matrix[$Piece.c.y][$Piece.c.x+1] and $Piece2.c.x < 9 and !piece_matrix[$Piece2.c.y][$Piece2.c.x+1] and $Piece3.c.x < 9 and !piece_matrix[$Piece3.c.y][$Piece3.c.x+1] and $Piece4.c.x < 9 and !piece_matrix[$Piece4.c.y][$Piece4.c.x+1]
	
func check_down():
	if falling:
		if $Piece.c.y < 19 and $Piece2.c.y < 19 and $Piece3.c.y < 19 and $Piece4.c.y < 19:
			if !piece_matrix[$Piece.c.y+1][$Piece.c.x] and !piece_matrix[$Piece2.c.y+1][$Piece2.c.x] and !piece_matrix[$Piece3.c.y+1][$Piece3.c.x] and !piece_matrix[$Piece4.c.y+1][$Piece4.c.x]:
				return true
		return  false

func set_ghost():
	$GhostTetroid/Piece.position = $Piece.position
	$GhostTetroid/Piece2.position = $Piece2.position
	$GhostTetroid/Piece3.position = $Piece3.position
	$GhostTetroid/Piece4.position = $Piece4.position
	
	$GhostTetroid/Piece.c = $Piece.c
	$GhostTetroid/Piece2.c = $Piece2.c
	$GhostTetroid/Piece3.c = $Piece3.c
	$GhostTetroid/Piece4.c = $Piece4.c
	
	$GhostTetroid.reset()

func move_left():
	$Piece.move_left()
	$Piece2.move_left()
	$Piece3.move_left()
	$Piece4.move_left()
	set_ghost()
	
func move_right():
	$Piece.move_right()
	$Piece2.move_right()
	$Piece3.move_right()
	$Piece4.move_right()
	set_ghost()
	
func move_down():
	$Piece.move_down()
	$Piece2.move_down()
	$Piece3.move_down()
	$Piece4.move_down()

func _process(_delta: float) -> void:
	if falling :
		if Input.is_action_pressed("move_left_" + player) and check_left():
			if can_move_side:
				if can_play_move_sound:
					$MoveSound.pitch_scale = 1
					$MoveSound.volume_db = 0
					$MoveSound.play()
					can_play_move_sound = false
				else:
					$MoveSound.pitch_scale = 0.9
					$MoveSound.volume_db = -9
					$MoveSound.play()
				finalMoveCheck()
				move_left()
				can_move_side = false
				$SideInputTimer.start()
				
		if Input.is_action_just_released("move_left_" + player):
			can_play_move_sound = true
			can_move_side = true
			$SideInputTimer.wait_time = 0.2
		
		if Input.is_action_pressed("move_right_" + player) and check_right():
			if can_move_side:
				if can_play_move_sound:
					$MoveSound.pitch_scale = 1
					$MoveSound.volume_db = 0
					$MoveSound.play()
					can_play_move_sound = false
				else:
					$MoveSound.pitch_scale = 0.9
					$MoveSound.volume_db = -9
					$MoveSound.play()
				finalMoveCheck()
				move_right()
				can_move_side = false
				$SideInputTimer.start()
				
		if Input.is_action_just_released("move_right_" + player):
			can_play_move_sound = true
			can_move_side = true
			$SideInputTimer.wait_time = 0.2
		
		if Input.is_action_pressed("move_down_" + player) and check_down():
			if can_move_down:
				$MoveSound.pitch_scale = 0.9
				$MoveSound.volume_db = -9
				$MoveSound.play()
				move_down()
				soft_drop.emit()
				can_move_down = false
				$DownInputTimer.start()
		
		if Input.is_action_just_pressed("drop_" + player):
			Input.start_joy_vibration(int(player), 1.0, 0, 0.1)
			while check_down():
				move_down()
				hard_drop.emit()
			$FallTime.stop()
			falling = false
			$GhostTetroid.queue_free()
			tetroid_stopped.emit($Piece.c.x,$Piece.c.y,$Piece2.c.x,$Piece2.c.y,$Piece3.c.x,$Piece3.c.y,$Piece4.c.x,$Piece4.c.y)
			
		
		if Input.is_action_just_pressed("turn_left_" + player):
			$TurnSound.play()
			
			var last_positions = tetroid_type_positions[chosen_piece][current_rotation]
			
			var new_rotation = current_rotation
			new_rotation -= 1
			if new_rotation == -1:
				new_rotation = 3
				
			var new_positions = tetroid_type_positions[chosen_piece][new_rotation]
			
			var transform_c_1 = $Piece.c + new_positions[0] - last_positions[0]
			var transform_c_2 = $Piece2.c + new_positions[1] - last_positions[1]
			var transform_c_3 = $Piece3.c + new_positions[2] - last_positions[2]
			var transform_c_4 = $Piece4.c + new_positions[3] - last_positions[3]
			
			var transform_p_1 = $Piece.position + ((new_positions[0] - last_positions[0]) * unit)
			var transform_p_2 = $Piece2.position + ((new_positions[1] - last_positions[1]) * unit)
			var transform_p_3 = $Piece3.position + ((new_positions[2] - last_positions[2]) * unit)
			var transform_p_4 = $Piece4.position + ((new_positions[3] - last_positions[3]) * unit)
			
			#Run wall kick tests (make sure turning does not intersect with places pieces or the wall)
			var can_turn = false
			var current_tests = turn_left_tests[current_rotation]
			
			for i in current_tests:
				var test_y_1 = transform_c_1.y + i[1]
				var test_x_1 = transform_c_1.x + i[0]
				var test_y_2 = transform_c_2.y + i[1]
				var test_x_2 = transform_c_2.x + i[0]
				var test_y_3 = transform_c_3.y + i[1]
				var test_x_3 = transform_c_3.x + i[0]
				var test_y_4 = transform_c_4.y + i[1]
				var test_x_4 = transform_c_4.x + i[0]
				
				if (!(test_y_1 < 0 or test_y_2 < 0 or test_y_3 < 0 or test_y_4 < 0)
				and !(test_y_1 > 19 or test_y_2 > 19 or test_y_3 > 19 or test_y_4 > 19)
				and !(test_x_1 < 0 or test_x_2 < 0 or test_x_3 < 0 or test_x_4 < 0)
				and !(test_x_1 > 9 or test_x_2 > 9 or test_x_3 > 9 or test_x_4 > 9)
				and can_turn == false):
					if !(piece_matrix[test_y_1][test_x_1] or piece_matrix[test_y_2][test_x_2]  or piece_matrix[test_y_3][test_x_3] or piece_matrix[test_y_4][test_x_4]):
						transform_c_1.y = transform_c_1.y + i[1]
						transform_c_1.x = transform_c_1.x + i[0]
						transform_c_2.y = transform_c_2.y + i[1]
						transform_c_2.x = transform_c_2.x + i[0]
						transform_c_3.y = transform_c_3.y + i[1]
						transform_c_3.x = transform_c_3.x + i[0]
						transform_c_4.y = transform_c_4.y + i[1]
						transform_c_4.x = transform_c_4.x + i[0]
						
						transform_p_1.y = transform_p_1.y + i[1] * unit
						transform_p_1.x = transform_p_1.x + i[0] * unit
						transform_p_2.y = transform_p_2.y + i[1] * unit
						transform_p_2.x = transform_p_2.x + i[0] * unit
						transform_p_3.y = transform_p_3.y + i[1] * unit
						transform_p_3.x = transform_p_3.x + i[0] * unit
						transform_p_4.y = transform_p_4.y + i[1] * unit
						transform_p_4.x = transform_p_4.x + i[0] * unit
						
						$Piece.c = transform_c_1
						$Piece2.c = transform_c_2
						$Piece3.c = transform_c_3
						$Piece4.c = transform_c_4
						
						$Piece.position = transform_p_1
						$Piece2.position = transform_p_2
						$Piece3.position = transform_p_3
						$Piece4.position = transform_p_4
						
						current_rotation = new_rotation
						
						finalMoveCheck()
						
						set_ghost()
						
						can_turn = true
			
		if Input.is_action_just_pressed("turn_right_" + player):
			$TurnSound.play()
			
			var last_positions = tetroid_type_positions[chosen_piece][current_rotation]
			
			var new_rotation = current_rotation
			new_rotation += 1
			if new_rotation == 4:
				new_rotation = 0
				
			var new_positions = tetroid_type_positions[chosen_piece][new_rotation]
			
			var transform_c_1 = $Piece.c + new_positions[0] - last_positions[0]
			var transform_c_2 = $Piece2.c + new_positions[1] - last_positions[1]
			var transform_c_3 = $Piece3.c + new_positions[2] - last_positions[2]
			var transform_c_4 = $Piece4.c + new_positions[3] - last_positions[3]
			
			var transform_p_1 = $Piece.position + ((new_positions[0] - last_positions[0]) * unit)
			var transform_p_2 = $Piece2.position + ((new_positions[1] - last_positions[1]) * unit)
			var transform_p_3 = $Piece3.position + ((new_positions[2] - last_positions[2]) * unit)
			var transform_p_4 = $Piece4.position + ((new_positions[3] - last_positions[3]) * unit)
			
			#Run wall kick tests (make sure turning does not intersect with places pieces or the wall)
			var can_turn = false
			var current_tests = turn_right_tests[current_rotation]
			
			for i in current_tests:
				var test_y_1 = transform_c_1.y + i[1]
				var test_x_1 = transform_c_1.x + i[0]
				var test_y_2 = transform_c_2.y + i[1]
				var test_x_2 = transform_c_2.x + i[0]
				var test_y_3 = transform_c_3.y + i[1]
				var test_x_3 = transform_c_3.x + i[0]
				var test_y_4 = transform_c_4.y + i[1]
				var test_x_4 = transform_c_4.x + i[0]
				
				if (!(test_y_1 < 0 or test_y_2 < 0 or test_y_3 < 0 or test_y_4 < 0)
				and !(test_y_1 > 19 or test_y_2 > 19 or test_y_3 > 19 or test_y_4 > 19)
				and !(test_x_1 < 0 or test_x_2 < 0 or test_x_3 < 0 or test_x_4 < 0)
				and !(test_x_1 > 9 or test_x_2 > 9 or test_x_3 > 9 or test_x_4 > 9)
				and can_turn == false):
					if !(piece_matrix[test_y_1][test_x_1] or piece_matrix[test_y_2][test_x_2]  or piece_matrix[test_y_3][test_x_3] or piece_matrix[test_y_4][test_x_4]):
						transform_c_1.y = transform_c_1.y + i[1]
						transform_c_1.x = transform_c_1.x + i[0]
						transform_c_2.y = transform_c_2.y + i[1]
						transform_c_2.x = transform_c_2.x + i[0]
						transform_c_3.y = transform_c_3.y + i[1]
						transform_c_3.x = transform_c_3.x + i[0]
						transform_c_4.y = transform_c_4.y + i[1]
						transform_c_4.x = transform_c_4.x + i[0]
						
						transform_p_1.y = transform_p_1.y + i[1] * unit
						transform_p_1.x = transform_p_1.x + i[0] * unit
						transform_p_2.y = transform_p_2.y + i[1] * unit
						transform_p_2.x = transform_p_2.x + i[0] * unit
						transform_p_3.y = transform_p_3.y + i[1] * unit
						transform_p_3.x = transform_p_3.x + i[0] * unit
						transform_p_4.y = transform_p_4.y + i[1] * unit
						transform_p_4.x = transform_p_4.x + i[0] * unit
						
						$Piece.c = transform_c_1
						$Piece2.c = transform_c_2
						$Piece3.c = transform_c_3
						$Piece4.c = transform_c_4
						
						$Piece.position = transform_p_1
						$Piece2.position = transform_p_2
						$Piece3.position = transform_p_3
						$Piece4.position = transform_p_4
						
						current_rotation = new_rotation
						
						finalMoveCheck()
						
						set_ghost()
						
						can_turn = true

var final_move = false
var last_moves = 0

func finalMoveCheck():
	if final_move == true and last_moves <= 8:
		$FinalInputTimer.stop()
		$FinalInputTimer.start()
		last_moves += 1

func on_piece_stopped() -> void:
	if !final_move:
		final_move = true
		$FinalInputTimer.start()
		await $FinalInputTimer.timeout
		if !check_down() && falling:
			Input.start_joy_vibration(int(player), 1.0, 0, 0.1)
			$FallTime.stop()
			$GhostTetroid.queue_free()
			falling = false
			tetroid_stopped.emit($Piece.c.x,$Piece.c.y,$Piece2.c.x,$Piece2.c.y,$Piece3.c.x,$Piece3.c.y,$Piece4.c.x,$Piece4.c.y)
		else:
			last_moves = 0
			final_move = false
			$FinalInputTimer.wait_time *= 0.8
	
func _on_fall_time_timeout() -> void:
	if falling:
		if check_down():
			move_down()
			if !check_down():
				on_piece_stopped()
		else:
			on_piece_stopped()

func _on_down_input_timer_timeout() -> void:
	can_move_down = true

func _on_side_input_timer_timeout() -> void:
	if can_move_side == false:
		can_move_side = true
		$SideInputTimer.wait_time = 0.05
