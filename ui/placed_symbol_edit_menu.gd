extends Control

signal cycle_symbol_pressed(direction: int)
signal flip_symbol_h_pressed

@onready var name_label: Label = $PanelContainer/MarginContainer/HBoxContainer/VBoxContainer/NameLabel

var symbol_name: String
var symbol_first_position_2d: Vector2

func _ready() -> void:
	name_label.text = symbol_name


func _on_cycle_symbol_left_button_pressed() -> void:
	cycle_symbol_pressed.emit(-1)


func _on_cycle_symbol_right_button_pressed() -> void:
	cycle_symbol_pressed.emit(1)


func _on_flip_h_button_pressed() -> void:
	flip_symbol_h_pressed.emit()


func _on_mouse_entered() -> void:
	Global.mouse_in_ui += 1
	print('afj')


func _on_mouse_exited() -> void:
	Global.mouse_in_ui -= 1
