extends Node3D

class_name ItemPickup
var player : CharacterBody3D

var camera : Camera3D
signal picked_up

var way_finding_particles : GPUParticles3D

func _ready() -> void:
	
	await  _process
	camera = player.get_camera()
	
	
@export var activation_radius : float
@export var activation_speed : float
@export var activation_effect_curve : Curve
@export var activation_distance_curve : Curve
@export var activation_speed_from_precition : Curve
@export var activation_falloff : float


var activation_amount := 0.0

var stop_changing : bool = false

func _process(delta: float) -> void:
	if stop_changing:
		return
	
	
	var direction_from_camera_to_self : Vector3 = (global_position * camera.global_transform)#.normalized()
	#direction_from_camera_to_self *= Vector3(1,1,0)
	
	var radius_of_camera_look_position := direction_from_camera_to_self.distance_to(Vector3(0,0,-direction_from_camera_to_self.length()))
	
	var activation_change := activation_speed_from_precition.sample(clampf(radius_of_camera_look_position / activation_radius,0,2))
	
	activation_change -= activation_distance_curve.sample(clampf(direction_from_camera_to_self.length(),0,activation_distance_curve.max_domain))
	
	activation_amount += activation_change * delta
	
	#if activation_radius > radius_of_camera_look_position:
		#activation_amount += activation_speed_from_precition.sample(radius_of_camera_look_position / activation_radius) * delta
	#else :
		#activation_amount += activation_falloff * delta
	
	activation_amount = clampf(activation_amount,0,1)
	
	# effects
	
	%MeshInstance3D.scale = Vector3(1,1,1) * (1 + activation_amount)
	%activation_particles.amount_ratio = activation_amount
	print("camera", direction_from_camera_to_self," lengh ",direction_from_camera_to_self.length(),)
	print("camera_radius : ", direction_from_camera_to_self.distance_to(Vector3(0,0,-direction_from_camera_to_self.length())))
	
	if activation_amount == 1:
		activation_finished()


@export var time_after_activation : float
func activation_finished():
	var uid = TimeLord._set_timer(time_after_activation)
	
	while true:
		
		var sig:Array = await TimeLord.timer_update
		if sig[TimeLord.signal_data.uid] == uid:
			break
	
	%activation_particles.hide()
	%activation_particles.process_mode = Node.PROCESS_MODE_DISABLED
	
	%MeshInstance3D.hide()
	%finished_particels.emitting = true
	
	picked_up.emit()
	
