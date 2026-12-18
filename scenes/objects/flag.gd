extends Area2D

@export_file("*.tscn") var next_level: String

func _ready() -> void:
	body_entered.connect(_on_body_entered)

# Save time and go to the next level
func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		$"../LevelTimer".save_best()
		if next_level:
			body.go_to_level(next_level)
		else:
			body.restart()
