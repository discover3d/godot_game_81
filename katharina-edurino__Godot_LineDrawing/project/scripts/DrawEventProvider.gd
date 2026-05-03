extends Node

signal drawing_started (position)
signal drawing_in_progress
signal drawing_ended (position)
signal clear_drawing

var drawing_enabled := true
var drawing := false

func _input(event):
	if drawing_enabled == false:
		return
	if event.is_action_pressed("draw"):
		drawing_started.emit(event.position)
		drawing = true
	elif event.is_action_released("draw"):
		drawing_ended.emit(event.position)
		drawing = false
	if event.is_action_pressed("clear"):
		clear_drawing.emit()
		drawing = false

func _process(_delta):
	if drawing_enabled == false:
		return
	if drawing:
		drawing_in_progress.emit()


func disable_drawing(obj):
	#drawing_ended.emit(get_viewport().get_mouse_position())
	drawing_enabled = false 
	
func enable_drawing(obj):
	#drawing_started.emit(get_viewport().get_mouse_position())
	drawing_enabled = true

