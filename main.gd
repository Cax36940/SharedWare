extends Node

@onready var scene_container : Node = $SceneContainer

func _ready() -> void:
	SignalBus.start_scene.connect(load_scene)

func load_scene(new_scene : PackedScene):
	if new_scene == null :
		printerr("Can't load empty scene")
		return
	
	for c in scene_container.get_children():
		scene_container.remove_child(c)
		c.queue_free()
	var new_scene_instance : Node = new_scene.instantiate()
	scene_container.add_child(new_scene_instance)
