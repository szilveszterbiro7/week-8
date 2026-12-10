extends Node2D


@onready var player=$Player
@onready var shelf=$StrawberryShelf
@onready var prompt=$StrawberryShelf/Prompt

var has_strawberry=false

func _ready():
	prompt.hide()
func _physics_process(delta):
	if not shelf.overlaps_body(player):
		prompt.hide()
		return
	prompt.show()
	if Input.is_action_just_pressed("interact"):
		has_strawberry=true
	if has_strawberry:
		prompt.text="Holding a strawberry"
	else:
		prompt.text="[E] Take a strawberry"
