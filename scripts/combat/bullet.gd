extends Area2D
class_name Bullet
## Player bullet. Travels in the gun direction, damages the first enemy it hits.

const SPEED := 620.0
const LIFETIME := 1.6
const VISUAL_SCALE := 0.006

var direction := Vector2.RIGHT
var damage := 10.0
var one_shot := false
var _life := LIFETIME


func _ready() -> void:
	collision_layer = 32
	collision_mask = 1 | 4
	monitoring = true
	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 4.0
	shape.shape = circle
	add_child(shape)

	var sprite := Sprite2D.new()
	sprite.texture = load(AssetLibrary.PLAYER_DIR.path_join("bullet.png"))
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	sprite.scale = Vector2(VISUAL_SCALE, VISUAL_SCALE)
	add_child(sprite)

	rotation = direction.angle()
	body_entered.connect(_on_body_entered)


func setup(travel_direction: Vector2, bullet_damage: float, instant_kill: bool = false) -> void:
	direction = travel_direction.normalized()
	damage = bullet_damage
	one_shot = instant_kill


func _physics_process(delta: float) -> void:
	global_position += direction * SPEED * delta
	_life -= delta
	if _life <= 0.0:
		queue_free()


func _on_body_entered(body: Node) -> void:
	if body.has_method("take_damage"):
		body.take_damage(999999.0 if one_shot else damage)
	queue_free()
