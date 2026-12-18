extends Area2D

func _ready() -> void:
	body_entered.connect(_on_body_entered)

# Save time and restart when the flag is touched
func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		$"../LevelTimer".save_best()
		body.restart()
