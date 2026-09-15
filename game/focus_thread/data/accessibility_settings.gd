class_name AccessibilitySettings
extends Resource

enum TargetAssist { MANUAL, SOFT_SNAP, STRONG_SNAP, AUTO_TARGET }
enum TimingAssist { STANDARD, FORGIVING, VERY_FORGIVING, AUTO_PERFECT }

@export var target_assist: TargetAssist = TargetAssist.SOFT_SNAP
@export var timing_assist: TimingAssist = TimingAssist.STANDARD
@export var hold_to_charge: bool = true
@export var cursor_scale: float = 1.0
@export var high_contrast: bool = false
@export var reduced_shake: bool = false
@export var reduced_effects: bool = false
@export var reduced_time_compression: bool = false
@export var visual_timing_cues: bool = true
@export var audio_timing_cues: bool = true
@export var skill_volume_db: float = 0.0

func timing_window_scale() -> float:
	match timing_assist:
		TimingAssist.STANDARD:
			return 1.0
		TimingAssist.FORGIVING:
			return 1.35
		TimingAssist.VERY_FORGIVING:
			return 1.75
		TimingAssist.AUTO_PERFECT:
			return 2.5
	return 1.0

func time_scale_blend() -> float:
	return 0.55 if reduced_time_compression else 1.0
