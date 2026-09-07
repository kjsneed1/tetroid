extends Node

@export var tetroid_scene: PackedScene

var num_pieces = 0

var unit = 30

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

func drop_new_tetroid():
	var contPosition = $Container.position
	var new_tetroid = tetroid_scene.instantiate()
	new_tetroid.connect("tetroid_stopped", _on_tetroid_stopped)
	new_tetroid.position = Vector2(contPosition.x + (unit * 3), contPosition.y)
	add_child(new_tetroid)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Container.size = Vector2(unit * 10, unit * 20)
	drop_new_tetroid()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

var new_piece = true

func _on_tetroid_stopped(x1,y1,x2,y2,x3,y3,x4,y4) -> void:
	if new_piece:
		piece_matrix[y1][x1] = true
		piece_matrix[y2][x2] = true
		piece_matrix[y3][x3] = true
		piece_matrix[y4][x4] = true
		
		while piece_matrix.has(full_row):
			var i = piece_matrix.find(full_row)
			
			var current_pieces = get_tree().get_nodes_in_group("pieces")
			
			var pieces_to_clear = current_pieces.filter(func(piece): return piece.c.y == i)
			pieces_to_clear.map(func(piece): piece.queue_free())
			
			current_pieces = get_tree().get_nodes_in_group("pieces")
			var above_pieces = current_pieces.filter(func(piece): return piece.c.y < i)
			above_pieces.map(func(piece): piece.move_down())
			
			piece_matrix.remove_at(i)
				
			while piece_matrix.size() < 20:
				piece_matrix.push_front([false,false,false,false,false,false,false,false,false,false])

		if piece_matrix[0][4]:
			print("Game over!")
		else:
			drop_new_tetroid()
			pass
			
		new_piece = false
