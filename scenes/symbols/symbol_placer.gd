extends Node3D

@onready var placed_symbols: Node3D = $PlacedSymbols
@onready var mouse_marker: Node3D = $MouseMarker
@onready var area_3d: Area3D = $MouseMarker/Area3D
@onready var brush_circle: Sprite3D = $MouseMarker/BrushCircle
@onready var terrain_drawer: Node3D = $TerrainDrawer
@onready var gui: Control = $"../CanvasLayer/GUI"

enum BrushMode{
	SELECT,
	SYMBOL_BRUSH,
	SYMBOL_ERASER,
	TERRAIN_BRUSH,
	TERRAIN_ERASER,
	TEXT,
}

var brush_mode: BrushMode = BrushMode.SYMBOL_BRUSH

# TODO separate teh size so it saves depending on eraser/brush
var brush_size: float = 30
var scatter_cooldown: float = 0.2
var scatter_timer: float = 0

var scale_min: float = 1
var scale_max: float = 1

## Currently selected symbol type, array which contains all the variants of that type
## Remember to duplicate the array so the original is not modified
var currently_selected_symbol_type: Array
var currently_selected_symbol_category_name: String = "Trees"
var currently_selected_symbol_type_name: String = "Oak Trees"

var current_symbol_edit_menu: Control = null

func _ready() -> void:
	currently_selected_symbol_type = Symbols.symbols["trees"]["oak_trees"].duplicate()
	load_paths_in_array()
		
		
func _physics_process(_delta: float) -> void:
	mouse_marker.global_position = get_3d_position_from_2d_position(get_viewport().get_mouse_position())
	
	scatter_timer -= 1
	
	if Input.is_action_pressed("left_click"):
		# Mouse is in UI so don't draw on map
		if Global.mouse_in_ui > 0:
			pass
		elif brush_mode == BrushMode.SELECT:
			select_symbol(get_viewport().get_mouse_position())
		elif brush_mode == BrushMode.SYMBOL_BRUSH:
			if scatter_timer <= 0:
				place_symbols(get_viewport().get_mouse_position(), brush_size)
				scatter_timer = scatter_cooldown
		elif brush_mode == BrushMode.SYMBOL_ERASER:
			erase_symbols(get_viewport().get_mouse_position(), brush_size)
		elif brush_mode == BrushMode.TERRAIN_BRUSH:
			# Scatter timer is important so the brush doesnt lag out too much
			if scatter_timer <= 0:
				add_terrain(get_viewport().get_mouse_position(), brush_size)
				scatter_timer = scatter_cooldown
		elif brush_mode == BrushMode.TERRAIN_ERASER:
			if scatter_timer <= 0:
				erase_terrain(get_viewport().get_mouse_position(), brush_size)
				scatter_timer = scatter_cooldown
		elif brush_mode == BrushMode.TERRAIN_BRUSH:
			pass
		
		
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


## Places a symbol from currently_selected_symbol_type at the specified pos_to_place,
## returning early if that spot is taken by another symbol
func place_symbol(pos_to_place: Vector3) -> void:
	if await can_place_symbol(pos_to_place) == false:
		return
	var new_symbol: Symbol = create_symbol(randi_range(0, currently_selected_symbol_type.size() - 1))
	placed_symbols.add_child(new_symbol)
	new_symbol.global_position = pos_to_place


## Calls place_symbol on random positions centered around a centre position
## centre position should be the mouse position
func place_symbols(centre_position: Vector2, brush_radius: float) -> void:
	# If the brush radius is 0, place one symbol at the mouse position
	if brush_radius == 0:
		place_symbol(get_3d_position_from_2d_position(get_viewport().get_mouse_position()))
	
	var aimed_pos_2d := Vector2(centre_position.x + randf_range(-brush_radius, brush_radius), centre_position.y + randf_range(-brush_radius, brush_radius))
	var new_pos: Vector3 = get_3d_position_from_2d_position(aimed_pos_2d)
	place_symbol(new_pos)


func create_symbol(symbol_variant_index: int) -> Symbol:
	var new_symbol := Symbol.new()
	new_symbol.symbol_category = currently_selected_symbol_category_name
	new_symbol.symbol_type = currently_selected_symbol_type_name
	new_symbol.variant_index = symbol_variant_index
	new_symbol.change_texture()
	new_symbol.change_scale(randf_range(scale_min, scale_max))
	if randf() > 0.5:
		new_symbol.flip_texture_horizontal()
	return new_symbol


