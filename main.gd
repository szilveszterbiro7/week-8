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
@onready var topping=$Topping
@onready var topping_prompt=$Topping/Prompt
@onready var topping_ui=$ToppingUI
@onready var trash=$TrashCan
@onready var trash_prompt=$TrashCan/Prompt
@onready var customer=$Customer
@onready var customer_prompt=$Customer/Prompt
@onready var customer_spawn=$CustomerSpawn
@onready var customer_position=$CustomerPosition
@onready var order_label=$HUD/OrderLabel
@onready var time_label=$HUD/TimeLabel
@onready var game_over_label=$HUD/GameOverLabel

var held_fruit=""
var blender_fruits=[]
var smoothie_fruits=[]
var holding_smoothie=false
var blending=false
var smoothie_topping=""
var choosing_topping=false
var fruits=["Strawberry","Banana","Blueberry"]
var toppings=["Cream","Cherry","Chocolate"]
var order_fruits=[]
var order_topping=""
var customer_waiting=false
var order_time=60
var time_left=60
var timer_active=false
var game_over=false

func _ready():
	strawberry.get_node("Prompt").hide()
	banana.get_node("Prompt").hide()
	blueberry.get_node("Prompt").hide()
	holding_label.text="Holding: nothing"
	blender_prompt.hide()
	blender_label.text="Blender: Empty"
	blender_ui.blending_finished.connect(finish_blending)
	blender_ui.blending_cancelled.connect(cancel_blending)
	topping_prompt.hide()
	topping_ui.topping_finished.connect(finish_topping)
	topping_ui.topping_cancelled.connect(cancel_topping)
	trash_prompt.hide()
	customer_prompt.hide()
	$HUD/GameOverLabel.hide()
	time_label.text=""
	game_over_label.hide()
	spawn_customer()
func _physics_process(_delta):
	if game_over or blending or choosing_topping:
		return
	check_trash()
	if holding_smoothie:
		check_topping()
		check_customer()
		return
	check_shelf(strawberry, "Strawberry")
	check_shelf(banana, "Banana")
	check_shelf(blueberry, "Blueberry")
	check_blender()
	if game_over:
		return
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
	smoothie_topping=""
	blending=false
	holding_label.text="Holding: Smoothie"
	blender_label.text="Blender: Empty"
	player.set_physics_process(true)
func cancel_blending():
	blending=false
	player.set_physics_process(true)
func check_topping():
	if not topping.overlaps_body(player):
		topping_prompt.hide()
		return
	topping_prompt.show()
	if smoothie_topping=="":
		topping_prompt.text="[E] Add topping"
	else:
		topping_prompt.text="[E] Change topping"
	if Input.is_action_just_pressed("interact"):
		choosing_topping=true
		player.set_physics_process(false)
		topping_prompt.hide()
		topping_ui.start_topping()
func finish_topping(selected_topping):
	smoothie_topping=selected_topping
	holding_label.text="Holding: Smoothie + "+smoothie_topping
	choosing_topping=false
	player.set_physics_process(true)
func cancel_topping():
	choosing_topping=false
	player.set_physics_process(true)
func check_trash():
	if not trash.overlaps_body(player):
		trash_prompt.hide()
		return
	if holding_smoothie:
		trash_prompt.text="[E] Throw away Smoothie"
	elif held_fruit!="":
		trash_prompt.text="[E] Throw away "+held_fruit
	else:
		trash_prompt.hide()
		return
	trash_prompt.show()
	if Input.is_action_just_pressed("interact"):
		held_fruit=""
		holding_smoothie=false
		smoothie_fruits.clear()
		smoothie_topping=""
		holding_label.text="Holding: nothing"
		trash_prompt.hide()
func spawn_customer():
	customer_waiting=false
	customer.position=customer_spawn.position
	customer.set_color(Color("#4287FF"))
	customer.show()
	order_label.text="Waiting for customer..."
	var tween=create_tween()
	tween.tween_property(customer,"position", customer_position.position,2.0)
	await tween.finished
	customer_waiting=true
	new_order()
func new_order():
	order_fruits.clear()
	for i in range(randi_range(1,3)):
		order_fruits.append(fruits.pick_random())
	order_topping=toppings.pick_random()
	order_label.text="ORDER:\n"
	for fruits in order_fruits:
		order_label.text+=fruits+"\n"
	order_label.text+="Topping: "+order_topping
	time_left=order_time
	timer_active=true
	time_label.modulate=Color.WHITE
	time_label.text="Time left: 60s"
func check_customer():
	if not customer_waiting:
		customer_prompt.hide()
		return
	if not customer.overlaps_body(player):
		customer_prompt.hide()
		return
	customer_prompt.show()
	if Input.is_action_just_pressed("interact"):
		customer_prompt.hide()
		serve_customer()
func serve_customer():
	var required=order_fruits.duplicate()
	var prepared=smoothie_fruits.duplicate()
	required.sort()
	prepared.sort()
	customer_waiting=false
	if required==prepared and smoothie_topping==order_topping:
		customer.set_color(Color.GREEN)
		holding_smoothie=false
		smoothie_fruits.clear()
		smoothie_topping=""
		holding_label.text="Holding: nothing"
		order_label.text="Order Completed!"
		customer_leave()
	else:
		customer.set_color(	Color.RED)
		await get_tree().create_timer(2.0).timeout
		if game_over:
			return
		customer.set_color(Color("#4287FF"))
		customer_waiting=true
func customer_leave():
	timer_active=false
	time_label.text=""
	await get_tree().create_timer(1).timeout
	var tween=create_tween()
	tween.tween_property(customer,"position",customer_spawn.position, 2.0)
	await tween.finished
	customer.hide()
	order_label.text="Waiting for customer..."
	await get_tree().create_timer(1.0).timeout
	spawn_customer()
func _process(delta):
	if game_over:
		if Input.is_action_just_pressed("ui_accept"):
			get_tree().reload_current_scene()
			return
		return
	if not timer_active:
		return
	time_left-=delta
	time_left=max(time_left,0)
	time_label.text="Time: "+str(ceili(time_left))+"s"
	if time_left<=10:
		time_label.modulate=Color.RED
	elif time_left<=20:
		time_label.modulate=Color.ORANGE
	else:
		time_label.modulate=Color.WHITE
	if time_left<=0:
		lose_game()
func lose_game():
	game_over=true
	timer_active=false
	customer_waiting=false
	player.set_physics_process(false)
	customer.set_color(Color.RED)
	customer_prompt.hide()
	blender_ui.hide()
	topping_ui.hide()
	blender_ui.blender.blending=false
	order_label.hide()
	time_label.hide()
	holding_label.hide()
	blender_label.hide()
	game_over_label.text="GAME OVER\nPress ENTER to restart"
	game_over_label.show()
