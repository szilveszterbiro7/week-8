extends Node2D


@onready var player=$Player
@onready var strawberry=$StrawberryShelf
@onready var banana=$BananaShelf
@onready var holding_label=$HUD/HoldingLabel
@onready var blueberry=$BlueberryShelf
@onready var blender=$Blender
@onready var blender_prompt=$Blender/Prompt
@onready var blender_label=$HUD/BlenderLabel

var held_fruit=""
var blender_fruits=[]

func _ready():
	strawberry.get_node("Prompt").hide()
	banana.get_node("Prompt").hide()
	blueberry.get_node("Prompt").hide()
	holding_label.text="Holding: nothing"
	blender_label.text="Blender: Empty"
func _physics_process(delta):
	check_shelf(strawberry, "Strawberry")
	check_shelf(banana, "Banana")
	check_shelf(blueberry, "Blueberry")
func check_shelf(shelf: Area2D, fruit:String):
	var prompt=shelf.get_node("Prompt")
	if not shelf.overlaps_body(player):
		prompt.hide()
		return
	prompt.show()
	if Input.is_action_just_pressed("interact"):
		held_fruit=fruit
		holding_label.text="Holding: "+held_fruit
	if held_fruit==fruit:
		prompt.text="Already holding "+fruit
	elif held_fruit=="":
		prompt.text="[E] Take "+fruit
	else:
		prompt.text="[E] Swap for "+fruit
