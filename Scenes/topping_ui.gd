extends CanvasLayer


signal topping_finished(topping)
signal topping_cancelled

@onready var smoothie=$Smoothie
@onready var cream_button=$CreamButton
@onready var cherry_button=$CherryButton
@onready var choco_button=$ChocolateButton
@onready var confirm_button=$ConfirmButton

var selected_topping=""

func _ready():
	cream_button.pressed.connect(select_topping.bind("Cream"))
	cherry_button.pressed.connect(select_topping.bind("Cherry"))
	choco_button.pressed.connect(select_topping.bind("Chocolate"))
	confirm_button.pressed.connect(confirm_topping)
	confirm_button.disabled=true
	hide()
func select_topping(topping):
	selected_topping=topping
	smoothie.topping=topping
	smoothie.queue_redraw()
	confirm_button.disabled=false
func confirm_topping():
	hide()
	topping_finished.emit(selected_topping)
func _process(_delta):
	if not visible:
		return
	if Input.is_action_just_pressed("ui_cancel"):
		hide()
		topping_cancelled.emit()
func start_topping():
	selected_topping=""
	smoothie.topping=""
	smoothie.queue_redraw()
	confirm_button.disabled=true
	show()
	
