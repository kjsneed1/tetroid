extends Node2D

var unit
var small

func move_down():
	position += Vector2(0,small)
	
func move_up():
	position -= Vector2(0,small)
	
func move_left():
	position -= Vector2(small,0)
	
func move_right():
	position += Vector2(small,0)
	
func _ready() -> void:
	unit = get_parent().get_parent().unit
	small = unit * 2.0 / 3.0
	var texture_unit_ratio = float(small)/$TextureSprite.texture.get_width()
	$TextureSprite.scale = Vector2(texture_unit_ratio,texture_unit_ratio)
	$TextureSprite.position = Vector2(small/2,small/2)
	
func darken():
	$TextureSprite.modulate = Color("#323232")

func _process(_delta: float) -> void:
	pass
