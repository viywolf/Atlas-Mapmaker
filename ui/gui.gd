extends Control

@onready var open_button: Button = $OpenButton
@onready var close_button: Button = $MapEditPanel/CloseButton

@onready var map_edit_panel: Panel = $MapEditPanel
@onready var toolbox_v_box_container: VBoxContainer = $Toolbar/ToolboxVBoxContainer

@onready var main_menu: Control = $MainMenu


func _ready() -> void:
	open_button.pressed.connect(map_edit_panel.open_self)
	open_button.mouse_entered.connect(_on_mouse_entered)
	open_button.mouse_exited.connect(_on_mouse_exited)
	close_button.mouse_entered.connect(_on_mouse_entered)
	close_button.mouse_exited.connect(_on_mouse_exited)
	
	
	for button: Button in toolbox_v_box_container.get_children():
		button.mouse_entered.connect(_on_mouse_entered)
		button.mouse_exited.connect(_on_mouse_exited)
		

func _on_map_edit_panel_menu_closed() -> void:
	open_button.show()


func _on_map_edit_panel_menu_opened() -> void:
	open_button.hide()


func _on_mouse_entered() -> void:
	Global.mouse_in_ui += 1


func _on_mouse_exited() -> void:
	Global.mouse_in_ui -= 1


func _on_main_menu_button_pressed() -> void:
	main_menu.open_menu()
