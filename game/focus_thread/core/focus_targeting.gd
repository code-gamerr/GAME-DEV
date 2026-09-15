class_name FocusTargeting
extends RefCounted

var skill: SkillDefinition
var camera: Camera3D
var cursor_screen: Vector2 = Vector2.ZERO

func configure(p_skill: SkillDefinition, p_camera: Camera3D) -> void:
	skill = p_skill
	camera = p_camera

func set_cursor(pos: Vector2) -> void:
	cursor_screen = pos

func acquire_best() -> FocusTargetable:
	if camera == null or skill == null:
		return null
	var best: FocusTargetable = null
	var best_score: float = -INF
	var radius: float = skill.acquire_screen_radius_px + ProgressionService.acquire_radius_bonus()
	var snap: float = AccessibilityService.snap_strength()
	var auto: bool = snap >= 0.999
	for node in FocusTargetRegistry.get_candidates():
		var t: FocusTargetable = node as FocusTargetable
		if t == null or not t.is_focus_available():
			continue
		var wp: Vector3 = t.get_focus_point_global()
		if camera.is_position_behind(wp):
			continue
		var dist: float = camera.global_position.distance_to(wp)
		if dist > skill.max_acquire_distance:
			continue
		if skill.require_line_of_sight and not _los(wp, t):
			continue
		var sp: Vector2 = camera.unproject_position(wp)
		var sd: float = sp.distance_to(cursor_screen)
		if not auto and sd > radius * (1.0 + snap):
			continue
		var score: float = float(t.get_focus_priority()) * 100.0 - sd - dist * 0.25
		if score > best_score:
			best_score = score
			best = t
	return best

func soft_aim_toward(candidate: FocusTargetable, delta: float) -> Vector2:
	if candidate == null or camera == null:
		return cursor_screen
	var strength: float = AccessibilityService.snap_strength()
	if strength <= 0.0:
		return cursor_screen
	var target: Vector2 = camera.unproject_position(candidate.get_focus_point_global())
	return cursor_screen.lerp(target, clampf(strength * delta * 10.0, 0.0, 1.0))

func _los(to_pos: Vector3, target: FocusTargetable) -> bool:
	var world: World3D = camera.get_world_3d()
	if world == null:
		return true
	var q := PhysicsRayQueryParameters3D.create(camera.global_position, to_pos)
	var hit: Dictionary = world.direct_space_state.intersect_ray(q)
	if hit.is_empty():
		return true
	var c = hit.get("collider")
	return c == target or (c is Node and target.is_ancestor_of(c))
