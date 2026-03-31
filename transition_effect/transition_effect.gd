extends CanvasLayer


@export var transition_time : float
@export var reverse : bool

signal finished
var material : ShaderMaterial
var start_time : float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	material = %ColorRect.material
	material.set_shader_parameter("transition_time",transition_time)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var time : float = Time.get_ticks_msec()
	time /= 1000
	if start_time + transition_time < time:
		finished.emit()

func start_transition():
	start_time = float(Time.get_ticks_msec()) / 1000
	
	material.set_shader_parameter("transition_start_time",start_time)
	
