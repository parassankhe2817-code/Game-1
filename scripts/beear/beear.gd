extends Node2D
class_name Beear
## Beear companion. Follows or guides depending on the chapter.
## Chapter 1: cannot be damaged and never reacts to enemies.
## Chapters 2-4: has health, enemies can attack, protection ability.

signal scared_changed(is_scared: bool)

const SCALE := 0.22
const PIVOT := Vector2(111, 482)
const FOLLOW_DISTANCE := 64.0
const MOVE_SPEED := 130.0
const TELEPORT_DISTANCE := 420.0
const ENEMY_ALERT_RADIUS := 170.0
const REGEN_PER_SECOND := 3.0
const PROTECTION_TIME := 5.0
const PROTECTION_COOLDOWN := 10.0

var player: Player
var chapter := 1
var follows_player := true
var is_guide := false
var vulnerable := true
var hidden_for_boss := false
var scared := false
var protection_time_left := 0.0
var protection_cooldown_left := 0.0

var sprite: AnimatedSprite2D
var _bob := 0.0
var _regen_tick := 0.0
var _shake := 0.0
var _flip := 1


func _ready() -> void:
	add_to_group("beear")
	sprite = AnimatedSprite2D.new()
	sprite.sprite_frames = SpriteFactory.build(AssetLibrary.beear_spec())
	sprite.centered = false
	sprite.offset = -PIVOT
	sprite.scale = Vector2(SCALE, SCALE)
	sprite.animation = "idle_right"
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	add_child(sprite)
	GameState.beear_health_changed.emit(GameState.beear_health, GameState.beear_max_health)


func bind_player(target: Player) -> void:
	player = target


func _physics_process(delta: float) -> void:
	if hidden_for_boss:
		visible = false
		return
	visible = true

	_update_protection(delta)
	_update_health(delta)
	_update_scare_state()

	if player == null or not is_instance_valid(player):
		return

	if scared:
		_shake += delta * 30.0
		position.x = round(_bob) + sin(_shake) * 1.5
		_play("idle")
		return

	_follow(delta)
	_bob += delta


func _follow(delta: float) -> void:
	var target := player.global_position + Vector2(-FOLLOW_DISTANCE * float(_flip), -6.0)
	var distance := global_position.distance_to(target)
	if global_position.distance_to(player.global_position) > TELEPORT_DISTANCE:
		global_position = player.global_position + Vector2(-FOLLOW_DISTANCE, -6.0)
		return
	if distance > 6.0:
		var direction := (target - global_position).normalized()
		global_position += direction * minf(MOVE_SPEED, distance / delta) * delta
		_flip = 1 if direction.x >= 0.0 else -1
		_play("walk_right" if _flip > 0 else "walk_left")
	else:
		_play("idle_right" if _flip > 0 else "idle_left")

	var float_offset := sin(_bob * 2.2) * 2.0
	sprite.position.y = float_offset


func _update_scare_state() -> void:
	var next_scared := false
	if chapter > 1 and visible and not hidden_for_boss:
		for enemy in get_tree().get_nodes_in_group("enemies"):
			if not is_instance_valid(enemy):
				continue
			if enemy.has_method("is_boss") and enemy.is_boss():
				continue
			if global_position.distance_to(enemy.global_position) < ENEMY_ALERT_RADIUS:
				next_scared = true
				break
	if next_scared != scared:
		scared = next_scared
		scared_changed.emit(scared)


func _update_health(delta: float) -> void:
	if not vulnerable:
		return
	if _regen_tick > 0.0:
		_regen_tick = maxf(0.0, _regen_tick - delta)
	if protection_time_left > 0.0:
		return
	if scared:
		return
	GameState.set_beear_health(GameState.beear_health + REGEN_PER_SECOND * delta)


func _update_protection(delta: float) -> void:
	if protection_time_left > 0.0:
		protection_time_left = maxf(0.0, protection_time_left - delta)
		sprite.modulate = Color(0.6, 0.9, 1.0, 1.0)
		if protection_time_left == 0.0:
			protection_cooldown_left = PROTECTION_COOLDOWN
			sprite.modulate = Color.WHITE
	elif protection_cooldown_left > 0.0:
		protection_cooldown_left = maxf(0.0, protection_cooldown_left - delta)

	if GameState.is_purchased("beear_protection") and Input.is_action_just_pressed("beear_protection"):
		activate_protection()


func activate_protection() -> bool:
	if protection_time_left > 0.0 or protection_cooldown_left > 0.0:
		return false
	protection_time_left = PROTECTION_TIME
	return true


func take_damage(amount: float) -> void:
	if not vulnerable or hidden_for_boss:
		return
	if protection_time_left > 0.0:
		return
	GameState.damage_beear(amount)
	_regen_tick = 1.5


func set_boss_hidden(value: bool) -> void:
	hidden_for_boss = value
	visible = not value


func is_protected() -> bool:
	return protection_time_left > 0.0


func _play(anim: String) -> void:
	if sprite.sprite_frames.has_animation(anim) and sprite.animation != anim:
		sprite.animation = anim
		sprite.play()
