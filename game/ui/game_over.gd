extends Control

signal restart_requested
signal main_menu_requested

@onready var title_label = $Panel/MarginContainer/VBoxContainer/TitleLabel
@onready var message_label = $Panel/MarginContainer/VBoxContainer/MessageLabel
@onready var restart_button = $Panel/MarginContainer/VBoxContainer/RestartButton
@onready var main_menu_button = $Panel/MarginContainer/VBoxContainer/MainMenuButton

func _ready() -> void:
	restart_button.pressed.connect(_on_restart_pressed)
	main_menu_button.pressed.connect(_on_main_menu_pressed)
	hide()

func show_victory() -> void:
	title_label.text = "VICTORY!"
	message_label.text = "All targets neutralized with precision."
	show()
	restart_button.grab_focus()

func show_defeat() -> void:
	title_label.text = "FOCUS LOST"
	message_label.text = "Training failed. Try again."
	show()
	restart_button.grab_focus()

func _on_restart_pressed() -> void:
	restart_requested.emit()
	get_tree().reload_current_scene()

func _on_main_menu_pressed() -> void:
	main_menu_requested.emit()
	get_tree().change_scene_to_file("res://ui/main_menu.tscn")
