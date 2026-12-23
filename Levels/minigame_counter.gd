extends Label
class_name MinigameCounter

@export var count_digits = 2

func _ready() -> void:
	set_formatted_text(1)
	SignalBus.update_minigame_counter.connect(set_formatted_text)
	
func set_formatted_text(count : int):
	text = "%0*d" % [count_digits, count]
