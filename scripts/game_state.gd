class_name GameState
extends RefCounted
## Keadaan permainan: Karma/Alignment, flag, hubungan, progres.
## Disimpan sebagai JSON ke user://save.json (lihat SAVE_PATH).
## Path bias diterapkan SEKALI saat pemain memilih alur (SCHEMA: Ortodoks
## +10 / Unortodoks 0 / Demonic -10) — bukan oleh data cerita.

const KARMA_MIN := -100
const KARMA_MAX := 100
const ALIGN_MIN := -100
const ALIGN_MAX := 100
const REL_MIN := -100
const REL_MAX := 100
const SAVE_PATH := "user://save.json"

const PATH_BIAS := {"ortodoks": 10, "unortodoks": 0, "demonic": -10}

var karma: int = 0
var align: int = 0
var flags: Dictionary = {}
var rel: Dictionary = {}
var path: String = ""
var current_file: String = ""
var current_scene: String = ""
var unlocked_endings: Array = []
var started: bool = false


func reset() -> void:
	karma = 0
	align = 0
	flags = {}
	rel = {}
	path = ""
	current_file = ""
	current_scene = ""
	unlocked_endings = []
	started = false


func apply_path_bias(p: String) -> void:
	path = p
	align = clampi(align + int(PATH_BIAS.get(p, 0)), ALIGN_MIN, ALIGN_MAX)


func apply_set(set_data: Dictionary) -> void:
	if set_data.is_empty():
		return
	if set_data.has("karma"):
		karma = clampi(karma + int(set_data["karma"]), KARMA_MIN, KARMA_MAX)
	if set_data.has("align"):
		align = clampi(align + int(set_data["align"]), ALIGN_MIN, ALIGN_MAX)
	if set_data.has("flags"):
		var f: Dictionary = set_data["flags"]
		for key in f:
			flags[key] = f[key]
	if set_data.has("rel"):
		var r: Dictionary = set_data["rel"]
		for key in r:
			var cur: int = int(rel.get(key, 0))
			rel[key] = clampi(cur + int(r[key]), REL_MIN, REL_MAX)


func check_requires(req: Dictionary) -> bool:
	if req.is_empty():
		return true
	if req.has("karma_min") and karma < int(req["karma_min"]):
		return false
	if req.has("karma_max") and karma > int(req["karma_max"]):
		return false
	if req.has("align_min") and align < int(req["align_min"]):
		return false
	if req.has("align_max") and align > int(req["align_max"]):
		return false
	if req.has("flags"):
		var f: Dictionary = req["flags"]
		for key in f:
			if not flags.has(key) or flags[key] != f[key]:
				return false
	if req.has("rel"):
		var r: Dictionary = req["rel"]
		for key in r:
			if int(rel.get(key, 0)) < int(r[key]):
				return false
	return true


func record_ending(p: String, ending_id: String, title: String) -> void:
	for e in unlocked_endings:
		if e["path"] == p and e["id"] == ending_id:
			return
	unlocked_endings.append({"path": p, "id": ending_id, "title": title})


func is_ending_unlocked(p: String, ending_id: String) -> bool:
	for e in unlocked_endings:
		if e["path"] == p and e["id"] == ending_id:
			return true
	return false


func to_dict() -> Dictionary:
	return {
		"version": 1,
		"karma": karma,
		"align": align,
		"flags": flags,
		"rel": rel,
		"path": path,
		"current_file": current_file,
		"current_scene": current_scene,
		"unlocked_endings": unlocked_endings,
		"started": started,
	}


func from_dict(d: Dictionary) -> void:
	reset()
	karma = clampi(int(d.get("karma", 0)), KARMA_MIN, KARMA_MAX)
	align = clampi(int(d.get("align", 0)), ALIGN_MIN, ALIGN_MAX)
	flags = d.get("flags", {})
	rel = d.get("rel", {})
	path = str(d.get("path", ""))
	current_file = str(d.get("current_file", ""))
	current_scene = str(d.get("current_scene", ""))
	unlocked_endings = d.get("unlocked_endings", [])
	started = bool(d.get("started", false))


func save() -> bool:
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file == null:
		return false
	file.store_string(JSON.stringify(to_dict()))
	file.close()
	return true


static func save_exists() -> bool:
	return FileAccess.file_exists(SAVE_PATH)


static func load_saved() -> GameState:
	if not FileAccess.file_exists(SAVE_PATH):
		return null
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file == null:
		return null
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	file.close()
	if parsed == null or typeof(parsed) != TYPE_DICTIONARY:
		return null
	var state := GameState.new()
	state.from_dict(parsed)
	return state
