extends Node3D

@onready var main_camera: Camera3D = $MainCamera
@onready var symbol_placer: Node3D = $SymbolPlacer
@onready var map_edit_panel: Panel = $CanvasLayer/GUI/MapEditPanel


func _ready() -> void:
	main_camera.clicked_in_3d_space.connect(symbol_placer.place_symbol)
	map_edit_panel.symbol_selected.connect(symbol_placer.change_active_symbol_set)
	
