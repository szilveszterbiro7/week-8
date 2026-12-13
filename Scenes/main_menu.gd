extends Control


func _ready():
	$PlayButton.pressed.connect(play_game)
	$Exit.pressed.connect(exit_game)
func play_game():
	get_tree().change_scene_to_file("res://Scenes/main.tscn")
func exit_game():
	get_tree().quit()
