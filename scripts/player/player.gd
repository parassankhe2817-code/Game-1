extends CharacterBody2D
class_name Player
## Player controller: movement, crouch, mouse aim, shooting, reload, health.

signal ammo_changed(magazine: int, reloading: bool)
signal fired

const WALK_SPEED := 210.0
const CROUCH_SPEED := 110.0
const JUMP_VELOCITY := -430.0
const FIRE_INTERVAL := 0.14
const RAPID_FIRE_INTERVAL := 0.05
const MAGAZINE_SIZE := 30
const RELOAD_TIME := 1.0
const RAPID_FIRE_TIME := 10.0
const RAPID_FIRE_COOLDOWN := 10.0
const SPRITE_PIVOT := Vector2(18, 53)
const BULLET_SCENE := preload("res://scenes/combat/bullet.tscn")

## Top-down movement is used on the angled Chapter 1 path map.
var top_down := false
## White pixels on this mask are walkable for top-down movement.
var walk_mask: Image

var magazine := MAGAZINE_SIZE
var reloading := false
var rapid_fire_time_left := 0.0
var rapid_fire_cooldown_left := 0.0
var controls_enabled := true

var body: AnimatedSprite2D
var gun: Node2D
var gun_sprite: Sprite2D
var muzzle: Marker2D
var collider: CollisionShape2D

var _shape := RectangleShape2D.new()
var _crouching := false
var _fire_cooldown := 0.0
var _reload_left := 0.0
var _safe_time := 0.0
var _regen_tick := 0.0
var _land_time := 0.0
var _was_on_floor := true
var _hit_flash := 0.0


func _ready() -> void:
	collision_layer = 2
	collision_mask = 0 if top_down else 1
	z_index = 3
	floor_snap_length = 6.0
	add_to_group("player")
	if top_down and walk_mask == null:
		walk_mask = (load(AssetLibrary.chapter_one_walk_mask_wide()) as Texture2D).get_image()
	_build_nodes()
	GameState.player_health_changed.emit(GameState.player_health, GameState.player_max_health)
	ammo_changed.emit(magazine, reloading)


func _build_nodes() -> void:
	_shape.size = Vector2(8, 8) if top_down else Vector2(16, 44)
	collider = CollisionShape2D.new()
	collider.shape = _shape
	collider.position = Vector2(0, -4) if top_down else Vector2(0, -22)
	add_child(collider)

	body = AnimatedSprite2D.new()
	body.sprite_frames = SpriteFactory.build(AssetLibrary.player_spec())
	body.centered = false
	body.offset = -SPRITE_PIVOT
	body.animation = "idle"
	body.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	add_child(body)

	gun = Node2D.new()
	gun.name = "Gun"
	gun.position = Vector2(2, -32)
	add_child(gun)

	gun_sprite = Sprite2D.new()
	gun_sprite.texture = load(AssetLibrary.PLAYER_DIR.path_join("weapon.png"))
	gun_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	gun.add_child(gun_sprite)

	muzzle = Marker2D.new()
	muzzle.name = "Muzzle"
	muzzle.position = Vector2(17, 0)
	gun.add_child(muzzle)


func _physics_process(delta: float) -> void:
	if not controls_enabled:
		return
	_move(delta)
	_update_aim()
	_update_weapon(delta)


func _process(delta: float) -> void:
	_update_animation()
	_update_health(delta)
	if _hit_flash > 0.0:
		_hit_flash = maxf(0.0, _hit_flash - delta)
		body.modulate = Color(1.0, 0.45, 0.45) if _hit_flash > 0.0 else Color.WHITE


func _move(delta: float) -> void:
	if top_down:
		_move_top_down(delta)
		return

	if not is_on_floor():
		velocity.y += ProjectSettings.get_setting("physics/2d/default_gravity", 1400.0) * delta
	elif Input.is_action_just_pressed("jump") and not _crouching:
		velocity.y = JUMP_VELOCITY

	_crouching = Input.is_action_pressed("crouch") and is_on_floor()
	var speed := CROUCH_SPEED if _crouching else WALK_SPEED
	var direction := Input.get_axis("move_left", "move_right")
	velocity.x = move_toward(velocity.x, direction * speed, speed * 8.0 * delta)
	_step_up(direction * speed * delta)
	move_and_slide()

	if is_on_floor() and not _was_on_floor:
		_land_time = 0.12
	_was_on_floor = is_on_floor()
	_land_time = maxf(0.0, _land_time - delta)

	var height := 26.0 if _crouching else 44.0
	_shape.size = Vector2(16, height)
	collider.position = Vector2(0, -height * 0.5)


