extends CanvasLayer

class_name TransitionEffect

signal finished
var material : ShaderMaterial


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	material = %ColorRect.material
	



func start_transition(time : float, reversed: bool = false) -> void:
	
	var uid = TimeLord._set_timer(time)
	var start_time = float(Time.get_ticks_msec()) / 1000
	
	while true:
		
		var sig:Array = await TimeLord.timer_update
		
		if sig[TimeLord.signal_data.uid] == uid:
			print("time", sig[TimeLord.signal_data.value])
			if reversed == false:
				material.set_shader_parameter("multiplier", 1 - sig[TimeLord.signal_data.value])
			else:
				material.set_shader_parameter("multiplier", sig[TimeLord.signal_data.value])
			if sig[TimeLord.signal_data.finised]:
				print("timer finished  :", uid)
				break
	return
