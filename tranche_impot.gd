extends Node

@onready var separator_container : HBoxContainer = $CenterContainer/VBoxContainer/MarginContainer/SeparatorContainer
@onready var margin_container : MarginContainer =  $CenterContainer/VBoxContainer/MarginContainer
@onready var label : Label = $CenterContainer/VBoxContainer/HBoxContainer/Label

var separator : ColorRect = ColorRect.new()
var separator_width : float = 5.0
var count : int = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	separator.color = Color.BLACK
	separator.custom_minimum_size = Vector2(separator_width, 0.0)
	separator_container.theme = Theme.new()
	update_label()
	update_separators()

func _on_button_pressed() -> void:
	count += 1
	update_label()
	update_separators()

func update_label():
	label.text = str(count) + " tranches d'impôts"

func update_separators():
	Global.remove_all_children(separator_container)
	for i in range(count):
		separator_container.add_child(separator.duplicate())
	(separator_container.get_child(0) as ColorRect).color = Color.TRANSPARENT
	var separation = (margin_container.size.x - ((count-1) * separator_width)) / count
	separator_container.theme.set_constant("separation", "HBoxContainer", separation)
