extends CenterContainer

signal pressed

@onready var texture_rect: TextureRect = $TextureRect

func update_icon(new_texture: Texture2D) -> void:
	texture_rect.texture = new_texture

func _on_button_pressed() -> void:
	pressed.emit()
