extends Node2D


var outline=Color("#302039")
var glass=Color("#BDEBFF")
var base=Color("#EF5350")
var highlight=Color("#FF8580")
var progress=0.0
var blending=false
var anim_time=0.0
var li_color=Color("#FF6384")
var og_position:Vector2

func _ready():
	og_position=position
func _draw():
	draw_rect(Rect2(90,-120,55,120),outline)
	draw_rect(Rect2(100,-110,35,100),glass)
	draw_rect(Rect2(110,-100,15,80),Color("#211B35"))
	draw_rect(Rect2(-100,-160,200,320),outline)
	draw_rect(Rect2(-92,-152,184,304),glass)
	var li_height=progress*190
	for i in range(46):
		var x=-92+i*4
		var wave=0.0
		if blending:
			wave=sin(anim_time*12+i*0.3)*8
		var height=clamp(li_height+wave, 0.0, 204.0)
		draw_rect(Rect2(x,83-height,4,height),li_color)
	draw_rect(Rect2(-80,-140,12,160),Color.WHITE)
	draw_rect(Rect2(-80,35,12,30),Color.WHITE)
	draw_rect(Rect2(-115,-185,230,30),outline)
	draw_rect(Rect2(-107,-177,214,14),base)
	draw_rect(Rect2(-35,-205,70,20),outline)
	draw_rect(Rect2(-27,-197,54,12),base)
	draw_rect(Rect2(-110,82,220,110),outline)
	draw_rect(Rect2(-102,90,204,94),base)
	draw_rect(Rect2(-95,90,190,10),highlight)
	draw_circle(Vector2(0,130),25,outline)
	draw_circle(Vector2(0,130),17,Color("#88E879"))
func _process(delta):
	if blending:
		anim_time+=delta
		position=og_position+Vector2(randf_range(-4,4), randf_range(-3,3))
	else:
		position=og_position
	queue_redraw()
