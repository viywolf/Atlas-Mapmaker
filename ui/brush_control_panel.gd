extends Control

@onready var brush_size_slider: HSlider = $PanelContainer/MarginContainer/HBoxContainer/CenterContainer/BrushSizeSlider
@onready var scatter_no_slider: HSlider = $PanelContainer/MarginContainer/HBoxContainer/CenterContainer2/ScatterNoSlider
@onready var brush_size_label: Label = $PanelContainer/MarginContainer/HBoxContainer/TEMPPANEL/BrushSizeLabel
@onready var scatter_label: Label = $PanelContainer/MarginContainer/HBoxContainer/TEMPPANEL2/ScatterLabel


func _process(_delta: float) -> void:
	brush_size_label.text = "Brush Size: %s" % [brush_size_slider.value]
	scatter_label.text = "Scatter: %s" % [scatter_no_slider.value]


func _on_panel_container_mouse_entered() -> void:
	Global.mouse_in_ui += 1


func _on_panel_container_mouse_exited() -> void:
	Global.mouse_in_ui -= 1
