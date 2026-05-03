extends Button

@export var answer_text : Label
var correct = false

signal correct_answer_selected

func set_answer_data(answer, is_correct):
	answer_text.text = answer
	correct = is_correct


func _on_pressed() -> void:
	if correct:
		# Pass to next question.
		emit_signal('correct_answer_selected')
	else:
		# End the game.
		get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
