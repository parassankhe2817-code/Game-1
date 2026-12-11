extends Node
## Central state for the player, Beear, Mana Coins, shop and chapter progression.
## Every system reads and writes progression here. Nothing else owns this data.

signal mana_changed(balance: int)
signal player_health_changed(current: float, maximum: float)
signal beear_health_changed(current: float, maximum: float)
signal player_died
signal chapter_changed(chapter: int)
signal mission_changed(mission: int)
signal upgrades_changed
signal boss_state_changed(active: bool)

const PLAYER_BASE_MAX_HEALTH := 100.0
const PLAYER_BASE_BULLET_DAMAGE := 10.0
const BULLET_DAMAGE_STEP := 5.0
const HEALTH_STEP := 5.0
const BEEAR_MAX_HEALTH := 150.0
const ROOM_FOR_COINS := {"ch1": 60, "ch2": 70, "ch3": 80, "ch4": 90}

## Shop catalogue. Prices come from the supplied shop data file (section 1).
const UPGRADES := {
	"damage_per_bullet": {"base_price": 10, "one_time": false},
	"health_increase": {"base_price": 10, "one_time": false},
	"gun_special": {"base_price": 30, "one_time": true},
	"life_line": {"base_price": 500, "one_time": false},
	"beear_protection": {"base_price": 50, "one_time": true},
}

var player_name := "Player"
var current_chapter := 1
var current_mission := 1

var player_max_health := PLAYER_BASE_MAX_HEALTH
var player_health := PLAYER_BASE_MAX_HEALTH
var beear_max_health := BEEAR_MAX_HEALTH
var beear_health := BEEAR_MAX_HEALTH
var bullet_damage := PLAYER_BASE_BULLET_DAMAGE

var mana_coins := 0
var lives := 1
var death_count := 0
var bosses_defeated: Array = []
var chapters_completed: Array = []
var upgrades: Dictionary = {}
var collected_coins: Dictionary = {}
var session_active := false
var boss_fight_active := false
var play_time := 0.0

## Cheat effects. No cheat UI exists; the manager (later day) sets these.
var cheat_one_shot := false

var _player_invincible := false


func _ready() -> void:
	_reset_upgrades()


func _process(delta: float) -> void:
	if session_active and not get_tree().paused:
		play_time += delta


func _reset_upgrades() -> void:
	upgrades = {}
	for id in UPGRADES.keys():
		upgrades[id] = {"level": 0, "owned": false}
	upgrades_changed.emit()


func new_game(chosen_name: String) -> void:
	player_name = chosen_name.strip_edges()
	if player_name.is_empty():
		player_name = "Player"
	current_chapter = 1
	current_mission = 1
	player_max_health = PLAYER_BASE_MAX_HEALTH
	player_health = player_max_health
	beear_max_health = BEEAR_MAX_HEALTH
	beear_health = beear_max_health
	bullet_damage = PLAYER_BASE_BULLET_DAMAGE
	mana_coins = 0
	lives = 1
	death_count = 0
	bosses_defeated = []
	chapters_completed = []
	collected_coins = {}
	session_active = true
	boss_fight_active = false
	play_time = 0.0
	_reset_upgrades()
	mana_changed.emit(mana_coins)
	player_health_changed.emit(player_health, player_max_health)
	beear_health_changed.emit(beear_health, beear_max_health)
	chapter_changed.emit(current_chapter)


func start_chapter(chapter: int) -> void:
	current_chapter = chapter
	current_mission = 1
	session_active = true
	chapter_changed.emit(current_chapter)


func complete_chapter(chapter: int) -> void:
	if not chapters_completed.has(chapter):
		chapters_completed.append(chapter)
		chapters_completed.sort()
	chapters_completed = chapters_completed.duplicate()
	session_active = chapter < 4
	chapter_changed.emit(current_chapter)


func is_chapter_completed(chapter: int) -> bool:
	return chapters_completed.has(chapter)


func set_boss_fight(active: bool) -> void:
	boss_fight_active = active
	boss_state_changed.emit(active)


# --- Mana Coins -----------------------------------------------------------

func add_mana(amount: int) -> void:
	if amount <= 0:
		return
	mana_coins += amount
	mana_changed.emit(mana_coins)


func spend_mana(amount: int) -> bool:
	if amount <= 0 or mana_coins < amount:
		return false
	mana_coins -= amount
	mana_changed.emit(mana_coins)
	return true


## Returns true the first time a placed coin id is collected.
func collect_coin(chapter_key: String, coin_id: String) -> bool:
	if not collected_coins.has(chapter_key):
		collected_coins[chapter_key] = []
	var list: Array = collected_coins[chapter_key]
	if list.has(coin_id):
		return false
	list.append(coin_id)
	collected_coins[chapter_key] = list
	add_mana(1)
	return true


func coins_collected(chapter_key: String) -> int:
	if not collected_coins.has(chapter_key):
		return 0
	return collected_coins[chapter_key].size()


