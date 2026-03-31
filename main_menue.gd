extends Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.




func start_game():
	%transition_effect.start_transition()

func transition_finished():
	var world_scene : PackedScene = preload("res://scenes/world.tscn")
	
	var instance = world_scene.instantiate()
	add_sibling(instance)
	self.queue_free()
