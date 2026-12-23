extends Node3D

@onready var main_camera: Camera3D = $MainCamera
@onready var object_spawner: Node3D = $ObjectSpawner

func _ready() -> void:
	main_camera.clicked_in_3d_space.connect(object_spawner.place_object)
	
