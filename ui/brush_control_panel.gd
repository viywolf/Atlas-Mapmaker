extends Control

signal update_scale(min_scale: float, max_scale, float)

@onready var brush_size_slider: HSlider = $PanelContainer/MarginContainer/HBoxContainer/CenterContainer/BrushSizeSlider
@onready var scatter_no_slider: HSlider = $PanelContainer/MarginContainer/HBoxContainer/CenterContainer2/ScatterNoSlider
@onready var brush_size_label: Label = $PanelContainer/MarginContainer/HBoxContainer/TEMPPANEL/BrushSizeLabel
@onready var scatter_label: Label = $PanelContainer/MarginContainer/HBoxContainer/TEMPPANEL2/ScatterLabel
@onready var min_scale_label: Label = $PanelContainer/MarginContainer/HBoxContainer/MinSizeContainer/MinScaleLabel
@onready var min_scale_spin_box: SpinBox = $PanelContainer/MarginContainer/HBoxContainer/MinSizeContainer/MinScaleSpinBox
@onready var max_scale_label: Label = $PanelContainer/MarginContainer/HBoxContainer/MaxSizeContainer/MaxScaleLabel
@onready var max_scale_spin_box: SpinBox = $PanelContainer/MarginContainer/HBoxContainer/MaxSizeContainer/MaxScaleSpinBox

@onready var all_ui = [
	brush_size_slider,
	scatter_no_slider,
	brush_size_label,
	scatter_label,
	min_scale_label,
	min_scale_spin_box,
	max_scale_label,
	max_scale_spin_box,
]

func _ready() -> void:
	for control: Control in all_ui:
		control.mouse_entered.connect(_on_mouse_entered)
		control.mouse_exited.connect(_on_mouse_exited)


func _process(_delta: float) -> void:
	brush_size_label.text = "Brush Size: %s" % [brush_size_slider.value]
	scatter_label.text = "Scatter: %s" % [scatter_no_slider.value]


func _on_mouse_entered() -> void:
	Global.mouse_in_ui += 1


func _on_mouse_exited() -> void:
	Global.mouse_in_ui -= 1


func _on_min_scale_spin_box_value_changed(value: float) -> void:
	if value > max_scale_spin_box.value:
		max_scale_spin_box.value = value
	update_scale.emit(value, max_scale_spin_box.value)


func _on_max_scale_spin_box_value_changed(value: float) -> void:
	if value < min_scale_spin_box.value:
		min_scale_spin_box.value = value
	update_scale.emit(min_scale_spin_box.value, value)
