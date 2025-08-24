extends Node2D

class_name StepTracker

var step_count: int = 0
var last_accel := Vector3.ZERO
var step_threshold := 11  # ⚡ MUCH MORE SENSITIVE (was 1.2)
var cooldown := 0.1        # ⚡ SHORTER COOLDOWN (was 0.3)
var step_timer := 0.0

@onready var step_label := $Label

func _ready() -> void:
	# Initialize label so it shows 0 steps at the start
	step_label.text = "Steps: %d" % step_count

func _process(delta: float) -> void:
	step_timer -= delta

	var accel = Input.get_accelerometer()
	var diff = accel - last_accel

	# ⚡ EXTRA SENSITIVE: Check each axis individually for more detection
	if (diff.length() > step_threshold or 
		abs(diff.x) > step_threshold * 0.8 or 
		abs(diff.y) > step_threshold * 0.8 or 
		abs(diff.z) > step_threshold * 0.8) and step_timer <= 0.0:
		
		step_count += 1
		step_timer = cooldown
		step_label.text = "Steps: %d" % step_count

	last_accel = accel
