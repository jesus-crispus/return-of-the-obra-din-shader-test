extends Node

#class_name  TimeLord
enum signal_data{finised, value, uid}
signal timer_update(finised : bool, value : float, uid: int)

var uniqe_index : int  = 0

var timer_start_time : PackedInt64Array = []
var timer_time_amount : PackedInt64Array = []
var timer_owner : PackedInt64Array = []
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	update_timers()
	

func update_timers() -> void:
	
	if timer_owner.size() == 0:
		return
	
	var remove_att : int
	var remove : bool = false
	
	for i in timer_owner.size():
		
		var timer_finished : bool 
		if Time.get_ticks_msec() > timer_start_time[i] + timer_time_amount[i]:
			timer_finished = true
		else:
			timer_finished = false
		
		var time_persentage = float(Time.get_ticks_msec() - timer_start_time[i]) / float(timer_time_amount[i])
		timer_update.emit(timer_finished, clampf(time_persentage,0,1), timer_owner[i])
		
		if timer_finished == true:
			remove_att = i
	
	if remove :
		timer_start_time.remove_at(remove_att)
		timer_time_amount.remove_at(remove_att)
		timer_owner.remove_at(remove_att)




func _set_timer(time_amount_sec: float) -> int:
	
	timer_start_time.push_back(Time.get_ticks_msec())
	timer_time_amount.push_back(int(time_amount_sec*1000))
	uniqe_index += 1
	timer_owner.push_back(uniqe_index)
	
	return uniqe_index

	
