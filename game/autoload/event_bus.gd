extends Node
signal focus_opened
signal focus_closed
signal target_found(target: Node)
signal target_locked(target: Node)
signal charge_started
signal perfect_window_entered
signal charge_released(grade: StringName)
signal focus_success(result)
signal focus_partial(result)
signal focus_failed(reason: String)
signal focus_cancelled
signal focus_changed(current: float, maximum: float)
signal upgrade_unlocked(upgrade_id: StringName)
signal target_destroyed
signal attack_failed
