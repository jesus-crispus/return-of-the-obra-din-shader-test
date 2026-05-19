extends OmniLight3D

@export  var main : Main

@export var curve_max_range : float
@export var curve_minimum_range : float
@export var distance_curve : Curve
@export var speed : float

# Called when the node enters the scene tree for the first time.
var start_height : float
var end_height : float = 0
var velocity = Vector2(0,0)

var light_energy_max : float
var light_range : float

func _ready() -> void:
	print(main)
	start_height = position.y
	
	light_energy_max = light_energy
	light_range = omni_range
	

func get_closetst_demon_distance():
	var distance = 1000
	for i in range( main.deamon_list.size()):
		
		if position.distance_to(main.deamon_list[i].position)< distance:
			distance = position.distance_to(main.deamon_list[i].position)
	return distance

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if main == null:
		return
	
	
	
	var sample_position : float = clamp(get_closetst_demon_distance(),curve_minimum_range,curve_max_range)
	sample_position -= curve_minimum_range
	sample_position /= curve_max_range
	
	position.y = lerp(start_height,end_height,distance_curve.sample(sample_position))
	light_energy = light_energy_max * sample_position
	omni_range = light_range * sample_position
	
	%mesh.scale = self.scale * sample_position
	
	position += Vector3(velocity.x,0,velocity.y)
	velocity.x += randf_range(-speed,speed) * delta
	velocity.y += randf_range(-speed,speed) * delta
