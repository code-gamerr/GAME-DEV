class_name SkillDefinition
extends Resource

@export var skill_id: StringName = &"focus_thread_sever"
@export var display_name: String = "Focus Thread: Sever"
@export var focus_cost: float = 30.0
@export var cooldown_sec: float = 8.0
@export var base_damage: float = 40.0
@export var perfect_damage_mult: float = 1.5
@export var good_damage_mult: float = 1.0
@export var poor_damage_mult: float = 0.6
@export var perfect_stagger: float = 1.4
@export var good_stagger: float = 1.0
@export var poor_stagger: float = 0.5
@export var perfect_focus_refund: float = 12.0
@export var interrupt_focus_fraction: float = 0.5
@export var require_line_of_sight: bool = true
@export var max_acquire_distance: float = 18.0
@export var acquire_screen_radius_px: float = 72.0
@export var timing: TimingProfile

func ensure_timing() -> TimingProfile:
	if timing == null:
		timing = TimingProfile.new()
	return timing
