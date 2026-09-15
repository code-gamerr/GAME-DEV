class_name TimingProfile
extends Resource

@export var min_charge_sec: float = 0.6
@export var good_start_sec: float = 0.7
@export var perfect_start_sec: float = 0.85
@export var perfect_end_sec: float = 1.05
@export var good_end_sec: float = 1.15
@export var max_charge_sec: float = 1.25
@export var time_scale: float = 0.35

func grade_for_charge(charge_sec: float, window_scale: float = 1.0) -> StringName:
	var e := maxf(0.0, window_scale - 1.0)
	var p0 := perfect_start_sec - (perfect_start_sec - good_start_sec) * e * 0.5
	var p1 := perfect_end_sec + (good_end_sec - perfect_end_sec) * e * 0.5
	var g0 := good_start_sec - (good_start_sec - min_charge_sec) * e
	var g1 := good_end_sec + (max_charge_sec - good_end_sec) * e
	if charge_sec < min_charge_sec:
		return &"poor"
	if charge_sec >= p0 and charge_sec <= p1:
		return &"perfect"
	if charge_sec >= g0 and charge_sec <= g1:
		return &"good"
	return &"poor"
