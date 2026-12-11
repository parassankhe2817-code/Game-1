extends Node
## Persistent storage. Uses Godot's user:// path, which is backed by IndexedDB
## in the HTML5 export, so saves survive closing the browser tab.

const SAVE_PATH := "user://beear_save.json"
const SETTINGS_PATH := "user://beear_settings.json"
const SAVE_VERSION := 1

var has_progress := false
var settings := {"brightness": 1.0}


func _ready() -> void:
	load_settings()
	has_progress = FileAccess.file_exists(SAVE_PATH)


func save_game() -> bool:
	var payload := {
		"version": SAVE_VERSION,
		"saved_at": Time.get_unix_time_from_system(),
		"progress": GameState.to_dict(),
	}
	return _write_json(SAVE_PATH, payload)


func load_game() -> bool:
	if not FileAccess.file_exists(SAVE_PATH):
		return false
	var payload := _read_json(SAVE_PATH)
	if payload.is_empty() or not payload.has("progress"):
		return false
	GameState.from_dict(payload["progress"])
	has_progress = true
	return true


func delete_save() -> void:
	if FileAccess.file_exists(SAVE_PATH):
		DirAccess.remove_absolute(ProjectSettings.globalize_path(SAVE_PATH))
	has_progress = false


func save_settings() -> void:
	_write_json(SETTINGS_PATH, settings)


func load_settings() -> void:
	var data := _read_json(SETTINGS_PATH)
	if data.is_empty():
		return
	for key in data.keys():
		settings[key] = data[key]


func set_brightness(value: float) -> void:
	settings["brightness"] = clampf(value, 0.4, 1.6)
	save_settings()


func get_brightness() -> float:
	return float(settings.get("brightness", 1.0))


func _write_json(path: String, data: Dictionary) -> bool:
	var file := FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		push_error("SaveManager: cannot write " + path)
		return false
	file.store_string(JSON.stringify(data, "\t"))
	file.close()
	return true


func _read_json(path: String) -> Dictionary:
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return {}
	var text := file.get_as_text()
	file.close()
	var parsed: Variant = JSON.parse_string(text)
	if parsed is Dictionary:
		return parsed
	return {}
