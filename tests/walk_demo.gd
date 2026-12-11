extends Node
## Walk test: loads Chapter 1 and drives the player along the walkable mask
## route from the start shrine to the chapter exit. Used to verify and show
## top-down movement. Not part of the game flow.

const START := Vector2i(72, 532)
const GOAL := Vector2i(1228, 182)

var _route: Array[Vector2i] = []
var _index := 1
var _player: Player


func _ready() -> void:
	var packed: PackedScene = load("res://scenes/chapters/chapter_1.tscn")
	var chapter: Node = packed.instantiate()
	add_child(chapter)
	await get_tree().create_timer(1.0).timeout
	var dialogue: CanvasLayer = chapter.get("dialogue")
	dialogue.visible = false
	dialogue.set("is_open", false)
	_player = get_tree().get_first_node_in_group("player") as Player
	_route = _find_route()
	print("walk demo route points=", _route.size())
	_player.global_position = Vector2(START)
	_player.walk_mask = (load(AssetLibrary.chapter_one_walk_mask_wide()) as Texture2D).get_image()
	_report()


func _report() -> void:
	print("pos=", _player.global_position.round(), " index=", _index, "/", _route.size())


func _physics_process(delta: float) -> void:
	if _player == null:
		return
	if _index >= _route.size():
		_player.velocity = Vector2.ZERO
		print("arrived=", _player.global_position.round())
		set_physics_process(false)
		return
	if Engine.get_physics_frames() % 120 == 0:
		_report()
	var target := Vector2(_route[_index])
	var to_target := target - _player.global_position
	if to_target.length() < 2.5:
		_index += 1
		return
	var direction := to_target.normalized()
	var step := direction * Player.WALK_SPEED * delta
	_player.velocity = direction * Player.WALK_SPEED
	_player._try_step(step)


func _find_route() -> Array[Vector2i]:
	var img := (load(AssetLibrary.chapter_one_walk_mask_wide()) as Texture2D).get_image()
	img.convert(Image.FORMAT_L8)
	var w := img.get_width()
	var h := img.get_height()
	var walkable := PackedByteArray()
	walkable.resize(w * h)
	for y in h:
		for x in w:
			walkable[y * w + x] = 1 if img.get_pixel(x, y).r > 0.25 else 0
	var prev := PackedInt32Array()
	prev.resize(w * h)
	prev.fill(-1)
	var start := START.y * w + START.x
	var goal := GOAL.y * w + GOAL.x
	if walkable[goal] == 0:
		var best := -1
		var best_d := 999999
		for y in range(maxi(0, GOAL.y - 60), mini(h, GOAL.y + 61)):
			for x in range(maxi(0, GOAL.x - 60), mini(w, GOAL.x + 61)):
				if walkable[y * w + x] == 1:
					var d := absi(x - GOAL.x) + absi(y - GOAL.y)
					if d < best_d:
						best_d = d
						best = y * w + x
		if best >= 0:
			goal = best
	var queue := PackedInt32Array([start])
	prev[start] = start
	var head := 0
	while head < queue.size():
		var cur: int = queue[head]
		head += 1
		if cur == goal:
			break
		var cx := cur % w
		var cy := cur / w
		for dir: Vector2i in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
			var nx: int = cx + dir.x
			var ny: int = cy + dir.y
			if nx < 0 or ny < 0 or nx >= w or ny >= h:
				continue
			var ni: int = ny * w + nx
			if walkable[ni] == 0 or prev[ni] != -1:
				continue
			prev[ni] = cur
			queue.append(ni)
	var points: Array[Vector2i] = []
	if prev[goal] == -1:
		return points
	var cur := goal
	while cur != start:
		points.push_front(Vector2i(cur % w, cur / w))
		cur = prev[cur]
	points.push_front(START)
	return points
