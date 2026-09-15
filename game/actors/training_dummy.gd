extends FocusTargetable

func _ready() -> void:
	super._ready()
	focus_hit.connect(_on_hit)

func _on_hit(result) -> void:
	print("Dummy hit grade=%s dmg=%.1f hp=%.1f" % [String(result.timing_grade), result.damage, health])
