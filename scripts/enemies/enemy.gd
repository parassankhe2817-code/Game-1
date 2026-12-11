extends CharacterBody2D
class_name Enemy
## Shared normal enemy. Each enemy owns one territory. Outside the territory it
## is passive; inside it chases and attacks. Subclasses only change data.

signal died(enemy: Enemy)

const GRAVITY := 1400.0
const ATTACK_COOLDOWN := 1.4

@export var enemy_name := "Earth Worm"
@export var max_health := 40.0
@export var move_speed := 45.0
@export var attack_damage := 9.0
@export var attack_range := 34.0
@export var territory_radius := 170.0
@export var drop_coins := 1
@export var can_attack_beear := false
@export var chapter := 1
@export var sprite_scale := 0.14
@export var sprite_pivot := Vector2(106, 503)
@export var texture_path := ""

var health := 0.0
var aggressive := false
var alive := true
var _attack_cooldown := 0.0
var _spawn_position := Vector2.ZERO
var _player: Player
var _beear: Beear
var _sprite: AnimatedSprite2D
var _hurt_flash := 0.0


func _ready() -> void:
	health = max_health
	add_to_group("enemies")
	_spawn_position = global_position
	collision_layer = 8
	collision_mask = 1
	_build_visuals()
	_find_targets()


func _build_visuals() -> void:
	_sprite = AnimatedSprite2D.new()
	_sprite.centered = false
	_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	if texture_path != "":
		var texture: Texture2D = load(texture_path)
		if texture != null:
			var frames := SpriteFrames.new()
			frames.add_frame("idle", texture)
			_sprite.sprite_frames = frames
			_sprite.animation = "idle"
	_sprite.offset = -sprite_pivot
	_sprite.scale = Vector2(sprite_scale, sprite_scale)
	add_child(_sprite)

	var shape := CollisionShape2D.new()
	var capsule := CapsuleShape2D.new()
	capsule.radius = 10.0
	capsule.height = 34.0
	shape.shape = capsule
	shape.position.y = -17.0
	add_child(shape)


func _find_targets() -> void:
	var players := get_tree().get_nodes_in_group("player")
	_player = players[0] if not players.is_empty() else null
	var bears := get_tree().get_nodes_in_group("beear")
	_beear = bears[0] if not bears.is_empty() else null


func _physics_process(delta: float) -> void:
	if not alive:
		return
	if _player == null or not is_instance_valid(_player):
		_find_targets()

	if not is_on_floor():
		velocity.y += GRAVITY * delta
	_attack_cooldown = maxf(0.0, _attack_cooldown - delta)

	var target := _current_target()
	aggressive = target != null and global_position.distance_to(target.global_position) <= territory_radius

	if aggressive and target != null:
		var distance := global_position.distance_to(target.global_position)
		if distance > attack_range:
			var direction := signf(target.global_position.x - global_position.x)
			velocity.x = direction * move_speed
		else:
			velocity.x = 0.0
			if _attack_cooldown <= 0.0:
				_attack(target)
	else:
		velocity.x = move_toward(velocity.x, 0.0, move_speed * 4.0 * delta)
		if global_position.distance_to(_spawn_position) > 12.0:
			velocity.x = signf(_spawn_position.x - global_position.x) * move_speed * 0.5

	move_and_slide()


func _current_target() -> Node2D:
	if _player == null:
		return null
	if can_attack_beear and chapter > 1 and _beear != null and is_instance_valid(_beear) and not _beear.hidden_for_boss:
		if _beear.global_position.distance_to(global_position) < _player.global_position.distance_to(global_position):
			return _beear
	return _player


func _attack(target: Node2D) -> void:
	_attack_cooldown = ATTACK_COOLDOWN
	if target.has_method("take_damage"):
		target.take_damage(attack_damage)


func take_damage(amount: float) -> void:
	if not alive:
		return
	health -= amount
	_hurt_flash = 0.12
	if _sprite != null:
		_sprite.modulate = Color(1.0, 0.5, 0.5)
	if health <= 0.0:
		_die()


func _process(delta: float) -> void:
	if _hurt_flash > 0.0:
		_hurt_flash = maxf(0.0, _hurt_flash - delta)
		if _hurt_flash == 0.0 and _sprite != null:
			_sprite.modulate = Color.WHITE


func _die() -> void:
	alive = false
	remove_from_group("enemies")
	died.emit(self)
	queue_free()


func is_aggressive() -> bool:
	return aggressive


func is_boss() -> bool:
	return false


func reward_coins() -> int:
	return drop_coins
