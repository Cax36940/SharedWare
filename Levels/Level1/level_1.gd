extends Node

@onready var animation_player : AnimationPlayer = $CanvasLayer/AnimationPlayer
@onready var minigame_container : Node = $Minigame

@export var minigames : Array[PackedScene] = [] 
@export var boss_minigame : PackedScene = null

var minigame_counter : int = 0

func _ready() -> void:
	minigames.shuffle()
	await get_tree().create_timer(3).timeout
	load_next_minigame()
	animation_player.play("hide")

func load_next_minigame():
	var current_minigame : Node = null
	if minigame_counter < minigames.size():
		current_minigame = minigames[minigame_counter].instantiate()
	else :
		current_minigame = boss_minigame.instantiate()
	
	Global.remove_all_children(minigame_container)
	minigame_container.add_child(current_minigame)
	
	minigame_counter += 1
	SignalBus.update_minigame_counter.emit(minigame_counter)
