# AGENTS.md — READ `HANDOFF.md` FIRST

`HANDOFF.md` (repository root) is the single source of truth for this project: state, device facts, build pipeline, dial format, pending work, release steps.

## Hard rules

1. **Read `HANDOFF.md` fully before doing anything.**
2. **MD completion is compulsory.** Update `HANDOFF.md` (top state block + Done / Pending / Blockers / Next step) and commit it **before** your credits/time run low. Do not code until the last credit — reserve the end of every session for the handoff. Lovable ran out of credits without writing it; do not repeat that.
3. **Do not burn credits reading files.** Do not read old chat transcripts/PDFs or the whole `HryFine_V13_handoff.md` (69 KB archive) — search it. Antigravity burned 94% of a week of credits just reading files.
4. Current build: **v13**; next: **v14**. Same signing key always: `context/yugg.keystore`, alias `yugg`, password in `HANDOFF.md`.
5. Every new APK: publish it as a **GitHub Release** (tag `vN`, APK asset) — see `HANDOFF.md` section 12 — and give Yugg a TEST checklist.
6. Never claim something works without a real phone/watch test. Give the user the APK and say what is unverified.
7. Never break working v11/v12/v13 features. Keep dial edits byte-safe and verify with an independent decoder.
8. The app source is not in this repo; 20 recovered cleaned dials are in `v13-dials/`, inputs in `context/`.
9. Keep `v13-dials/` scripts/outputs together so the dial workflow stays reproducible.
