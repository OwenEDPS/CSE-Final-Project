extends CanvasLayer

static var best_times = {}

var time = 0.0
var started = false

@onready var level = get_parent().scene_file_path

# Show best time
func _ready() -> void:
	if level in best_times:
		$Best.text = "Best: %.2f" % best_times[level]

func _process(delta: float) -> void:
	# Start on first move
	if Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right") or Input.is_action_pressed("jump"):
		started = true

	# Count and update label
	if started:
		time += delta
	$Label.text = "%.2f" % time

# Keep the fastest time
func save_best() -> void:
	if level not in best_times or time < best_times[level]:
		best_times[level] = time
