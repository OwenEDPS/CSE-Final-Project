extends Area2D
## Goal flag. When the player touches it, go to the next level.

# Pick the next level's .tscn file in the Inspector.
# Leave it empty to just restart the current level (handy while testing).
@export_file("*.tscn") var next_level: String = ""


func _ready() -> void:
	# Run _on_body_entered whenever something walks into the flag's hitbox.
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	# Only react to the player, not to anything else that might touch it.
	if body.name != "Player":
		return

	if next_level == "":
		get_tree().reload_current_scene()
	else:
		get_tree().change_scene_to_file(next_level)
