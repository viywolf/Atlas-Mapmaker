extends Control

signal cycle_symbol_pressed(direction: int)
signal flip_symbol_h_pressed
signal move_button_held
signal scale_changed(new_scale: float)

@onready var name_label: Label = $PanelContainer/MarginContainer/HBoxContainer/VBoxContainer/NameLabel
@onready var scale_input: SpinBox = $PanelContainer/MarginContainer/HBoxContainer/VBoxContainer/HBoxContainer/ScaleInput

var symbol_name: String
var symbol_first_position_2d: Vector2

var default_scale: float = 1

var is_move_button_down: bool = false

func _ready() -> void:
	name_label.text = symbol_name
	scale_input.value = default_scale
	
	
func _process(_delta: float) -> void:
	if is_move_button_down:
		move_button_held.emit()


func _on_cycle_symbol_left_button_pressed() -> void:
	cycle_symbol_pressed.emit(-1)


func _on_cycle_symbol_right_button_pressed() -> void:
	cycle_symbol_pressed.emit(1)


func _on_flip_h_button_pressed() -> void:
	flip_symbol_h_pressed.emit()


func _on_mouse_entered() -> void:
	Global.mouse_in_ui += 1


func _on_mouse_exited() -> void:
	Global.mouse_in_ui -= 1


func _on_move_button_button_down() -> void:
	is_move_button_down = true
	Global.mouse_in_ui += 1


func _on_move_button_button_up() -> void:
	is_move_button_down = false
	Global.mouse_in_ui -= 1


func _on_scale_input_value_changed(value: float) -> void:
	scale_changed.emit(value)
