extends Button

signal power_50_50

func _on_pressed() -> void:
	disabled = true
	emit_signal('power_50_50')
