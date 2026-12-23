extends Node

func remove_all_children(node : Node):
	for c in node.get_children():
		node.remove_child(c)
		c.queue_free()