func erase_symbols(centre_position: Vector2, brush_radius: float) -> void:
	var temp_area := Area3D.new()
	var area_coll := CollisionShape3D.new()
	area_coll.shape = SphereShape3D.new()
	if brush_radius != 0:
		area_coll.shape.radius = brush_radius / 10
	else:
		area_coll.shape.radius = 0.05
	temp_area.add_child(area_coll)
	
	self.add_child(temp_area)
	temp_area.global_position = get_3d_position_from_2d_position(centre_position)
	
	await get_tree().physics_frame
	
	for area in temp_area.get_overlapping_areas():
		if area.get_parent() is Symbol:
			area.get_parent().queue_free()
			
			
	temp_area.queue_free()


func add_terrain(centre_position: Vector2, brush_radius: float) -> void:
	var pos_in_3d := get_3d_position_from_2d_position(centre_position)
	terrain_drawer.draw_circle(Vector2(pos_in_3d.x, pos_in_3d.z), brush_radius)
	
	
func erase_terrain(centre_position: Vector2, brush_radius: float) -> void:
	var pos_in_3d := get_3d_position_from_2d_position(centre_position)
	terrain_drawer.erase_circle(Vector2(pos_in_3d.x, pos_in_3d.z), brush_radius)


func change_active_symbol_set(symbol_category: String, symbol_name: String) -> void:
	currently_selected_symbol_category_name = symbol_category
	currently_selected_symbol_type_name = symbol_name
	currently_selected_symbol_type = Symbols.symbols[symbol_category.to_snake_case()][symbol_name.to_snake_case()].duplicate()
	load_paths_in_array()
	# A symbol button has been pressed, change brush type to symbol brush
	brush_mode = BrushMode.SYMBOL_BRUSH


func change_brush_size(new_value: float) -> void:
	if new_value == 0:
		brush_circle.texture.height = 1
		brush_circle.texture.width = 1
	else:
		brush_circle.texture.height = new_value * 25
		brush_circle.texture.width = new_value * 25
	brush_size = new_value


func change_scatter_no(new_value: float) -> void:
	scatter_cooldown = 100 / new_value


func change_scale_limits(new_min_scale: float, new_max_scale: float) -> void:
	scale_min = new_min_scale
	scale_max = new_max_scale


func swap_brush(brush_index: int) -> void:
	match brush_index:
		0:
			brush_mode = BrushMode.SELECT
		1:
			brush_mode = BrushMode.SYMBOL_BRUSH
		2:
			brush_mode = BrushMode.SYMBOL_ERASER
		3:
			brush_mode = BrushMode.TERRAIN_BRUSH
		4:
			brush_mode = BrushMode.TERRAIN_ERASER
		5:
			brush_mode = BrushMode.TEXT



func select_symbol(pos_to_select_2d: Vector2) -> void:
	var temp_area := Area3D.new()
	var area_coll := CollisionShape3D.new()
	area_coll.shape = SphereShape3D.new()
	area_coll.shape.radius = 1
	temp_area.add_child(area_coll)
	
	self.add_child(temp_area)
	
	temp_area.global_position = get_3d_position_from_2d_position(pos_to_select_2d)
	
	await get_tree().physics_frame
	
	if current_symbol_edit_menu != null:
		current_symbol_edit_menu.queue_free()
		current_symbol_edit_menu = null
	
	for area in temp_area.get_overlapping_areas():
		if area is SymbolArea:
			var current_symbol = area.get_parent()
			
			var new_symbol_edit_menu: Control = load("res://ui/placed_symbol_edit_menu.tscn").instantiate()
			new_symbol_edit_menu.global_position = pos_to_select_2d
			new_symbol_edit_menu.symbol_first_position_2d = pos_to_select_2d
			new_symbol_edit_menu.symbol_name = current_symbol.symbol_type
			new_symbol_edit_menu.default_scale = current_symbol.symbol_scale
			gui.add_child(new_symbol_edit_menu)
			
			current_symbol_edit_menu = new_symbol_edit_menu
			
			new_symbol_edit_menu.cycle_symbol_pressed.connect(current_symbol.cycle_texture)
			new_symbol_edit_menu.flip_symbol_h_pressed.connect(current_symbol.flip_texture_horizontal)
			new_symbol_edit_menu.move_button_held.connect(move_symbol.bind(current_symbol))
			new_symbol_edit_menu.scale_changed.connect(current_symbol.change_scale)
			
			break
		
	temp_area.queue_free()
	
	
## Moves a symbol to the mouse position
func move_symbol(symbol_to_move: Symbol) -> void:
	symbol_to_move.global_position = get_3d_position_from_2d_position(get_viewport().get_mouse_position())
	current_symbol_edit_menu.global_position = get_viewport().get_mouse_position()
