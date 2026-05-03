extends Node2D

signal initial_color_set(initial_color)
signal initial_width_set(width)

@export var line_color := Color.WHITE
@export var width := 1.0
@export var enable_anti_aliasing := true

var drawing := false
var overall_points = {}
var points : PackedVector2Array
var current_index = 0

func _ready():
	if line_color != Color.WHITE:
		initial_color_set.emit(line_color)
	initial_width_set.emit(width)

func _draw():
	if drawing:
		for pair in overall_points:
			draw_polyline(pair, overall_points[pair], width, enable_anti_aliasing)
		if points.size() > 1 :
			draw_polyline(points, line_color, width, enable_anti_aliasing)

func _on_draw_event_provider_drawing_started(pos):
	points.append(pos)
	drawing = true
	queue_redraw()

func _on_draw_event_provider_drawing_in_progress():
	points.append(get_viewport().get_mouse_position())
	drawing = true
	queue_redraw()

func _on_draw_event_provider_drawing_ended(_position):
	var points_copy = points.duplicate()
	overall_points[points_copy] = line_color
	points.clear()
	drawing = false

func _on_draw_event_provider_clear_drawing():
	overall_points.clear()
	queue_redraw()

func _on_color_picker_button_color_changed(color):
	line_color = color

func _on_line_width_value_changed(value):
	width = value
