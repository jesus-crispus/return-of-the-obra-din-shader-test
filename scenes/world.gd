extends Node3D
class_name  Main
@export var player : CharacterBody3D
var deamon_list : Array[MeshInstance3D]
# Called when the node enters the scene tree for the first time.

var transition : TransitionEffect
func _ready() -> void:
	transition = %transition_effect2
	await  _process
	transition.start_transition(5,true)
func ad_demon( demon : MeshInstance3D):
	deamon_list.push_back(demon)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for i in range(deamon_list.size()):
		if player.position.distance_to(deamon_list[i].position):
			deamon_list[i].show()
			

	

func activate_demons():
	
	for i in range(deamon_list.size()):
		deamon_list[i].process_mode = Node.PROCESS_MODE_INHERIT
		deamon_list[i].show()

func player_lost():
	
	
	var world_scene : PackedScene = preload("res://scenes/world.tscn")
	var instance = world_scene.instantiate()
	add_sibling(instance)
	self.queue_free()
	
