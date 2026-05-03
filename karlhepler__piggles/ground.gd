class_name Ground extends Node2D

@export var hay_bale_scene: PackedScene
@export var velocity: Vector2

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	for child in get_children():
		if child is Node2D:
			child.position += velocity * delta

func _add_obstacle() -> void:
	var hay_bale = hay_bale_scene.instantiate()
	var lane = randi_range(0, 2)
	hay_bale.position = Vector2(Road.lane_positions[lane], get_viewport_rect().position.y - get_viewport_rect().size.y)
	add_child(hay_bale)
