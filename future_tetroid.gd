extends Node2D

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
	pass

func setShape(chosen_piece):
	var chosen_piece_positions = tetroid_type_positions[chosen_piece]
	
	$FuturePiece.position = Vector2.ZERO
	$FuturePiece2.position = Vector2.ZERO
	$FuturePiece3.position = Vector2.ZERO
	$FuturePiece4.position = Vector2.ZERO

	for i in chosen_piece_positions[0][0].x:
		$FuturePiece.move_right()
	for i in chosen_piece_positions[0][0].y:
		$FuturePiece.move_down()
		
	for i in chosen_piece_positions[0][1].x:
		$FuturePiece2.move_right()
	for i in chosen_piece_positions[0][1].y:
		$FuturePiece2.move_down()
		
	for i in chosen_piece_positions[0][2].x:
		$FuturePiece3.move_right()
	for i in chosen_piece_positions[0][2].y:
		$FuturePiece3.move_down()
		
	for i in chosen_piece_positions[0][3].x:
		$FuturePiece4.move_right()
	for i in chosen_piece_positions[0][3].y:
		$FuturePiece4.move_down()
	
	var chosen_piece_color = tetroid_type_colors[chosen_piece]
		
	var texture = load(chosen_piece_color)
	$FuturePiece/TextureSprite.texture = texture
	$FuturePiece2/TextureSprite.texture = texture
	$FuturePiece3/TextureSprite.texture = texture
	$FuturePiece4/TextureSprite.texture = texture

func _process(_delta: float) -> void:
	pass
	
func darken():
	$FuturePiece.darken()
	$FuturePiece2.darken()
	$FuturePiece3.darken()
	$FuturePiece4.darken()
