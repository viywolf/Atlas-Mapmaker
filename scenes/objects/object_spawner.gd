extends Node3D

@onready var objects: Node3D = $Objects

## Places an object where the mouse is at, connected from MainCamera via MainMap
## Does not take into accoutn what object it is
func place_object(pos_to_place: Vector3):
	var new_object = MeshInstance3D.new()
	objects.add_child(new_object)
	new_object.global_position = pos_to_place
	print("add new object")
