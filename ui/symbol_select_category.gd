extends Control

## Connected from symbol_select_category to map_edit_panel
signal pressed_symbol_button(symbol_category: String, symbol_name: String)

@export var category_name: String
@export var category_id: int

## Holds the variants for each symbol in this category as Texture2D, in a dictionary String: Texture2D
# This is kinda useless rn, its only used for getting the first rpeview image
var variants: Dictionary[String, Array]

@onready var symbol_button_scene: PackedScene = preload("res://ui/symbol_button.tscn")
@onready var catergory_label: Label = $VBoxContainer/HBoxContainer/CatergoryLabel
@onready var h_box_container: HBoxContainer = $VBoxContainer/ScrollContainer/HBoxContainer


func _ready() -> void:
	catergory_label.text = category_name
	print(variants)


func add_new_button(new_image: Texture2D, symbol_name: String) -> void:
	var new_button: CenterContainer = symbol_button_scene.instantiate()
	h_box_container.add_child(new_button)
	new_button.update_icon(new_image)
	
	new_button.pressed.connect(_symbol_button_pressed.bind(category_name, symbol_name))


func add_all_buttons() -> void:
	for symbol: String in variants.keys():
		print("%s has %s"%[symbol, variants[symbol]])
		var symbol_texture: Texture2D = variants[symbol][0]
		add_new_button(symbol_texture, symbol)


func _on_edit_button_pressed() -> void:
	# Open edit menu
	pass # Replace with function body.


func _symbol_button_pressed(symbol_category: String, symbol_name: String) -> void:
	pressed_symbol_button.emit(symbol_category, symbol_name)
