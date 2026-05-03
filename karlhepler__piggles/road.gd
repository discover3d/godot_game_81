extends Node

var lane_positions: Array[float]

func _ready() -> void:
	lane_positions = [
		-get_viewport().size.x/5,
		0,
		get_viewport().size.x/5,
	]
