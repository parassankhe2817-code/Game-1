extends Control
## Main dashboard. Every button performs its action.

const CYAN := Color("60e5f5")
const TEXT := Color("f4f9fc")
const GREY := Color("aeb9c2")
const PANEL_BG := Color(0.05, 0.1, 0.13, 0.92)

var _content: VBoxContainer
var _continue_button: Button


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	set_anchors_preset(Control.PRESET_FULL_RECT)
	_build_background()
	_build_menu()
	_show_home()


func _build_background() -> void:
	var art := TextureRect.new()
	art.texture = load("res://assets/backgrounds/dark_fog_bg_no_wisps.png")
	art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	art.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(art)

	var left_shade := ColorRect.new()
	left_shade.color = Color(0.02, 0.04, 0.06, 0.72)
	_place(left_shade, 0, 0, 244, 360)
	add_child(left_shade)

	var shade := ColorRect.new()
	shade.color = Color(0.01, 0.02, 0.05, 0.35)
	shade.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(shade)



func _build_menu() -> void:
	var title := Label.new()
	title.text = "BEEAR"
	title.add_theme_font_size_override("font_size", 38)
	title.add_theme_color_override("font_color", CYAN)
	_place(title, 34, 22, 220, 44)
	add_child(title)

	var subtitle := Label.new()
	subtitle.text = "FOUR WORLDS"
	subtitle.add_theme_font_size_override("font_size", 12)
	subtitle.add_theme_color_override("font_color", GREY)
	_place(subtitle, 36, 66, 220, 16)
	add_child(subtitle)

	var buttons := VBoxContainer.new()
	buttons.add_theme_constant_override("separation", 6)
	_place(buttons, 34, 104, 196, 226)
	add_child(buttons)

	buttons.add_child(_menu_button("NEW GAME", _open_name_entry))
	_continue_button = _menu_button("CONTINUE", _continue_game)
	buttons.add_child(_continue_button)
	buttons.add_child(_menu_button("COMPLETED CHAPTERS", _open_chapters))
	buttons.add_child(_menu_button("HELP", _open_help))
	buttons.add_child(_menu_button("SETTINGS", _open_settings))
	buttons.add_child(_menu_button("EXIT GAME", _exit_game))

	_content = VBoxContainer.new()
	_content.add_theme_constant_override("separation", 10)
	_place(_content, 252, 96, 366, 240)
	add_child(_content)


func _show_home() -> void:
	_continue_button.visible = SaveManager.has_progress
	_clear_content()
	var info := _label("Progress saves automatically when you pause or leave a chapter.", 11, TEXT)
	info.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.85))
	info.add_theme_constant_override("outline_size", 3)
	info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	info.custom_minimum_size = Vector2(360, 0)
	_content.add_child(info)


# --- Panels ---------------------------------------------------------------

func _open_name_entry() -> void:
	_clear_content()
	_content.add_child(_label("ENTER YOUR NAME", 16, CYAN))
	_content.add_child(_label("This name appears in every dialogue.", 10, GREY))

	var input := LineEdit.new()
	input.placeholder_text = "Player"
	input.max_length = 16
	input.custom_minimum_size = Vector2(300, 30)
	_content.add_child(input)

	var start := _button("START NEW GAME", func() -> void:
		_start_new_game(input.text))
	start.custom_minimum_size = Vector2(240, 32)
	start.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	_content.add_child(start)
	input.text_submitted.connect(func(_text: String) -> void: _start_new_game(input.text))
	_content.add_child(_button("BACK", _show_home, true))
	input.grab_focus()


func _open_chapters() -> void:
	_clear_content()
	_content.add_child(_label("COMPLETED CHAPTERS", 16, CYAN))
	if GameState.chapters_completed.is_empty():
		_content.add_child(_label("No chapters completed yet.", 11, GREY))
	else:
		for id in GameState.chapters_completed:
			var chapter_number := int(id)
			var chapter := ChapterData.get_chapter(chapter_number)
			var label := "CHAPTER %d — %s" % [chapter_number, String(chapter["name"])]
			_content.add_child(_button(label, func() -> void: _start_chapter(chapter_number)))
	_content.add_child(_button("BACK", _show_home, true))


