extends Panel

signal menu_opened
signal menu_closed

@onready var symbol_select_category_scene: PackedScene = preload("res://ui/symbol_select_category.tscn")
@onready var v_box_container: VBoxContainer = $ScrollContainer/MarginContainer/VBoxContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_all_categories()
	
	
func add_category(category_name: String, category_dict: Dictionary) -> void:
	var new_category: Control = symbol_select_category_scene.instantiate()
	new_category.category_name = category_name.capitalize()
	v_box_container.add_child(new_category)
	
	for symbol_name: String in category_dict.keys():
		print(category_dict)
		var symbol_variants: Array = category_dict[symbol_name]
		if symbol_variants.size() == 0:
			printerr("Symbol " + str(symbol_name) + " has no varients assigned to it")
			return
			
		# Load all variants
		var variant_images: Array
		for i in range(symbol_variants.size()):
			variant_images.push_back(symbol_variants[i])
		new_category.variants.set(symbol_name, variant_images)
		
	new_category.add_all_buttons()


func add_all_categories() -> void:
	for category_name: String in Symbols.symbols.keys():
		add_category(category_name, Symbols.symbols[category_name])


func _on_close_button_pressed() -> void:
	var tween := get_tree().create_tween()
	tween.tween_property(self, "position:x", Global.screen_size.x + self.size.x, 0.2)
	menu_closed.emit()
	

func open_self() -> void:
	var tween := get_tree().create_tween()
	tween.tween_property(self, "position:x", Global.screen_size.x - self.size.x, 0.2)
	menu_opened.emit()
