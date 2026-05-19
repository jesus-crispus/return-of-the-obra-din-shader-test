extends Node

class_name ObjectiveManager

@export var main : Main

@export var amount_off_objectives : int 

var way_finding_particles : GPUParticles3D

var potential_objective_spawn_points : Array[Node3D]



func add_potential_objective_spawn_points(node : Node3D):
	potential_objective_spawn_points.push_back(node)
	

var random_indecies : PackedInt64Array

var item_pickups : Array[Node3D]

func _ready() -> void:
	await _process
	initialize()


func initialize():
	
	amount_off_objectives = clampi( amount_off_objectives, 0, potential_objective_spawn_points.size())
	amount_off_objectives -= 1
	generate_unqe_random_number()
	print("debug random_indecies", random_indecies )
	for i in random_indecies.size():
		print("debug ", i )
		var item_scene : PackedScene = preload("res://item_pickup.tscn")
		var instance : ItemPickup = item_scene.instantiate()
		instance.transform = potential_objective_spawn_points[random_indecies[i]].transform
		instance.player = main.player
		instance.hide()
		instance.process_mode = Node.PROCESS_MODE_DISABLED
		add_child(instance)

		
		item_pickups.push_back(instance)
	
	for i in potential_objective_spawn_points:
		i.queue_free()
	
	
	
	print("debug ", random_indecies )
	way_finding_particles = main.player.get_way_finding_particles()
	
	# temporary locattion for debuging
	

func generate_unqe_random_number():
	
	random_indecies.push_back(randi_range( 0, amount_off_objectives))
	
	for n in amount_off_objectives:
		var random_index : int
		var index_is_uniqe : bool = false
		
		var times_tried = 0
		while index_is_uniqe == false:
			print("times_tried : " ,times_tried)
			times_tried += 1
			
			random_index = randi_range( 0, amount_off_objectives )
			
			index_is_uniqe = true
			for i in random_indecies.size():
				if random_index == random_indecies[i]:
					index_is_uniqe = false
		
		random_indecies.push_back(random_index)
	


var bottle_fill_amount := 0.0
func iterate_objectives():
	
	way_finding_particles.show()
	way_finding_particles.emitting = true
	for pickup in item_pickups.size():
		item_pickups[pickup].show()
		target_position = item_pickups[pickup].global_position
		item_pickups[pickup].process_mode = Node.PROCESS_MODE_INHERIT
		
		await item_pickups[pickup].picked_up
		bottle_fill_amount =  float(pickup + 1.0) / float(item_pickups.size()) 
		main.player.get_bottle().mesh.material.set_shader_parameter("filed_amount",bottle_fill_amount )
	
	target_position = %pole.global_position
	await %pole.end
	%pole.show_bottle()
	way_finding_particles.hide()
	
	main.player_won()


var target_position : Vector3

func _process(delta: float) -> void:
	
	var direction : Vector3 = (target_position * way_finding_particles.global_transform) 
	
	way_finding_particles.process_material.set_shader_parameter("move_dir", direction )
	
