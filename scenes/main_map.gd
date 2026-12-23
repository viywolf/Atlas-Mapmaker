extends Node3D

@onready var main_camera: Camera3D = $MainCamera
@onready var symbol_placer: Node3D = $SymbolPlacer

func _ready() -> void:
	main_camera.clicked_in_3d_space.connect(symbol_placer.place_symbol)
	
