extends Node3D

@onready var main_camera: Camera3D = $MainCamera
@onready var symbol_placer: Node3D = $SymbolPlacer
@onready var map_edit_panel: Panel = $CanvasLayer/GUI/MapEditPanel
@onready var brush_control_panel: Control = $CanvasLayer/BrushControlPanel
@onready var toolbox_v_box_container: VBoxContainer = $CanvasLayer/GUI/Toolbar/ToolboxVBoxContainer


func _ready() -> void:
	map_edit_panel.symbol_selected.connect(symbol_placer.change_active_symbol_set)
	brush_control_panel.brush_size_slider.value_changed.connect(symbol_placer.change_brush_size)
	brush_control_panel.scatter_no_slider.value_changed.connect(symbol_placer.change_scatter_no)
	brush_control_panel.update_scale.connect(symbol_placer.change_scale_limits)
	symbol_placer.change_brush_size(brush_control_panel.brush_size_slider.value)
	symbol_placer.change_scatter_no(brush_control_panel.scatter_no_slider.value)
	
	for i in range(toolbox_v_box_container.get_child_count()):
		toolbox_v_box_container.get_child(i).pressed.connect(symbol_placer.swap_brush.bind(i))
