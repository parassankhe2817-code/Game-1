class_name AssetLibrary
## Maps the supplied asset folders to gameplay animations.
## One place for asset paths, so scenes never hard-code file names.

const PLAYER_DIR := "res://assets/player"
const BEEAR_DIR := "res://assets/beear"
const UI_DIR := "res://assets/ui"
const ENEMY_DIR := "res://assets/enemies"
const CH1_DIR := "res://assets/chapters/ch1"

const PLAYER_ANIMATION_FPS := {
	"idle": 4.0,
	"walk": 10.0,
	"run": 14.0,
	"jump": 12.0,
	"crouch": 8.0,
}

const BEEAR_ANIMATION_FPS := {
	"idle_left": 8.0,
	"idle_right": 8.0,
	"walk_left": 12.0,
	"walk_right": 12.0,
}


static func frames(folder: String) -> Array[String]:
	var paths: Array[String] = []
	var dir := DirAccess.open(folder)
	if dir == null:
		push_warning("AssetLibrary: missing folder " + folder)
		return paths
	var names: Array[String] = []
	for file_name in dir.get_files():
		var lower := file_name.to_lower()
		if not lower.ends_with(".png"):
			continue
		# Skip packed sheets and previews: animations use individual frames only.
		if lower.contains("spritesheet") or lower.contains("master") or lower.contains("preview"):
			continue
		names.append(file_name)
	names.sort()
	for file_name in names:
		paths.append(folder.path_join(file_name))
	return paths


static func player_frames(anim: String) -> Array[String]:
	return frames(PLAYER_DIR.path_join(anim))


static func beear_frames(anim: String) -> Array[String]:
	return frames(BEEAR_DIR.path_join(anim))


static func player_spec() -> Dictionary:
	var spec := {}
	for key in PLAYER_ANIMATION_FPS.keys():
		var anim: String = String(key)
		spec[anim] = {
			"paths": player_frames(anim),
			"fps": float(PLAYER_ANIMATION_FPS[anim]),
			"loop": anim in ["idle", "walk", "run"],
		}
	return spec


static func beear_spec() -> Dictionary:
	var spec := {}
	for key in BEEAR_ANIMATION_FPS.keys():
		var anim: String = String(key)
		spec[anim] = {
			"paths": beear_frames(anim),
			"fps": float(BEEAR_ANIMATION_FPS[anim]),
			"loop": true,
		}
	return spec


static func chapter_one_map() -> String:
	return CH1_DIR.path_join("01_layers/map_clean_no_labels.png")


static func chapter_one_walk_mask() -> String:
	return CH1_DIR.path_join("01_layers/walkable_collision_mask.png")


static func chapter_one_walk_mask_wide() -> String:
	return CH1_DIR.path_join("01_layers/walkable_mask_wide.png")


static func conversation_cloud() -> String:
	return UI_DIR.path_join("Conversation cloud.png")


static func mana_coin_icon() -> String:
	return UI_DIR.path_join("shop/Shop Section 2 assets/01_header_and_currency/mana_coin_icon_large_transparent.png")
