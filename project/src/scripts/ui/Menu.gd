extends Control

func _on_StartButton_pressed():
	get_tree().change_scene_to_file("res://src/scenes/Main.tscn")

func _on_LoadButton_pressed():
	get_tree().change_scene_to_file("res://src/scenes/ui/Load.tscn")
	pass

func _on_ExitButton_pressed():
	get_tree().quit()
