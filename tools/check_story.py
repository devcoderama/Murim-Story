#!/usr/bin/env python3
"""Validator data cerita Murim Pixel Story (SCHEMA.md §6) — lead/AI1.

Pakai: python3 tools/check_story.py [folder_cerita] [--manifest path]
- folder_cerita default: assets/story
- --manifest: path ke assets/manifest.json (opsional). Bila manifest
  tidak ada/tidak diberikan, cek bg/portrait dilewati (warning).
Keluar 1 bila ada error, 0 bila bersih.
"""
import json
import sys
from pathlib import Path

PATHS = {"shared", "ortodoks", "unortodoks", "demonic"}
FLAG_REGISTRY = {
    "pegang_tangan", "dendam", "bersumpah", "pedang_patah",
    "selamatkan_desa", "khianati_teman", "ampuni_musuh",
    "terima_ilmu_iblis", "tolak_kultus", "bukti_dalang",
    "sumpah_aliansi", "hutang_budi",
}
REL_NPCS = {
    "lian", "feng", "pemimpin_aliansi", "tuan_rubah", "mei", "dao",
    "xue", "mo", "tetua_kultus", "guru",
    # Tokoh baru Fase 2 (AI2, docs/02-characters.md) — ditambah Lead 2 Des.
    "tetua_wu", "kapten_wei", "tuan_qian", "lao_chen", "bai_gu", "a_zhu",
}
SET_KEYS = {"karma", "align", "flags", "rel"}
REQUIRES_KEYS = {"karma_min", "karma_max", "align_min", "align_max", "flags", "rel"}

errors: list[str] = []
warnings: list[str] = []


def err(msg: str) -> None:
    errors.append(msg)


def warn(msg: str) -> None:
    warnings.append(msg)


def check_set_requires(label: str, data, is_set: bool) -> None:
    if not isinstance(data, dict):
        err(f"{label}: set/requires harus object")
        return
    allowed = SET_KEYS if is_set else REQUIRES_KEYS
    kind = "set" if is_set else "requires"
    for key in data:
        if key not in allowed:
            err(f"{label}: kunci '{key}' tidak diizinkan ({kind})")
    flags = data.get("flags", {})
    if isinstance(flags, dict):
        for key in flags:
            if key not in FLAG_REGISTRY:
                err(f"{label}: flag '{key}' tidak ada di registry")
    rel = data.get("rel", {})
    if isinstance(rel, dict):
        for key in rel:
            if key not in REL_NPCS:
                err(f"{label}: npc rel '{key}' tidak dikenal")


def resolve_next(cur_file: str, target: str) -> tuple[str, str]:
    if ":" in target:
        f, s = target.split(":", 1)
        return f, s
    return cur_file, target


