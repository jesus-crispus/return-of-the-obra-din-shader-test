extends CharacterBody3D

#@export var max_speed : float;
@export var acceleration_speed : float;
@export var deceleration_speed : float;
#@export var acceleration_curve : Curve;

var way_finding_particles : GPUParticles3D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass

func get_way_finding_particles() -> GPUParticles3D:
	return %GPUParticles3D

func get_camera() -> Camera3D:
	return %Camera

func get_bottle() -> MeshInstance3D:
	return %bottle


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	
	var move_dir : Vector2 = Input.get_vector("move_left","move_right","move_forward","move_back");
	
	
	var move_dir_3d = %head.basis * Vector3(move_dir.x,0,move_dir.y).normalized()
	if move_dir_3d :
		velocity.x = move_dir_3d.x * acceleration_speed# * acceleration_curve.sample();
		velocity.z = move_dir_3d.z * acceleration_speed# * acceleration_curve.sample();
	
	else  :
		velocity.x = move_toward(velocity.x, 0 ,deceleration_speed)
		velocity.z = move_toward(velocity.z, 0 ,deceleration_speed)
	
	
	move_and_slide()

@export var death_curve : Curve;

func died(time: float) -> void: 
	
	var uid = TimeLord._set_timer(time)
	
	print("death :", TimeLord.timer_owner)
	while true:
		
		var sig:Array = await TimeLord.timer_update
		
		if sig[TimeLord.signal_data.uid] == uid:
			
			print("death :", TimeLord.signal_data.value," ",%Camera.position)
			%Camera.position.y = lerpf(0.5, -1, death_curve.sample(TimeLord.signal_data.value) )
			
			
			if sig[TimeLord.signal_data.finised]:
				break
		
