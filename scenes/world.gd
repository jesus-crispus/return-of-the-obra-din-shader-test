extends Node3D
class_name  Main
@export var player : CharacterBody3D
var deamon_list : Array[MeshInstance3D]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
func ad_demon( demon : MeshInstance3D):
	deamon_list.push_back(demon)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
