extends Node2D
class_name BombTimer

@onready var line : Line2D = $Line2D
@onready var flame : Sprite2D = $Flame

@export var total_timer : float = 5.0
var bomb_timer : float = 3.0
var current_time : float = total_timer

var total_path_length : float = 0.0
var current_pos_on_path : float = 0.0

func _ready() -> void:
	current_time = total_timer
	if current_time > bomb_timer:
		visible = false
	for i in range(line.points.size() - 1):
		var A : Vector2 = line.get_point_position(i)
		var B : Vector2 = line.get_point_position(i+1)
		total_path_length += (A - B).length()
	current_pos_on_path = total_path_length

func _process(delta: float) -> void:
	current_time -= delta
	if current_time > bomb_timer:
		return
	visible = true
	
	if current_time <= 0 :
		SignalBus.bomb_timeout.emit()
		return
	current_pos_on_path = total_path_length * (current_time/bomb_timer)
	update_path()

func update_path():
	var total : float = 0.0
	var prev_total : float = 0.0
	var index = 0
	for i in range(line.get_point_count() - 1):
		var A : Vector2 = line.get_point_position(i)
		var B : Vector2 = line.get_point_position(i+1)
		prev_total = total
		total += (A - B).length()
		if total > current_pos_on_path :
			index = i
			break
	# o---------------------------------------o
	# prev_total------current_pos_on_path-----total
	# index-----------------------------------index+1
	for i in range(line.get_point_count()-1, index+1, -1):
		line.remove_point(i)
	
	var coef : float = (current_pos_on_path - prev_total) / (total - prev_total)
	var ptA : Vector2 = line.get_point_position(index)
	var ptB : Vector2 = line.get_point_position(index+1)
	var new_end_pos = lerp(ptA, ptB, coef)
	line.set_point_position(index+1, new_end_pos)
	flame.position = new_end_pos
	flame.rotation = ptA.angle_to_point(new_end_pos)
