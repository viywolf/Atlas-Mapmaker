extends CenterContainer

signal pressed

@onready var texture_rect: TextureRect = $TextureRect

func update_icon(new_texture: Texture2D) -> void:
	texture_rect.texture = new_texture

func _on_button_pressed() -> void:
	pressed.emit()


# Make sure that the first child is the button so in symbol_category_select
# it connects the button mouse_entered to update Global.mouse_in_ui
