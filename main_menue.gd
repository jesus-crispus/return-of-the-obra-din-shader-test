extends Node
@export var start_time : float;
@export var transition : TransitionEffect
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	transition = %transition_effect2
	await  _process
	transition.start_transition(1,true)

func _process(delta: float) -> void:
	pass

var transition_started : bool = false
func start_game():
	
	
	if transition_started == false:
		transition_started = true
		await transition.start_transition(start_time,false)
		transition_finished()


func transition_finished():
	var world_scene : PackedScene = preload("res://scenes/world.tscn")
	
	
	
	var instance = world_scene.instantiate()
	add_sibling(instance)
	self.queue_free()
