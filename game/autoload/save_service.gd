extends Node
const SAVE_PATH := "user://focus_thread_save.json"

func save_game() -> void:
	var payload := {
		"version": 1,
		"progression": ProgressionService.serialize(),
		"focus": {"current": FocusResourceService.current, "maximum": FocusResourceService.maximum},
		"accessibility": _ser(AccessibilityService.get_settings()),
	}
	var f := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if f:
		f.store_string(JSON.stringify(payload))

func load_game() -> bool:
	if not FileAccess.file_exists(SAVE_PATH):
		return false
	var f := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if f == null:
		return false
	var data = JSON.parse_string(f.get_as_text())
	if typeof(data) != TYPE_DICTIONARY:
		return false
	ProgressionService.deserialize(data.get("progression", {}))
	var focus = data.get("focus", {})
	FocusResourceService.set_values(float(focus.get("current", 100.0)), float(focus.get("maximum", 100.0)))
	AccessibilityService.set_settings(_de(data.get("accessibility", {})))
	return true

func _ser(s: AccessibilitySettings) -> Dictionary:
	return {
		"target_assist": int(s.target_assist),
		"timing_assist": int(s.timing_assist),
		"hold_to_charge": s.hold_to_charge,
		"cursor_scale": s.cursor_scale,
		"high_contrast": s.high_contrast,
		"reduced_shake": s.reduced_shake,
		"reduced_effects": s.reduced_effects,
		"reduced_time_compression": s.reduced_time_compression,
		"visual_timing_cues": s.visual_timing_cues,
		"audio_timing_cues": s.audio_timing_cues,
		"skill_volume_db": s.skill_volume_db,
	}

func _de(d: Dictionary) -> AccessibilitySettings:
	var s := AccessibilitySettings.new()
	s.target_assist = int(d.get("target_assist", 1)) as AccessibilitySettings.TargetAssist
	s.timing_assist = int(d.get("timing_assist", 0)) as AccessibilitySettings.TimingAssist
	s.hold_to_charge = bool(d.get("hold_to_charge", true))
	s.cursor_scale = float(d.get("cursor_scale", 1.0))
	s.high_contrast = bool(d.get("high_contrast", false))
	s.reduced_shake = bool(d.get("reduced_shake", false))
	s.reduced_effects = bool(d.get("reduced_effects", false))
	s.reduced_time_compression = bool(d.get("reduced_time_compression", false))
	s.visual_timing_cues = bool(d.get("visual_timing_cues", true))
	s.audio_timing_cues = bool(d.get("audio_timing_cues", true))
	s.skill_volume_db = float(d.get("skill_volume_db", 0.0))
	return s
