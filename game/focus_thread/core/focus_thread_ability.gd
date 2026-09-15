class_name FocusThreadAbility
extends Node

enum State { IDLE, ACQUIRING, LOCKED, CHARGING, RESOLVING, COOLDOWN }

@export var skill: SkillDefinition
@export var camera_path: NodePath

var state: State = State.IDLE
var targeting: FocusTargeting = FocusTargeting.new()
var locked_target: FocusTargetable = null
var charge_time: float = 0.0
var cooldown_left: float = 0.0
var cursor_screen: Vector2 = Vector2.ZERO
var spent_on_open: float = 0.0
var last_grade: StringName = &""
var last_result: FocusResult = null
var _perfect_emitted: bool = false

func _ready() -> void:
	if skill == null:
		skill = DefaultFocusContent.make_skill()
	else:
		skill.ensure_timing()
	targeting.configure(skill, get_node_or_null(camera_path) as Camera3D)
	if get_viewport():
		cursor_screen = get_viewport().get_visible_rect().size * 0.5

func _process(delta: float) -> void:
	if cooldown_left > 0.0:
		cooldown_left = maxf(0.0, cooldown_left - delta)
		if state == State.COOLDOWN and cooldown_left <= 0.0:
			state = State.IDLE
	match state:
		State.IDLE:
			if Input.is_action_just_pressed("focus_activate"):
				try_activate()
		State.ACQUIRING:
			_tick_acquire(delta)
		State.LOCKED:
			_tick_locked(delta)
		State.CHARGING:
			_tick_charging(delta)
		_:
			pass

func try_activate() -> bool:
	if state != State.IDLE and state != State.COOLDOWN:
		return false
	if cooldown_left > 0.0:
		EventBus.focus_failed.emit("cooldown")
		return false
	if not FocusResourceService.can_afford(skill.focus_cost):
		EventBus.focus_failed.emit("insufficient_focus")
		return false
	if not FocusResourceService.spend(skill.focus_cost):
		EventBus.focus_failed.emit("insufficient_focus")
		return false
	spent_on_open = skill.focus_cost
	state = State.ACQUIRING
	_perfect_emitted = false
	Engine.time_scale = AccessibilityService.effective_time_scale(skill.ensure_timing().time_scale)
	EventBus.focus_opened.emit()
	return true

func cancel() -> void:
	if state == State.IDLE or state == State.COOLDOWN or state == State.RESOLVING:
		return
	if state == State.ACQUIRING or state == State.LOCKED:
		FocusResourceService.refund(spent_on_open)
	_cleanup()
	EventBus.focus_cancelled.emit()
	_enter_cooldown()

func interrupt() -> void:
	if state != State.CHARGING and state != State.LOCKED:
		return
	_cleanup()
	EventBus.focus_failed.emit("interrupted")
	_enter_cooldown()

func _tick_acquire(delta: float) -> void:
	if Input.is_action_just_pressed("focus_cancel"):
		cancel()
		return
	_update_cursor(delta)
	var cand: FocusTargetable = targeting.acquire_best()
	if cand != null:
		EventBus.target_found.emit(cand)
		locked_target = cand
		state = State.LOCKED
		EventBus.target_locked.emit(cand)

func _tick_locked(delta: float) -> void:
	if Input.is_action_just_pressed("focus_cancel"):
		cancel()
		return
	_update_cursor(delta)
	var cand: FocusTargetable = targeting.acquire_best()
	if cand == null or not cand.is_focus_available():
		locked_target = null
		state = State.ACQUIRING
		return
	locked_target = cand
	var hold: bool = AccessibilityService.get_settings().hold_to_charge
	var start: bool = Input.is_action_pressed("focus_charge") if hold else Input.is_action_just_pressed("focus_charge")
	if start:
		charge_time = 0.0
		_perfect_emitted = false
		state = State.CHARGING
		EventBus.charge_started.emit()

