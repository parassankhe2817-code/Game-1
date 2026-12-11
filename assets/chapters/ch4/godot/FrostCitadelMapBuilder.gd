@tool
extends Node2D
class_name FrostCitadelMapBuilder

## Automatically constructs the Frost Lich Citadel 2D map inside Godot 4.x
## from data/map_grid.csv, data/map_schema.json, and assets/tileset/frost_citadel_tileset_16x16.png.
## Attach to a Node2D in a new scene and toggle `rebuild_in_editor` or run the scene.

@export_file("*.csv") var grid_csv_path: String = "res://frost_lich_citadel_assets/data/map_grid.csv"
@export_file("*.json") var schema_json_path: String = "res://frost_lich_citadel_assets/data/map_schema.json"
@export_file("*.png") var tileset_texture_path: String = "res://frost_lich_citadel_assets/assets/tileset/frost_citadel_tileset_16x16.png"
@export var tile_size_px: int = 16
@export var rebuild_in_editor: bool = false:
	set(value):
		if value:
			build_map()
		rebuild_in_editor = false

const SHEET_COLS: int = 8

func _ready() -> void:
	if not Engine.is_editor_hint() and get_child_count() == 0:
		build_map()

func build_map() -> void:
	for child in get_children():
		child.queue_free()

	var schema: Dictionary = _load_json(schema_json_path)
	var grid: Array = _load_csv(grid_csv_path)
	if schema.is_empty() or grid.is_empty():
		push_error("FrostCitadelMapBuilder: Missing schema JSON or grid CSV.")
		return

	var tileset: TileSet = _create_tileset()

	# 1. Create TileMapLayers (Godot 4.3+)
	var bg_layer := TileMapLayer.new()
	bg_layer.name = "BackgroundLayer"
	bg_layer.tile_set = tileset
	bg_layer.z_index = -10
	add_child(bg_layer)

	var terrain_layer := TileMapLayer.new()
	terrain_layer.name = "TerrainCollisionLayer"
	terrain_layer.tile_set = tileset
	terrain_layer.z_index = 0
	add_child(terrain_layer)

	var interactive_layer := TileMapLayer.new()
	interactive_layer.name = "InteractivePropsLayer"
	interactive_layer.tile_set = tileset
	interactive_layer.z_index = 5
	add_child(interactive_layer)

	# 2. Populate 144x92 Grid
	for r in range(grid.size()):
		var row: Array = grid[r]
		for c in range(row.size()):
			var tid: int = int(row[c])
			var cell := Vector2i(c, r)
			if tid == 0:
				bg_layer.set_cell(cell, 0, Vector2i(0, 0))
				continue
			# Place dark corridor brick background behind all interior tiles
			bg_layer.set_cell(cell, 0, Vector2i(2 % SHEET_COLS, 2 / SHEET_COLS))
			var atlas_coords := Vector2i(tid % SHEET_COLS, tid / SHEET_COLS)
			if tid in [1, 3, 6]:
				terrain_layer.set_cell(cell, 0, atlas_coords)
			elif tid != 2:
				interactive_layer.set_cell(cell, 0, atlas_coords)

	# 3. Spawn Entities (Start, Keys, Gates, Bosses, Checkpoints, Warps)
	var entities_root := Node2D.new()
	entities_root.name = "Entities"
	entities_root.z_index = 10
	add_child(entities_root)

	var ents: Dictionary = schema.get("entities", {})
	if ents.has("start"):
		var s: Dictionary = ents["start"]
		_spawn_entity(entities_root, "PlayerStart", Vector2(s["x"], s["y"]), 16, {"type": "start"})

	for k in ents.get("keys", []):
		_spawn_entity(entities_root, k["id"], Vector2(k["x"], k["y"]), 17, {"type": "key", "unlocks": k["unlocks"]})

	for g in ents.get("locks", []):
		_spawn_entity(entities_root, g["id"], Vector2(g["x"], g["y"]), 18, {"type": "locked_gate"})

	for b in ents.get("bosses", []):
		var b_tid: int = 20 if b.get("is_final", false) else 19
		_spawn_entity(entities_root, b["id"], Vector2(b["x"], b["y"]), b_tid, {"type": "boss", "is_final": b.get("is_final", false)})

	for cp in ents.get("checkpoints", []):
		_spawn_entity(entities_root, cp["id"], Vector2(cp["x"], cp["y"]), 21, {"type": "checkpoint"})

	for wp in ents.get("warps", []):
		_spawn_entity(entities_root, wp["id"], Vector2(wp["x"], wp["y"]), 22, {"type": "warp", "target": wp["target"]})

	if Engine.is_editor_hint() and get_tree() != null:
		var root := get_tree().edited_scene_root
		if root != null:
			_set_owner_recursive(self, root)

