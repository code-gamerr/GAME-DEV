extends Node
var settings: AccessibilitySettings = AccessibilitySettings.new()

func get_settings() -> AccessibilitySettings:
	return settings

func set_settings(s: AccessibilitySettings) -> void:
	settings = s if s else AccessibilitySettings.new()

func timing_window_scale() -> float:
	return settings.timing_window_scale()

func effective_time_scale(base: float) -> float:
	return lerpf(1.0, base, settings.time_scale_blend())

func snap_strength() -> float:
	match settings.target_assist:
		AccessibilitySettings.TargetAssist.MANUAL:
			return 0.0
		AccessibilitySettings.TargetAssist.SOFT_SNAP:
			return 0.35
		AccessibilitySettings.TargetAssist.STRONG_SNAP:
			return 0.7
		AccessibilitySettings.TargetAssist.AUTO_TARGET:
			return 1.0
	return 0.0

func auto_perfect() -> bool:
	return settings.timing_assist == AccessibilitySettings.TimingAssist.AUTO_PERFECT
