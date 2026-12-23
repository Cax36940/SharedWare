extends Node
class_name Minigame

@export var minigame_timer : float = 5.0
var is_ended : bool = false

func _ready() -> void:
	SignalBus.bomb_timeout.connect(lose)

func lose():
	if is_ended :
		return
	is_ended = true
	SignalBus.emit_signal("lose_life")
	SignalBus.emit_signal("end_minigame")

func win():
	is_ended = true
	SignalBus.emit_signal("end_minigame")