func _create_tileset() -> TileSet:
	var ts := TileSet.new()
	ts.tile_size = Vector2i(tile_size_px, tile_size_px)
	ts.add_physics_layer(0) # Layer 0: Solid World
	ts.add_physics_layer(1) # Layer 1: Hazards / Triggers

	var tex: Texture2D = load(tileset_texture_path)
	var atlas := TileSetAtlasSource.new()
	atlas.texture = tex
	atlas.texture_region_size = Vector2i(tile_size_px, tile_size_px)

	var half: float = tile_size_px * 0.5
	var full_box := PackedVector2Array([
		Vector2(-half, -half), Vector2(half, -half),
		Vector2(half, half), Vector2(-half, half)
	])
	var top_one_way := PackedVector2Array([
		Vector2(-half, -half), Vector2(half, -half),
		Vector2(half, -half + 4.0), Vector2(-half, -half + 4.0)
	])

	for tid in range(24):
		var coords := Vector2i(tid % SHEET_COLS, tid / SHEET_COLS)
		atlas.create_tile(coords)
		var tile_data: TileData = atlas.get_tile_data(coords, 0)
		if tid in [1, 3, 7, 8]:
			tile_data.add_collision_polygon(0)
			tile_data.set_collision_polygon_points(0, 0, full_box)
		elif tid == 6:
			tile_data.add_collision_polygon(0)
			tile_data.set_collision_polygon_points(0, 0, top_one_way)
			tile_data.set_collision_polygon_one_way(0, 0, true)
		elif tid == 5:
			tile_data.add_collision_polygon(1)
			tile_data.set_collision_polygon_points(1, 0, full_box)

	ts.add_source(atlas, 0)
	return ts

func _spawn_entity(parent: Node2D, entity_name: String, grid_pos: Vector2, tid: int, meta: Dictionary) -> void:
	var area := Area2D.new()
	area.name = entity_name
	area.position = (grid_pos + Vector2(0.5, 0.5)) * tile_size_px
	for k in meta.keys():
		area.set_meta(k, meta[k])

	var sprite := Sprite2D.new()
	sprite.texture = load(tileset_texture_path)
	sprite.region_enabled = true
	sprite.region_rect = Rect2((tid % SHEET_COLS) * tile_size_px, (tid / SHEET_COLS) * tile_size_px, tile_size_px, tile_size_px)
	area.add_child(sprite)

	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(tile_size_px, tile_size_px)
	col.shape = shape
	area.add_child(col)

	parent.add_child(area)

func _load_csv(path: String) -> Array:
	var result: Array = []
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return result
	while not file.eof_reached():
		var line := file.get_line().strip_edges()
		if line.is_empty():
			continue
		var parts := line.split(",")
		var row: Array = []
		for p in parts:
			row.append(int(p))
		result.append(row)
	return result

func _load_json(path: String) -> Dictionary:
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return {}
	var parsed = JSON.parse_string(file.get_as_text())
	return parsed if parsed is Dictionary else {}

func _set_owner_recursive(node: Node, owner_node: Node) -> void:
	for child in node.get_children():
		child.owner = owner_node
		_set_owner_recursive(child, owner_node)