func coin_room_left(chapter_key: String) -> int:
	return int(ROOM_FOR_COINS.get(chapter_key, 0)) - coins_collected(chapter_key)


# --- Shop -----------------------------------------------------------------

func get_price(id: String) -> int:
	if not UPGRADES.has(id) or not upgrades.has(id):
		return -1
	if bool(UPGRADES[id]["one_time"]) and bool(upgrades[id]["owned"]):
		return -1
	var level: int = int(upgrades[id]["level"])
	return int(UPGRADES[id]["base_price"]) * int(pow(2, level))


func is_purchased(id: String) -> bool:
	return upgrades.has(id) and bool(upgrades[id]["owned"])


func purchase(id: String) -> bool:
	var price := get_price(id)
	if price < 0:
		return false
	if not spend_mana(price):
		return false
	var entry: Dictionary = upgrades[id]
	entry["level"] = int(entry["level"]) + 1
	if bool(UPGRADES[id]["one_time"]):
		entry["owned"] = true
	upgrades[id] = entry
	_apply_upgrade(id)
	upgrades_changed.emit()
	return true


func _apply_upgrade(id: String) -> void:
	match id:
		"damage_per_bullet":
			bullet_damage += BULLET_DAMAGE_STEP
		"health_increase":
			player_max_health += HEALTH_STEP
			player_health += HEALTH_STEP
			player_health_changed.emit(player_health, player_max_health)
		"life_line":
			lives += 1
		"gun_special", "beear_protection":
			pass


# --- Health ---------------------------------------------------------------

func set_player_health(value: float) -> void:
	player_health = clampf(value, 0.0, player_max_health)
	player_health_changed.emit(player_health, player_max_health)


func damage_player(amount: float) -> void:
	if _player_invincible or amount <= 0.0:
		return
	set_player_health(player_health - amount)
	if player_health <= 0.0:
		register_death()


func heal_player(amount: float) -> void:
	if amount <= 0.0:
		return
	set_player_health(player_health + amount)


func set_player_invincible(value: bool) -> void:
	_player_invincible = value


func is_player_invincible() -> bool:
	return _player_invincible


func register_death() -> void:
	death_count += 1
	if lives > 1:
		lives -= 1
		set_player_health(player_max_health)
		return
	player_died.emit()


func set_beear_health(value: float) -> void:
	beear_health = clampf(value, 0.0, beear_max_health)
	beear_health_changed.emit(beear_health, beear_max_health)


func damage_beear(amount: float) -> void:
	if amount <= 0.0:
		return
	set_beear_health(beear_health - amount)


# --- Save -----------------------------------------------------------------

func to_dict() -> Dictionary:
	return {
		"player_name": player_name,
		"current_chapter": current_chapter,
		"current_mission": current_mission,
		"player_max_health": player_max_health,
		"player_health": player_health,
		"beear_max_health": beear_max_health,
		"beear_health": beear_health,
		"bullet_damage": bullet_damage,
		"mana_coins": mana_coins,
		"lives": lives,
		"death_count": death_count,
		"bosses_defeated": bosses_defeated,
		"chapters_completed": chapters_completed,
		"upgrades": upgrades,
		"collected_coins": collected_coins,
		"session_active": session_active,
		"boss_fight_active": boss_fight_active,
		"play_time": play_time,
	}


func from_dict(data: Dictionary) -> void:
	player_name = str(data.get("player_name", "Player"))
	current_chapter = int(data.get("current_chapter", 1))
	current_mission = int(data.get("current_mission", 1))
	player_max_health = float(data.get("player_max_health", PLAYER_BASE_MAX_HEALTH))
	player_health = float(data.get("player_health", player_max_health))
	beear_max_health = float(data.get("beear_max_health", BEEAR_MAX_HEALTH))
	beear_health = float(data.get("beear_health", beear_max_health))
	bullet_damage = float(data.get("bullet_damage", PLAYER_BASE_BULLET_DAMAGE))
	mana_coins = int(data.get("mana_coins", 0))
	lives = int(data.get("lives", 1))
	death_count = int(data.get("death_count", 0))
	bosses_defeated = data.get("bosses_defeated", [])
	chapters_completed = data.get("chapters_completed", [])
	collected_coins = data.get("collected_coins", {})
	session_active = bool(data.get("session_active", false))
	boss_fight_active = bool(data.get("boss_fight_active", false))
	play_time = float(data.get("play_time", 0.0))
	_reset_upgrades()
	var saved_upgrades: Dictionary = data.get("upgrades", {})
	for id in saved_upgrades.keys():
		if upgrades.has(id):
			upgrades[id] = {
				"level": int(saved_upgrades[id].get("level", 0)),
				"owned": bool(saved_upgrades[id].get("owned", false)),
			}
	mana_changed.emit(mana_coins)
	player_health_changed.emit(player_health, player_max_health)
	beear_health_changed.emit(beear_health, beear_max_health)
	chapter_changed.emit(current_chapter)
	upgrades_changed.emit()