func _move_top_down(delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var speed := CROUCH_SPEED if Input.is_action_pressed("crouch") else WALK_SPEED
	velocity = direction * speed
	if walk_mask == null or direction == Vector2.ZERO:
		return
	var step := direction * speed * delta
	_try_step(step)


func _try_step(step: Vector2) -> void:
	if _can_stand(global_position + step):
		global_position += step
		return
	if absf(step.x) > 0.01 and _can_stand(global_position + Vector2(step.x, 0.0)):
		global_position.x += step.x
	if absf(step.y) > 0.01 and _can_stand(global_position + Vector2(0.0, step.y)):
		global_position.y += step.y


func _can_stand(spot: Vector2) -> bool:
	## The feet take a small footprint, so the sprite may overlap a path edge.
	## A single point keeps the walk smooth on the narrow painted paths.
	for offset: Vector2 in [Vector2.ZERO]:
		var point: Vector2 = spot + offset
		var x := int(point.x)
		var y := int(point.y)
		if x < 0 or y < 0 or x >= walk_mask.get_width() or y >= walk_mask.get_height():
			return false
		if walk_mask.get_pixel(x, y).r <= 0.25:
			return false
	return true


func _step_up(step: float) -> void:
	## The painted Chapter 1 floor is built from small steps. Lift the body over
	## a low edge when there is room, so walking does not stop on every step.
	if absf(step) < 0.5 or not is_on_floor():
		return
	if not test_move(global_transform, Vector2(step, 0.0)):
		return
	var lift := Vector2(0.0, -6.0)
	if test_move(global_transform, lift):
		return
	if test_move(global_transform.translated(lift), Vector2(step, 0.0)):
		return
	global_position += lift


func _update_aim() -> void:
	var aim := get_global_mouse_position() - gun.global_position
	if aim.length() < 0.001:
		return
	var angle := aim.angle()
	gun.global_rotation = angle
	gun_sprite.flip_v = absf(angle) > PI * 0.5
	body.scale.x = -1.0 if aim.x < 0.0 else 1.0


func _update_weapon(delta: float) -> void:
	if _fire_cooldown > 0.0:
		_fire_cooldown -= delta

	if rapid_fire_time_left > 0.0:
		rapid_fire_time_left = maxf(0.0, rapid_fire_time_left - delta)
		if rapid_fire_time_left == 0.0:
			rapid_fire_cooldown_left = RAPID_FIRE_COOLDOWN
	elif rapid_fire_cooldown_left > 0.0:
		rapid_fire_cooldown_left = maxf(0.0, rapid_fire_cooldown_left - delta)
	elif GameState.is_purchased("gun_special") and Input.is_action_just_pressed("rapid_fire"):
		rapid_fire_time_left = RAPID_FIRE_TIME

	if reloading:
		_reload_left -= delta
		if _reload_left <= 0.0:
			reloading = false
			magazine = MAGAZINE_SIZE
			ammo_changed.emit(magazine, reloading)
		return

	if Input.is_action_pressed("shoot") and _fire_cooldown <= 0.0:
		_fire()


func _fire() -> void:
	if magazine <= 0:
		_start_reload()
		return
	magazine -= 1
	_fire_cooldown = RAPID_FIRE_INTERVAL if rapid_fire_time_left > 0.0 else FIRE_INTERVAL
	ammo_changed.emit(magazine, reloading)

	var bullet := BULLET_SCENE.instantiate()
	var direction := Vector2.RIGHT.rotated(gun.global_rotation)
	bullet.global_position = muzzle.global_position
	bullet.setup(direction, GameState.bullet_damage, GameState.cheat_one_shot)
	get_tree().current_scene.add_child(bullet)
	fired.emit()

	if magazine <= 0:
		_start_reload()


func _start_reload() -> void:
	if reloading:
		return
	reloading = true
	_reload_left = RELOAD_TIME
	ammo_changed.emit(magazine, reloading)


func _update_animation() -> void:
	if body == null:
		return
	if _crouching and not top_down:
		_play("crouch")
		return
	if top_down:
		if velocity.length() > 8.0:
			_play("walk")
		else:
			_play("idle")
		return
	var speed := absf(velocity.x)
	if not is_on_floor():
		if velocity.y < -60.0:
			_play("jump", 1)
		elif velocity.y < 60.0:
			_play("jump", 2)
		else:
			_play("jump", 3)
	elif _land_time > 0.0:
		_play("jump", 4)
	elif speed > 250.0:
		_play("run")
	elif speed > 8.0:
		_play("walk")
	else:
		_play("idle")


func _play(anim: String, frame: int = -1) -> void:
	if not body.sprite_frames.has_animation(anim):
		return
	if body.animation != anim:
		body.animation = anim
		body.play()
	if frame >= 0 and body.frame != frame:
		body.pause()
		body.frame = mini(frame, body.sprite_frames.get_frame_count(anim) - 1)


func _update_health(delta: float) -> void:
	if GameState.boss_fight_active:
		_regen_tick += delta
		if _regen_tick >= 2.0:
			_regen_tick = 0.0
			GameState.heal_player(2.0)
		return

	if _in_combat():
		_safe_time = 0.0
		return
	_safe_time += delta
	if _safe_time > 1.5:
		GameState.heal_player(3.0 * delta)


func _in_combat() -> bool:
	for enemy in get_tree().get_nodes_in_group("enemies"):
		if not is_instance_valid(enemy):
			continue
		if enemy.has_method("is_aggressive") and enemy.is_aggressive():
			if global_position.distance_to(enemy.global_position) < 300.0:
				return true
	return false


func take_damage(amount: float) -> void:
	if not controls_enabled:
		return
	GameState.damage_player(amount)
	_hit_flash = 0.15


func set_controls_enabled(value: bool) -> void:
	controls_enabled = value
	if not value:
		velocity.x = 0.0


func get_ammo_state() -> Dictionary:
	return {"magazine": magazine, "reloading": reloading}
