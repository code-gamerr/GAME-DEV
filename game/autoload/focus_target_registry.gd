extends Node
var _targets: Array[Node] = []

func register_target(t: Node) -> void:
	if t and t not in _targets:
		_targets.append(t)
		if not t.tree_exiting.is_connected(_on_exit.bind(t)):
			t.tree_exiting.connect(_on_exit.bind(t))

func unregister_target(t: Node) -> void:
	_targets.erase(t)

func get_candidates() -> Array[Node]:
	var alive: Array[Node] = []
	for t in _targets:
		if is_instance_valid(t):
			alive.append(t)
	_targets = alive
	return _targets

func _on_exit(t: Node) -> void:
	unregister_target(t)
