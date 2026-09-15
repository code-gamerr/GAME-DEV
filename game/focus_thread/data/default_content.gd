class_name DefaultFocusContent
extends RefCounted

static func make_skill() -> SkillDefinition:
	var s := SkillDefinition.new()
	s.timing = TimingProfile.new()
	return s

static func make_upgrades() -> Array[UpgradeDefinition]:
	var out: Array[UpgradeDefinition] = []
	var a := UpgradeDefinition.new()
	a.upgrade_id = &"focus_thread"
	a.display_name = "Focus Thread"
	a.level = 1
	a.description = "Base cursor targeting + precision sever."
	out.append(a)
	var b := UpgradeDefinition.new()
	b.upgrade_id = &"keen_thread"
	b.display_name = "Keen Thread"
	b.level = 2
	b.description = "Wider acquisition."
	b.acquire_radius_bonus_px = 36.0
	b.requires = [&"focus_thread"] as Array[StringName]
	out.append(b)
	var c := UpgradeDefinition.new()
	c.upgrade_id = &"echo_thread"
	c.display_name = "Echo Thread"
	c.level = 3
	c.description = "Perfect refunds more Focus."
	c.perfect_refund_bonus = 10.0
	c.requires = [&"keen_thread"] as Array[StringName]
	out.append(c)
	var d := UpgradeDefinition.new()
	d.upgrade_id = &"twin_thread"
	d.display_name = "Twin Thread"
	d.level = 4
	d.description = "Perfect chains to a nearby target."
	d.allow_twin_thread = true
	d.requires = [&"echo_thread"] as Array[StringName]
	out.append(d)
	var e := UpgradeDefinition.new()
	e.upgrade_id = &"deep_thread"
	e.display_name = "Deep Thread"
	e.level = 5
	e.description = "Reveals hidden focus points."
	e.reveal_hidden_focus_points = true
	e.requires = [&"twin_thread"] as Array[StringName]
	out.append(e)
	return out
