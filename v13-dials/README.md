# Recovered HryFine V13 dials

This folder contains the 20 dial files recovered from `Watch_V6.zip`, plus the exact source inputs, restored `.dial` files, edge-cleaned `.dial` outputs, and a repeatable offline processor.

## Contents

- `source-bin/`: original app-cache `.bin` files as found in the uploaded watch backup.
- `original/`: those files restored to their decoded `.dial` form.
- `cleaned/`: outputs from the V13 dial cleaner.
- `dial.py`, `clean.py`: parser and edge-cleaning logic copied from the V13 handoff.
- `process_missing.py`: restores the app-cache encoding and cleans metadata-classified time layers only.
- `test_cleaned.py`: validates decoding, dimensions, and preservation of non-time layers.

## Re-run locally

From the repository root, with Python 3 and Pillow installed:

```sh
python3 v13-dials/process_missing.py
python3 v13-dials/test_cleaned.py
```

The processor intentionally cleans only layers that the handoff parser identifies as `time`; unclassified, date/week, and other metadata layers remain unchanged. If a time layer already contains transparency and cleaning would erase over 65% of its visible pixels, the original layer is preserved to avoid losing the numeral. The run details are in `cleaned/processing-report.json`. The full APK has not been rebuilt and these outputs have not been tested on a phone or watch.
