# Recovered dial validation

Processed on 30 December 2026 from the user-provided `Watch_V6.zip`.

## Results

- Recovered and restored all 20 requested app-cache `.bin` files into original `.dial` files.
- Produced 20 cleaned `.dial` files. The cleaner changed 194 metadata-classified time-layer images.
- The safety fallback preserved 55 already-transparent time layers where the cleaner would retain under 35% of their visible pixels.
- Non-time image payloads are byte-for-byte unchanged; the automated integrity test checked 211 such payloads.
- Strict entry bounds, table indices, dimensions, and pixel counts passed for every image entry in every original and cleaned dial.
- Contact sheets of all 20 backgrounds and their time glyphs were rendered and visually inspected after the safeguard was applied.

## Scope and limitations

- Only groups the handoff parser identifies as `time` were considered for cleaning. Date/week and other metadata layers were preserved, not reclassified.
- `8D9E` and `8DA2` time layers were kept entirely as provided because the generic cleaner would erase their visible numerals.
- The dials have not been integrated into an APK, and the APK has not been rebuilt or tested on a phone/watch.

## Reproduce

From the repository root, with Python 3 and Pillow installed:

```sh
python3 v13-dials/process_missing.py
python3 v13-dials/test_cleaned.py
```

The detailed per-dial byte sizes and layer decisions are in `cleaned/processing-report.json`.
