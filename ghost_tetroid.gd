extends Node2D

var piece_matrix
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
	chosen_piece = get_parent().chosen_piece
	
	unit = get_parent().unit
	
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
	
	piece_matrix = get_parent().get_parent().piece_matrix
	
	reset()
	
func check_down():
	if $Piece.c.y < 19 and $Piece2.c.y < 19 and $Piece3.c.y < 19 and $Piece4.c.y < 19:
		if !piece_matrix[$Piece.c.y+1][$Piece.c.x] and !piece_matrix[$Piece2.c.y+1][$Piece2.c.x] and !piece_matrix[$Piece3.c.y+1][$Piece3.c.x] and !piece_matrix[$Piece4.c.y+1][$Piece4.c.x]:
			return true
	return  false
	
func move_down():
	$Piece.move_down()
	$Piece2.move_down()
	$Piece3.move_down()
	$Piece4.move_down()
	
func reset():
	while check_down():
		move_down()
	

func _process(_delta: float) -> void:
	pass
	
