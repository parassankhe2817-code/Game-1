extends Node2D
## Chapter 1 scene: Dark World path map, player, Beear, HUD, dialogue.
## Movement is top-down along the supplied walkable path mask.

const MAP_SCALE := 1.0
const START_POINT := Vector2(72, 532)
const ENDING_POINT := Vector2(1228, 182)
const PLAYER_SCENE := preload("res://scenes/player/player.tscn")
const BEEAR_SCENE := preload("res://scenes/beear/beear.tscn")
const HUD_SCENE := preload("res://scenes/ui/hud.tscn")
const DIALOGUE_SCENE := preload("res://scenes/ui/dialogue_cloud.tscn")
const PAUSE_SCENE := preload("res://scenes/ui/pause_menu.tscn")
const DEATH_SCENE := preload("res://scenes/ui/death_screen.tscn")

var player: Player
var beear: Beear
var hud: CanvasLayer
var dialogue: CanvasLayer
var pause_menu: CanvasLayer
var death_screen: CanvasLayer


func _ready() -> void:
	GameState.session_active = true
	_build_map()
	_spawn_player()
	_spawn_beear()
	_build_ui()
	_play_intro()


func _build_map() -> void:
	var background := Sprite2D.new()
	background.texture = load(AssetLibrary.CH1_DIR.path_join("01_layers/background_clean.png"))
	background.centered = false
	background.scale = Vector2(MAP_SCALE, MAP_SCALE)
	background.z_index = -10
	add_child(background)

	var map := Sprite2D.new()
	map.texture = load(AssetLibrary.chapter_one_map())
	map.centered = false
	map.scale = Vector2(MAP_SCALE, MAP_SCALE)
	map.z_index = 0
	add_child(map)

	# White on the mask is walkable, so the dark area becomes the wall collision.
	MaskCollision.build(self, AssetLibrary.chapter_one_walk_mask_wide(), MAP_SCALE, 4, true)
	_add_world_bounds()

	var start_shrine := Sprite2D.new()
	start_shrine.texture = load(AssetLibrary.CH1_DIR.path_join("02_sprites_shrines/starting_point_shrine.png"))
	start_shrine.centered = false
	start_shrine.scale = Vector2(MAP_SCALE, MAP_SCALE)
	# The shrine base center sits exactly on START_POINT.
	start_shrine.position = START_POINT - Vector2(68, 112)
	start_shrine.z_index = 1
	add_child(start_shrine)


func _add_world_bounds() -> void:
	## Keep the player inside the painted map on all four edges.
	var bounds := StaticBody2D.new()
	bounds.name = "WorldBounds"
	bounds.collision_layer = 1
	bounds.collision_mask = 0
	add_child(bounds)
	for x in [-8.0, 1352.0]:
		var side := RectangleShape2D.new()
		side.size = Vector2(16, 1400)
		var side_collider := CollisionShape2D.new()
		side_collider.shape = side
		side_collider.position = Vector2(x, 383)
		bounds.add_child(side_collider)
	for y in [-8.0, 774.0]:
		var edge := RectangleShape2D.new()
		edge.size = Vector2(1400, 16)
		var edge_collider := CollisionShape2D.new()
		edge_collider.shape = edge
		edge_collider.position = Vector2(672, y)
		bounds.add_child(edge_collider)


func _spawn_player() -> void:
	player = PLAYER_SCENE.instantiate()
	player.top_down = true
	player.global_position = START_POINT * MAP_SCALE
	add_child(player)

	var camera := Camera2D.new()
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 6.0
	camera.limit_left = 0
	camera.limit_top = 0
	camera.limit_right = roundi(1344.0 * MAP_SCALE)
	camera.limit_bottom = roundi(766.0 * MAP_SCALE)
	player.add_child(camera)
	camera.make_current()


func _spawn_beear() -> void:
	beear = BEEAR_SCENE.instantiate()
	beear.global_position = player.global_position + Vector2(-40, 0)
	add_child(beear)
	beear.bind_player(player)
	beear.chapter = 1
	beear.vulnerable = false
	beear.follows_player = true
	beear.z_index = 2


func _build_ui() -> void:
	hud = HUD_SCENE.instantiate()
	add_child(hud)
	hud.bind(player)
	hud.set_mission_text("MISSION 1 — FIND BEEAR")
	hud.set_beear_bar_visible(false)

	dialogue = DIALOGUE_SCENE.instantiate()
	add_child(dialogue)

	pause_menu = PAUSE_SCENE.instantiate()
	add_child(pause_menu)

	death_screen = DEATH_SCENE.instantiate()
	add_child(death_screen)
	GameState.player_died.connect(_on_player_died)


func _play_intro() -> void:
	await get_tree().create_timer(0.4).timeout
	dialogue.show_lines([
		{"speaker": "{player}", "text": "Where am I?"},
		{"speaker": "???", "text": "Help! Help!"},
		{"speaker": "{player}", "text": "Who are you?"},
		{"speaker": "???", "text": "Help! Help!"},
	])


func _on_player_died() -> void:
	player.set_controls_enabled(false)
	death_screen.open()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_ESCAPE:
		if dialogue.is_open:
			return
		if pause_menu.is_open:
			pause_menu._resume()
		else:
			SaveManager.save_game()
			pause_menu.open()
		get_viewport().set_input_as_handled()


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST and GameState.session_active:
		SaveManager.save_game()
