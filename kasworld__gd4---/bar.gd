extends StaticBody3D
class_name Bar

func set_material(mat :Material) -> Bar:
	$MeshInstance3D.mesh.material = mat
	return self

func set_color(co :Color) -> Bar:
	$MeshInstance3D.mesh.material.albedo_color = co
	return self

func get_color() -> Color:
	return $MeshInstance3D.mesh.material.albedo_color

func set_radius_height(r :float, h:float) -> Bar:
	$MeshInstance3D.mesh.top_radius = r
	$MeshInstance3D.mesh.bottom_radius = r
	$MeshInstance3D.mesh.height = h
	$CollisionShape3D.shape.radius = r
	$CollisionShape3D.shape.height = h
	return self
