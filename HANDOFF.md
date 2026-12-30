# HryFine APK — Universal Handoff (all AI agents)

**Last updated:** 31 Dec 2026
**Current build:** v14 — `HryFine_YUGGWRLD_v14.apk` (built + signed, sha256 `4333430b…`; GitHub Release `v14` tag exists, **APK asset NOT attached yet**)
**Next build:** v15 (only after v14 is attached and device-tested)
**Tested on a real phone/watch?** v13 was tested by Yugg (Section 4). v14 has NOT been installed or tested.
**Active task:** Attach `HryFine_YUGGWRLD_v14.apk` to GitHub Release `v14`, then Yugg tests it.
**Next step:** Upload the APK to Google Drive, then attach it to release `v14` with Section 12 (direct upload). Give Yugg the test checklist.

> **READ THIS FILE FIRST — it is the single source of truth.** Every agent MUST update it before finishing / before credits run low (Section 0).

---

## Latest checkpoint — 31 Dec 2026 (v14 built + signed; release tag live; APK asset pending)

**Done**
- Installed local tools under `tools/`: JDK 8/17, apktool 2.9.3, Android build-tools r30.0.3 (dx, zipalign, apksigner), `android-23.jar`, `DexTool` (dis/asm via apktool shaded smali).
- Decoded the v13 release APK, disassembled `classes7.dex`, fixed P0-A and P0-B in `YuggV12.java` / `YuggHome.java` (sources in `src/v14/`, build notes in `src/v14/BUILD_v14.md`), recompiled, spliced smali (160 classes; `YuggPickActivity` unchanged), reassembled `classes7.dex`.
- **Face rule confirmed by Yugg:** there are 3 faces — DIY, Digital (styles panel) and Analog. **DIY and Digital are ONE space** (digital). **Analog is separate entirely.**
- **Second v14 build (final):** rebuilding `YuggV12` from source had dropped four v13 smali hook calls. Restored in Java: `markActive()` -> `YuggHome.analogSent(wall)`, `markActiveSaved()` -> `YuggHome.analogSentSaved(wall)`, `persistStyle()` and `persistStaged()` -> `YuggHome.sentStyle()`. Rebuilt, re-signed. All refs between `com.yugg.backup` classes resolve (0 missing).
- **Signing key:** old `context/yugg.keystore` does NOT open with `Yugg!1256`. New keystore from Drive (`LOVABLE/HryFine/Keystore Updated/yuggwrldkeystore.p12`) opens with `Yugg!1256`, alias `yuggwrldkeystore`, certificate SHA-256 `d04645964dff26ac2abce3e8a81a1619cce26d82622e1a68a8f0f2c346c67959` — **same key/cert as v13**. Copied to `context/yuggwrldkeystore.p12`.
- **v14 APK (final):** `HryFine_YUGGWRLD_v14.apk`, 100,924,209 bytes, sha256 `4333430ba59b278bd27dee523c8feb337bce9b9a2e6940aafa70a92e4f0bc370`; `classes7.dex` 151,652 bytes, sha256 `805da4cc73a75dc50f9af0923d735caca941986c42690526c6a193dce04b9a4c`. `apksigner verify` OK (v2+v3), signer cert matches v13, `zipalign -c -p 4` OK, `unzip -t` no errors.
- GitHub Release `v14` created (tag `v14`, notes = `release/notes-v14.md`): https://github.com/YUGGI200/hryfine-apk/releases/tag/v14
- Committed: `release/notes-v14.md`, `src/v14/*` (sources, `BUILD_v14.md`, `FIX_2026-12-31.md`), `context/yuggwrldkeystore.p12`, `context/README.md`, this file.

**Pending**
- Attach `HryFine_YUGGWRLD_v14.apk` (sha256 `4333430b…`) to release `v14`. The upload tool only accepts files stored by this chat/project; local workspace paths get HTTP 403. The APK is in this chat's `files/` folder and at `build/apk/HryFine_YUGGWRLD_v14.apk`. Workaround that worked for v13: Yugg uploads the APK to Google Drive, then `GOOGLEDRIVE_FIND_FILE` → `GOOGLEDRIVE_DOWNLOAD_FILE` → `s3url` path as `s3key` in `GITHUB_UPLOAD_RELEASE_ASSET`.
- Yugg installs v14 over v13 and tests the checklist in `release/notes-v14.md`.
- P1 (20 cleaned dials) not started; do it only after v14 is attached and tested.

---

## 0. RULES FOR EVERY AI AGENT (MANDATORY)

