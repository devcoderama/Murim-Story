class_name AssetResolver
extends RefCounted
## Mengubah id aset (dari manifest) menjadi Texture2D.
## Bila manifest belum ada atau file aset hilang, kembalikan null —
## UI memakai fallback (warna/panel) dan game TIDAK crash.

var manifest: Dictionary = {}
var _cache: Dictionary = {}


func setup(manifest_dict: Dictionary) -> void:
	manifest = manifest_dict
	_cache = {}


func resolve_bg(bg_id: String) -> Texture2D:
	if bg_id.is_empty():
		return null
	return _resolve("backgrounds", bg_id)


func resolve_portrait(portrait_id: String) -> Texture2D:
	if portrait_id.is_empty():
		return null
	return _resolve("portraits", portrait_id)


func resolve_ui(ui_id: String) -> Texture2D:
	if ui_id.is_empty():
		return null
	return _resolve("ui", ui_id)


func _resolve(section: String, asset_id: String) -> Texture2D:
	if _cache.has(asset_id):
		return _cache[asset_id]
	var sec: Dictionary = manifest.get(section, {})
	var rel_path: String = str(sec.get(asset_id, ""))
	if rel_path.is_empty():
		_cache[asset_id] = null
		return null
	var full_path: String = "res://assets/".path_join(rel_path)
	if not ResourceLoader.exists(full_path):
		_cache[asset_id] = null
		return null
	var tex: Texture2D = ResourceLoader.load(full_path) as Texture2D
	_cache[asset_id] = tex
	return tex
