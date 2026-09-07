extends Node2D

signal tetroid_stopped(x1,y1,x2,y2,x3,y3,x4,y4)
var falling = true
var piece_matrix
var id
var chosen_piece
var unit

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

func _ready() -> void:
	unit = get_parent().unit
	
	chosen_piece = tetroid_types.pick_random()
	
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
	
	id = get_parent().num_pieces
	get_parent().num_pieces += 1
	
func check_left():
	return $Piece.c.x > 0 and !piece_matrix[$Piece.c.y][$Piece.c.x-1] and $Piece2.c.x > 0 and !piece_matrix[$Piece2.c.y][$Piece2.c.x-1] and $Piece3.c.x > 0 and !piece_matrix[$Piece3.c.y][$Piece3.c.x-1] and $Piece4.c.x > 0 and !piece_matrix[$Piece4.c.y][$Piece4.c.x-1]

func check_right():
	return $Piece.c.x < 9 and !piece_matrix[$Piece.c.y][$Piece.c.x+1] and $Piece2.c.x < 9 and !piece_matrix[$Piece2.c.y][$Piece2.c.x+1] and $Piece3.c.x < 9 and !piece_matrix[$Piece3.c.y][$Piece3.c.x+1] and $Piece4.c.x < 9 and !piece_matrix[$Piece4.c.y][$Piece4.c.x+1]
	
func check_down():
	if $Piece.c.y < 19 and $Piece2.c.y < 19 and $Piece3.c.y < 19 and $Piece4.c.y < 19:
		if !piece_matrix[$Piece.c.y+1][$Piece.c.x] and !piece_matrix[$Piece2.c.y+1][$Piece2.c.x] and !piece_matrix[$Piece3.c.y+1][$Piece3.c.x] and !piece_matrix[$Piece4.c.y+1][$Piece4.c.x]:
			return true
	return  false

func _process(delta: float) -> void:
	if falling :
		if Input.is_action_just_pressed("move_left") and check_left():
			$Piece.move_left()
			$Piece2.move_left()
			$Piece3.move_left()
			$Piece4.move_left()
		if Input.is_action_just_pressed("move_right") and check_right():
			$Piece.move_right()
			$Piece2.move_right()
			$Piece3.move_right()
			$Piece4.move_right()
		if Input.is_action_just_pressed("turn_left"):
			var last_positions = tetroid_type_positions[chosen_piece][current_rotation]
			
			current_rotation -= 1
			if current_rotation == -1:
				current_rotation = 3
				
			var new_positions = tetroid_type_positions[chosen_piece][current_rotation]
			
			$Piece.c += new_positions[0] - last_positions[0]
			$Piece2.c += new_positions[1] - last_positions[1]
			$Piece3.c += new_positions[2] - last_positions[2]
			$Piece4.c += new_positions[3] - last_positions[3]
			
			$Piece.position += (new_positions[0] - last_positions[0]) * unit
			$Piece2.position += (new_positions[1] - last_positions[1]) * unit
			$Piece3.position += (new_positions[2] - last_positions[2]) * unit
			$Piece4.position += (new_positions[3] - last_positions[3]) * unit
			
		if Input.is_action_just_pressed("turn_right"):
			var last_positions = tetroid_type_positions[chosen_piece][current_rotation]
			
			current_rotation += 1
			if current_rotation == 4:
				current_rotation = 0
				
			var new_positions = tetroid_type_positions[chosen_piece][current_rotation]
			
			$Piece.c += new_positions[0] - last_positions[0]
			$Piece2.c += new_positions[1] - last_positions[1]
			$Piece3.c += new_positions[2] - last_positions[2]
			$Piece4.c += new_positions[3] - last_positions[3]
			
			$Piece.position += (new_positions[0] - last_positions[0]) * unit
			$Piece2.position += (new_positions[1] - last_positions[1]) * unit
			$Piece3.position += (new_positions[2] - last_positions[2]) * unit
			$Piece4.position += (new_positions[3] - last_positions[3]) * unit

func _on_piece_stopped() -> void:
	$FallTime.stop()
	falling = false
	
	tetroid_stopped.emit($Piece.c.x,$Piece.c.y,$Piece2.c.x,$Piece2.c.y,$Piece3.c.x,$Piece3.c.y,$Piece4.c.x,$Piece4.c.y)
	
func _on_fall_time_timeout() -> void:
	get_parent().new_piece = true
	if falling:
		if check_down():
			$Piece.move_down()
			$Piece2.move_down()
			$Piece3.move_down()
			$Piece4.move_down()
		else:
			_on_piece_stopped()
