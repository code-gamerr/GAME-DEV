class_name UpgradeDefinition
extends Resource

@export var upgrade_id: StringName
@export var display_name: String = ""
@export var level: int = 1
@export var description: String = ""
@export var acquire_radius_bonus_px: float = 0.0
@export var perfect_refund_bonus: float = 0.0
@export var allow_twin_thread: bool = false
@export var reveal_hidden_focus_points: bool = false
@export var requires: Array[StringName] = []
