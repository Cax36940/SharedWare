@tool
extends Button
class_name LoadSceneButton

@export var scene_to_load : PackedScene = null :
	set(new_value):
		scene_to_load = new_value
		update_configuration_warnings()

func _get_configuration_warnings():
	if scene_to_load == null:
		return ["Scene to load is empty."]
	else:
		return []

func _ready() -> void:
	if scene_to_load == null :
		pressed.connect(printerr.bind("Scene is empty on LoadSceneButton"))
	else :
		pressed.connect(SignalBus.start_scene.emit.bind(scene_to_load))
