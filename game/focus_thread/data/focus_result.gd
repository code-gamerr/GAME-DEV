class_name FocusResult
extends RefCounted

var success: bool = false
var timing_grade: StringName = &"poor"
var target: Node = null
var damage: float = 0.0
var damage_multiplier: float = 1.0
var stagger: float = 0.0
var focus_refund: float = 0.0
var interrupt_strength: float = 0.0
var contextual_action: StringName = &""
var reason: String = ""
