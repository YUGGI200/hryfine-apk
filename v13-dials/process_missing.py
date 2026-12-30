"""Decode and edge-clean the 20 recovered HryFine V13 dials offline."""
from __future__ import annotations

import argparse
import base64
import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent
CODES = "8D9E 8DA2 9231 9232 929C 929D 929F 92BC 92BD 92BE 92DB 92E9 92EE 92EF 92F0 92F1 9309 9432 943C 9448".split()
TOKEN_MAP = {
    "3465748881144c0aa87f2b29ebcc062a": "/",
    "f931925298ab81dd2dc49020c0638abd": "+",
    "37396d183c313388a60897f5aeeff110": "=",
}


def decode_cached_bin(path: pathlib.Path) -> bytes:
    text = path.read_text(encoding="ascii")
    for token, char in TOKEN_MAP.items():
        text = text.replace(token, char)
    return base64.b64decode(text, validate=True)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source-dir", type=pathlib.Path, default=ROOT / "source-bin", help="Folder containing the original app-cache .bin files")
    parser.add_argument("--original-dir", type=pathlib.Path, default=ROOT / "original", help="Folder for restored original .dial files")
    parser.add_argument("--output-dir", type=pathlib.Path, default=ROOT / "cleaned", help="Folder for edge-cleaned .dial files")
    args = parser.parse_args()

    source_dir = args.source_dir.resolve()
    original_dir = args.original_dir.resolve()
    output_dir = args.output_dir.resolve()
    original_dir.mkdir(parents=True, exist_ok=True)
    output_dir.mkdir(parents=True, exist_ok=True)

    sys.path.insert(0, str(ROOT))
    import clean

    clean.SRC = str(original_dir) + "/"
    clean.OUT = str(output_dir) + "/"
    clean.ALL = []
    clean.ROLE = {code: {"time"} for code in CODES}

    failures = []
    report = {
        "source_archive": "Watch_V6.zip",
        "cleaning_scope": "Only metadata-classified time layers are cleaned; all other layers are retained.",
        "safeguard": "If an input time layer already contains transparent pixels and cleaning would retain under 35% of its visible pixels, keep that original layer unchanged.",
        "dials": {},
    }
    for code in CODES:
        source = source_dir / f"{code}.bin"
        if not source.is_file():
            failures.append(f"{code}: missing source {source}")
            continue
        try:
            restored = decode_cached_bin(source)
            original_path = original_dir / f"{code}.dial"
            cleaned_path = output_dir / f"{code}.dial"
            original_path.write_bytes(restored)

            hdr, count, base, entries = clean.parse(restored)
            selected = {
                entry_id
                for role, _positions, _size, ids in clean.roles_of(restored, hdr, entries)
                if role == "time"
                for entry_id in ids
            }
            new, _stats, _before_size, _initial_size = clean.process(code)
            initial = cleaned_path.read_bytes()
            _hdr2, _count2, clean_base, clean_entries = clean.parse(initial)

            fallback = []
            for entry_id in sorted(selected):
                before_pixels = clean.decode(restored, base, entries[entry_id])
                after_pixels = clean.decode(initial, clean_base, clean_entries[entry_id])
                before_ink = sum(pixel != 0 for pixel in before_pixels)
                after_ink = sum(pixel != 0 for pixel in after_pixels)
                already_transparent = any(pixel == 0 for pixel in before_pixels)
                if already_transparent and before_ink and after_ink < before_ink * 0.35:
                    fallback.append(entry_id)
                    new.pop(entry_id, None)

            if fallback:
                cleaned = clean.rebuild(restored, new)
                cleaned_path.write_bytes(cleaned)
            else:
                cleaned = initial

            _h3, _c3, final_base, final_entries = clean.parse(cleaned)
            changed_layers = []
            for entry_id in sorted(selected):
                before_pixels = clean.decode(restored, base, entries[entry_id])
                after_pixels = clean.decode(cleaned, final_base, final_entries[entry_id])
                if before_pixels != after_pixels:
                    changed_layers.append(entry_id)
            report["dials"][code] = {
                "source_bin_bytes": source.stat().st_size,
                "original_dial_bytes": len(restored),
                "cleaned_dial_bytes": len(cleaned),
                "selected_time_layers": sorted(selected),
                "changed_time_layers": changed_layers,
                "safeguard_preserved_layers": fallback,
            }
            print(f"{code}: decoded={len(restored)} B cleaned={len(cleaned)} B time_layers={len(selected)} changed={len(changed_layers)} preserved_by_safeguard={len(fallback)}")
        except Exception as exc:
            failures.append(f"{code}: {type(exc).__name__}: {exc}")

    if failures:
        print("\nFailures:")
        print("\n".join(f"- {item}" for item in failures))
        return 1
    (output_dir / "processing-report.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(f"\nProcessed {len(CODES)} dials using only metadata-classified time layers; all other layers were preserved.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
