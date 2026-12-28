extends Control

## Connected from symbol_select_category to map_edit_panel
signal pressed_symbol_button(symbol_category: String, symbol_name: String)

signal mouse_entered_child
signal mouse_exited_child

@export var category_name: String
@export var category_id: int

## Holds the variants for each symbol in this category as Texture2D, in a dictionary String: Texture2D
# This is kinda useless rn, its only used for getting the first rpeview image
var variants: Dictionary[String, Array]

@onready var symbol_button_scene: PackedScene = preload("res://ui/symbol_button.tscn")
@onready var catergory_label: Label = $VBoxContainer/HBoxContainer/CatergoryLabel

@onready var scroll_h_box_container: HBoxContainer = $VBoxContainer/ScrollContainer/HBoxContainer
@onready var h_box_container: HBoxContainer = $VBoxContainer/HBoxContainer
@onready var scroll_container: ScrollContainer = $VBoxContainer/ScrollContainer
@onready var v_box_container: VBoxContainer = $VBoxContainer

@onready var edit_button: Button = $VBoxContainer/HBoxContainer/EditButton


func _ready() -> void:
	catergory_label.text = category_name
	h_box_container.mouse_entered.connect(mouse_enters_child)
	h_box_container.mouse_exited.connect(mouse_exits_child)
	scroll_container.mouse_entered.connect(mouse_enters_child)
	scroll_container.mouse_exited.connect(mouse_exits_child)
	v_box_container.mouse_entered.connect(mouse_enters_child)
	v_box_container.mouse_exited.connect(mouse_exits_child)
	edit_button.mouse_entered.connect(mouse_enters_child)
	edit_button.mouse_exited.connect(mouse_exits_child)


func add_new_button(new_image: Texture2D, symbol_name: String) -> void:
	var new_button: CenterContainer = symbol_button_scene.instantiate()
	scroll_h_box_container.add_child(new_button)
	new_button.update_icon(new_image)
	
	new_button.pressed.connect(_symbol_button_pressed.bind(category_name, symbol_name))
	new_button.mouse_entered.connect(mouse_enters_child)
	new_button.mouse_exited.connect(mouse_exits_child)
	# This should get the button child
	new_button.get_child(0).mouse_entered.connect(mouse_enters_child)
	new_button.get_child(0).mouse_exited.connect(mouse_exits_child)


func add_all_buttons() -> void:
	for symbol: String in variants.keys():
		var symbol_texture: Texture2D = variants[symbol][0]
		add_new_button(symbol_texture, symbol)


func _on_edit_button_pressed() -> void:
	# TODO Open edit menu
	pass # Replace with function body.


func _symbol_button_pressed(symbol_category: String, symbol_name: String) -> void:
	pressed_symbol_button.emit(symbol_category, symbol_name)


func mouse_enters_child() -> void:
	mouse_entered_child.emit()
	
func mouse_exits_child() -> void:
	mouse_exited_child.emit()
