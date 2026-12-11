extends CanvasLayer
## In-game HUD: player health, Beear health, Mana Coins, ammo and mission.

const CYAN := Color("60e5f5")
const DARK := Color("17232f")
const TEXT := Color("f4f9fc")
const GREY := Color("aeb9c2")

var player: Player

var _health_bar: ProgressBar
var _health_label: Label
var _beear_bar: ProgressBar
var _beear_label: Label
var _mana_label: Label
var _ammo_label: Label
var _reload_label: Label
var _mission_label: Label
var _boss_box: Control
var _boss_bar: ProgressBar
var _boss_name: Label


func _ready() -> void:
	layer = 10
	_build()


func _build() -> void:
	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(root)

	# Player health.
	_health_bar = _make_bar(Color("e05050"))
	_place(_health_bar, 12, 14, 170, 12)
	root.add_child(_health_bar)
	_health_label = _make_label("100 / 100", 11, TEXT)
	_place(_health_label, 12, 26, 170, 14)
	root.add_child(_health_label)

	# Beear health.
	_beear_bar = _make_bar(Color("5bd7f0"))
	_place(_beear_bar, 12, 48, 140, 8)
	root.add_child(_beear_bar)
	_beear_label = _make_label("Beear 150 / 150", 10, Color("d3e6ee"))
	_place(_beear_label, 12, 56, 180, 14)
	root.add_child(_beear_label)

	# Mana Coins.
	var coin_icon := TextureRect.new()
	coin_icon.texture = load(AssetLibrary.mana_coin_icon())
	coin_icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	coin_icon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_place(coin_icon, 560, 12, 20, 20)
	root.add_child(coin_icon)
	_mana_label = _make_label("0", 14, CYAN)
	_place(_mana_label, 584, 12, 50, 20)
	root.add_child(_mana_label)

	# Ammo.
	_ammo_label = _make_label("30 / ∞", 14, TEXT)
	_ammo_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_place(_ammo_label, 520, 326, 108, 20)
	root.add_child(_ammo_label)
	_reload_label = _make_label("RELOADING", 10, CYAN)
	_reload_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_place(_reload_label, 470, 312, 158, 14)
	_reload_label.visible = false
	root.add_child(_reload_label)

	# Mission.
	_mission_label = _make_label("", 11, TEXT)
	_place(_mission_label, 12, 340, 320, 14)
	root.add_child(_mission_label)

	# Boss bar (hidden until a boss fight starts).
	_boss_box = Control.new()
	_boss_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_place(_boss_box, 140, 300, 360, 40)
	_boss_box.visible = false
	root.add_child(_boss_box)
	_boss_name = _make_label("BOSS", 11, TEXT)
	_boss_name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_place(_boss_name, 0, 0, 360, 14)
	_boss_box.add_child(_boss_name)
	_boss_bar = _make_bar(Color("c040ff"))
	_place(_boss_bar, 0, 18, 360, 10)
	_boss_box.add_child(_boss_bar)

	GameState.player_health_changed.connect(_on_player_health)
	GameState.beear_health_changed.connect(_on_beear_health)
	GameState.mana_changed.connect(_on_mana)
	GameState.boss_state_changed.connect(_on_boss_state)
	_on_player_health(GameState.player_health, GameState.player_max_health)
	_on_beear_health(GameState.beear_health, GameState.beear_max_health)
	_on_mana(GameState.mana_coins)


func bind(target: Player) -> void:
	player = target
	player.ammo_changed.connect(_on_ammo)
	_on_ammo(player.magazine, player.reloading)


func set_mission_text(text: String) -> void:
	_mission_label.text = text


func set_beear_bar_visible(value: bool) -> void:
	## Chapter 1 never damages Beear, so its health bar is hidden there.
	_beear_bar.visible = value
	_beear_label.visible = value


func _on_player_health(current: float, maximum: float) -> void:
	_health_bar.max_value = maximum
	_health_bar.value = current
	_health_label.text = "%s  %d / %d" % [GameState.player_name, roundi(current), roundi(maximum)]


func _on_beear_health(current: float, maximum: float) -> void:
	_beear_bar.max_value = maximum
	_beear_bar.value = current
	_beear_label.text = "Beear  %d / %d" % [roundi(current), roundi(maximum)]


func _on_mana(balance: int) -> void:
	_mana_label.text = str(balance)


func _on_ammo(magazine_count: int, is_reloading: bool) -> void:
	_ammo_label.text = "∞" if is_reloading else "%d / ∞" % magazine_count
	_reload_label.visible = is_reloading


func _on_boss_state(active: bool) -> void:
	_boss_box.visible = active


func _make_bar(fill_color: Color) -> ProgressBar:
	var bar := ProgressBar.new()
	bar.show_percentage = false
	bar.max_value = 100
	bar.value = 100
	bar.mouse_filter = Control.MOUSE_FILTER_IGNORE

	var background := StyleBoxFlat.new()
	background.bg_color = Color(0.05, 0.08, 0.11, 0.9)
	background.border_color = Color(0.28, 0.4, 0.48, 0.9)
	background.set_border_width_all(1)
	background.set_corner_radius_all(2)
	bar.add_theme_stylebox_override("background", background)

	var fill := StyleBoxFlat.new()
	fill.bg_color = fill_color
	fill.set_corner_radius_all(2)
	bar.add_theme_stylebox_override("fill", fill)
	return bar


func _make_label(text: String, size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", color)
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return label


func _place(control: Control, x: float, y: float, w: float, h: float) -> void:
	control.offset_left = x
	control.offset_top = y
	control.offset_right = x + w
	control.offset_bottom = y + h
