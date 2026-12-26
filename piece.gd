extends Node2D

var unit
var c = Vector2(3,0)

func move_down():
	position += Vector2(0,unit)
	c.y += 1
	
func move_up():
	position -= Vector2(0,unit)
	c.y -= 1
	
func move_left():
	position -= Vector2(unit,0)
	c.x -= 1
	
func move_right():
	position += Vector2(unit,0)
	c.x += 1
	
func _ready() -> void:
	unit = get_parent().get_parent().unit
	var texture_unit_ratio = unit/$TextureSprite.texture.get_width()
	$TextureSprite.scale = Vector2(texture_unit_ratio,texture_unit_ratio)
	$TextureSprite.position = Vector2(unit/2,unit/2)
	
func darken():
	$TextureSprite.modulate = Color("#323232")

func _process(_delta: float) -> void:
	pass
