extends Area2D
## Goal flag. When the player touches it, the level restarts.


func _ready() -> void:
	# Run _on_body_entered whenever something walks into the flag's hitbox.
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	# Only react to the player, not to anything else that might touch it.
	if body.name == "Player":
		body.restart()  # Same restart the player uses when it falls off.
