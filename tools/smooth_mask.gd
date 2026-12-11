extends SceneTree
## One-off tool: widen the supplied walkable mask by a few pixels so small
## black cracks inside the painted paths are not walls. The original stays.
## Run: godot --headless --path . --script res://tools/smooth_mask.gd

const SRC := "res://assets/chapters/ch1/01_layers/walkable_collision_mask.png"
const DST := "res://assets/chapters/ch1/01_layers/walkable_mask_wide.png"
const RADIUS := 4


func _init() -> void:
	var img := Image.load_from_file(SRC)
	var w := img.get_width()
	var h := img.get_height()
	img.convert(Image.FORMAT_L8)
	var src := img.get_data()

	# Horizontal pass: a pixel becomes walkable when a walkable pixel is near it.
	var horiz := PackedByteArray()
	horiz.resize(w * h)
	for y in h:
		var prefix := PackedInt32Array()
		prefix.resize(w + 1)
		for x in w:
			prefix[x + 1] = prefix[x] + (1 if src[y * w + x] > 64 else 0)
		for x in w:
			var lo := maxi(0, x - RADIUS)
			var hi := mini(w, x + RADIUS + 1)
			horiz[y * w + x] = 255 if prefix[hi] - prefix[lo] > 0 else 0

	# Vertical pass.
	var out := PackedByteArray()
	out.resize(w * h)
	for x in w:
		var prefix := PackedInt32Array()
		prefix.resize(h + 1)
		for y in h:
			prefix[y + 1] = prefix[y] + (1 if horiz[y * w + x] > 0 else 0)
		for y in h:
			var lo := maxi(0, y - RADIUS)
			var hi := mini(h, y + RADIUS + 1)
			out[y * w + x] = 255 if prefix[hi] - prefix[lo] > 0 else 0

	var result := Image.create_from_data(w, h, false, Image.FORMAT_L8, out)
	var err := result.save_png(DST)
	print("saved=", DST, " err=", err, " radius=", RADIUS)
	quit(0 if err == OK else 1)
