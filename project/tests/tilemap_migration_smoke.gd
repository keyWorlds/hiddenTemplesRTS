extends SceneTree

func _initialize():
	call_deferred("_run")

func _run():
	var main = (load("res://src/scenes/Main.tscn") as PackedScene).instantiate()
	root.add_child(main)
	await physics_frame
	await physics_frame
	await physics_frame
	await process_frame

	for area_name in ["WalkableArea", "WalkableArea2"]:
		var env_map = main.get_node(area_name + "/tiles/tm_env") as TileMap
		var path_map = main.get_node(area_name + "/tiles/tm_paths") as TileMap
		if not _has_expected_cells(env_map):
			_fail(main, area_name + " did not retain all 56 environment cells.")
			return
		if path_map.tile_set.get_source_count() != 15 or not path_map.get_used_cells(0).is_empty():
			_fail(main, area_name + " path TileSet or empty layer is invalid.")
			return

	var unit = main.get_node("Unit") as CharacterBody2D
	var nav_map = unit.get_world_2d().get_navigation_map()
	var destination = Vector2(100, 400)
	var path = NavigationServer2D.map_get_path(nav_map, unit.global_position, destination, true)
	if path.is_empty() or path[path.size() - 1].distance_to(destination) > 1:
		_fail(main, "The rebuilt navigation mesh did not produce a path to the destination.")
		return

	unit.path = path
	var initial_position = unit.global_position
	unit._process(0.1)
	if unit.global_position == initial_position:
		_fail(main, "The unit did not advance along the navigation path.")
		return

	print("TileMap/navigation smoke check passed; cells per area=56, unit moved ", initial_position.distance_to(unit.global_position))
	main.queue_free()
	await process_frame
	quit()

func _has_expected_cells(tile_map: TileMap) -> bool:
	var cells = tile_map.get_used_cells(0)
	if cells.size() != 56 or not tile_map.tile_set.has_source(5):
		return false
	var source = tile_map.tile_set.get_source(5) as TileSetAtlasSource
	if source == null or source.texture == null:
		return false
	if source.texture.resource_path != "res://assets/art/sprites/Tile/medievalTile_57.png":
		return false
	for cell in cells:
		if tile_map.get_cell_source_id(0, cell) != 5:
			return false
		if tile_map.get_cell_atlas_coords(0, cell) != Vector2i.ZERO:
			return false
		if tile_map.get_cell_tile_data(0, cell) == null:
			return false
	return true

func _fail(main: Node, message: String):
	push_error(message)
	main.queue_free()
	quit(1)
