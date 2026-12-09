extends Camera2D

@export var camera_speed = 15.0
@export var panSpeed = 10.0
@export var zoomspeed = 10.0
@export var zoommargin = 0.1
@export var zoommin = 0.5
@export var zoommax = 3.0

@export var marginX = 200.0
@export var marginY = 100.0

var initialPos
var currentPos

var mousepos = Vector2()
var mousePosGlobal = Vector2()
var start = Vector2()
var startv = Vector2()
var end = Vector2()
var endv = Vector2()

var isDragging = false

var zoompos = Vector2()
var zoomfactor = 1.0
var zooming = false

var moveToPoint = Vector2()

@onready var rectd = $"../UI/Base/drawRect"

signal areaSelected
signal start_move_selection

func _ready():
	connect("areaSelected", Callable(get_parent(), "areaSelected").bind(self))
	connect("start_move_selection", Callable(get_parent(), "start_move_selection").bind(self))
	rectd.mouse_filter = Control.MOUSE_FILTER_IGNORE

func _process(delta):
	# smooth camera movement
	var xmov = (int(Input.is_action_pressed("ui_right"))
					   - int(Input.is_action_pressed("ui_left")))
	var ymov = (int(Input.is_action_pressed("ui_down"))
					   - int(Input.is_action_pressed("ui_up")))	
	position.x = lerp(position.x, position.x + xmov * camera_speed / zoom.x, camera_speed * delta)
	position.y = lerp(position.y, position.y + ymov * camera_speed / zoom.y, camera_speed * delta)
	
#	if Input.is_key_pressed(KEY_CONTROL):
		#check mousepos
#		if mousepos.x < marginX:
#			position.x = lerp(position.x, position.x - abs(mousepos.x - marginX)/marginX * panSpeed * zoom.x, panSpeed * delta)
#		elif mousepos.x > OS.window_size.x - marginX:
#			position.x = lerp(position.x, position.x + abs(mousepos.x - OS.window_size.x + marginX)/marginX *  panSpeed * zoom.x, panSpeed * delta)
#		if mousepos.y < marginY:
#			position.y = lerp(position.y, position.y - abs(mousepos.y - marginY)/marginY * panSpeed * zoom.y, panSpeed * delta)
#		elif mousepos.y > OS.window_size.y - marginY:
#			position.y = lerp(position.y, position.y + abs(mousepos.y - OS.window_size.y + marginY)/marginY * panSpeed * zoom.y, panSpeed * delta)

	if Input.is_action_just_released("ui_right_mouse_button"):
		moveToPoint = mousePosGlobal
		emit_signal("start_move_selection")

	# zoom management
	zoom.x = lerp(zoom.x, zoom.x * zoomfactor, zoomspeed * delta)
	zoom.y = lerp(zoom.y, zoom.y * zoomfactor, zoomspeed * delta)
	
	zoom.x = clamp(zoom.x, zoommin, zoommax)
	zoom.y = clamp(zoom.y, zoommin, zoommax)
	
	if not zooming:
		zoomfactor = 1.0

func _input(event):
	if event is InputEventMouseButton and event.is_pressed():
		zooming = true
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			zoomfactor += 0.01 * zoomspeed
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			zoomfactor -= 0.01 * zoomspeed
		zoompos = get_global_mouse_position()
		if event.button_index == MOUSE_BUTTON_LEFT:
			startv = event.position
			endv = startv
			start = get_global_mouse_position()
			end = start
			isDragging = true
	else:
		zooming = false

	if event is InputEventMouseButton and not event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT and isDragging:
		endv = event.position
		end = get_global_mouse_position()
		isDragging = false
		draw_area(false)
		if startv.distance_to(endv) > 20:
			emit_signal("areaSelected")
		
	if event is InputEventMouse:
		mousepos = event.position
		mousePosGlobal = get_global_mouse_position()
		if isDragging and event is InputEventMouseMotion:
			endv = event.position
			end = get_global_mouse_position()
			draw_area()

func draw_area(s = true):
	var top_left = Vector2(min(startv.x, endv.x), min(startv.y, endv.y))
	var bottom_right = Vector2(max(startv.x, endv.x), max(startv.y, endv.y))
	var base_transform = rectd.get_parent().get_global_transform_with_canvas()
	rectd.position = base_transform.affine_inverse() * top_left
	rectd.size = bottom_right - top_left
	if not s:
		rectd.size = Vector2.ZERO
