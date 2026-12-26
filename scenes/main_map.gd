extends Node3D

@onready var main_camera: Camera3D = $MainCamera
@onready var symbol_placer: Node3D = $SymbolPlacer
@onready var map_edit_panel: Panel = $CanvasLayer/GUI/MapEditPanel
@onready var brush_control_panel: Control = $CanvasLayer/BrushControlPanel


func _ready() -> void:
	map_edit_panel.symbol_selected.connect(symbol_placer.change_active_symbol_set)
	brush_control_panel.brush_size_slider.value_changed.connect(symbol_placer.change_brush_size)
	brush_control_panel.scatter_no_slider.value_changed.connect(symbol_placer.change_scatter_no)