func _tick_charging(delta: float) -> void:
	if Input.is_action_just_pressed("focus_cancel"):
		cancel()
		return
	if locked_target == null or not locked_target.is_focus_available():
		interrupt()
		return
	_update_cursor(delta * 0.25)
	charge_time += delta
	var timing: TimingProfile = skill.ensure_timing()
	var scale: float = AccessibilityService.timing_window_scale()
	if (not _perfect_emitted) and charge_time >= timing.perfect_start_sec and charge_time <= timing.perfect_end_sec:
		_perfect_emitted = true
		EventBus.perfect_window_entered.emit()
	var hold: bool = AccessibilityService.get_settings().hold_to_charge
	var release: bool = (not Input.is_action_pressed("focus_charge")) if hold else Input.is_action_just_pressed("focus_charge")
	if AccessibilityService.auto_perfect() and charge_time >= timing.perfect_start_sec:
		_resolve(&"perfect")
		return
	if release or charge_time >= timing.max_charge_sec:
		_resolve(timing.grade_for_charge(charge_time, scale))

func _resolve(grade: StringName) -> void:
	state = State.RESOLVING
	last_grade = grade
	EventBus.charge_released.emit(grade)
	var result: FocusResult = FocusResult.new()
	result.timing_grade = grade
	result.target = locked_target
	var mult: float = skill.poor_damage_mult
	var stag: float = skill.poor_stagger
	var refund_amt: float = 0.0
	match grade:
		&"perfect":
			mult = skill.perfect_damage_mult
			stag = skill.perfect_stagger
			refund_amt = skill.perfect_focus_refund + ProgressionService.perfect_refund_bonus()
			result.success = true
		&"good":
			mult = skill.good_damage_mult
			stag = skill.good_stagger
			result.success = true
		_:
			result.success = false
			result.reason = "poor_timing"
	result.damage_multiplier = mult
	result.stagger = stag
	result.focus_refund = refund_amt
	var target_ref: FocusTargetable = locked_target
	if target_ref != null:
		result.contextual_action = target_ref.get_contextual_action()
		result.damage = skill.base_damage * mult * target_ref.get_damage_scale()
		target_ref.apply_focus_result(result)
	if refund_amt > 0.0:
		FocusResourceService.refund(refund_amt)
	last_result = result
	if result.success and grade == &"perfect":
		EventBus.focus_success.emit(result)
		_twin(target_ref)
	elif result.success:
		EventBus.focus_partial.emit(result)
	else:
		EventBus.focus_failed.emit(result.reason)
	_cleanup()
	_enter_cooldown()

func _twin(primary_target: FocusTargetable) -> void:
	if not ProgressionService.allows_twin_thread() or primary_target == null:
		return
	var best: FocusTargetable = null
	var best_d: float = INF
	for node in FocusTargetRegistry.get_candidates():
		var t: FocusTargetable = node as FocusTargetable
		if t == null or t == primary_target or not t.is_focus_available():
			continue
		var d: float = primary_target.global_position.distance_to(t.global_position)
		if d < best_d and d <= skill.max_acquire_distance * 0.5:
			best_d = d
			best = t
	if best == null:
		return
	var chain: FocusResult = FocusResult.new()
	chain.success = true
	chain.timing_grade = &"perfect"
	chain.target = best
	chain.damage_multiplier = skill.perfect_damage_mult * 0.7
	chain.damage = skill.base_damage * chain.damage_multiplier * best.get_damage_scale()
	chain.stagger = skill.perfect_stagger * 0.7
	chain.contextual_action = best.get_contextual_action()
	best.apply_focus_result(chain)

func _update_cursor(delta: float) -> void:
	if get_viewport():
		cursor_screen = get_viewport().get_mouse_position()
	targeting.set_cursor(cursor_screen)
	var cand: FocusTargetable = targeting.acquire_best()
	cursor_screen = targeting.soft_aim_toward(cand, delta)
	targeting.set_cursor(cursor_screen)

func _cleanup() -> void:
	Engine.time_scale = 1.0
	locked_target = null
	charge_time = 0.0
	spent_on_open = 0.0
	EventBus.focus_closed.emit()

func _enter_cooldown() -> void:
	cooldown_left = skill.cooldown_sec
	state = State.COOLDOWN

func get_debug_info() -> Dictionary:
	return {
		"state": State.keys()[state],
		"focus": FocusResourceService.current,
		"cooldown": cooldown_left,
		"charge": charge_time,
		"grade": String(last_grade),
		"target": str(locked_target.get_path()) if locked_target else "",
	}
