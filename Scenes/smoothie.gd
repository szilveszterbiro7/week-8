extends Node2D


var outline=Color("#302039")
var glass=Color("#BDEBFF")
var liquid=Color("#FF6384")
var topping=""

func _draw():
	draw_rect(Rect2(-85,-90,170,210),outline)
	draw_rect(Rect2(-77,-82,154,194),glass)
	draw_rect(Rect2(-70,-65,140,170),liquid)
	draw_rect(Rect2(-60,-50,10,90),Color.WHITE)
	draw_rect(Rect2(-60,50,10,20),Color.WHITE)
	draw_rect(Rect2(-95,-100,190,20),outline)
	draw_rect(Rect2(-87,-94,174,8),glass)
	if topping=="Cream":
		draw_cream()
	elif topping=="Cherry":
		draw_cherry()
	elif topping=="Chocolate":
		draw_choco()
func draw_cream():
	var cream=Color("#FFF4DC")
	for i in range(5):
		draw_circle(Vector2(-60+i*30,-110),22,cream)
	for i in range(3):
		draw_circle(Vector2(-35+i*35,-135),23,cream)
	draw_circle(Vector2(0,-160),20,cream)
func draw_cherry():
	draw_line(Vector2(0,-125), Vector2(15,-170), Color("#459B45"),6)
	draw_circle(Vector2(0,-120),27,outline)
	draw_circle(Vector2(0,-120),23,Color("#E32845"))
	draw_circle(Vector2(-8,-130),6,Color.WHITE)
func draw_choco():
	var choco=Color("#693820")
	draw_rect(Rect2(-70,-105,140,20),choco)
	for i in range(6):
		var x=-60+i*23
		var length=25+i%3*15
		draw_rect(Rect2(x,-95,12,length),choco)
		draw_circle(Vector2(x+6,-95+length),6,choco)
