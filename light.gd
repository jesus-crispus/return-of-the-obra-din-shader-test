extends OmniLight3D

@export var demon : Node3D
@export var curve_max_range : float
@export var curve_minimum_range : float
@export var distance_curve : Curve

# Called when the node enters the scene tree for the first time.
var start_height : float
var end_height : float = 0

var light_energy_max : float
var light_range : float

func _ready() -> void:
	start_height = position.y
	
	light_energy_max = light_energy
	light_range = omni_range
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if demon == null:
		return
	var distance_to_deamon = position.distance_to(demon.position)
	
	
	var sample_position : float = clamp(distance_to_deamon,curve_minimum_range,curve_max_range)
	sample_position -= curve_minimum_range
	sample_position /= curve_max_range
	
	position.y = lerp(start_height,end_height,distance_curve.sample(sample_position))
	light_energy = light_energy_max * sample_position
	omni_range = light_range * sample_position
	
	%mesh.scale = self.scale * sample_position
	
