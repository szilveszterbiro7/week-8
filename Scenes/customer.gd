extends Area2D


var customer_color=Color("#4287FF")
var outline=Color("#202038")

func _draw():
	draw_circle(Vector2.ZERO,25,outline)
	draw_circle(Vector2.ZERO,21,customer_color)
	draw_circle(Vector2(-7,-8),6,Color(1,1,1,0.5))
func set_color(color):
	customer_color=color
	queue_redraw()
