extends Node
## Day 1 foundation check. Loads Chapter 1, verifies every foundation system,
## prints PASS/FAIL lines and quits. Run headless:
## godot --headless --path . res://tests/day1_check.tscn

var failures := 0


func _ready() -> void:
	print("=== DAY 1 FOUNDATION CHECK ===")
	_check_assets()
	var packed: PackedScene = load("res://scenes/chapters/chapter_1.tscn")
	var chapter: Node = packed.instantiate()
	add_child(chapter)
	await get_tree().create_timer(1.2).timeout

	var player := get_tree().get_first_node_in_group("player") as Player
	var beear := get_tree().get_first_node_in_group("beear") as Beear
	_report("player spawned", player != null)
	_report("beear spawned", beear != null)
	_report("player animations built", player != null and player.body.sprite_frames.get_animation_names().size() >= 5)
	_report("beear animations built", beear != null and beear.sprite.sprite_frames.get_animation_names().size() == 4)
	_report("crouch frame count from assets", player != null and player.body.sprite_frames.get_frame_count("crouch") == 4)
	_report("walk frame count from assets", player != null and player.body.sprite_frames.get_frame_count("walk") == 6)
	_report("map collision built", chapter.get_node_or_null("MapCollision") != null)
	var collider_count := 0
	if chapter.get_node_or_null("MapCollision") != null:
		collider_count = chapter.get_node("MapCollision").get_child_count()
	_report("map collision runs > 100 (got %d)" % collider_count, collider_count > 100)
	var hud: CanvasLayer = chapter.get("hud")
	var dialogue: CanvasLayer = chapter.get("dialogue")
	_report("hud bound to player", hud.get("player") == player)
	_report("dialogue cloud open", bool(dialogue.get("is_open")))
	_report("ammo starts at 30", player != null and player.magazine == 30)

	# Shooting.
	if player != null:
		var fired := [false]
		player.fired.connect(func() -> void: fired[0] = true)
		player._fire()
		await get_tree().create_timer(0.1).timeout
		_report("bullet spawned by firing", bool(fired[0]))
		_report("magazine decreased", player.magazine == 29)

	# Mana coin pickup.
	var coin_packed: PackedScene = load("res://scenes/world/mana_coin.tscn")
	var coin: Area2D = coin_packed.instantiate()
	coin.setup("ch1_coin_1", "ch1")
	coin.global_position = player.global_position
	get_tree().current_scene.add_child(coin)
	await get_tree().create_timer(0.4).timeout
	_report("coin collected and mana added", GameState.mana_coins == 1)
	_report("duplicate coin id rejected", not GameState.collect_coin("ch1", "ch1_coin_1"))

	# Shop price progression.
	GameState.mana_coins = 100
	var first_price := GameState.get_price("damage_per_bullet")
	var bought := GameState.purchase("damage_per_bullet")
	_report("shop purchase works", bought and GameState.bullet_damage == 15.0)
	_report("price doubles after purchase", GameState.get_price("damage_per_bullet") == first_price * 2)

	# Save and load round trip.
	GameState.player_name = "Paras"
	GameState.mana_coins = 42
	SaveManager.save_game()
	GameState.new_game("Other")
	SaveManager.load_game()
	_report("save/load restores name and mana", GameState.player_name == "Paras" and GameState.mana_coins == 42)

	# Player damage and health clamp.
	GameState.set_player_health(100.0)
	GameState.damage_player(30.0)
	_report("player damage applies", GameState.player_health == 70.0)
	GameState.heal_player(1000.0)
	_report("health clamps to max", GameState.player_health == GameState.player_max_health)

	print("=== DAY 1 CHECK COMPLETE: %d FAILURE(S) ===" % failures)
	get_tree().quit(1 if failures > 0 else 0)


func _check_assets() -> void:
	var required := [
		AssetLibrary.chapter_one_map(),
		AssetLibrary.chapter_one_walk_mask(),
		AssetLibrary.conversation_cloud(),
		AssetLibrary.mana_coin_icon(),
		AssetLibrary.PLAYER_DIR.path_join("weapon.png"),
		AssetLibrary.PLAYER_DIR.path_join("bullet.png"),
		AssetLibrary.UI_DIR.path_join("Dashboard.png"),
		AssetLibrary.UI_DIR.path_join("PAUSE MENU.png"),
		AssetLibrary.UI_DIR.path_join("DIE MENU.png"),
		"res://assets/chapters/ch3/map_data/map_impossible_labyrinth.json",
		"res://assets/chapters/ch4/data/map_schema.json",
		"res://assets/chapters/ch4/assets/tileset/frost_citadel_tileset_16x16.png",
	]
	var missing: Array[String] = []
	for path in required:
		if not ResourceLoader.exists(path) and not FileAccess.file_exists(path):
			missing.append(path)
	_report("all key asset paths resolve (%d checked)" % required.size(), missing.is_empty())
	for path in missing:
		print("  MISSING: ", path)


func _report(label: String, ok: bool) -> void:
	if not ok:
		failures += 1
	print(("PASS  " if ok else "FAIL  ") + label)
