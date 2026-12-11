extends CanvasLayer
## Pause screen. ESC opens it, the tree is paused, and progress is saved.

signal resumed

var _root: Control
var is_open := false


func _ready() -> void:
	layer = 30
	_build()
	visible = false


func _build() -> void:
	_root = Control.new()
	_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(_root)

	var shade := ColorRect.new()
	shade.color = Color(0.01, 0.02, 0.04, 0.78)
	shade.set_anchors_preset(Control.PRESET_FULL_RECT)
	_root.add_child(shade)

	var art := TextureRect.new()
	art.texture = load(AssetLibrary.UI_DIR.path_join("PAUSE MENU.png"))
	art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	art.modulate = Color(1, 1, 1, 0.35)
	art.set_anchors_preset(Control.PRESET_FULL_RECT)
	_root.add_child(art)

	# The supplied art has labels baked in. Cover them so the text is not drawn twice.
	var panel := ColorRect.new()
	panel.color = Color(0.03, 0.05, 0.09, 1.0)
	panel.offset_left = 110
	panel.offset_top = 30
	panel.offset_right = 530
	panel.offset_bottom = 300
	_root.add_child(panel)

	var title := Label.new()
	title.text = "PAUSED"
	title.add_theme_font_size_override("font_size", 30)
	title.add_theme_color_override("font_color", Color("60e5f5"))
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.offset_left = 120
	title.offset_top = 60
	title.offset_right = 520
	title.offset_bottom = 100
	_root.add_child(title)

	var buttons := VBoxContainer.new()
	buttons.add_theme_constant_override("separation", 10)
	buttons.offset_left = 220
	buttons.offset_top = 130
	buttons.offset_right = 420
	buttons.offset_bottom = 300
	_root.add_child(buttons)

	buttons.add_child(_button("RESUME", _resume))
	buttons.add_child(_button("SAVE GAME", _save))
	buttons.add_child(_button("MAIN MENU", _main_menu))


func _button(text: String, action: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(200, 34)
	button.add_theme_font_size_override("font_size", 14)
	button.pressed.connect(action)
	return button


func open() -> void:
	if is_open:
		return
	is_open = true
	visible = true
	get_tree().paused = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _resume() -> void:
	is_open = false
	visible = false
	get_tree().paused = false
	resumed.emit()


func _save() -> void:
	SaveManager.save_game()
	var label_text := "PROGRESS SAVED"
	for child in _root.get_children():
		if child is Label and child.text == label_text:
			return
	var note := Label.new()
	note.text = label_text
	note.add_theme_font_size_override("font_size", 10)
	note.add_theme_color_override("font_color", Color("60e5f5"))
	note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	note.offset_left = 120
	note.offset_top = 280
	note.offset_right = 520
	note.offset_bottom = 296
	_root.add_child(note)


func _main_menu() -> void:
	get_tree().paused = false
	SaveManager.save_game()
	get_tree().change_scene_to_file("res://scenes/ui/dashboard.tscn")


func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_ESCAPE and is_open:
		_resume()
		get_viewport().set_input_as_handled()
