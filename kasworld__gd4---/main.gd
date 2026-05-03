extends Node3D

const MaxDrop = 100

func _ready() -> void:
	reset_camera_pos()
	for x in range(-9,10):
		for y in range(-8,9):
			var b = preload("res://bar.tscn").instantiate().set_color(random_color())
			if y % 2 == 0:
				b.position = Vector3(x-0.25, -9, y)
			else :
				b.position = Vector3(x+0.25, -9, y)
			b.position += Vector3(randfn(0.0, 0.01), 0 , randfn(0.0, 0.01))
			$BarContainer.add_child(b)

func add_ball() -> void:
	var d = 	preload("res://ball.tscn").instantiate(
		).init(Vector3.ZERO, Vector3.ZERO
		).set_color(random_color()
		).set_radius(0.3
	)
	d.position = Vector3(randfn(-0.25, 0.1),-9.5,-9.5)
	$DropContainer.add_child(d)

func add_bar() -> void:
	var b = preload("res://bar.tscn").instantiate().set_color(random_color())
	b.position = Vector3(randf_range(-9,9), -9, randf_range(-9,9) )
	$BarContainer.add_child(b)

var camera_move = false
func _process(delta: float) -> void:
	update_label()
	var t = Time.get_unix_time_from_system() /-3.0
	if camera_move:
		$Camera3D.position = Vector3(sin(t)*10, sin(t)*8, cos(t)*10)
		$Camera3D.look_at(Vector3.ZERO)

func update_label() -> void:
	$"왼쪽패널/LabelDrops".text = "Drops %s/%s" %[$DropContainer.get_child_count(), MaxDrop ]
	$"왼쪽패널/LabelPerformance".text = """%d FPS (%.2f mspf)
%d objects
%dK primitive indices
%d draw calls""" % [
	Engine.get_frames_per_second(),1000.0 / Engine.get_frames_per_second(),
	RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TOTAL_OBJECTS_IN_FRAME),
	RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TOTAL_PRIMITIVES_IN_FRAME) * 0.001,
	RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TOTAL_DRAW_CALLS_IN_FRAME),
	]

func rand_pos_rot(n :Node3D) -> Node3D:
	n.position = Vector3(randf_range(-9,9),-9,-9)
	#n.position = Vector3(0, 9, 0)
	n.rotation = Vector3(randf_range(-PI,PI),randf_range(-PI,PI),randf_range(-PI,PI))
	return n

func rand_vector3(m :float) -> Vector3:
	return Vector3(randf_range(-m,m),randf_range(-m,m),randf_range(-m,m))

func random_color() -> Color:
	return NamedColorList.color_list.pick_random()[0]

var key2fn = {
	KEY_ESCAPE:_on_button_esc_pressed,
	KEY_ENTER:_on_카메라변경_pressed,
}
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		var fn = key2fn.get(event.keycode)
		if fn != null:
			fn.call()
	elif event is InputEventMouseButton and event.is_pressed():
		pass

func _on_button_esc_pressed() -> void:
	get_tree().quit()

func _on_카메라변경_pressed() -> void:
	camera_move = !camera_move
	if camera_move == false:
		reset_camera_pos()

func reset_camera_pos()->void:
	$Camera3D.position = Vector3(0,8,1)
	$Camera3D.look_at(Vector3.ZERO)
	$Camera3D.far = 50

func _on_timer공추가_timeout() -> void:
	add_ball()
