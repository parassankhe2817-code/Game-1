extends Node
## Registers the control scheme from the Master prompt at runtime, so the
## bindings live in one place and also work in the HTML5 build.

const ACTIONS := {
	"move_left": [KEY_A, KEY_LEFT],
	"move_right": [KEY_D, KEY_RIGHT],
	"move_up": [KEY_W, KEY_UP],
	"move_down": [KEY_S, KEY_DOWN],
	"jump": [KEY_SPACE],
	"crouch": [KEY_C],
	"beear_protection": [KEY_R],
	"pause": [KEY_ESCAPE],
	"interact": [KEY_E, KEY_ENTER],
}

const MOUSE_ACTIONS := {
	"shoot": MOUSE_BUTTON_LEFT,
	"rapid_fire": MOUSE_BUTTON_RIGHT,
}


func _ready() -> void:
	for action in ACTIONS.keys():
		_ensure_action(action)
		for key in ACTIONS[action]:
			var event := InputEventKey.new()
			event.physical_keycode = key
			InputMap.action_add_event(action, event)

	for action in MOUSE_ACTIONS.keys():
		_ensure_action(action)
		var event := InputEventMouseButton.new()
		event.button_index = MOUSE_ACTIONS[action]
		InputMap.action_add_event(action, event)


func _ensure_action(action: String) -> void:
	if not InputMap.has_action(action):
		InputMap.add_action(action)
