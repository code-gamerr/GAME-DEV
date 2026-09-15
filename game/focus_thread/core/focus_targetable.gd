class_name FocusTargetable
extends Node3D

@export var definition: FocusTargetDefinition
@export var health: float = 100.0
@export var stagger: float = 0.0
signal focus_hit(result)

func _ready() -> void:
	if definition == null:
		definition = FocusTargetDefinition.new()
	FocusTargetRegistry.register_target(self)

func is_focus_available() -> bool:
	if health <= 0.0:
		return false
	if definition.is_hidden and not ProgressionService.reveals_hidden():
		return false
	return true

func get_focus_point_global() -> Vector3:
	return global_position + Vector3.UP * 1.2

func get_focus_priority() -> int:
	return definition.priority if definition else 0

func get_focus_radius() -> float:
	return definition.radius if definition else 0.6

func get_contextual_action() -> StringName:
	return definition.contextual_action if definition else &"sever"

func get_damage_scale() -> float:
	return definition.base_damage_scale if definition else 1.0

func apply_focus_result(result: FocusResult) -> void:
	health = maxf(0.0, health - result.damage)
	stagger += result.stagger
	focus_hit.emit(result)
