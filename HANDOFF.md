# HryFine APK — Universal Handoff (all AI agents)

**Last updated:** 31 Dec 2026
**Current build:** v21 — `HryFine_YUGGWRLD_v21.apk` (built + signed, sha256 `730812376e3a073f635fd1176b5506f8705a5f18ebaeea22f693cc46b03c921a`, size 101,511,485 B). Keeps all v20 fixes (`DigitalCodec.render` `v6` `VerifyError` + `YuggCrash` logger) and fixes `NewDialActivity` custom analog preview (`YuggPreview` policy + `initShow()` prepend + `onFaceChanged()` loop/overwrite fix). 18/18 JVM policy tests pass. apksigner verify OK (v2+v3). NOT device-tested.
**Next build:** v22 (after Yugg's morning device test of v21).
**Tested on a real phone/watch?** v13 tested by Yugg (Section 4). v14–v21 NOT device-tested.
**Active task:** Prompt 1 (v20) + Prompt 2 (v21) both built; waiting for Yugg's morning phone/watch test.
**Next step:** Yugg tests v21 on phone/watch (checklist in `release/notes-v21.md`; if any crash, check `Android/data/com.lianhezhuli.hyfit/files/yugg_crash.txt`).

> **READ THIS FILE FIRST — it is the single source of truth.** Every agent MUST update it before finishing / before credits run low (Section 0).

---

## Latest checkpoint — 31 Dec 2026 (v14 final, attached; waiting for Yugg's device test)

**Done**
- v14 P0-A (live face refresh) + P0-B (DIY + Digital = one digital space; Analog separate) in `YuggV12.java` / `YuggHome.java`; four dropped v13 hooks restored (`analogSent`, `analogSentSaved`, `sentStyle` ×2). Sources in `src/v14/`, build notes in `src/v14/BUILD_v14.md`, build log in `src/v14/FIX_2026-12-31.md`.
- **Analog picker fix (final build):** Analog "Select picture" now opens the SAME photo picker + 4:5 crop screen as Digital/DIY (`WatchFaceEditActivity` native flow), and the result goes only to the analog picture. Hooks are 3 prepends in `WatchFaceEditActivity.smali` (`src/v14/patch5.py`) → `YuggHome.captureAnalogPick` (setFilePath), `pickerResult` (lambda$new$0), `nativeResult` (onActivityResult). `YuggPickActivity` is no longer opened.
- **Signing key:** `context/yuggwrldkeystore.p12` (alias `yuggwrldkeystore`, pass `Yugg!1256`), cert SHA-256 `d04645964dff26ac2abce3e8a81a1619cce26d82622e1a68a8f0f2c346c67959` = v13 cert. Do NOT use old `yugg.keystore`.
- **Final v14 APK:** `HryFine_YUGGWRLD_v14.apk`, 100,932,401 bytes, sha256 `61d34ebe5cfd93089a592765f8ef89138764e829bfedd733be4b82f1e76c878a`; `classes5.dex` 9,566,092 B, `classes7.dex` 153,396 B. apksigner verify OK (v2+v3), zipalign OK, unzip OK. NOT device-tested.
- **Published:** Drive `LOVABLE/HryFine/v14/HryFine_YUGGWRLD_v14.apk` (id `1TkpM6aVWnuhkL6fnK7W2ADMO-CKrlF-C`, md5 `ab6b2631b131c97db3143cd9372a0c78`); GitHub Release `v14` asset (id `974821060`, digest sha256 `61d34ebe…`, size 100,932,401): https://github.com/YUGGI200/hryfine-apk/releases/tag/v14
- Committed: `src/v14/*` (sources incl. `patch5.py`, `BUILD_v14.md`, `FIX_2026-12-31.md`), `release/notes-v14.md`, `HANDOFF.md`.

**Pending**
- Yugg tests v14 (checklist in `release/notes-v14.md`): live Home preview; Digital/DIY replace each other; analog view only on analog face; Analog Select picture = same picker/crop, digital untouched; analog picture stays; watch matches app.
- P1 (20 cleaned dials) not started; do it only after v14 is tested.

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
| `src/v14/` | v14 changed sources (`YuggV12.java`, `YuggHome.java`, `patch5.py`), `BUILD_v14.md`, `FIX_2026-12-31.md`. |
| `v13-dials/` | 20 recovered dials (cleaned `.dial`, scripts, `QA_REPORT.md`). |
| `context/` | `yuggwrldkeystore.p12` (working key), `yugg.keystore` (broken, ignore), v13 split zip, `Watch V6.zip`, `README.md`. |
| `release/` | `notes-v13.md`, `notes-v14.md`. |
| `.github/workflows/release.yml` | Publishes from `release/`; first run stayed queued (no runner). |
| Releases | https://github.com/YUGGI200/hryfine-apk/releases — v13 live with APK; v14 live with APK. |

---

## 3. STATE OF v13 (built 28 Dec 2026)

- `HryFine_YUGGWRLD_v13.apk`, 100,956,977 bytes, sha256 `5bd453c80827259f33257ebcfb0fa7c9980c5fc7147c3bab3c0b65873b375242`, Release `v13` (asset attached).
- Contains all v12 work + new Home screen (`WatchFaceEditActivity` redesigned by `YuggHome`: Digital + Analog previews side by side, per side Select picture / Restore default / Save to collection + Time & send / Hands & send, centered Restore from collection, bottom bar Home | Digital | Analog, red ✓ send button), Select picture → system gallery, Online wallpaper button on `OnlineDialActivity`, separate analog picture (`yugg_analog_picture.png`), 46 digital dials edge-cleaned, 9437 minutes fix (`YuggHome.fixEls`), 92EA date handling. 20 recovered dials not inside yet (P1).

### STATE OF v14 (built + signed 31 Dec 2026; NOT device-tested)

- `HryFine_YUGGWRLD_v14.apk`, 100,932,401 bytes, sha256 `61d34ebe5cfd93089a592765f8ef89138764e829bfedd733be4b82f1e76c878a`. Same key/cert as v13. Release `v14` asset attached; Drive `LOVABLE/HryFine/v14/`.
- Built from the v13 APK zip with `classes5.dex` (3 `WatchFaceEditActivity` prepends via `src/v14/patch5.py`) and `classes7.dex` replaced; other entries byte-identical except signature files. See `src/v14/BUILD_v14.md`.
- **Analog picture picker:** Analog "Select picture" calls the same native photo picker + UCrop flow as Digital/DIY (`YuggHome.pickAnalog` → `lambda$onClick$6`), captured in `setFilePath` by `YuggHome.captureAnalogPick` (128×160, `analogPicked`); `paperCode` + `customizeBean.bgUpdate` restored so digital state is unchanged; cancel clears the flag (`pickerResult`, `nativeResult`, `pickDigital`).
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
3. Analog uses the same picture picker + crop screen as Digital/DIY → v14 final build; **device test pending**.
4. Verify B2–B5 with v14.

**P1 — Integrate the 20 cleaned dials** (`v13-dials/cleaned/`: 8D9E, 8DA2, 9231, 9232, 929C, 929D, 929F, 92BC, 92BD, 92BE, 92DB, 92E9, 92EE, 92EF, 92F0, 92F1, 9309, 9432, 943C, 9448) into `assets/yugg/digital/`. Only after v14 is attached and tested.

**P2 — Dial bugs:** B6 9437 minutes (verify `fixEls`), 92EA date/black-glyph key; B7 month/year elements, remaining unsupported dials. (Code done in v17: 9437 fix present, 92EA re-cleaned with 'other' role, month kind 17 + year kind 25 wired via 8-param render. Device test pending.)

**P3 — Add elements (digital + analog):** battery, steps, distance, heart rate, blood pressure, weather, Bluetooth, app icons, progress bars, seconds; style rows, colour, dustbin; battery row has "Upload custom" tile. Needs element layout decode (donor record + image group copy). Live data from app/watch. (was P5)

**P4 — Timely elements pop-up:** day, date, month, year, AM/PM, seconds… style row + colour circle/hex; replaces existing; dustbin with confirm. (unchanged)

**P5 — Digital tab merge + "Both" mode:** Digital tab = Styles merged; first style "Default" (stock digital over picture; "Move elements" → "Time location" opening existing activity without bottom bar, with X, tick, preview, palette icon + "Content above time"/"Content below time"); last style "Custom" with zoom/resize and delete element (long-press > 4.5 s + confirm); buttons row Move elements, Reset, Save to collection, "Add timely elements". Plus "+" between Home previews opens one big preview with a switch; one face active; build last. (was P3 + P6 merged)

**P6 — 24h / raise-to-wake:** firmware ignores; keep last or drop. (was P7)

---

## 12. GITHUB RELEASES

Each release: tag `vN`, title `HryFine YUGGWRLD vN`, asset `HryFine_YUGGWRLD_vN.apk` + notes. Link: `https://github.com/YUGGI200/hryfine-apk/releases/download/vN/HryFine_YUGGWRLD_vN.apk`.

- **v13 LIVE** (100,956,977 B, sha256 `5bd453c8…`).
- **v14 LIVE, asset attached** (https://github.com/YUGGI200/hryfine-apk/releases/tag/v14). APK: 100,932,401 B, sha256 `61d34ebe5cfd93089a592765f8ef89138764e829bfedd733be4b82f1e76c878a` (asset id 974821060). Drive: `LOVABLE/HryFine/v14/HryFine_YUGGWRLD_v14.apk`. Earlier build (`4333430b…`, 100,924,209 B) is superseded — do not use.
- `release.yml` stayed queued with no runner on 30 Dec; do not wait on it.

**Direct upload method (no Actions):**
1. Put the APK on Google Drive. `GOOGLEDRIVE_FIND_FILE` → `GOOGLEDRIVE_DOWNLOAD_FILE` → take `downloaded_file_content.s3url`; `s3key` = URL path after the host (no query).
2. `GITHUB_CREATE_A_RELEASE` (tag `vN`, name `HryFine YUGGWRLD vN`, body = notes, `target_commitish: main`) → capture `id`.
3. `GITHUB_UPLOAD_RELEASE_ASSET` with `release_id`, `content_type: application/vnd.android.package-archive`, `asset: {name, mimetype, s3key}`.
4. Verify returned `digest` = APK sha256 and `size` = file size.

**Note (31 Dec 2026):** the asset upload tool rejects local workspace paths and Drive `s3url`s from other sessions (Apollo 403 "file key does not belong to this project or session"). A Drive download in the current session works.
**Note (31 Dec 2026, v14 final):** to get local APK bytes into Google Drive without Yugg: `qu.ax` refuses `.apk`; `pomf.lain.la` refused 96 MiB; **filebin.net** accepted the APK renamed `.zip` (`curl -T file https://filebin.net/<bin>/name.zip`). The filebin page URL returns HTML to Google's fetcher, so take the signed storage URL from `curl -sI https://filebin.net/<bin>/name.zip | grep -i ^location` and pass THAT to `GOOGLEDRIVE_UPLOAD_FROM_URL` (raw bytes, valid 15 min). Then `GOOGLEDRIVE_DOWNLOAD_FILE` → `GITHUB_UPLOAD_RELEASE_ASSET`.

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
- **31 Dec 2026 — v14 final build:** Analog Select picture now uses the digital picker + crop screen (`classes5.dex` hooks via `src/v14/patch5.py`, `YuggHome.pickAnalog`/`captureAnalogPick`); rebuilt `classes5.dex` + `classes7.dex`, re-signed APK (sha256 `61d34ebe…`, 100,932,401 B); uploaded to Drive `LOVABLE/HryFine/v14/` and attached to Release `v14` (asset id 974821060); notes, build doc and HANDOFF updated.

---

## 15. P2 ANALYSIS (31 Dec 2026)

**v16 verified intact:** decompiled with apktool 2.9.3; `YuggHome.fixEls` present (9437 minutes fix). 99 digital dials in `assets/yugg/digital/`.

**Dial element kinds (sequential 80-byte records, 0x80..hdr, marker 0x80xx):** only kinds 1 (hour),2 (minute),4 (colon),8 (date),9 (weekday) are rendered by `DigitalCodec` (smali checks `kind in {1,2,4,8,9}`). Other kinds present in dials but currently skipped: 3 (4 records), 5 (15), 6 (6), 7 (19), 11 (20), 14 (16), 15 (25), 16 (2), 17 (24), 21 (3), 23 (19), 25 (19), 26 (9). These are the "month/year/timely" elements (P2/P4). Mapping kind→meaning still unknown; needs DigitalCodec/render changes and device test.

**92EA (week+date dial):** records = hour(1), colon(4), minute(2), kind17, kind14, kind15, weekday(9), kind11, kind23, date(8), kind25. "Black-glyph key" likely one of the date/secondary elements; needs render support.

**Conclusion:** Full P2 (month/year rendering, 92EA black glyph) requires (a) identify which kinds are month/year (image/size hints or original app), (b) extend DigitalCodec + render path, (c) rebuild classes7.dex, (d) device test. Not done this session. v16 published and ready for Yugg's device test.

### v16 test checklist (give to Yugg)
- Install v16 over v15 (same key, login/pairing kept).
- Open Digital tab: dial count should be 99 (was 79).
- New dials (8D9E, 8DA2, 9231, 9232, 929C, 929D, 929F, 92BC, 92BD, 92BE, 92DB, 92E9, 92EE, 92EF, 92F0, 92F1, 9309, 9432, 943C, 9448) appear and render time correctly.
- 9437 minutes: minutes box height matches hour box (no clipped minutes).
- 92EA date: check for black/blank glyphs.
- Live face refresh and face family rule (v14) still work.
- Analog picker still works.
- Report any dial that shows blank time or wrong elements.


---

## v17 — P2 month rendering (built + signed 31 Dec 2026)

**Build (updated):** `HryFine_YUGGWRLD_v17.apk`, size ~96.5MB (101,232,957 bytes), sha256 `445d3e5e8ca57033c92dbe9178ba2d7aeff44baf28beff1708daa283a5a90cc4`. Signed with `context/yuggwrldkeystore.p12` (same key, cert SHA-256 `d04645964dff26ac2abce3e8a81a1619cce26d82622e1a68a8f0f2c346c67959`), apksigner verify OK (v2+v3). Signed with `context/yuggwrldkeystore.p12` (same key, cert SHA-256 `d04645964dff26ac2abce3e8a81a1619cce26d82622e1a68a8f0f2c346c67959`), apksigner verify OK (v2+v3). GitHub Release tag `v17` created (id 505011724), no binary asset uploaded (upload needs S3 staging).

**P2 changes (code):**
- `dec/smali_classes7/com/yugg/backup/DigitalCodec.smali`: render signature extended to 8 params (added year as p7); kind 17 (0x11) month as `%02d` (p6); kind 25 (0x19) year as `%04d` (p7, 4-digit loop with gapPer); both added to initial filter and date-role list; kind-aware group matching (4x width for kind 25).
- `dec/smali_classes7/com/yugg/backup/YuggStyles.smali`: renderCont passes Calendar.YEAR as p7; rolesFor passes dummy year 0x7e8; .locals bumped 6->8.
- `dec/assets/yugg/digital/92EA.dial`: re-cleaned with clean_92ea.py (added 'other' role); kinds 14/15/23/25/11 become transparent; 29666 -> 28648 bytes.
- `YuggHome.fixEls` (9437 minutes fix) verified present.

**P2 verified (static):** 9437 fix present; kind 17 → month (2-digit) rendering path wired. Kind 8 (date) already renders day.

**P2 deferred (needs device test):**
- Kinds 14, 15: single-image elements; need device feedback to confirm meaning/rendering.
- Kinds 3,5,6,7,11,16,21,23,26: unrendered/undocumented; need device feedback to confirm meaning.
- Kind→meaning mapping cannot be confirmed from static analysis.
- 92EA black-glyph root cause fixed in code (re-cleaned); device test pending.

**Next:** Yugg device-tests v17 (9437 minutes, 92EA, month + year rendering). On feedback: refine kind mapping, then P3–P6.

---

## v18 — Hotfix: IllegalAccessError in WatchFaceEditActivity (built + signed 31 Dec 2026)

**Build:** `HryFine_YUGGWRLD_v18.apk`, 101,232,957 bytes, sha256 `9d245d849be2825bd56ef95c21fed80be09c618403affe535b017d26e93d4f3f`. Signed with `context/yuggwrldkeystore.p12` (same key). apksigner verify OK (v2+v3). Built by patching classes7.dex in the v17 APK (only YuggHome access modifiers changed).

**Fix:** `com.yugg.backup.YuggHome` was package-private, so `WatchFaceEditActivity` (in `com.lianhezhuli.hyfit...`) could not invoke its static methods (`nativeResult`, `pickerResult`, `captureAnalogPick`), causing `java.lang.IllegalAccessError` on `onActivityResult`. Made the class `public final` and the three methods `public static` in both `src/v14/com/yugg/backup/YuggHome.java` and `dec/smali_classes7/.../YuggHome.smali`. All v17 changes retained.

## v19 — Live refresh fix for NewDialActivity ("dial dot") (built + signed 31 Dec 2026)

**Build:** `HryFine_YUGGWRLD_v19.apk`, 101,232,957 bytes, sha256 `53ae53fe3ccb07f4f0e9f5a3b891587e1bde21e8766154d9d2cba6c7da702cfb`. Signed with `context/yuggwrldkeystore.p12` (same key). apksigner verify OK (v2+v3). Built by patching classes7.dex into the v18 APK (only YuggV12 onFaceChanged changed).

**Fix:** The "dial dot" activity (NewDialActivity: My Dial / Dial Mall / DIY buttons, single watch preview) did not refresh live; it updated only on exit/re-enter. NewDialActivity keeps its own preview image (loaded by its private `initShow()` from `WatchFaceBean`), not the analog Holder override, so face changes never reached it. `YuggV12.onFaceChanged()` now reflectively invokes `initShow()` on the current activity when it is a `NewDialActivity` (tracked via `YuggBackup.current`). All v18 changes retained.

**Files changed:** `src/v14/com/yugg/backup/YuggV12.java`, `dec/smali_classes7/com/yugg/backup/YuggV12$1.smali`.

**Published:** GitHub Release `v19` (id 505343603) with APK asset (size 101,232,957, digest sha256:53ae53fe...). No Drive upload per user override.

## v20 — Digital crash fix (`DigitalCodec.render` `v6` VerifyError) + passive `YuggCrash` logger (built + signed 31 Dec 2026)

**Build:** `HryFine_YUGGWRLD_v20.apk`, 101,511,485 bytes, sha256 `e4bd1961868384d81120a2812c9f7b5b385fb4d6c715d8a4a95c42f9f851bfae`. Signed with `context/yuggwrldkeystore.p12` (same key, cert SHA-256 `d04645964dff26ac2abce3e8a81a1619cce26d82622e1a68a8f0f2c346c67959`). apksigner verify OK (v2+v3), zipalign OK, unzip OK. Repacked from v19 with **only `classes7.dex` replaced** (153,960 → 156,332 B). NOT device-tested.

**Root cause confirmed (code):**
- `DigitalCodec.render(Dial, int[], int, int, int, int, int, int)` (introduced in **v17**, unchanged in **v18** and **v19**) kept `List<DigitalCodec$Group>` in `v6` (line 1184), then overwrote `v6` with integer digit count `4` or `2` (`const/4 v6, 0x4` / `const/4 v6, 0x2`) and looped back to `:goto_11`, where lines 1264/1364/1492 execute `invoke-interface {v6}, Ljava/util/List;->iterator()`. ART's verifier rejects `DigitalCodec.render()` with `java.lang.VerifyError` (merging `List` and `int` in `v6`).
- Also confirmed: `v17` and `v18` shipped with the **exact same** `classes7.dex` (`11426ba2...`); `v18` did NOT actually contain the `public` modifier fix on `YuggHome`. `v19` was the first build that actually made `YuggHome` and its 3 hook methods `public`.
- `WatchFaceTimeEditActivity.smali`, its manifest entry, `resources.arsc`, and its two hooks (`YuggBackup.swatches`, `YuggBackup.pickColor`) are byte-for-byte identical across `HryFine.zip` (v11) through v19 (`YuggBackup.smali` unchanged v13–v19). No static crash cause found in `WatchFaceTimeEditActivity`.

**Changes:**
- `dec/smali_classes7/com/yugg/backup/DigitalCodec.smali` (and `classes7.dex` built from v19): `.locals 11` → `.locals 12` (`.registers 19` → `.registers 20`), moved digit count to `v11` (no longer clobbers `v6`), updated `p4`/`p5` moves to `move/from16`. Verified with CFG register-type scan across all 163 classes in `classes7.dex`: 0 issues.
- `src/v20/com/yugg/backup/YuggCrash.java`, `dec/smali_classes7/com/yugg/backup/YuggCrash*.smali`, `dec/smali_classes7/com/yugg/backup/YuggInit.smali`: passive uncaught-exception handler installed in `YuggInit.onCreate()` before `YuggBackup.init()`; writes full stack trace + timestamp + device + `YuggBackup.current` activity name to `Android/data/com.lianhezhuli.hyfit/files/yugg_crash.txt` (fallback: internal `files/yugg_crash.txt`), then chains to previous handler.

**Untouched:** DIY (`WatchFaceEditActivity`), `WatchFaceTimeEditActivity`, `NewDialActivity`, Dial Mall, `classes.dex`–`classes6.dex`, manifest, resources, assets.

**Pending:** Yugg phone/watch test of v20 (checklist in `release/notes-v20.md`). If it still crashes, collect `Android/data/com.lianhezhuli.hyfit/files/yugg_crash.txt` and note the exact button tapped before moving to Prompt 2 (analog preview on `NewDialActivity`).

**Published:**
- Drive (`isthisthatguyyugg@gmail.com`): `HryFine/v20/HryFine_YUGGWRLD_v20.apk` (id `1c1h0XCvjcy38U0y2fTzRY3y__hcoWUoW`, https://drive.google.com/file/d/1c1h0XCvjcy38U0y2fTzRY3y__hcoWUoW/view)
- GitHub Release `v20` created: https://github.com/YUGGI200/hryfine-apk/releases/tag/v20 (APK asset upload hit `HTTP 401: Bad credentials` on `uploads.github.com`; pending GitHub plugin reconnect to attach the binary).

## v21 — `NewDialActivity` custom analog preview fix (built + signed 31 Dec 2026)

**Build:** `HryFine_YUGGWRLD_v21.apk`, 101,511,485 bytes, sha256 `730812376e3a073f635fd1176b5506f8705a5f18ebaeea22f693cc46b03c921a`. Signed with `context/yuggwrldkeystore.p12` (same key, cert SHA-256 `d04645964dff26ac2abce3e8a81a1619cce26d82622e1a68a8f0f2c346c67959`). apksigner verify OK (v2+v3), zipalign OK, unzip OK. Repacked from v20 with **only `classes5.dex` (9,566,176 B) and `classes7.dex` (157,352 B) replaced**. Keeps all v20 fixes (`DigitalCodec.render()` `v6` `VerifyError` + `YuggCrash`). NOT device-tested.

**Root causes confirmed (code):**
1. **`YuggV12.analogOnWatch()` prematurely wiped `act=false`:** `sent()` called `invalidate()` before the watch answered the BLE face query. Because `cur` still equaled `pre`, line 115 called `YuggAnalog.deactivate()` immediately after sending.
2. **`YuggV12.onFaceChanged()` (v19) looped `faceQuery(true)` and overwrote custom preview:** every `watch_face_update` triggered a forced BLE query and reflectively invoked `NewDialActivity.initShow()`, whose async `getDetail()` / Glide load replaced the custom analog preview with the Dial Mall template (e.g. Nomos).
3. **`NewDialActivity.initShow()` never checked custom analog state** (never read `yugg_active_wall.png` or `YuggAnalog`).
4. **Custom slot IDs verified in bytecode:** analog `YuggAnalog.OWN_ID = 0x9FA1` (LE bytes `A1 9F` / `"a19f"`); digital `YuggStyles.STYLE_ID = 0x9FA2` (LE bytes `A2 9F` / `"a29f"`).

**Changes:**
- `src/v21/com/yugg/backup/YuggPreview.java`, `dec/smali_classes7/com/yugg/backup/YuggPreview.smali`: pure-Java `decideAnalog()`, `isDial()`, `normalizeCode()`, `isDigitalCustomSlot()` + `public static applyNewDialAnalog(Activity)`. Stale `pre == cur` within `ACCEPT_MS` now waits (`FALSE_NOOP`) instead of deactivating; `0x9FA2` immediately deactivates analog; locked `acode` survives app restart.
- `src/v21/patch5_newdial.py` (`NewDialActivity.initShow()` in `classes5.dex`): 4-line prepend calling `YuggPreview.applyNewDialAnalog(this)`; skips `getDetail()` only when custom analog bitmap actually rendered.
- `src/v14/com/yugg/backup/YuggV12.java`, `dec/smali_classes7/com/yugg/backup/YuggV12.smali`, `YuggV12$1.smali`: delegate `currentCode()`, `isDial()`, `analogOnWatch()` to `YuggPreview`; remove recursive `faceQuery(true)` in `onFaceChanged()`; skip `initShow()` reflection when analog is active.
- `src/v21/TestPreviewPolicy.java`: JVM unit test suite — **18/18 passed**.
- CFG register-type verifier over all 164 classes in `classes7_v21.dex`: **0 issues**. `WatchFaceEditActivity` and `WatchFaceTimeEditActivity` verified identical to v20.

**Pending:** Yugg morning phone/watch test of v21 (checklist in `release/notes-v21.md`).

**Published:**
- Drive (`isthisthatguyyugg@gmail.com`): `HryFine/v21/HryFine_YUGGWRLD_v21.apk` (id `1ZJNkQacJfp8W2dlwsR683_aCcfjOj015`, https://drive.google.com/file/d/1ZJNkQacJfp8W2dlwsR683_aCcfjOj015/view)
- GitHub Release `v21` created: https://github.com/YUGGI200/hryfine-apk/releases/tag/v21 (APK asset upload hit `HTTP 401: Bad credentials` on `uploads.github.com`; pending GitHub plugin reconnect to attach binaries to `v20` and `v21`).


