extends Node
var maximum: float = 100.0
var current: float = 100.0
var regen_hit: float = 4.0
var regen_perfect_dodge: float = 6.0
var regen_parry: float = 8.0
var regen_weak_point: float = 7.0

func _ready() -> void:
	current = maximum

func can_afford(cost: float) -> bool:
	return current + 0.0001 >= cost

func spend(cost: float) -> bool:
	if not can_afford(cost):
		return false
	current = clampf(current - cost, 0.0, maximum)
	EventBus.focus_changed.emit(current, maximum)
	return true

func refund(amount: float) -> void:
	current = clampf(current + amount, 0.0, maximum)
	EventBus.focus_changed.emit(current, maximum)

func grant(kind: StringName) -> void:
	match kind:
		&"hit":
			refund(regen_hit)
		&"perfect_dodge":
			refund(regen_perfect_dodge)
		&"parry":
			refund(regen_parry)
		&"weak_point":
			refund(regen_weak_point)

func set_values(cur: float, mx: float) -> void:
	maximum = mx
	current = clampf(cur, 0.0, maximum)
	EventBus.focus_changed.emit(current, maximum)
