extends Node3D
#class_name  Demon
@export var main : Main
var player : CharacterBody3D
@export var move_speed : float;
@export var agro_range : float;
@export var speed_curve : Curve;
@export var bool_no_initialize : bool = false;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if bool_no_initialize == true:
		return
	
	print("self.name")
	player = main.player
	main.ad_demon(self)
	print("self.name")
	self.hide()
	self.process_mode = Node.PROCESS_MODE_DISABLED
	



var velocity : Vector3


var curently_leeping : bool = false
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if bool_no_initialize == true:
		return
	
	
	if player.position.distance_to(position) < agro_range and curently_leeping == false:
		var randomizer_max_distance = player.position.distance_to(position) * 1.5
		
		var randomized_vector = Vector3(randf_range(-randomizer_max_distance, randomizer_max_distance),0,randf_range(-randomizer_max_distance, randomizer_max_distance)) 
		var target_position = (randomized_vector + (player.position * self.transform) * Vector3(1,0,1)).normalized()
		
		attack(target_position)
		
		#var player_pos_vector = (player.position * self.transform).normalized()
		#velocity += player_pos_vector * speed_curve.sample(velocity.dot(player_pos_vector) + 1)
		#velocity.y = 0
		#
		#position += velocity * delta;

#@export var leap_distance : float;
@export var leap_homing : float;
@export var leap_speed : float;
@export var leap_time : float;

func attack(attack_dir : Vector3) -> void:
	curently_leeping = true
	%AudioStreamPlayer3D.playing = true
	#position += Vector3(0,1,0)
	var uid = TimeLord._set_timer(leap_time)

	while true:
		
		var sig:Array = await TimeLord.timer_update
		
		if sig[TimeLord.signal_data.uid] == uid:
			
			position += attack_dir * ((move_speed + speed_curve.sample(sig[TimeLord.signal_data.value]  )) * Engine.get_main_loop().root.get_process_delta_time())
			print("demon time", attack_dir * (move_speed + speed_curve.sample(sig[TimeLord.signal_data.value]  ) * Engine.get_main_loop().root.get_process_delta_time()))
			
			
			var target_position = ((player.position * self.transform) * Vector3(1,0,1)).normalized()
			attack_dir = lerp(attack_dir,target_position, leap_homing * Engine.get_main_loop().root.get_process_delta_time())
			
			
			if sig[TimeLord.signal_data.finised]:
				print("demon time finished  :", uid)
				cooldown()
				break
		

@export var leap_coldown : float;

func cooldown():
	#position -= Vector3(0,1,0)
	var uid = TimeLord._set_timer(leap_coldown)
	var start_time = float(Time.get_ticks_msec()) / 1000
	while true:
		
		var sig:Array = await TimeLord.timer_update
		
		if sig[TimeLord.signal_data.uid] == uid:
			
			var target_position = ((player.position * self.transform) * Vector3(1,0,1)).normalized()
			position += target_position *  (move_speed * Engine.get_main_loop().root.get_process_delta_time())
			
			
			if sig[TimeLord.signal_data.finised]:
				print("demon cooldown finished  :", uid)
				curently_leeping = false
				break
	
