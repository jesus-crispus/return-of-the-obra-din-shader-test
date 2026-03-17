extends MeshInstance3D

@export var demon : Node3D


# Called when the node enters the scene tree for the first time.
var start_position : Vector3
var end_position : Vector3 = Vector3(0,-5,0)
func _ready() -> void:
	start_position = position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var distance_to_deamon = position.distance_to(demon.position)
	position = start_position.lerp(end_position,distance_to_deamon) 
