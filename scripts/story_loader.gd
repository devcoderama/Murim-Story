class_name StoryLoader
extends RefCounted
## Memuat + memvalidasi data cerita (JSON) sesuai SCHEMA.md.
## - Cerita TIDAK pernah di-hardcode: semua dibaca dari folder story.
## - Manifest aset bersifat OPSIONAL saat jalan: bila file manifest belum
##   ada (AI3 belum menyerahkan aset), loader hanya memberi warning dan
##   engine tetap jalan dengan latar/potret fallback. Bila manifest ADA,
##   semua id bg/portrait WAJIB terdaftar di sana (validasi ketat).
## - Validasi meniru tools/check_story.py (keduanya mengikuti SCHEMA §6).

const PATHS := ["shared", "ortodoks", "unortodoks", "demonic"]
const FLAG_REGISTRY := [
	"pegang_tangan", "dendam", "bersumpah", "pedang_patah",
	"selamatkan_desa", "khianati_teman", "ampuni_musuh",
	"terima_ilmu_iblis", "tolak_kultus", "bukti_dalang",
	"sumpah_aliansi", "hutang_budi",
]
const REL_NPCS := [
	"lian", "feng", "pemimpin_aliansi", "tuan_rubah", "mei", "dao",
	"xue", "mo", "tetua_kultus", "guru",
]
const SET_KEYS := ["karma", "align", "flags", "rel"]
const REQUIRES_KEYS := [
	"karma_min", "karma_max", "align_min", "align_max", "flags", "rel",
]
const FALLBACK_ENDINGS := {
	"ortodoks": "gugur",
	"unortodoks": "dikhianati",
	"demonic": "hancur",
}

var chapters: Dictionary = {}
var manifest: Dictionary = {}
var manifest_loaded: bool = false
var errors: Array = []
var warnings: Array = []


func load_all(story_dir: String, manifest_path: String) -> bool:
	chapters = {}
	manifest = {}
	manifest_loaded = false
	errors = []
	warnings = []

	# Manifest (opsional).
	if FileAccess.file_exists(manifest_path):
		var mfile := FileAccess.open(manifest_path, FileAccess.READ)
		var parsed: Variant = JSON.parse_string(mfile.get_as_text())
		mfile.close()
		if parsed == null or typeof(parsed) != TYPE_DICTIONARY:
			errors.append("manifest: JSON tidak valid (%s)" % manifest_path)
		else:
			manifest = parsed
			manifest_loaded = true
	else:
		warnings.append("manifest tidak ada (%s) — aset dilewati, pakai fallback" % manifest_path)

	# Folder cerita (belum ada = belum ada konten AI2: warning, bukan error).
	if not DirAccess.dir_exists_absolute(story_dir):
		warnings.append("folder cerita tidak ada: %s (belum ada konten AI2)" % story_dir)
		return errors.is_empty()
	var files: PackedStringArray = DirAccess.get_files_at(story_dir)
	var json_files: Array = []
	for f in files:
		if f.ends_with(".json"):
			json_files.append(f)
	json_files.sort()
	if json_files.is_empty():
		warnings.append("folder cerita kosong: %s (belum ada konten AI2)" % story_dir)
	for f in json_files:
		var file_id: String = f.get_basename()
		var full_path: String = story_dir.path_join(f)
		var cfile := FileAccess.open(full_path, FileAccess.READ)
		if cfile == null:
			errors.append("%s: tidak bisa dibaca" % f)
			continue
		var parsed: Variant = JSON.parse_string(cfile.get_as_text())
		cfile.close()
		if parsed == null or typeof(parsed) != TYPE_DICTIONARY:
			errors.append("%s: JSON tidak valid" % f)
			continue
		chapters[file_id] = parsed
		if str(parsed.get("id", "")) != file_id:
			errors.append("%s: id file '%s' != nama file '%s'" % [f, str(parsed.get("id", "")), file_id])
	_validate()
	return errors.is_empty()


func get_chapter(file_id: String) -> Dictionary:
	return chapters.get(file_id, {})


func get_scene(file_id: String, scene_id: String) -> Dictionary:
	var ch: Dictionary = chapters.get(file_id, {})
	if ch.is_empty():
		return {}
	for s in ch.get("scenes", []):
		if str(s.get("id", "")) == scene_id:
			return s
	return {}


func first_scene_id(file_id: String) -> String:
	var ch: Dictionary = chapters.get(file_id, {})
	var scenes: Array = ch.get("scenes", [])
	if scenes.is_empty():
		return ""
	return str(scenes[0].get("id", ""))


func resolve_next(current_file: String, next_target: String) -> Array:
	# Kembali [file_id, scene_id]. "s1" = file sama; "file:s1" = lintas file.
	if ":" in next_target:
		var parts: PackedStringArray = next_target.split(":", false, 1)
		return [parts[0], parts[1]]
	return [current_file, next_target]


