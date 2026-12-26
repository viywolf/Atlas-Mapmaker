extends Node3D

@onready var placed_symbols: Node3D = $PlacedSymbols
@onready var mouse_marker: Node3D = $MouseMarker
@onready var area_3d: Area3D = $MouseMarker/Area3D

# Painting variables
var place_cooldown: float = 0

var brush_size: float = 1

## Currently selected symbol type, array which contains all the variants of that type
## Remember to duplicate the array so the original is not modified
var currently_selected_symbol_type: Array

func _ready() -> void:
	currently_selected_symbol_type = Symbols.symbols["trees"]["oak_trees"].duplicate()
	load_paths_in_array()
		
		
func _physics_process(delta: float) -> void:
	mouse_marker.global_position = get_3d_position_from_2d_position(get_viewport().get_mouse_position())
	
	# Placing symbols
	place_cooldown -= delta
	
	if Input.is_action_pressed("left_click"):
		if place_cooldown <= 0 and await can_place_symbol(mouse_marker.global_position):
			place_symbol(mouse_marker.global_position)
			place_cooldown = randf_range(0, 0.5)
		
		
func load_paths_in_array() -> void:
	for i in range(currently_selected_symbol_type.size()):
		currently_selected_symbol_type[i] = load(currently_selected_symbol_type[i])


## Gets the corresponding mouse position in 3d space,
## if there is no intersection of the mouse, returns the end of the ray
func get_3d_position_from_2d_position(position_2d: Vector2) -> Vector3:
	var origin: Vector3 = get_viewport().get_camera_3d().project_ray_origin(position_2d)
	var direction: Vector3 = get_viewport().get_camera_3d().project_ray_normal(position_2d)
	var end: Vector3 = origin + (direction * get_viewport().get_camera_3d().far)
	var query = PhysicsRayQueryParameters3D.create(origin, end)
	
	var result: Dictionary = get_world_3d().direct_space_state.intersect_ray(query)
	
	return result.get("position", end)

# TODO for some reason sometimes it is placed at the original spot??
## Creates a temporary area3D node at pos_to_check, and checks
## if it is overlapping something other than the floor,
## if so, then return false
func can_place_symbol(pos_to_check: Vector3) -> bool:
	var can_place: bool
	var temp_area := Area3D.new()
	var area_coll := CollisionShape3D.new()
	area_coll.shape = SphereShape3D.new()
	area_coll.shape.radius = 1
	temp_area.add_child(area_coll)
	
	self.add_child(temp_area)
	
	temp_area.global_position = pos_to_check
	
	await get_tree().physics_frame
	
	if (temp_area.get_overlapping_areas().size() > 1):
		can_place = false
	else:
		can_place = true
		
	temp_area.queue_free()
	return can_place


## Places a symbol from currently_selected_symbol_type where the mouse is at, connected from MainCamera via MainMap
func place_symbol(pos_to_place: Vector3) -> void:
	var new_symbol: Symbol = create_symbol(randi_range(0, currently_selected_symbol_type.size() - 1))
	var symbol_random_offset := Vector3(randf_range(-brush_size, brush_size), randf_range(-brush_size, brush_size), pos_to_place.z)
	placed_symbols.add_child(new_symbol)
	if await can_place_symbol(pos_to_place + symbol_random_offset) == false:
		return
	new_symbol.global_position = pos_to_place + symbol_random_offset


func create_symbol(symbol_variant_index: int) -> Symbol:
	var new_symbol := Symbol.new()
	new_symbol.change_texture(currently_selected_symbol_type[symbol_variant_index])
	return new_symbol


func change_active_symbol_set(symbol_category: String, symbol_name: String) -> void:
	currently_selected_symbol_type = Symbols.symbols[symbol_category.to_snake_case()][symbol_name.to_snake_case()].duplicate()
	load_paths_in_array()


func change_brush_size(new_value: float) -> void:
	$MouseMarker/BrushCircle.scale = Vector3.ONE * new_value
