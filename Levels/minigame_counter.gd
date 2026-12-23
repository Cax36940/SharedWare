extends Label
class_name MinigameCounter

var current_count : int = 0
@export var count_digits = 2

func _ready() -> void:
	set_formatted_text(1)
	SignalBus.load_minigame.connect(increment_counter)

func increment_counter():
	current_count += 1
	set_formatted_text(current_count)
	
func set_formatted_text(count : int):
	text = "%0*d" % [count_digits, count]
