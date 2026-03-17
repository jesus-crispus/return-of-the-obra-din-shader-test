extends CharacterBody3D

@export var max_speed : float;
@export var acceleration : float;
@export var acceleration_curve : Curve;


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	
	var move_dir : Vector2 = Input.get_vector("move_left","move_right","move_forward","move_back");
	
	
	var move_dir_3d = %head.basis * Vector3(move_dir.x,0,move_dir.y).normalized()
	
	velocity.x = move_dir_3d.x * acceleration;
	velocity.z = move_dir_3d.z * acceleration;
	move_and_slide()
