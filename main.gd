extends Node2D


@onready var player=$Player
@onready var strawberry=$StrawberryShelf
@onready var banana=$BananaShelf
@onready var holding_label=$HUD/HoldingLabel
@onready var blueberry=$BlueberryShelf
@onready var blender=$Blender
@onready var blender_prompt=$Blender/Prompt
@onready var blender_label=$HUD/BlenderLabel
@onready var blender_ui=$BlenderUI

var held_fruit=""
var blender_fruits=[]
var smoothie_fruits=[]
var holding_smoothie=false
var blending=false

func _ready():
	strawberry.get_node("Prompt").hide()
	banana.get_node("Prompt").hide()
	blueberry.get_node("Prompt").hide()
	holding_label.text="Holding: nothing"
	blender_prompt.hide()
	blender_label.text="Blender: Empty"
	blender_ui.blending_finished.connect(finish_blending)
	blender_ui.blending_cancelled.connect(cancel_blending)
func _physics_process(_delta):
	if blending or holding_smoothie:
		return
	check_shelf(strawberry, "Strawberry")
	check_shelf(banana, "Banana")
	check_shelf(blueberry, "Blueberry")
	check_blender()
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
func check_blender():
	if not blender.overlaps_body(player):
		blender_prompt.hide()
		return
	blender_prompt.show()
	if Input.is_action_just_pressed("interact"):
		if held_fruit!="":
			blender_fruits.append(held_fruit)
			held_fruit=""
			holding_label.text="Holding: nothing"
	elif Input.is_action_just_pressed("remove_fruit"):
		if not blender_fruits.is_empty() and held_fruit=="":
			held_fruit=blender_fruits.pop_back()
			holding_label.text="Holding: "+held_fruit
	if blender_fruits.is_empty():
		blender_label.text="Blender: Empty"
	else:
		blender_label.text="Blender: "+", ".join(blender_fruits)
	if held_fruit!="":
		blender_prompt.text="[E] Add "+held_fruit
	elif blender_fruits.is_empty():
		blender_prompt.text="Bring a fruit"
	else:
		blender_prompt.text="[R] Remove last fruit\n[F] Open blender"
		if Input.is_action_just_pressed("open_blender"):
			blending=true
			player.set_physics_process(false)
			blender_prompt.hide()
			blender_ui.start_blending()
func finish_blending():
	smoothie_fruits=blender_fruits.duplicate()
	blender_fruits.clear()
	holding_smoothie=true
	blending=false
	holding_label.text="Holding: Smoothie"
	blender_label.text="Blender: Empty"
	player.set_physics_process(true)
func cancel_blending():
	blending=false
	player.set_physics_process(true)
