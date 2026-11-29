extends Area2D

@onready var navigation = $Navigation2D/NavigationRegion2D

func _on_WalkableArea_body_entered(body):
	if body.is_in_group("units"):
			body.nav2d = navigation
	pass
