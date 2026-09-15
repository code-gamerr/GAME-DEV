extends Node
var unlocked: Dictionary = {}
var xp: int = 0
var story_flags: Dictionary = {}
var catalog: Array[UpgradeDefinition] = []

func _ready() -> void:
	catalog = DefaultFocusContent.make_upgrades()
	unlock(&"focus_thread")

func is_unlocked(id: StringName) -> bool:
	return bool(unlocked.get(id, false))

func can_unlock(id: StringName) -> bool:
	if is_unlocked(id):
		return false
	var def := _find(id)
	if def == null:
		return false
	for req in def.requires:
		if not is_unlocked(req):
			return false
	return xp >= _xp_cost(def.level)

func unlock(id: StringName) -> bool:
	if is_unlocked(id):
		return false
	var def := _find(id)
	if def == null:
		return false
	for req in def.requires:
		if not is_unlocked(req):
			return false
	unlocked[id] = true
	EventBus.upgrade_unlocked.emit(id)
	return true

func try_unlock(id: StringName) -> bool:
	if not can_unlock(id):
		return false
	xp -= _xp_cost(_find(id).level)
	return unlock(id)

func add_xp(amount: int) -> void:
	xp += maxi(0, amount)

func acquire_radius_bonus() -> float:
	var b := 0.0
	for id in unlocked.keys():
		var d := _find(id)
		if d:
			b += d.acquire_radius_bonus_px
	return b

func perfect_refund_bonus() -> float:
	var b := 0.0
	for id in unlocked.keys():
		var d := _find(id)
		if d:
			b += d.perfect_refund_bonus
	return b

func allows_twin_thread() -> bool:
	return is_unlocked(&"twin_thread")

func reveals_hidden() -> bool:
	return is_unlocked(&"deep_thread")

func serialize() -> Dictionary:
	var ids: Array = []
	for k in unlocked.keys():
		ids.append(String(k))
	return {"unlocked": ids, "xp": xp, "story_flags": story_flags.duplicate(true)}

func deserialize(data: Dictionary) -> void:
	unlocked.clear()
	for id in data.get("unlocked", []):
		unlocked[StringName(str(id))] = true
	xp = int(data.get("xp", 0))
	story_flags = data.get("story_flags", {}).duplicate(true)
	if not is_unlocked(&"focus_thread"):
		unlock(&"focus_thread")

func _find(id: StringName) -> UpgradeDefinition:
	for d in catalog:
		if d.upgrade_id == id:
			return d
	return null

func _xp_cost(level: int) -> int:
	var costs := [0, 0, 100, 200, 350, 500]
	return costs[clampi(level, 0, costs.size() - 1)]
