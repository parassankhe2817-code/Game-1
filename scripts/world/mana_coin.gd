extends Area2D
class_name ManaCoin
## Collectible Mana Coin placed in a chapter. Each coin has a stable id and
## can only be collected once, because GameState stores the collected ids.

var coin_id := ""
var chapter_key := "ch1"
var _bob := 0.0
var _sprite: Sprite2D


func _ready() -> void:
	collision_layer = 16
	collision_mask = 2
	monitoring = true
	body_entered.connect(_on_body_entered)

	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 12.0
	shape.shape = circle
	add_child(shape)

	_sprite = Sprite2D.new()
	_sprite.texture = load(AssetLibrary.mana_coin_icon())
	_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_sprite.scale = Vector2(0.9, 0.9)
	add_child(_sprite)


func setup(id: String, chapter: String) -> void:
	coin_id = id
	chapter_key = chapter


func _process(delta: float) -> void:
	_bob += delta * 3.0
	if _sprite != null:
		_sprite.position.y = sin(_bob) * 2.0


func _on_body_entered(body: Node) -> void:
	if not body.is_in_group("player"):
		return
	if GameState.collect_coin(chapter_key, coin_id):
		queue_free()
