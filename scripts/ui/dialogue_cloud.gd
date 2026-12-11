extends CanvasLayer
## Communication Cloud. Shows supplied cloud art and one line at a time.
## The entered player name replaces the {player} token.

signal finished

const ADVANCE_HINT := "CLICK OR PRESS SPACE"

var lines: Array = []
var index := -1
var is_open := false

var _root: Control
var _speaker: Label
var _text: Label
var _hint: Label


func _ready() -> void:
	layer = 20
	_build()
	visible = false


func _build() -> void:
	_root = Control.new()
	_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	_root.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(_root)

	var cloud := TextureRect.new()
	cloud.texture = load("res://assets/ui/dialogue_cloud_clean.png")
	cloud.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	cloud.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	cloud.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	cloud.modulate = Color(0.92, 0.96, 1.0, 0.97)
	_place(cloud, 60, 6, 520, 132)
	_root.add_child(cloud)

	_speaker = Label.new()
	_speaker.add_theme_font_size_override("font_size", 16)
	_speaker.add_theme_color_override("font_color", Color("0d3f52"))
	_place(_speaker, 176, 40, 320, 20)
	_root.add_child(_speaker)

	_text = Label.new()
	_text.add_theme_font_size_override("font_size", 21)
	_text.add_theme_color_override("font_color", Color("101a24"))
	_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_text.vertical_alignment = VERTICAL_ALIGNMENT_TOP
	_place(_text, 176, 62, 328, 42)
	_root.add_child(_text)

	_hint = Label.new()
	_hint.text = ADVANCE_HINT
	_hint.add_theme_font_size_override("font_size", 10)
	_hint.add_theme_color_override("font_color", Color(0.05, 0.1, 0.15, 0.7))
	_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_place(_hint, 200, 98, 290, 16)
	_root.add_child(_hint)


func show_lines(new_lines: Array) -> void:
	lines = new_lines
	index = -1
	is_open = true
	visible = true
	_next()


func _next() -> void:
	index += 1
	if index >= lines.size():
		_close()
		return
	var line: Dictionary = lines[index]
	var speaker := String(line.get("speaker", ""))
	if speaker == "{player}":
		speaker = GameState.player_name
	_speaker.text = speaker
	_text.text = String(line.get("text", ""))


func _close() -> void:
	is_open = false
	visible = false
	lines = []
	finished.emit()


func _unhandled_input(event: InputEvent) -> void:
	if not is_open:
		return
	var advance := false
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		advance = true
	elif event is InputEventKey and event.pressed and not event.echo:
		if event.keycode in [KEY_SPACE, KEY_ENTER, KEY_E]:
			advance = true
	if advance:
		get_viewport().set_input_as_handled()
		_next()


func _place(control: Control, x: float, y: float, w: float, h: float) -> void:
	control.offset_left = x
	control.offset_top = y
	control.offset_right = x + w
	control.offset_bottom = y + h