func find_ending_scene(file_id: String, ending_id: String) -> Dictionary:
	var ch: Dictionary = chapters.get(file_id, {})
	for s in ch.get("scenes", []):
		var e: Dictionary = s.get("ending", {})
		if not e.is_empty() and str(e.get("id", "")) == ending_id:
			return s
	return {}


func get_fallback_ending_id(path: String) -> String:
	return str(FALLBACK_ENDINGS.get(path, ""))


func _manifest_has(section: String, asset_id: String) -> bool:
	var sec: Dictionary = manifest.get(section, {})
	return sec.has(asset_id)


func _validate() -> void:
	for file_id in chapters:
		var ch: Dictionary = chapters[file_id]
		var label: String = "bab %s" % file_id
		if str(ch.get("title", "")).is_empty():
			errors.append("%s: title kosong" % label)
		if not PATHS.has(str(ch.get("path", ""))):
			errors.append("%s: path '%s' tidak dikenal" % [label, str(ch.get("path", ""))])
		if int(ch.get("chapter", -1)) < 0:
			errors.append("%s: chapter harus >= 0" % label)
		var scenes: Array = ch.get("scenes", [])
		if scenes.is_empty():
			errors.append("%s: scenes kosong" % label)
			continue
		var seen_ids: Dictionary = {}
		for s in scenes:
			_validate_scene(file_id, s, seen_ids)
		# Target next harus ada (dicek setelah semua file dimuat).
		for s in scenes:
			_check_next_targets(file_id, s)


func _validate_scene(file_id: String, s: Dictionary, seen_ids: Dictionary) -> void:
	var sid: String = str(s.get("id", ""))
	var label: String = "%s:%s" % [file_id, sid]
	if sid.is_empty():
		errors.append("%s: id scene kosong" % file_id)
		return
	if seen_ids.has(sid):
		errors.append("%s: id scene duplikat" % label)
	seen_ids[sid] = true
	if str(s.get("speaker", "")).is_empty():
		errors.append("%s: speaker kosong" % label)
	if str(s.get("text", "")).is_empty():
		errors.append("%s: text kosong" % label)
	var has_choices: bool = s.has("choices")
	var has_ending: bool = s.has("ending")
	var has_next: bool = s.has("next") and not str(s.get("next", "")).is_empty()
	if not has_choices and not has_ending and not has_next:
		errors.append("%s: butuh next (tidak ada choices/ending)" % label)
	if has_choices:
		var choices: Array = s["choices"]
		if choices.size() < 2 or choices.size() > 4:
			errors.append("%s: choices harus 2-4 (ada %d)" % [label, choices.size()])
		for c in choices:
			if str(c.get("text", "")).is_empty() or str(c.get("next", "")).is_empty():
				errors.append("%s: pilihan butuh text + next" % label)
			_check_set_requires(label, c.get("set", {}), true)
			_check_set_requires(label, c.get("requires", {}), false)
	_check_set_requires(label, s.get("set", {}), true)
	_check_set_requires(label, s.get("requires", {}), false)
	if manifest_loaded:
		var bg: String = str(s.get("bg", ""))
		if not bg.is_empty() and not _manifest_has("backgrounds", bg):
			errors.append("%s: bg '%s' tidak ada di manifest" % [label, bg])
		var portrait: String = str(s.get("portrait", ""))
		if not portrait.is_empty() and not _manifest_has("portraits", portrait):
			errors.append("%s: portrait '%s' tidak ada di manifest" % [label, portrait])
	if has_ending:
		var e: Dictionary = s["ending"]
		for key in ["path", "id", "title"]:
			if str(e.get(key, "")).is_empty():
				errors.append("%s: ending butuh %s" % [label, key])
		_check_set_requires(label, e.get("requires", {}), false)


func _check_set_requires(label: String, data: Dictionary, is_set: bool) -> void:
	if data.is_empty():
		return
	var allowed: Array = SET_KEYS if is_set else REQUIRES_KEYS
	for key in data:
		if not allowed.has(key):
			errors.append("%s: kunci '%s' tidak diizinkan (%s)" % [label, key, "set" if is_set else "requires"])
	if data.has("flags"):
		var f: Dictionary = data["flags"]
		for key in f:
			if not FLAG_REGISTRY.has(key):
				errors.append("%s: flag '%s' tidak ada di registry" % [label, key])
	if data.has("rel"):
		var r: Dictionary = data["rel"]
		for key in r:
			if not REL_NPCS.has(key):
				errors.append("%s: npc rel '%s' tidak dikenal" % [label, key])


func _check_next_targets(file_id: String, s: Dictionary) -> void:
	var targets: Array = []
	if s.has("next") and not str(s.get("next", "")).is_empty():
		targets.append(str(s["next"]))
	if s.has("choices"):
		for c in s["choices"]:
			targets.append(str(c.get("next", "")))
	for t in targets:
		if t.is_empty():
			continue
		var resolved: Array = resolve_next(file_id, t)
		if get_scene(resolved[0], resolved[1]).is_empty():
			errors.append("%s: target next '%s' tidak ada" % [file_id, t])
