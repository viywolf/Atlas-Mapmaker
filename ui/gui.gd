extends Control

@onready var open_button: Button = $OpenButton
@onready var map_edit_panel: Panel = $MapEditPanel

func _ready() -> void:
	open_button.pressed.connect(map_edit_panel.open_self)

func _on_map_edit_panel_menu_closed() -> void:
	open_button.show()


func _on_map_edit_panel_menu_opened() -> void:
	open_button.hide()
