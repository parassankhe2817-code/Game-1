class_name ChapterData
## Chapter identity used by the dashboard, save system and chapter scenes.

const CHAPTERS := [
	{
		"id": 1,
		"key": "ch1",
		"name": "Dark World",
		"target_minutes": 5,
		"scene": "res://scenes/chapters/chapter_1.tscn",
	},
	{
		"id": 2,
		"key": "ch2",
		"name": "Lava World",
		"target_minutes": 7,
		"scene": "res://scenes/chapters/chapter_2.tscn",
	},
	{
		"id": 3,
		"key": "ch3",
		"name": "Heaven World",
		"target_minutes": 10,
		"scene": "res://scenes/chapters/chapter_3.tscn",
	},
	{
		"id": 4,
		"key": "ch4",
		"name": "Icedarkness World",
		"target_minutes": 15,
		"scene": "res://scenes/chapters/chapter_4.tscn",
	},
]


static func get_chapter(id: int) -> Dictionary:
	for chapter in CHAPTERS:
		if int(chapter["id"]) == id:
			return chapter
	return CHAPTERS[0]


static func scene_for(id: int) -> String:
	return String(get_chapter(id)["scene"])


static func name_for(id: int) -> String:
	return String(get_chapter(id)["name"])


static func key_for(id: int) -> String:
	return String(get_chapter(id)["key"])
