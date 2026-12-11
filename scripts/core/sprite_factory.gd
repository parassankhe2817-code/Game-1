class_name SpriteFactory
## Builds SpriteFrames resources from the supplied individual PNG frames.


static func build(spec: Dictionary) -> SpriteFrames:
	var sprite_frames := SpriteFrames.new()
	if sprite_frames.has_animation("default"):
		sprite_frames.remove_animation("default")

	for anim_name in spec.keys():
		var entry: Dictionary = spec[anim_name]
		var paths: Array = entry.get("paths", [])
		if paths.is_empty():
			continue
		var anim := String(anim_name)
		sprite_frames.add_animation(anim)
		sprite_frames.set_animation_speed(anim, float(entry.get("fps", 8.0)))
		sprite_frames.set_animation_loop(anim, bool(entry.get("loop", true)))
		for path in paths:
			var texture: Texture2D = load(String(path))
			if texture != null:
				sprite_frames.add_frame(anim, texture)

	if sprite_frames.get_animation_names().is_empty():
		sprite_frames.add_animation("idle")
	return sprite_frames
