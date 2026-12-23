extends Node

@onready var animation_player : AnimationPlayer = $CanvasLayer/AnimationPlayer
@onready var life_anim : AnimationPlayer = $CanvasLayer/CenterContainer/VBoxContainer/HBoxContainer/LifeAnim
@onready var minigame_container : Node = $Minigame

@export var minigames : Array[PackedScene] = [] 
@export var boss_minigame : PackedScene = null
var bomb_scene : PackedScene = load("res://Levels/bomb.tscn")

var minigame_counter : int = 0

var life_count = 4

func _ready() -> void:
	SignalBus.end_minigame.connect(end_minigame)
	SignalBus.lose_life.connect(lose_life)
	SignalBus.update_minigame_counter.emit(minigame_counter + 1)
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
	var timer = current_minigame.minigame_timer
	var bomb : BombTimer = bomb_scene.instantiate()
	bomb.total_timer = timer
	minigame_container.add_child(bomb)
	minigame_counter += 1

func end_minigame():
	SignalBus.update_minigame_counter.emit(minigame_counter + 1)
	animation_player.play("show")
	await get_tree().create_timer(2).timeout
	load_next_minigame()
	animation_player.play("hide")

func lose_life():
	life_count -= 1
	life_anim.play(str(life_count) + "life")
