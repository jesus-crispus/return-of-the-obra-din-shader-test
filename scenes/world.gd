extends Node3D
class_name  Main
@export var player : CharacterBody3D
var deamon_list : Array[Node3D]
# Called when the node enters the scene tree for the first time.


var transition : TransitionEffect
func _ready() -> void:
	await _process
	transition = %transition_effect2
	transition.start_transition(5,true)
	
	
	# test this is temporary
	
	#var uid = TimeLord._set_timer(30)
	#var start_time = float(Time.get_ticks_msec()) / 1000
	#while true:
		#
		#var sig:Array = await TimeLord.timer_update
		#
		#if sig[TimeLord.signal_data.uid] == uid:
			#print("time", sig[TimeLord.signal_data.value])
		#
			#%ColorRect.material.set_shader_parameter("rotation_speed",sig[TimeLord.signal_data.value] * 1)
#
			#if sig[TimeLord.signal_data.finised]:
				#print("timer finished  :", uid)
				#break



func ad_demon( demon : Node3D):
	deamon_list.push_back(demon)

@export var lose_distance: float
var lost : bool = false
var demons_are_active : bool = false
# Called every frame. 'delta' is the elapsed time since the previous frame.



func _process(delta: float) -> void:
		
		
		
	
	#%ColorRect.material.set_shader_parameter("rotation_speed",0.5 * sin((float(Time.get_ticks_msec())/1000) * 00.1))
	
	if lost == false and demons_are_active == true:
		for i in range(deamon_list.size()):
			if player.position.distance_to(deamon_list[i].position) < lose_distance:
				player_lost()
			

func _input(event: InputEvent) -> void:
	if event.is_action_released("muse_click"):
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func activate_demons():
	#%ObjectiveManeger.iterate_objectives()
	
	for i in range(deamon_list.size()):
		deamon_list[i].process_mode = Node.PROCESS_MODE_INHERIT
		deamon_list[i].show()
	demons_are_active = true
	%ObjectiveManeger.iterate_objectives()


func player_lost():
	
	
	lost = true
	
	
	
	await transition.start_transition(3,false)
	var world_scene : PackedScene = preload("res://scenes/world.tscn")
	var instance = world_scene.instantiate()
	add_sibling(instance)
	self.queue_free()
	


func player_won():
	
	
	lost = true
	
	
	
	await transition.start_transition(5,false)
	var world_scene : PackedScene = load("res://main_menue.tscn")
	var instance = world_scene.instantiate()
	add_sibling(instance)
	self.queue_free()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
