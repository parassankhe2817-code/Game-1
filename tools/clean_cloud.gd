extends SceneTree
## One-off tool: clear the baked transparency checkerboard from the supplied
## Conversation cloud art and save a clean copy. The original file stays.
## Run: godot --headless --path . --script res://tests/clean_cloud.gd

const SRC := "res://assets/ui/Conversation cloud.png"
const DST := "res://assets/ui/dialogue_cloud_clean.png"


func _init() -> void:
	var img := Image.load_from_file(SRC)
	var w := img.get_width()
	var h := img.get_height()
	var data := img.get_data()
	var total := w * h
	var visited := PackedByteArray()
	visited.resize(total)

	var stack := PackedInt32Array()
	for x in w:
		stack.append(x)
		stack.append((h - 1) * w + x)
	for y in h:
		stack.append(y * w)
		stack.append(y * w + w - 1)

	var cleared := 0
	while not stack.is_empty():
		var idx := stack[stack.size() - 1]
		stack.resize(stack.size() - 1)
		if visited[idx] == 1:
			continue
		visited[idx] = 1
		var o := idx * 4
		var r := data[o]
		var g := data[o + 1]
		var b := data[o + 2]
		if r < 195 or g < 195 or b < 195:
			continue
		if maxi(r, maxi(g, b)) - mini(r, mini(g, b)) > 18:
			continue
		data[o + 3] = 0
		cleared += 1
		var px := idx % w
		if px > 0:
			stack.append(idx - 1)
		if px < w - 1:
			stack.append(idx + 1)
		if idx >= w:
			stack.append(idx - w)
		if idx < total - w:
			stack.append(idx + w)

	img.set_data(w, h, false, Image.FORMAT_RGBA8, data)
	var err := img.save_png(DST)
	print("cleared=", cleared, " of ", total, " save_err=", err, " path=", DST)
	quit(0 if err == OK else 1)
