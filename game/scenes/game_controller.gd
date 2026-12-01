extends Node

@onready var pause_menu = $"../UI/PauseMenu"
@onready var game_over = $"../UI/GameOver"
@onready var progress_label = $"../UI/HUD/ProgressLabel"

func _ready() -> void:
	GameManager.start_game()
	GameManager.game_won.connect(_on_game_won)
	GameManager.game_lost.connect(_on_game_lost)
	
	var targets = get_tree().get_nodes_in_group("targets")
	for target in targets:
		GameManager.register_target()

func _process(_delta: float) -> void:
	if progress_label:
		progress_label.text = GameManager.get_progress_text()

func _on_game_won() -> void:
	game_over.show_victory()

func _on_game_lost() -> void:
	game_over.show_defeat()
