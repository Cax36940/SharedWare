extends Node

@onready var scene_container : Node = $SceneContainer
@onready var transition_animation : AnimationPlayer = $SceneTransition/AnimationPlayer

func _ready() -> void:
	SignalBus.start_scene.connect(load_scene)

func load_scene(new_scene : PackedScene):
	if new_scene == null :
		printerr("Can't load empty scene")
		return
	
	transition_animation.play("show")
	await transition_animation.animation_finished
	Global.remove_all_children(scene_container)
	var new_scene_instance : Node = new_scene.instantiate()
	scene_container.add_child(new_scene_instance)
	transition_animation.play("hide")
