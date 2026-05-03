extends Node2D

@export var line_color := Color.WHITE
@export var width := 1.0
@export var enable_anti_aliasing := true
@export var override_old_line_with_new := true

var drawing := false
var points : PackedVector2Array

func _draw():
	if drawing:
		draw_polyline(points, line_color, width, enable_anti_aliasing)
		print("drawing")

func _on_draw_event_provider_drawing_started(pos):
	points.append(pos)
	drawing = true
	queue_redraw()

func _on_draw_event_provider_drawing_in_progress():
	points.append( get_viewport().get_mouse_position())
	drawing = true
	queue_redraw()

func _on_draw_event_provider_drawing_ended(_position):
	drawing = false
