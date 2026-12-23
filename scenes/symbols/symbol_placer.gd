extends Node3D

@onready var symbol_base: PackedScene = preload("res://scenes/symbols/symbol.tscn")
@onready var symbols: Node3D = $Symbols


## Places an symbol where the mouse is at, connected from MainCamera via MainMap
## Does not take into accoutn what symbol it is
func place_symbol(pos_to_place: Vector3) -> void:
	var new_symbol: Symbol = symbol_base.instantiate()
	symbols.add_child(new_symbol)
	new_symbol.global_position = pos_to_place
	print("add new symbol")