1. **MD FIRST.** Update this file and commit to GitHub **before** credits/time run low. Reserve ~15–20 % for it.
2. **Do not burn credits reading files.** Read this file fully, then only what you need. Do not read old transcripts (deleted) or the whole 69 KB `HryFine_V13_handoff.md` (search it). Older detail of this handoff is in git history.
3. **Version labels are sequential.** Latest built is v14; next is v15.
4. **Signing key.** Use the SAME key always: `context/yuggwrldkeystore.p12`, alias `yuggwrldkeystore`, pass `Yugg!1256` (PKCS12). Cert SHA-256 `d04645964dff26ac2abce3e8a81a1619cce26d82622e1a68a8f0f2c346c67959`. Do NOT use old `context/yugg.keystore` (does not open). Sign: `apksigner sign --ks yuggwrldkeystore.p12 --ks-type PKCS12 --ks-pass pass:Yugg!1256 --key-pass pass:Yugg!1256 --ks-key-alias yuggwrldkeystore --out HryFine_YUGGWRLD_vN.apk aligned.apk`. Same key keeps login/pairing.
5. **Never break working features** (Section 5).
6. **Verify before claiming.** Never say something works unless checked (JVM/parity test or Yugg's real-watch test). If not installed on a phone/watch, say so.
7. **After every build:** publish it as a GitHub Release (tag `vN`, APK asset) — Section 12 — and give Yugg a TEST checklist.
8. **On "continue":** take the next item of Section 11 in order. **On "TEST":** give the APK link + checklist.
9. **Dial edits must be byte-safe.** Decode and render after any `.dial` edit. Keep original inputs.
10. **Never publish the original app or decompiled code.** Repo is private.
11. **Talk to Yugg in plain language.** Phone only, casual tone is fine.
12. **When rebuilding a `com.yugg.backup` class from source, check `v12/patch.py` and `v13/patch.py` in `HryFine_V13_handoff.md` for smali prepends on that class** and copy them into the Java. v14 lost four this way (`analogSent`, `analogSentSaved`, `sentStyle` ×2).

---

## 1. WHO / ENVIRONMENT

- User: **Yugg**, Mumbai. Phone only — no PC. Redmi Note 8 Pro, Android 9.
- Watch: **i8 Pro Max** (test watch, OK to break), screen 128×160, chip likely Bluetrum AB568X. Second identical watch is the main one.
- App: **com.lianhezhuli.hyfit** (HryFit / HryFine) v3.8.26.
- Output: ready-to-use APK + release link + test checklist.
- 24-hour switch and raise-to-wake: watch firmware ignores them. Do not spend effort (P7).

---

## 2. REPOSITORY MAP (`YUGGI200/hryfine-apk`, private, branch `main`)

| Path | What it is |
|---|---|
| `HANDOFF.md` | This file — single source of truth. |
| `AGENTS.md` | Short mandatory rules + pointer here. |
| `README.md` | Short overview + release links. |
| `HryFine_V13_handoff.md` | Archive: v13 handoff with full v12/v13 Java sources, `v12/patch.py`, `v13/patch.py`, cleaner. Search it. |
| `src/v14/` | v14 changed sources (`YuggV12.java`, `YuggHome.java`), `BUILD_v14.md`, `FIX_2026-12-31.md`. |
| `v13-dials/` | 20 recovered dials (cleaned `.dial`, scripts, `QA_REPORT.md`). |
| `context/` | `yuggwrldkeystore.p12` (working key), `yugg.keystore` (broken, ignore), v13 split zip, `Watch V6.zip`, `README.md`. |
| `release/` | `notes-v13.md`, `notes-v14.md`. |
| `.github/workflows/release.yml` | Publishes from `release/`; first run stayed queued (no runner). |
| Releases | https://github.com/YUGGI200/hryfine-apk/releases — v13 live with APK; v14 tag live, APK asset pending. |

---

## 3. STATE OF v13 (built 28 Dec 2026)

- `HryFine_YUGGWRLD_v13.apk`, 100,956,977 bytes, sha256 `5bd453c80827259f33257ebcfb0fa7c9980c5fc7147c3bab3c0b65873b375242`, Release `v13` (asset attached).
- Contains all v12 work + new Home screen (`WatchFaceEditActivity` redesigned by `YuggHome`: Digital + Analog previews side by side, per side Select picture / Restore default / Save to collection + Time & send / Hands & send, centered Restore from collection, bottom bar Home | Digital | Analog, red ✓ send button), Select picture → system gallery, Online wallpaper button on `OnlineDialActivity`, separate analog picture (`yugg_analog_picture.png`), 46 digital dials edge-cleaned, 9437 minutes fix (`YuggHome.fixEls`), 92EA date handling. 20 recovered dials not inside yet (P1).

### STATE OF v14 (built + signed 31 Dec 2026; NOT device-tested)

- `HryFine_YUGGWRLD_v14.apk`, 100,924,209 bytes, sha256 `4333430ba59b278bd27dee523c8feb337bce9b9a2e6940aafa70a92e4f0bc370`. Same key/cert as v13. Release `v14` tag live, asset pending.
- Built from the v13 APK zip with only `classes7.dex` replaced (all other entries byte-identical). See `src/v14/BUILD_v14.md`.
- **Face rule:** DIY + Digital tab = one digital space. Analog = separate space (own picture/settings).
- **P0-A (live refresh):** `YuggV12.listen()` registers a broadcast receiver for `watch_face_update` and `ActivityLifecycleCallbacks` (onResume of `WatchFaceEditActivity`/`NewDialActivity` → `onFaceChanged()` + forced query). `faceQuery(boolean force)` with `QUERY_GAP=4000`. `Holder.run` queries periodically. `sync()` skips `Holder` on Home but no longer before `listen()`, and calls `YuggHome.onWatchCheck()`. `invalidate()` calls `YuggHome.onWatchCheck()`. `YuggHome.Ui.run()` redraws Home every tick. Added `YuggHome.onWatchCheck()` / `Ui.force()`.
- **P0-B (family rule):** `analogOnWatch()` no longer treats a missing code as analog; accepts the pushed dial id (`isDial`) or a new code only within `ACCEPT_MS=120000` after an analog push (`apre` stored before push), locks it as `acode`, clears with `YuggAnalog.deactivate()` when the code changes; `apre==null` stores a baseline. `sent()` stores `apre` and queries again. `YuggHome.sentStyle()`/`sentDiy()` call `digitalSent()`: clears analog override, forces face query + delayed queries (1800/6000 ms), calls `onWatchCheck()`.
- **Restored v13 hooks (second build):** `markActive()` → `analogSent(wall)`; `markActiveSaved()` → `analogSentSaved(wall)`; `persistStyle()` and `persistStaged()` → `sentStyle()`. Without these, Digital-tab sends never updated the Home preview/face state and analog sends no longer saved the analog picture.
- All v11/v12/v13 features kept. P1 dials not added.

---

## 4. v13 TEST FEEDBACK FROM YUGG (30 Dec 2026) — fixed in v14 (unverified on device)

**P0-A — Face does not change live.** The face in the app updates only after leaving the page and coming back. Fix: refresh on broadcast, pref change, onResume, 1 s ticker; query the face after every push; recompute override/previews every refresh. → in v14.

**P0-B — Family rule.** DIY + digital styles (0x9FA2) are ONE family and override each other; analog (0x9FA1 / templates / own picture) is separate. Watch on digital → no analog preview (and vice versa). Analog sends must not erase digital state; digital sends must not erase analog state. → in v14.

**Still to verify / open:** B2 numeral colour circle + hex; B3 remember ONLY what was last sent; B4 DIY collection buttons; B5 separate pictures; B6 9437 minutes, 92EA date, glyph key; B7 20 recovered dials (P1), month/year elements.

---

## 5. VERIFIED WORKING (v11 baseline — keep it)

User confirmed on the watch: ads gone; colour wheel; draggable Export/Import/Push bar; Analog tab (31 hand styles, hand colours, wallpaper or dial art, size/slot, numerals layer + colour, collection, long-press reset); Styles tab (79 digital dials, wallpaper, Time/Date/Weekday colours, Move elements, collection); DIY page Save/Restore; sending analog and styles; watch storage fine; Move elements perfect; collection saves. v12/v13/v14 features are NOT device-confirmed.

---

## 6. BUILD PIPELINE (proven)

- Decode v13 release APK keeping dex: `apktool d -s -f <apk>`.
- `com.yugg.backup` Java: compile `javac --release 8 -cp android-23.jar`, `dx --dex`, `DexTool dis`, splice smali, `DexTool asm <dir> <out.dex> 24`. v14: replace only changed .smali classes in decoded `classes7.dex`, swap that dex into the original zip. Steps: `src/v14/BUILD_v14.md`.
- **Keystore:** `context/yuggwrldkeystore.p12`, alias `yuggwrldkeystore`, pass `Yugg!1256`.
- Reference: ContentProvider `YuggInit`, activities `YuggHelperActivity`, `YuggPickActivity`; permission `MANAGE_EXTERNAL_STORAGE`; `classes5.dex` hooks in `HryFine_V13_handoff.md` (`v12/patch.py`, `v13/patch.py`).
- Assets: `assets/yugg/analog` (31), `assets/yugg/digital` (79), `assets/yugg/marks` (17).

---

## 7. VERIFIED APP INTERNALS

- Upload: `OTAUtils(Context, type, mode, ...)`. Dial Mall push = `(5, 1, byte[] data, "", false)`; DIY wallpaper = `(2, 1, String path, title, false, is8Bytes)`. Callback `OTAFinish()/OTAError()`.
- After DIY bg: `SettingIssuedUtils.setCustomWatchFace8(bean)` if `BleDataUtils.is8Bytes`, else `setCustomWatchFace(bean)` via `NotifyWriteUtils.write(byte[])`. `CustomizeWatchFaceBean`: `faceCode, timeX, timeY, color, aboveTime, belowTime, bgUpdate`.
- Face code: `WatchFaceBean.getCurrentCode()` under `key_watch_face_setting` (prefs `yscoco_small_shar`, field `currentCode`). Broadcast `com.lianhezhuli.hyfit.watch_face_update`.
- Face query: group `0x0F`, cmd 1. Custom slots: analog `0x9FA1`, digital `0x9FA2` (LE in memory, e.g. `a19f`).
- Key ids: DIY `watch_face_edit_selected_img`, `watch_face_edit_time_area_ll`, `watch_face_edit_reset_tv`, `watch_face_edit_select_tv`, `watch_face_edit_text_color_rg`, `watch_face_edit_preview_rl`, `watch_face_edit_save_tv`; Dial `new_dial_preview_img`, `new_dial_time_area_ll`; Time location `previewImg`, `swatchesColors`, `swatchesSelectColor`, `selectedColor`.
- DIY wallpaper limit ≈ 30 KB. BLE frame `df 00 <len> <crc> <group> <dir> <cmd> 00 <payload>`; ack `fd 00 05 <crc> <group> <cmd> 00 04 01`.
- Stored dial text encoding: base64 with `=` `+` `/` swapped for md5 hex of `ZZ22` / `Z22Z` / `XGHJ`.

---

## 8. DIAL FILE FORMAT (short; full detail in `HryFine_V13_handoff.md` + `v13-dials/dial.py`)

- `.dial`: id bytes 0–1 (LE), layout byte 2, u32@8 `hdr`, u32@12 `cnt`; entries 16 B at `hdr`; data base `B = hdr + cnt*16`. Entry: type (`0x0a` RLE image, `0x0b` sprite), table bytes, u16 w @4, h @6, u32 size @8, offset @12 (from B).
- Type 0x0a: table RGB565 BE + RLE payload (`00–3F` literal, `40–7F` table run, `80–BF` explicit colour, `C0–FF` table repeat). `0x0000` transparent for elements (not background).
- Analog: layout 1; entry 0 background 128×160; then hour/minute/second × 16 sprite frames (NW quadrant, mirrored; pivot 63.5, 79.5).
- Digital: layout ≥ 3; 80-byte records in `0x80..hdr`; kinds 1 hour, 2 minute, 4 colon, 8 date, 9 weekday (Sunday first); groups by size (10 digits, 7 weekday, 1 colon). Other kinds undecoded (month/year etc.).
- Background max 31,000 B (small 14,000). `DialCodec.fitLevel/quantize` drop colour bits to fit.

---

## 9. MY CODE (package `com.yugg.backup`)

- v11: `DialCodec`, `DigitalCodec`, `YuggBackup`, `YuggAnalog`, `YuggStyles`, `YuggInit`, `YuggHelperActivity` (sources in `HryFine_V13_handoff.md`).
- v12: `YuggV12`. v13: `YuggHome`, `YuggPickActivity` (v13 source in `HryFine_V13_handoff.md`; v14 `YuggV12`/`YuggHome` in `src/v14/`).
- Engine is pure Java; test changes on JVM/Python parity scripts before building.

---

## 10. DIAL EDGE-CLEAN-UP

46 dials cleaned in v13 (`clean.py` in archive). 20 recovered dials cleaned by `v13-dials/process_missing.py` (not in APK yet). Details in git history and `v13-dials/QA_REPORT.md`. Analog numeral layers already cleaned (`assets/yugg/marks`).

---

## 11. PENDING WORK — ORDERED (v14 onwards)

**P0 — Fix v13 issues.**
1. Live face refresh → v14 code; **device test pending**.
2. Face family rule → v14 code; **device test pending**.
3. Verify B2–B5 with v14.

**P1 — Integrate the 20 cleaned dials** (`v13-dials/cleaned/`: 8D9E, 8DA2, 9231, 9232, 929C, 929D, 929F, 92BC, 92BD, 92BE, 92DB, 92E9, 92EE, 92EF, 92F0, 92F1, 9309, 9432, 943C, 9448) into `assets/yugg/digital/`. Only after v14 is attached and tested.

**P2 — Dial bugs:** B6 9437 minutes (verify `fixEls`), 92EA date/black-glyph key; B7 month/year elements, remaining unsupported dials.

**P3 — Digital tab merge:** Digital tab = Styles merged; first style "Default" (stock digital over picture; "Move elements" → "Time location" opening existing activity without bottom bar, with X, tick, preview, palette icon + "Content above time"/"Content below time"); last style "Custom" with zoom/resize and delete element (long-press > 4.5 s + confirm); buttons row Move elements, Reset, Save to collection, "Add timely elements".

**P4 — Timely elements pop-up:** day, date, month, year, AM/PM, seconds… style row + colour circle/hex; replaces existing; dustbin with confirm.

**P5 — Add elements pop-up (digital + analog):** battery, steps, distance, heart rate, blood pressure, weather, Bluetooth, app icons, progress bars, seconds; style rows, colour, dustbin; battery row has "Upload custom" tile. Needs element layout decode (donor record + image group copy). Live data from app/watch.

**P6 — "Both" mode:** "+" between Home previews opens one big preview with a switch; one face active; build last.

**P7 — 24h / raise-to-wake:** firmware ignores; keep last or drop.

---

## 12. GITHUB RELEASES

Each release: tag `vN`, title `HryFine YUGGWRLD vN`, asset `HryFine_YUGGWRLD_vN.apk` + notes. Link: `https://github.com/YUGGI200/hryfine-apk/releases/download/vN/HryFine_YUGGWRLD_vN.apk`.

- **v13 LIVE** (100,956,977 B, sha256 `5bd453c8…`).
- **v14 tag LIVE, asset PENDING** (https://github.com/YUGGI200/hryfine-apk/releases/tag/v14). APK: 100,924,209 B, sha256 `4333430ba59b278bd27dee523c8feb337bce9b9a2e6940aafa70a92e4f0bc370`.
- `release.yml` stayed queued with no runner on 30 Dec; do not wait on it.

**Direct upload method (no Actions):**
1. Put the APK on Google Drive. `GOOGLEDRIVE_FIND_FILE` → `GOOGLEDRIVE_DOWNLOAD_FILE` → take `downloaded_file_content.s3url`; `s3key` = URL path after the host (no query).
2. `GITHUB_CREATE_A_RELEASE` (tag `vN`, name `HryFine YUGGWRLD vN`, body = notes, `target_commitish: main`) → capture `id`.
3. `GITHUB_UPLOAD_RELEASE_ASSET` with `release_id`, `content_type: application/vnd.android.package-archive`, `asset: {name, mimetype, s3key}`.
4. Verify returned `digest` = APK sha256 and `size` = file size.

**Note (31 Dec 2026):** the asset upload tool rejects local workspace paths and Drive `s3url`s from other sessions (Apollo 403 "file key does not belong to this project or session"). A Drive download in the current session worked for v13.

---

## 13. LESSONS

- Write this MD before credits run low.
- Use `v13-dials/cleaned/`, not old attachments.
- "Relighting" glyphs caused blank time in an early v13 build — removed; do not reintroduce without a watch test.
- Watch reports face codes differently for DIY faces — accept the new code reported after a push.
- Watch firmware ignores 24h / raise-to-wake.
- Never break the same-key rule.
- Never claim watch-tested without a real test.
- Old `context/yugg.keystore` does not open; working key is `context/yuggwrldkeystore.p12` (same cert as v13).
- Rebuilding a `com.yugg.backup` class from source drops v12/v13 smali prepends on it. Check the patch scripts and copy the calls into the Java (v14 lost `analogSent`, `analogSentSaved`, `sentStyle` ×2).

---

## 14. CHANGELOG / SESSION LOG

- **28 Dec 2026 — v13 built.** **30 Dec 2026 —** repo cleanup + handoff; v13 Release published (asset attached, sha256 verified).
- **31 Dec 2026 —** Antigravity login-loop checkpoint; V13 APK verified + P0 source review (details in git history).
- **31 Dec 2026 — v14 built + signed; Release `v14` created** with notes; sources in `src/v14/`. APK asset pending.
- **31 Dec 2026 — v14 second build:** restored four lost v13 hooks (`analogSent`, `analogSentSaved`, `sentStyle` ×2), rebuilt `classes7.dex` (151,652 B), re-signed APK (sha256 `4333430b…`); updated notes, build doc and release v14 body.
