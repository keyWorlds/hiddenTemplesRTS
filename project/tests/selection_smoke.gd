extends SceneTree

var area_selected_count = 0

func _initialize():
	call_deferred("_run")

func _run():
	var main = (load("res://src/scenes/Main.tscn") as PackedScene).instantiate()
	root.add_child(main)
	await physics_frame
	await process_frame

	var first_unit = main.get_node("Unit")
	var second_unit = main.get_node("Unit4")
	var additive_unit = main.get_node("Unit5")
	var outside_unit = main.get_node("Unit2")
	var camera = main.get_node("Camera2D")

	first_unit.set_selected(true)
	outside_unit.set_selected(true)
	camera.start = Vector2(220, 360)
	camera.end = Vector2(30, 300)
	main.areaSelected(camera)
	if not first_unit.selected or not second_unit.selected or outside_unit.selected:
		_fail(main, "Reverse-direction drag did not select only units inside the world-space rectangle.")
		return

	main.select_units_in_area(Rect2(Vector2(140, 200), Vector2(40, 50)), true)
	if not additive_unit.selected or not first_unit.selected or not second_unit.selected:
		_fail(main, "Additive selection did not preserve existing units and add the enclosed unit.")
		return

	camera.areaSelected.disconnect(Callable(main, "areaSelected").bind(camera))
	camera.areaSelected.connect(_on_area_selected)
	var press = InputEventMouseButton.new()
	press.button_index = MOUSE_BUTTON_LEFT
	press.pressed = true
	press.position = Vector2(10, 10)
	camera._input(press)

	var release = InputEventMouseButton.new()
	release.button_index = MOUSE_BUTTON_LEFT
	release.position = Vector2(45, 45)
	camera._input(release)
	if area_selected_count != 1 or camera.isDragging or camera.rectd.size != Vector2.ZERO:
		_fail(main, "A drag did not emit selection once and clear the visible rectangle.")
		return

	press.position = Vector2(10, 10)
	camera._input(press)
	release.position = Vector2(20, 20)
	camera._input(release)
	if area_selected_count != 1:
		_fail(main, "A click was incorrectly treated as a drag-selection.")
		return

	if main.selected_units.size() != 3:
		_fail(main, "Drag input changed the existing selection while only checking the selection signal.")
		return

	print("Selection smoke check passed: reverse drag, additive selection, drag threshold, and selection state.")
	main.queue_free()
	await process_frame
	quit()

func _on_area_selected():
	area_selected_count += 1

func _fail(main: Node, message: String):
	push_error(message)
	main.queue_free()
	quit(1)
