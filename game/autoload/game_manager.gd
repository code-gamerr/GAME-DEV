extends Node

signal game_started
signal game_won
signal game_lost

var targets_total: int = 0
var targets_destroyed: int = 0
var failed_attempts: int = 0
var max_failed_attempts: int = 5

func _ready() -> void:
	EventBus.target_destroyed.connect(_on_target_destroyed)
	EventBus.attack_failed.connect(_on_attack_failed)

func start_game() -> void:
	targets_destroyed = 0
	failed_attempts = 0
	game_started.emit()

func register_target() -> void:
	targets_total += 1

func _on_target_destroyed() -> void:
	targets_destroyed += 1
	if targets_destroyed >= targets_total and targets_total > 0:
		game_won.emit()

func _on_attack_failed() -> void:
	failed_attempts += 1
	if failed_attempts >= max_failed_attempts:
		game_lost.emit()

func get_progress_text() -> String:
	return "Targets: %d/%d | Failed: %d/%d" % [targets_destroyed, targets_total, failed_attempts, max_failed_attempts]
