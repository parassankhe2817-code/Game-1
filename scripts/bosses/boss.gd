extends CharacterBody2D
class_name Boss
## Shared boss controller. Bosses are never part of the dynamic spawner,
## and Beear is hidden while a boss is active.

signal health_changed(current: float, maximum: float)
signal defeated(boss_id: String)

const GRAVITY := 1400.0

@export var boss_id := "MINI_BOSS"
@export var display_name := "Mini Boss"
@export var max_health := 250.0
@export var contact_damage := 12.0
@export var attack_cooldown := 2.0
@export var is_final_boss := false
@export var sprite_scale := 0.18

var health := 0.0
var active := false
var dead := false
var phase := 1
var _attack_timer := 0.0
var _sprite: AnimatedSprite2D
var _hurt_flash := 0.0


func _ready() -> void:
	health = max_health
	collision_layer = 8
	collision_mask = 1
	add_to_group("enemies")
	add_to_group("bosses")
	_sprite = AnimatedSprite2D.new()
	_sprite.centered = false
	_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_sprite.scale = Vector2(sprite_scale, sprite_scale)
	add_child(_sprite)

	var shape := CollisionShape2D.new()
	var rect := RectangleShape2D.new()
	rect.size = Vector2(48, 72)
	shape.shape = rect
	shape.position.y = -36
	add_child(shape)


func _physics_process(delta: float) -> void:
	if not active or dead:
		return
	if not is_on_floor():
		velocity.y += GRAVITY * delta
	else:
		velocity.x = move_toward(velocity.x, 0.0, 400.0 * delta)
	move_and_slide()

	_attack_timer -= delta
	if _attack_timer <= 0.0:
		_attack_timer = attack_cooldown
		_attack()


func begin_fight() -> void:
	active = true
	GameState.set_boss_fight(true)
	health_changed.emit(health, max_health)
	var bears := get_tree().get_nodes_in_group("beear")
	for bear in bears:
		if bear.has_method("set_boss_hidden"):
			bear.set_boss_hidden(true)


func _attack() -> void:
	var players := get_tree().get_nodes_in_group("player")
	if players.is_empty():
		return
	var player: Node2D = players[0]
	if global_position.distance_to(player.global_position) < 90.0 and player.has_method("take_damage"):
		player.take_damage(contact_damage)


func take_damage(amount: float) -> void:
	if dead or not active:
		return
	health -= amount
	health_changed.emit(maxf(health, 0.0), max_health)
	_hurt_flash = 0.12
	if _sprite != null:
		_sprite.modulate = Color(1.0, 0.5, 0.5)
	if health <= 0.0:
		_defeat()


func _process(delta: float) -> void:
	if _hurt_flash > 0.0:
		_hurt_flash = maxf(0.0, _hurt_flash - delta)
		if _hurt_flash == 0.0 and _sprite != null:
			_sprite.modulate = Color.WHITE


func _defeat() -> void:
	dead = true
	active = false
	GameState.set_boss_fight(false)
	if not GameState.bosses_defeated.has(boss_id):
		GameState.bosses_defeated.append(boss_id)
	defeated.emit(boss_id)
	var bears := get_tree().get_nodes_in_group("beear")
	for bear in bears:
		if bear.has_method("set_boss_hidden"):
			bear.set_boss_hidden(false)
	queue_free()


func is_aggressive() -> bool:
	return active


func is_boss() -> bool:
	return true
