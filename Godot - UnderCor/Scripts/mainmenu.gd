extends Control



func _on_terminal_pressed():
	get_tree().change_scene_to_file("res://Scenes/terminal.tscn")


func _on_play_pressed():
	get_tree().change_scene_to_file("res://Scenes/interview.tscn")

func _process(delta):
	if Input.is_action_just_pressed("debug"):
		get_tree().change_scene_to_file("res://Scenes/debug.tscn")
