extends CanvasLayer

var time = 0.0

# Count and update label
func _process(delta: float) -> void:
	time += delta
	$Label.text = "%.2f" % time
