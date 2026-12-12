extends CanvasLayer


@onready var blender=$Blender
@onready var progress_bar=$ProgressBar
@onready var instructions=$Instructions
@onready var time_label=$TimeLabel

var blend_time=15.0
var current_time=0.0
var finished=false

func _ready():
	progress_bar.max_value=blend_time
	progress_bar.value=0
	progress_bar.step=0.01
	instructions.text="HOLD SPACE TO BLEND"
	time_label.text="15.0s"
func _process(delta):
	if finished:
		return
	if Input.is_action_pressed("blend"):
		current_time+=delta
		current_time=min(current_time,blend_time)
		blender.blending=true
		instructions.text="BLENDING..."
	else:
		blender.blending=false
		instructions.text="HOLD SPACE TO BLEND"
	progress_bar.value=current_time
	blender.progress=current_time/blend_time
	time_label.text="%.1fs"%(blend_time-current_time)
	if current_time>=blend_time:
		finished=true
		blender.blending=false
		instructions.text="SMOOTHIE READY!"
