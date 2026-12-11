extends CanvasLayer
## Full screen brightness control from the dashboard settings.
## Below 1.0 the game is darkened, above 1.0 it is lifted with white.

var _rect: ColorRect


func _ready() -> void:
	layer = 100
	_rect = ColorRect.new()
	_rect.color = Color(0, 0, 0, 0)
	_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(_rect)
	apply(SaveManager.get_brightness())


func apply(value: float) -> void:
	if _rect == null:
		return
	var v := clampf(value, 0.4, 1.6)
	if v < 1.0:
		_rect.color = Color(0, 0, 0, (1.0 - v) * 0.6)
	else:
		_rect.color = Color(1, 1, 1, (v - 1.0) * 0.3)


func set_brightness(value: float) -> void:
	SaveManager.set_brightness(value)
	apply(value)