func _open_help() -> void:
	_clear_content()
	_content.add_child(_label("HELP", 16, CYAN))
	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size = Vector2(356, 190)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_content.add_child(scroll)

	var text := _label(
		"PLAYER GUIDE\n" +
		"A / D or arrows: move.  SPACE: jump.  C: crouch.\n" +
		"Mouse: aim.  Left mouse: shoot.  Right mouse: rapid fire (after purchase).\n" +
		"Magazine 30 bullets, infinite reserve, automatic 1 second reload.\n\n" +
		"BEEAR GUIDE\n" +
		"Beear is your companion. In Chapter 1 Beear guides you and cannot be hurt.\n" +
		"In Chapters 2-4 Beear has 150 HP, enemies can hurt it, and it regenerates\n" +
		"3 HP per second when safe. Press R to use Beear Protection after purchase.\n\n" +
		"ENEMY GUIDE\n" +
		"Every enemy guards its own territory. It stays passive until you enter,\n" +
		"then it chases and attacks. Normal enemies drop Mana Coins.\n\n" +
		"BOSS GUIDE\n" +
		"Mini-bosses and the final boss have their own health bars and attacks.\n" +
		"Beear disappears during every boss fight.\n\n" +
		"GAME RULES\n" +
		"Collect Mana Coins in the world and from enemies. Spend them in the shop.\n" +
		"Complete all four chapters to win. Press ESC to pause and save.",
		10, TEXT)
	text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	text.custom_minimum_size = Vector2(340, 0)
	scroll.add_child(text)

	_content.add_child(_button("BACK", _show_home, true))


func _open_settings() -> void:
	_clear_content()
	_content.add_child(_label("SETTINGS", 16, CYAN))
	_content.add_child(_label("BRIGHTNESS", 11, TEXT))

	var value_label := _label("%d%%" % roundi(SaveManager.get_brightness() * 100.0), 11, CYAN)
	_content.add_child(value_label)

	var slider := HSlider.new()
	slider.min_value = 0.4
	slider.max_value = 1.6
	slider.step = 0.05
	slider.value = SaveManager.get_brightness()
	slider.custom_minimum_size = Vector2(320, 20)
	slider.value_changed.connect(func(value: float) -> void:
		BrightnessOverlay.set_brightness(value)
		value_label.text = "%d%%" % roundi(value * 100.0))
	_content.add_child(slider)

	_content.add_child(_label("The change applies immediately and is saved.", 10, GREY))
	_content.add_child(_button("BACK", _show_home, true))


# --- Actions --------------------------------------------------------------

func _start_new_game(chosen_name: String) -> void:
	GameState.new_game(chosen_name)
	SaveManager.save_game()
	SaveManager.has_progress = true
	_start_chapter(1)


func _continue_game() -> void:
	if not SaveManager.load_game():
		_clear_content()
		_content.add_child(_label("No saved game found.", 12, GREY))
		return
	_start_chapter(GameState.current_chapter)


func _start_chapter(chapter_number: int) -> void:
	var scene_path := ChapterData.scene_for(chapter_number)
	if not ResourceLoader.exists(scene_path):
		_clear_content()
		_content.add_child(_label("Chapter %d is not available in this build." % chapter_number, 12, GREY))
		return
	GameState.start_chapter(chapter_number)
	SaveManager.save_game()
	get_tree().change_scene_to_file(scene_path)


func _exit_game() -> void:
	if OS.has_feature("web"):
		_clear_content()
		_content.add_child(_label("Close the browser tab to leave the game.", 12, TEXT))
		return
	get_tree().quit()


# --- Helpers --------------------------------------------------------------

func _clear_content() -> void:
	for child in _content.get_children():
		child.queue_free()


func _menu_button(text: String, action: Callable) -> Button:
	var button := _button(text, action)
	button.custom_minimum_size = Vector2(204, 30)
	return button


func _button(text: String, action: Callable, compact: bool = false) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(196 if compact else 340, 28 if compact else 30)
	button.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	button.add_theme_font_size_override("font_size", 12)
	button.pressed.connect(action)
	return button


func _label(text: String, size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", color)
	return label


func _place(control: Control, x: float, y: float, w: float, h: float) -> void:
	control.offset_left = x
	control.offset_top = y
	control.offset_right = x + w
	control.offset_bottom = y + h
