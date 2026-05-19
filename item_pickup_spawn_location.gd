extends Node3D

@export var objective_manager : ObjectiveManager
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	objective_manager.add_potential_objective_spawn_points(self)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
