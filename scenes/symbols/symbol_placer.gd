extends Node3D

@onready var placed_symbols: Node3D = $PlacedSymbols

## Currently selected symbol type, array which contains all the variants of that type
## Remember to duplicate the array so the original is not modified
var currently_selected_symbol_type: Array

func _ready() -> void:
	currently_selected_symbol_type = Symbols.symbols["trees"]["oak_trees"].duplicate()
	load_paths_in_array()
		
func load_paths_in_array() -> void:
	for i in range(currently_selected_symbol_type.size()):
		currently_selected_symbol_type[i] = load(currently_selected_symbol_type[i])

## Places a symbol from currently_selected_symbol_type where the mouse is at, connected from MainCamera via MainMap
func place_symbol(pos_to_place: Vector3) -> void:
	var new_symbol: Symbol = get_symbol(randi_range(0, currently_selected_symbol_type.size() - 1))
	placed_symbols.add_child(new_symbol)
	new_symbol.global_position = pos_to_place


func get_symbol(symbol_variant_index: int) -> Symbol:
	var new_symbol := Symbol.new()
	new_symbol.change_texture(currently_selected_symbol_type[symbol_variant_index])
	return new_symbol


func change_active_symbol_set(symbol_category: String, symbol_name: String) -> void:
	currently_selected_symbol_type = Symbols.symbols[symbol_category.to_snake_case()][symbol_name.to_snake_case()].duplicate()
	load_paths_in_array()
