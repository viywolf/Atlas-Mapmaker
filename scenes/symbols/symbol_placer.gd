extends Node3D

@onready var placed_symbols: Node3D = $PlacedSymbols

## Currently selected symbol type, array which contains all the variants of that type
var currently_selected_symbol_type: Array

func _ready() -> void:
	var default_symbol_variant_array: Array = Symbols.symbols["trees"]["oak_trees"]
	for i in range(default_symbol_variant_array.size()):
		default_symbol_variant_array[i] = load(default_symbol_variant_array[i])
		
	currently_selected_symbol_type = default_symbol_variant_array
		

## Places an symbol where the mouse is at, connected from MainCamera via MainMap
## Does not take into accoutn what symbol it is
func place_symbol(pos_to_place: Vector3) -> void:
	var new_symbol: Symbol = get_symbol(randi_range(0, currently_selected_symbol_type.size() - 1))
	placed_symbols.add_child(new_symbol)
	new_symbol.global_position = pos_to_place
	print("add new symbol")


func get_symbol(symbol_variant_index: int) -> Symbol:
	var new_symbol := Symbol.new()
	new_symbol.change_texture(currently_selected_symbol_type[symbol_variant_index])
	return new_symbol