def main() -> int:
    args = sys.argv[1:]
    story_dir = Path(args[0]) if args and not args[0].startswith("--") else Path("assets/story")
    manifest_path = None
    if "--manifest" in args:
        manifest_path = Path(args[args.index("--manifest") + 1])

    manifest: dict = {}
    manifest_loaded = False
    if manifest_path is not None and manifest_path.exists():
        try:
            manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
            manifest_loaded = True
        except Exception as exc:
            err(f"manifest: JSON tidak valid ({exc})")
    elif manifest_path is not None:
        warn(f"manifest tidak ada ({manifest_path}) — cek bg/portrait dilewati")
    else:
        warn("manifest tidak diberikan — cek bg/portrait dilewati")

    if not story_dir.is_dir():
        err(f"folder cerita tidak ada: {story_dir}")
        print_results()
        return 1
    files = sorted(story_dir.glob("*.json"))
    if not files:
        warn(f"folder cerita kosong: {story_dir} (belum ada konten AI2)")
    chapters: dict[str, dict] = {}
    for fp in files:
        file_id = fp.stem
        try:
            data = json.loads(fp.read_text(encoding="utf-8"))
        except Exception as exc:
            err(f"{fp.name}: JSON tidak valid ({exc})")
            continue
        if not isinstance(data, dict):
            err(f"{fp.name}: top-level harus object")
            continue
        chapters[file_id] = data
        if data.get("id") != file_id:
            err(f"{fp.name}: id file '{data.get('id')}' != nama file '{file_id}'")

    for file_id, ch in chapters.items():
        label = f"bab {file_id}"
        if not ch.get("title"):
            err(f"{label}: title kosong")
        if ch.get("path") not in PATHS:
            err(f"{label}: path '{ch.get('path')}' tidak dikenal")
        if not isinstance(ch.get("chapter"), int) or ch.get("chapter", -1) < 0:
            err(f"{label}: chapter harus int >= 0")
        scenes = ch.get("scenes", [])
        if not isinstance(scenes, list) or not scenes:
            err(f"{label}: scenes kosong")
            continue
        seen: set[str] = set()
        for s in scenes:
            sid = str(s.get("id", ""))
            slabel = f"{file_id}:{sid}"
            if not sid:
                err(f"{file_id}: id scene kosong")
                continue
            if sid in seen:
                err(f"{slabel}: id scene duplikat")
            seen.add(sid)
            if not s.get("speaker"):
                err(f"{slabel}: speaker kosong")
            if not s.get("text"):
                err(f"{slabel}: text kosong")
            has_choices = "choices" in s
            has_ending = "ending" in s
            has_next = bool(s.get("next"))
            if not has_choices and not has_ending and not has_next:
                err(f"{slabel}: butuh next (tidak ada choices/ending)")
            if has_choices:
                choices = s["choices"]
                if not isinstance(choices, list) or not (2 <= len(choices) <= 4):
                    err(f"{slabel}: choices harus 2-4")
                else:
                    for c in choices:
                        if not c.get("text") or not c.get("next"):
                            err(f"{slabel}: pilihan butuh text + next")
                        check_set_requires(slabel, c.get("set", {}), True)
                        check_set_requires(slabel, c.get("requires", {}), False)
            check_set_requires(slabel, s.get("set", {}), True)
            check_set_requires(slabel, s.get("requires", {}), False)
            if manifest_loaded:
                bg = s.get("bg", "")
                if bg and bg not in manifest.get("backgrounds", {}):
                    err(f"{slabel}: bg '{bg}' tidak ada di manifest")
                portrait = s.get("portrait", "")
                if portrait and portrait not in manifest.get("portraits", {}):
                    err(f"{slabel}: portrait '{portrait}' tidak ada di manifest")
            if has_ending:
                e = s["ending"]
                for key in ("path", "id", "title"):
                    if not e.get(key):
                        err(f"{slabel}: ending butuh {key}")
                # priority (SCHEMA §4): 1 terbaik, 2 tengah, 3 fallback.
                pr = e.get("priority")
                if not isinstance(pr, int) or isinstance(pr, bool) or pr < 1 or pr > 3:
                    err(f"{slabel}: ending butuh priority 1-3 (1 terbaik, 2 tengah, 3 fallback)")
                check_set_requires(slabel, e.get("requires", {}), False)
        # Target next harus ada.
        for s in scenes:
            targets = []
            if s.get("next"):
                targets.append(str(s["next"]))
            for c in s.get("choices", []) or []:
                if c.get("next"):
                    targets.append(str(c["next"]))
            for t in targets:
                f, sc = resolve_next(file_id, t)
                target_ch = chapters.get(f, {})
                ids = {str(x.get("id")) for x in target_ch.get("scenes", [])}
                if sc not in ids:
                    err(f"{file_id}: target next '{t}' tidak ada")

    print_results()
    return 1 if errors else 0


def print_results() -> None:
    for w in warnings:
        print(f"WARN: {w}")
    for e in errors:
        print(f"ERROR: {e}")
    print(f"{len(errors)} error, {len(warnings)} warning")


if __name__ == "__main__":
    raise SystemExit(main())
