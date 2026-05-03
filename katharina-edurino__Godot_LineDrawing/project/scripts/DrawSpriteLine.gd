extends Node

@export var point_to_spawn : PackedScene
var last_point_position : Vector2

func _on_draw_event_provider_drawing_started(position):
	last_point_position = position
	draw_line_bresenham(last_point_position, position, Color(1,1,1))
	
func _on_draw_event_provider_drawing_in_progress():
	draw_line_bresenham(last_point_position, get_viewport().get_mouse_position(), Color(1,1,1))

func _on_draw_event_provider_drawing_ended(position):
	pass # Replace with function body.


func spawn_point(position):
	var instance = point_to_spawn.instantiate()
	instance.position = position
	add_child(instance)

func draw_line_bresenham(start, end, color):
	var x0 = int(start.x)
	var y0 = int(start.y)
	var x1 = int(end.x)
	var y1 = int(end.y)
	var dx = abs(x1 - x0)
	var dy = abs(y1 - y0)
	var sx = 1 if x0 < x1 else -1
	var sy = 1 if y0 < y1 else -1
	var err = dx - dy
	
	while true:
		spawn_point(Vector2(x0, y0))
		if x0 == x1 and y0 == y1:
			break
		
		var e2 = 2 * err
		if e2 > -dy:
			err -= dy
			x0 += sx
		if e2 < dx:
			err += dx
			y0 += sy
	last_point_position = end

