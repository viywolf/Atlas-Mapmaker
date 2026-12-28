extends Node

var screen_size: Vector2 
var mouse_in_ui: int = 0

func _ready() -> void:
	screen_size = get_viewport().get_visible_rect().size
