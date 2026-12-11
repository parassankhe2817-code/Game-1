class_name MaskCollision
## Builds floor collision from the supplied walkable collision mask PNG.
## The mask is sampled into horizontal runs, and the runs become one StaticBody2D.

const SOLID_THRESHOLD := 0.25


static func build(parent: Node, texture_path: String, world_scale: float, sample_step: int = 4, walkable_is_open: bool = false) -> StaticBody2D:
	var body := StaticBody2D.new()
	body.name = "MapCollision"
	body.collision_layer = 1
	body.collision_mask = 0
	parent.add_child(body)

	var texture: Texture2D = load(texture_path)
	if texture == null:
		push_warning("MaskCollision: cannot load " + texture_path)
		return body
	var image := texture.get_image()
	if image == null:
		return body
	image.convert(Image.FORMAT_L8)

	var step := maxi(1, sample_step)
	var width := image.get_width()
	var height := image.get_height()
	var cell := float(step) * world_scale

	for y in range(0, height, step):
		var run_start := -1
		for x in range(0, width + step, step):
			var solid := false
			if x < width:
				solid = image.get_pixel(x, y).r > SOLID_THRESHOLD
				if walkable_is_open:
					solid = not solid
			if solid and run_start < 0:
				run_start = x
			elif not solid and run_start >= 0:
				_add_run(body, run_start, x, y, step, world_scale, cell)
				run_start = -1
	return body


static func _add_run(body: StaticBody2D, start_x: int, end_x: int, y: int, step: int, world_scale: float, cell: float) -> void:
	var run_width := float(end_x - start_x) * world_scale
	if run_width < cell * 0.5:
		return
	var shape := RectangleShape2D.new()
	shape.size = Vector2(run_width, cell)
	var collider := CollisionShape2D.new()
	collider.shape = shape
	collider.position = Vector2(
		(float(start_x) + float(end_x)) * 0.5 * world_scale,
		(float(y) + float(step) * 0.5) * world_scale
	)
	body.add_child(collider)
