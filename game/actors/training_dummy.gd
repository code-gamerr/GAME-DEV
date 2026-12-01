extends FocusTargetable

var is_destroyed: bool = false

func _ready() -> void:
	super._ready()
	focus_hit.connect(_on_hit)

func _on_hit(result) -> void:
	print("Dummy hit grade=%s dmg=%.1f hp=%.1f" % [String(result.timing_grade), result.damage, health])
	
	if health <= 0.0 and not is_destroyed:
		is_destroyed = true
		EventBus.target_destroyed.emit()
		queue_free()
	elif not result.success:
		EventBus.attack_failed.emit()
