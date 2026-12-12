class_name Grenade
extends RigidBody3D
## A grenade: it arms when a hand lets go of it, blinks and beeps faster
## and faster, then explodes (see main.gd explode()).

const FUSE := 2.5

var main: Node
var armed := false
var fuse_left := FUSE
var blink_mat: StandardMaterial3D
var _beep_timer := 0.0


func setup(main_node: Node) -> void:
	main = main_node
	add_to_group("grabbable")
	add_to_group("grenade")
	collision_layer = 1
	collision_mask = 1 | 2
	mass = 0.4
	continuous_cd = true
	angular_damp = 5.0  # don't roll away forever
	linear_damp = 0.2
	var pm := PhysicsMaterial.new()
	pm.friction = 0.8
	pm.bounce = 0.3
	physics_material_override = pm

	var body_mat := StandardMaterial3D.new()
	body_mat.albedo_color = Color(0.22, 0.34, 0.16)
	body_mat.roughness = 0.7
	var metal := StandardMaterial3D.new()
	metal.albedo_color = Color(0.6, 0.6, 0.62)
	metal.metallic = 0.8
	metal.roughness = 0.35

	var shell := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 0.035
	sm.height = 0.085
	shell.mesh = sm
	shell.material_override = body_mat
	add_child(shell)

	var cap := MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = 0.012
	cm.bottom_radius = 0.016
	cm.height = 0.025
	cap.mesh = cm
	cap.material_override = metal
	cap.position = Vector3(0, 0.048, 0)
	add_child(cap)

	var lever := MeshInstance3D.new()
	var lm := BoxMesh.new()
	lm.size = Vector3(0.012, 0.07, 0.006)
	lever.mesh = lm
	lever.material_override = metal
	lever.position = Vector3(0, 0.025, 0.033)
	lever.rotation.x = -0.25
	add_child(lever)

	var ring := MeshInstance3D.new()
	var rm := TorusMesh.new()
	rm.inner_radius = 0.009
	rm.outer_radius = 0.013
	ring.mesh = rm
	ring.material_override = metal
	ring.position = Vector3(0.018, 0.052, 0)
	ring.rotation.z = PI / 2
	add_child(ring)

	# Little light that blinks red once armed.
	blink_mat = StandardMaterial3D.new()
	blink_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	blink_mat.albedo_color = Color(0.25, 0.05, 0.05)
	var led := MeshInstance3D.new()
	var ledm := SphereMesh.new()
	ledm.radius = 0.008
	ledm.height = 0.016
	led.mesh = ledm
	led.material_override = blink_mat
	led.position = Vector3(0, 0.062, 0)
	add_child(led)

	var cs := CollisionShape3D.new()
	var shape := SphereShape3D.new()
	shape.radius = 0.038
	cs.shape = shape
	add_child(cs)


## Start the fuse. A shorter fuse is used for chain reactions.
func arm(fuse := FUSE) -> void:
	if armed:
		fuse_left = minf(fuse_left, fuse)
		return
	armed = true
	fuse_left = fuse
	_beep_timer = 0.0


func _process(delta: float) -> void:
	if not armed:
		return
	fuse_left -= delta
	if fuse_left <= 0.0:
		armed = false
		main.explode(global_position)
		queue_free()
		return
	# Blink and beep faster as the fuse runs out.
	var interval := clampf(fuse_left / FUSE * 0.45, 0.07, 0.45)
	_beep_timer -= delta
	if _beep_timer <= 0.0:
		_beep_timer = interval
		blink_mat.albedo_color = Color(1, 0.1, 0.1)
		main.play_beep(global_position)
	elif _beep_timer < interval * 0.5:
		blink_mat.albedo_color = Color(0.25, 0.05, 0.05)
