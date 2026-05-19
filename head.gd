extends Node3D



@export var head_bob_multiplier : float
@export var head_bob_max_amount : float
@export var head_bob_speed_y : float
#camera varieble
@export var mouse_sensitivity_x: float = 0.05
@export var mouse_sensitivity_y: float = 0.05


var min_yaw: float = -180 
var max_yaw: float = 180

var min_pitch: float = -60
var max_pitch: float = 80


#input
var input_left : String = "move_left"
var input_right : String = "move_right"
var input_forward : String = "move_forward"
var input_backwards : String = "move_backwards"

# Called when the node enters the scene tree for the first time.
func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	

func _process(delta: float) -> void:
	
	camera_bounce()


func _input(event: InputEvent):
	if event is InputEventMouseMotion:
		var x_axis = %Camera.rotation_degrees.x
		var y_axis = self.rotation_degrees.y
		x_axis -= event.relative.y * mouse_sensitivity_x * get_process_delta_time()
		x_axis = clampf(x_axis, min_pitch, max_pitch)
		y_axis -= event.relative.x * mouse_sensitivity_y * get_process_delta_time()
		y_axis = wrapf(y_axis, min_yaw, max_yaw)
		
		%Camera.rotation_degrees.x = x_axis;
		self.rotation_degrees.y = y_axis
		
		


func camera_bounce():
	var time : float = Time.get_ticks_msec() 
	time = time / 1000
	print("time : ",time)
	
	var head_bob_amont : float = sin(time * head_bob_speed_y)
	var velocity = abs($"..".velocity.length())
	print(velocity)
	head_bob_amont *= velocity
	head_bob_amont /= head_bob_multiplier
	position.y = 0.5 + head_bob_amont
	position.x = head_bob_amont / 2
	print("head_bob_amont : ",head_bob_amont)
	
	%bottle.mesh.material.set_shader_parameter("head_bob",head_bob_amont)
