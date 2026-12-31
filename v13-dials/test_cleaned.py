"""Structural and preservation checks for the recovered and cleaned dial set."""
from __future__ import annotations

import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent
CODES = "8D9E 8DA2 9231 9232 929C 929D 929F 92BC 92BD 92BE 92DB 92E9 92EE 92EF 92F0 92F1 9309 9432 943C 9448".split()
sys.path.insert(0, str(ROOT))
import clean


def segment(data, base, entry):
    start = base + entry.off
    end = start + entry.nt + entry.sz
    assert 0 <= start <= end <= len(data), f"entry {entry.i} points outside the dial data"
    return data[start:end]


def check_pixels(data, base, entry):
    """Strictly bounds-check the handoff RLE decoder and return its pixels."""
    assert entry.type == 10
    pos = base + entry.off
    end = pos + entry.nt + entry.sz
    assert pos >= base and end <= len(data), f"entry {entry.i} payload is out of bounds"
    assert entry.nt % 2 == 0
    table = [data[pos + 2 * k] << 8 | data[pos + 2 * k + 1] for k in range(entry.nt // 2)]
    pos += entry.nt
    pixels = []
    expected = entry.w * entry.h
    while pos < end and len(pixels) < expected:
        command = data[pos]
        pos += 1
        if command < 64:
            count = command
            assert pos + count * 2 <= end, f"entry {entry.i} literal run crosses payload"
            for _ in range(count):
                pixels.append(data[pos] << 8 | data[pos + 1])
                pos += 2
        elif command < 128:
            index = (command >> 4) & 3
            assert index < len(table), f"entry {entry.i} table index is out of bounds"
            pixels.extend([table[index]] * (command & 15))
        elif command < 192:
            assert pos + 2 <= end, f"entry {entry.i} RLE color crosses payload"
            value = data[pos] << 8 | data[pos + 1]
            pos += 2
            pixels.extend([value] * (command & 63))
        else:
            index = command & 63
            assert index < len(table) and pos < end, f"entry {entry.i} table run is out of bounds"
            pixels.extend([table[index]] * data[pos])
            pos += 1
    assert len(pixels) >= expected, f"entry {entry.i} decoded {len(pixels)} of {expected} pixels"
    return pixels[:expected]


def main() -> int:
    total_changed = 0
    total_preserved = 0
    report = json.loads((ROOT / "cleaned" / "processing-report.json").read_text(encoding="utf-8"))
    assert set(report["dials"]) == set(CODES), "processing report does not cover all 20 dials"
    for code in CODES:
        source_bin = (ROOT / "source-bin" / f"{code}.bin")
        original = (ROOT / "original" / f"{code}.dial").read_bytes()
        cleaned = (ROOT / "cleaned" / f"{code}.dial").read_bytes()
        import process_missing
        assert process_missing.decode_cached_bin(source_bin) == original, f"{code}: source .bin does not restore to original .dial"
        hdr_a, count_a, base_a, entries_a = clean.parse(original)
        hdr_b, count_b, base_b, entries_b = clean.parse(cleaned)
        assert (hdr_a, count_a) == (hdr_b, count_b), f"{code}: header or entry count changed"
        assert len(entries_a) == len(entries_b) == count_a

        selected = set()
        for role, _positions, _size, ids in clean.roles_of(original, hdr_a, entries_a):
            if role == "time":
                selected.update(ids)
        assert selected, f"{code}: no time layers were detected"
        item_report = report["dials"][code]
        fallback = set(item_report["safeguard_preserved_layers"])
        assert fallback <= selected, f"{code}: safeguard names a non-time layer"
        assert set(item_report["selected_time_layers"]) == selected

        changed = 0
        for before, after in zip(entries_a, entries_b):
            assert (before.type, before.w, before.h) == (after.type, after.w, after.h), f"{code}: entry {before.i} shape changed"
            if before.type == 10:
                before_pixels = check_pixels(original, base_a, before)
                after_pixels = check_pixels(cleaned, base_b, after)
                if before.i in selected:
                    if before_pixels != after_pixels:
                        changed += 1
                    if before.i in fallback:
                        assert segment(original, base_a, before) == segment(cleaned, base_b, after), f"{code}: safeguard did not preserve layer {before.i} exactly"
                else:
                    assert segment(original, base_a, before) == segment(cleaned, base_b, after), f"{code}: non-time entry {before.i} changed"
                    total_preserved += 1
            else:
                assert segment(original, base_a, before) == segment(cleaned, base_b, after), f"{code}: non-image entry {before.i} changed"
        actual_changed = {
            i for i in selected
            if check_pixels(original, base_a, entries_a[i]) != check_pixels(cleaned, base_b, entries_b[i])
        }
        assert actual_changed == set(item_report["changed_time_layers"]), f"{code}: report does not match changed layers"
        assert not (fallback & actual_changed), f"{code}: a safeguarded layer changed"
        total_changed += changed
        print(f"PASS {code}: {len(entries_a)} entries, {len(selected)} time layers, {changed} changed, {len(fallback)} kept original by safeguard")

    print(f"\nPASS {len(CODES)}/{len(CODES)} dials; {total_changed} time-layer images changed; {total_preserved} non-time image payloads preserved.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
