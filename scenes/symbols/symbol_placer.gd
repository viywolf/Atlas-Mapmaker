extends Node3D

@onready var placed_symbols: Node3D = $PlacedSymbols
@onready var mouse_marker: Node3D = $MouseMarker
@onready var area_3d: Area3D = $MouseMarker/Area3D

# Painting variables
var place_cooldown: float = 0
var can_place_symbol: bool = true

## Currently selected symbol type, array which contains all the variants of that type
## Remember to duplicate the array so the original is not modified
var currently_selected_symbol_type: Array

func _ready() -> void:
	currently_selected_symbol_type = Symbols.symbols["trees"]["oak_trees"].duplicate()
	load_paths_in_array()
		
		
func _process(_delta: float) -> void:
	mouse_marker.global_position = get_3d_mouse_position()
	
		
func _physics_process(delta: float) -> void:
	if (area_3d.get_overlapping_bodies().size() > 1 or (
		area_3d.overlaps_body($"../Floor") == false
	)):
		can_place_symbol = false
	else:
		can_place_symbol = true
		
	# Placing symbols
	place_cooldown -= delta
	
	if Input.is_action_pressed("left_click"):
		if place_cooldown <= 0 and can_place_symbol:
			place_symbol(mouse_marker.global_position)
			place_cooldown = randf_range(0, 0.5)
		
		
func load_paths_in_array() -> void:
	for i in range(currently_selected_symbol_type.size()):
		currently_selected_symbol_type[i] = load(currently_selected_symbol_type[i])


## Gets the corresponding mouse position in 3d space,
## if there is no intersection of the mouse, returns the end of the ray
func get_3d_mouse_position() -> Vector3:
	var origin: Vector3 = get_viewport().get_camera_3d().project_ray_origin(get_viewport().get_mouse_position())
	var direction: Vector3 = get_viewport().get_camera_3d().project_ray_normal(get_viewport().get_mouse_position())
	var end: Vector3 = origin + (direction * get_viewport().get_camera_3d().far)
	var query = PhysicsRayQueryParameters3D.create(origin, end)
	
	var result: Dictionary = get_world_3d().direct_space_state.intersect_ray(query)
	
	return result.get("position", end)


## Places a symbol from currently_selected_symbol_type where the mouse is at, connected from MainCamera via MainMap
func place_symbol(pos_to_place: Vector3) -> void:
	var new_symbol: Symbol = create_symbol(randi_range(0, currently_selected_symbol_type.size() - 1))
	placed_symbols.add_child(new_symbol)
	new_symbol.global_position = pos_to_place


func create_symbol(symbol_variant_index: int) -> Symbol:
	var new_symbol := Symbol.new()
	new_symbol.change_texture(currently_selected_symbol_type[symbol_variant_index])
	return new_symbol


func change_active_symbol_set(symbol_category: String, symbol_name: String) -> void:
	currently_selected_symbol_type = Symbols.symbols[symbol_category.to_snake_case()][symbol_name.to_snake_case()].duplicate()
	load_paths_in_array()


func change_brush_size(new_value: float) -> void:
	$MouseMarker/BrushCircle.scale = Vector3.ONE * new_value
