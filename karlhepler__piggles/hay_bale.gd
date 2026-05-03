extends StaticBody2D

func _on_screen_entered() -> void:
	pass
	
func _on_screen_exited() -> void:
	queue_free()
