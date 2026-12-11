extends CanvasLayer
## Death screen using the supplied DIE MENU art.

var _root: Control


func _ready() -> void:
	layer = 40
	_build()
	visible = false


func _build() -> void:
	_root = Control.new()
	_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(_root)

	var shade := ColorRect.new()
	shade.color = Color(0.02, 0.01, 0.02, 0.85)
	shade.set_anchors_preset(Control.PRESET_FULL_RECT)
	_root.add_child(shade)

	var art := TextureRect.new()
	art.texture = load(AssetLibrary.UI_DIR.path_join("DIE MENU.png"))
	art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	art.set_anchors_preset(Control.PRESET_FULL_RECT)
	_root.add_child(art)

	# The supplied art has labels baked in. Cover them so the text is not drawn twice.
	var panel := ColorRect.new()
	panel.color = Color(0.05, 0.02, 0.03, 1.0)
	panel.offset_left = 110
	panel.offset_top = 30
	panel.offset_right = 530
	panel.offset_bottom = 300
	_root.add_child(panel)

	var title := Label.new()
	title.text = "YOU DIED"
	title.add_theme_font_size_override("font_size", 34)
	title.add_theme_color_override("font_color", Color("e05050"))
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.offset_left = 120
	title.offset_top = 70
	title.offset_right = 520
	title.offset_bottom = 115
	_root.add_child(title)

	var buttons := VBoxContainer.new()
	buttons.add_theme_constant_override("separation", 10)
	buttons.offset_left = 220
	buttons.offset_top = 150
	buttons.offset_right = 420
	buttons.offset_bottom = 250
	_root.add_child(buttons)
	buttons.add_child(_button("RETRY CHAPTER", _retry))
	buttons.add_child(_button("MAIN MENU", _main_menu))


func _button(text: String, action: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(200, 34)
	button.add_theme_font_size_override("font_size", 14)
	button.pressed.connect(action)
	return button


func open() -> void:
	visible = true
	get_tree().paused = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _retry() -> void:
	get_tree().paused = false
	GameState.set_player_health(GameState.player_max_health)
	get_tree().reload_current_scene()


func _main_menu() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/ui/dashboard.tscn")
