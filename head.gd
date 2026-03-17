extends Node3D

#camera varieble
var mouse_sensitivity_x: float = 0.05
var mouse_sensitivity_y: float = 0.05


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
	


func _input(event: InputEvent):
	if event is InputEventMouseMotion:
		var x_axis = %Camera.rotation_degrees.x
		var y_axis = self.rotation_degrees.y
		x_axis -= event.relative.y * mouse_sensitivity_x
		x_axis = clampf(x_axis, min_pitch, max_pitch)
		y_axis -= event.relative.x * mouse_sensitivity_y
		y_axis = wrapf(y_axis, min_yaw, max_yaw)
		
		%Camera.rotation_degrees.x = x_axis;
		self.rotation_degrees.y = y_axis
		
		
		#temp_x_axis = deg_to_rad(x_axis)
		#temp_y_axis = y_axis
