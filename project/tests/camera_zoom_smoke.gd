extends SceneTree

func _initialize():
	call_deferred("_run")

func _run():
	var main = (load("res://src/scenes/Main.tscn") as PackedScene).instantiate()
	root.add_child(main)
	await physics_frame
	await process_frame

	var camera = main.get_node("Camera2D") as Camera2D
	_send_wheel(camera, MOUSE_BUTTON_WHEEL_UP)
	camera._input(InputEventMouseMotion.new())
	for frame in 20:
		camera._process(1.0 / 60.0)
	if camera.zoom.x <= 1.05:
		_fail(main, "Mouse motion interrupted the zoom-in transition.")
		return

	for wheel_event in 40:
		_send_wheel(camera, MOUSE_BUTTON_WHEEL_UP)
	for frame in 100:
		camera._process(1.0 / 60.0)
	if camera.zoom.x < 2.95 or camera.zoom.x > camera.zoommax:
		_fail(main, "Zoom-in did not reach or respect the maximum zoom.")
		return

	for wheel_event in 50:
		_send_wheel(camera, MOUSE_BUTTON_WHEEL_DOWN)
	for frame in 100:
		camera._process(1.0 / 60.0)
	if camera.zoom.x > 0.55 or camera.zoom.x < camera.zoommin:
		_fail(main, "Zoom-out did not reach or respect the minimum zoom.")
		return

	print("Camera zoom smoke check passed: motion-safe smoothing and zoom limits.")
	main.queue_free()
	await process_frame
	quit()

func _send_wheel(camera: Camera2D, button_index: MouseButton):
	var event = InputEventMouseButton.new()
	event.button_index = button_index
	event.pressed = true
	camera._input(event)

func _fail(main: Node, message: String):
	push_error(message)
	main.queue_free()
	quit(1)
