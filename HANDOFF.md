# HryFine APK — Universal Handoff (all AI agents)

**Last updated:** 31 Dec 2026
**Current build:** v14 — `HryFine_YUGGWRLD_v14.apk` (built + signed; GitHub Release `v14` tag exists, **APK asset NOT attached yet**)
**Next build:** v15 (only after v14 is attached and device-tested)
**Tested on a real phone/watch?** v13 was tested by Yugg (Section 4). v14 has NOT been installed or tested.
**Active task:** Attach `HryFine_YUGGWRLD_v14.apk` to GitHub Release `v14`, then Yugg tests it.
**Next step:** Upload the APK to Google Drive, then attach it to release `v14` with Section 12 (direct upload). Give Yugg the test checklist.

> **READ THIS FILE FIRST — it is the single source of truth.** Every agent MUST update it before finishing / before credits run low (Section 0).

---

## Latest checkpoint — 31 Dec 2026 (v14 built + signed; release tag live; APK asset pending)

**Done**
- Installed local tools under `tools/`: JDK 8/17, apktool 2.9.3, Android build-tools r30.0.3 (dx, zipalign, apksigner), `android-23.jar`, `DexTool` (dis/asm via apktool's shaded smali).
- Decoded the v13 release APK, disassembled `classes7.dex`, fixed P0-A and P0-B in `YuggV12.java` / `YuggHome.java` (sources now in `src/v14/`, build notes in `src/v14/BUILD_v14.md`), recompiled, spliced smali (160 classes; `YuggPickActivity` unchanged), reassembled `classes7.dex` (151,620 B, sha256 `8ee946540bbf331031d577795a3835545b276763993d6925610a1c7ef8727e3f`).
- Repacked: original v13 zip with only `classes7.dex` swapped, `zipalign -p -f 4`.
- **Signing key:** old `context/yugg.keystore` does NOT open with `Yugg!1256`. Yugg uploaded a new keystore to Drive (`LOVABLE/HryFine/Keystore Updated/yuggwrldkeystore.p12`). It opens with `Yugg!1256`, alias `yuggwrldkeystore`, and its certificate SHA-256 is `d04645964dff26ac2abce3e8a81a1619cce26d82622e1a68a8f0f2c346c67959` — **same key/cert as v13**. Copied to `context/yuggwrldkeystore.p12`.
- **v14 APK signed:** `HryFine_YUGGWRLD_v14.apk`, 100,924,209 bytes, sha256 `ff6c483a95fdcb675dddb634d799a46246178acb83685aad954c4dc4f47b1c97`. `apksigner verify` OK (v2+v3), signer cert matches v13, `zipalign -c -p 4` OK, `unzip -t` no errors, `classes7.dex` present.
- GitHub Release `v14` created (tag `v14`, title `HryFine YUGGWRLD v14`, notes = `release/notes-v14.md`): https://github.com/YUGGI200/hryfine-apk/releases/tag/v14
- Committed: `release/notes-v14.md`, `src/v14/BUILD_v14.md`, `src/v14/com/yugg/backup/YuggV12.java`, `src/v14/com/yugg/backup/YuggHome.java`, `context/yuggwrldkeystore.p12`, `context/README.md`, this file.

**Pending**
- Attach `HryFine_YUGGWRLD_v14.apk` to release `v14`. The release-asset upload tool only accepts files stored by this chat/project; a local workspace path is rejected (HTTP 403). The signed APK exists in this chat's `files/` folder and at `build/apk/HryFine_YUGGWRLD_v14.apk`. Workaround that worked for v13: Yugg uploads the APK to Google Drive, then `GOOGLEDRIVE_FIND_FILE` → `GOOGLEDRIVE_DOWNLOAD_FILE` → use the `s3url` path as `s3key` in `GITHUB_UPLOAD_RELEASE_ASSET`.
- Yugg installs v14 over v13 and tests the checklist in `release/notes-v14.md`.
- P1 (20 cleaned dials) not started; do it only after v14 is attached and tested.

---

## 0. RULES FOR EVERY AI AGENT (MANDATORY)

1. **MD FIRST.** Update this file (state block + Done / Pending / Next step) and commit to GitHub **before** credits/time run low. Reserve ~15–20 % for it.
2. **Do not burn credits reading files.** Read this file fully, then only what you need. Do not read old transcripts (deleted) or the whole 69 KB `HryFine_V13_handoff.md` (search it). Old chat transcripts were removed from `context/` on 30 Dec 2026; older detail of this handoff is in git history.
3. **Version labels are sequential.** Latest built is v14; next is v15.
4. **Signing key.** Use the SAME key always: `context/yuggwrldkeystore.p12`, alias `yuggwrldkeystore`, store/key password `Yugg!1256` (PKCS12). Cert SHA-256 `d04645964dff26ac2abce3e8a81a1619cce26d82622e1a68a8f0f2c346c67959`. Do NOT use the old `context/yugg.keystore` (does not open). Sign command: `apksigner sign --ks yuggwrldkeystore.p12 --ks-type PKCS12 --ks-pass pass:Yugg!1256 --key-pass pass:Yugg!1256 --ks-key-alias yuggwrldkeystore --out HryFine_YUGGWRLD_vN.apk aligned.apk`. Same key keeps login/pairing when installing over the old build.
5. **Never break working features** (Section 5).
6. **Verify before claiming.** Never say something works unless checked (JVM/parity test or Yugg's real-watch test). If not installed on a phone/watch, say so.
7. **After every build:** publish it as a GitHub Release (tag `vN`, APK asset) — Section 12 — and give Yugg a TEST checklist (do / expect / reply).
8. **On "continue":** take the next item of Section 11 in order. **On "TEST":** give the APK link + checklist.
9. **Dial edits must be byte-safe.** After any `.dial` edit, decode with an independent decoder and render it. Keep original inputs.
10. **Never publish the original app or decompiled code.** Repo is private.
11. **Talk to Yugg in plain language.** Phone only, casual tone is fine.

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
| `src/v14/` | v14 changed sources (`com/yugg/backup/YuggV12.java`, `YuggHome.java`) + `BUILD_v14.md`. |
| `v13-dials/` | 20 recovered dials (`source-bin/`, `original/`, `cleaned/`, scripts, `QA_REPORT.md`). |
| `context/` | `yuggwrldkeystore.p12` (working key), `yugg.keystore` (broken, ignore), v13 split zip, `Watch V6.zip`, `README.md`. |
| `release/` | `notes-v13.md`, `notes-v14.md` (APK parts go here for the workflow). |
| `.github/workflows/release.yml` | Publishes a Release from `release/`; first run stayed queued (no runner) — do not rely on it. |
| Releases | https://github.com/YUGGI200/hryfine-apk/releases — v13 live with APK; v14 tag live, APK asset pending. |

---

## 3. STATE OF v13 (built 28 Dec 2026)

- `HryFine_YUGGWRLD_v13.apk`, 100,956,977 bytes, sha256 `5bd453c80827259f33257ebcfb0fa7c9980c5fc7147c3bab3c0b65873b375242`, Release `v13` (asset attached).
- Contains: all v12 work (analog-preview flicker fix, numeral colour circle, send-only memory, DIY collection buttons/saves) + new Home screen (`WatchFaceEditActivity` redesigned by `YuggHome`: Digital + Analog previews side by side, per side Select picture / Restore default / Save to collection + Time & send / Hands & send, centered Restore from collection, bottom bar Home | Digital | Analog, red ✓ send button), Select picture → system gallery, Online wallpaper button on `OnlineDialActivity`, analog picture separate (`yugg_analog_picture.png`), 46 digital dials edge-cleaned, 9437 minutes fix (`YuggHome.fixEls`), 92EA date handling. 20 recovered dials not inside yet (P1).

### STATE OF v14 (built + signed 31 Dec 2026; NOT device-tested)

- `HryFine_YUGGWRLD_v14.apk`, 100,924,209 bytes, sha256 `ff6c483a95fdcb675dddb634d799a46246178acb83685aad954c4dc4f47b1c97`. Signed with the same key/cert as v13. Release `v14` tag live, asset pending.
- Built from the v13 APK zip with only `classes7.dex` replaced (all other entries byte-identical). See `src/v14/BUILD_v14.md`.
- **P0-A (live refresh):** `YuggV12.listen()` now also registers a broadcast receiver for `com.lianhezhuli.hyfit.watch_face_update` and `Application.ActivityLifecycleCallbacks` (onResume of `WatchFaceEditActivity`/`NewDialActivity` → `onFaceChanged()` + forced face query). Added `faceQuery(boolean force)` and `QUERY_GAP=4000`. `Holder.run` queries periodically. `sync()` still skips attaching `Holder` on Home but no longer before `listen()`, and calls `YuggHome.onWatchCheck()`. `invalidate()` calls `YuggHome.onWatchCheck()`. `YuggHome.Ui.run()` now redraws Home every tick (window-focus gate removed from refresh; query still gated by focus). `YuggHome.onWatchCheck()` / `Ui.force()` added.
- **P0-B (family rule):** `analogOnWatch()` no longer treats a missing code as analog; accepts the pushed dial id (`isDial`) or a new code only within `ACCEPT_MS=120000` after an analog push (`apre` stored before push), locks it as `acode`, and clears with `YuggAnalog.deactivate()` when the code changes; `apre==null` stores a baseline instead of accepting. `sent()` stores `apre` and queries again. `YuggHome.sentStyle()`/`sentDiy()` now call `digitalSent()`: clears analog override (`YuggAnalog.deactivate()`), forces face query + delayed queries (1800/6000 ms), calls `onWatchCheck()`.
- All v11/v12/v13 features kept. P1 dials not added.

---

## 4. v13 TEST FEEDBACK FROM YUGG (30 Dec 2026) — fixed in v14 (unverified on device)

**P0-A — Watch face does not change "live".** The current face in the app updates only after leaving the page and coming back. Fix: refresh on the face broadcast, `key_watch_face_setting` pref change, onResume, and the 1 s ticker; query the face after every push; recompute override/previews on every refresh. → done in v14 (see Section 3).

**P0-B — Family rule.** Digital (stock/DIY `WatchFaceEditActivity` + `CustomizeWatchFaceBean` + `watch_face_edit_*` preview) and digital styles/custom digital pushes (0x9FA2) are ONE family and override each other; Analog (0x9FA1 / analog templates / own picture) is a separate space. When watch shows digital, no analog preview (and vice versa). Sending analog must not erase digital state; sending digital must not erase analog state. → done in v14 (see Section 3).

**Other items still to verify / open:** B2 numeral colour circle + hex (verify); B3 remember ONLY what was last sent (verify); B4 DIY collection buttons (verify); B5 separate pictures (verify); B6 9437 minutes, 92EA date (verify on watch), glyph transparency key; B7 20 recovered dials (P1) and month/year elements.

---

## 5. VERIFIED WORKING (v11 baseline — keep it)

User confirmed on the watch: ads gone; colour wheel; draggable Export/Import/Push bar; Analog tab (31 hand styles, hand colours, wallpaper or dial art, size/slot options, numerals layer with colour, collection save/restore, long-press reset); Styles tab (79 digital dials with user wallpaper, Time/Date/Weekday colours, Move elements editor, collection); DIY page Save/Restore; sending analog and styles; watch storage fine; Move elements perfect; collection saves. v12/v13/v14 features are NOT device-confirmed.

---

## 6. BUILD PIPELINE (proven)

- Decode v13 release APK keeping dex: `apktool d -s -f <apk>`.
- `com.yugg.backup` Java: compile `javac --release 8 -cp android-23.jar`, `dx --dex`, disassemble with `DexTool dis`, splice smali, reassemble with `DexTool asm <dir> <out.dex> 24` (apktool 2.9.3 shaded smali). v14 way: replace only the changed .smali classes in decoded `classes7.dex` smali, then swap that dex into the original zip. Exact steps: `src/v14/BUILD_v14.md`.
- Older way: zip `classes5.dex` + `classes7.dex` + `assets/` into apktool-built apk, `zipalign -p 4`, sign.
- **Keystore:** `context/yuggwrldkeystore.p12`, alias `yuggwrldkeystore`, pass `Yugg!1256` (Section 0 rule 4).
- Manifest/activity facts (for reference): ContentProvider `com.yugg.backup.YuggInit`, activities `YuggHelperActivity`, `YuggPickActivity`; permission `MANAGE_EXTERNAL_STORAGE`; `classes5.dex` smali hooks in `HryFine_V13_handoff.md` (`v12/patch.py`, `v13/patch.py`).
- Assets: `assets/yugg/analog` (31), `assets/yugg/digital` (79), `assets/yugg/marks` (17).

---

## 7. VERIFIED APP INTERNALS

- Upload: `OTAUtils(Context, type, mode, ...)`. Dial Mall push = `(5, 1, byte[] data, "", false)`; DIY wallpaper = `(2, 1, String path, title, false, is8Bytes)`. Callback `OTAUtils$Callback: progress(int), OTAFinish(), OTAError()`.
- After DIY bg: `SettingIssuedUtils.setCustomWatchFace8(bean)` if `BleDataUtils.is8Bytes`, else `setCustomWatchFace(bean)` via `NotifyWriteUtils.getInstance().write(byte[])`. `CustomizeWatchFaceBean`: `faceCode, timeX, timeY, color, aboveTime, belowTime, bgUpdate`.
- Face code: `WatchFaceBean.getCurrentCode()` stored under `SpUtils "key_watch_face_setting"` (app prefs `yscoco_small_shar`, field `currentCode`). App broadcasts `com.lianhezhuli.hyfit.watch_face_update`.
- Face query: group `0x0F`, command 1 (`IssuedUtil.getSendByte((byte)15,(byte)1)`).
- Custom slots: analog `0x9FA1`, digital styles `0x9FA2`. Dial ids in memory little-endian (e.g. `0x9FA1` → `a19f`).
- Key view ids: DIY `watch_face_edit_selected_img`, `watch_face_edit_time_area_ll`, `watch_face_edit_reset_tv`, `watch_face_edit_select_tv`, `watch_face_edit_text_color_rg`, `watch_face_edit_preview_rl`, `watch_face_edit_save_tv`; Dial `new_dial_preview_img`, `new_dial_time_area_ll`; Time location `WatchFaceTimeEditActivity` (`previewImg`, `swatchesColors`, `swatchesSelectColor`, `selectedColor`).
- DIY wallpaper limit ≈ 30 KB compressed. BLE frame `df 00 <len> <crc> <group> <dir> <cmd> 00 <payload>`; ack `fd 00 05 <crc> <group> <cmd> 00 04 01`.
- Stored dial text encoding: base64 with `=` `+` `/` swapped for md5 hex of `ZZ22` / `Z22Z` / `XGHJ`.

---

## 8. DIAL FILE FORMAT (short; full detail in `HryFine_V13_handoff.md` + `v13-dials/dial.py`)

- `.dial` container: bytes 0–1 id (LE), byte 2 layout version, u32@8 `hdr`, u32@12 `cnt`; entries `cnt × 16 B` at `hdr`, data base `B = hdr + cnt*16`. Entry: `[0]` type (`0x0a` RLE image, `0x0b` sprite), `[1]` table bytes, u16 w @4, u16 h @6, u32 size @8, u32 offset @12 (from B).
- Type 0x0a: `[nt table RGB565 BE]` + RLE payload (`00–3F` literal, `40–7F` table run, `80–BF` explicit colour, `C0–FF` table repeat). Pure `0x0000` transparent for elements (not background).
- Analog dials: layout 1, entry 0 = 128×160 background, then hour/minute/second × 16 sprite frames (NW quadrant, mirrored for other quadrants; pivot 63.5, 79.5).
- Digital dials: layout ≥ 3, 80-byte records in `0x80..hdr`; kinds 1 hour, 2 minute, 4 colon, 8 date, 9 weekday (Sunday first); groups by identical size (10 digits, 7 weekday, 1 colon). ~245 other kinds undecoded (month/year etc.).
- Background limit: library max 31,530 B; our limit 31,000 (small 14,000). `DialCodec.fitLevel/quantize` drop colour bits to fit.

---

## 9. MY CODE (package `com.yugg.backup`)

- v11: `DialCodec`, `DigitalCodec`, `YuggBackup`, `YuggAnalog`, `YuggStyles`, `YuggInit`, `YuggHelperActivity` (sources in `HryFine_V13_handoff.md`).
- v12: `YuggV12` (preview override, send-only memory, DIY collection buttons, numeral circle).
- v13: `YuggHome`, `YuggPickActivity` (v13 source in `HryFine_V13_handoff.md`; v14 `YuggV12`/`YuggHome` in `src/v14/`).
- Engine is pure Java; test changes on JVM/Python parity scripts before building.

---

## 10. DIAL EDGE-CLEAN-UP

46 dials cleaned in v13 (`clean.py` in archive). 20 recovered dials cleaned by `v13-dials/process_missing.py` (not in APK yet). Full leftover role list is in the 30 Dec handoff (git history) and `v13-dials/QA_REPORT.md`. Analog numeral layers already cleaned (`assets/yugg/marks`).

---

## 11. PENDING WORK — ORDERED (v14 onwards)

**P0 — Fix v13 issues (Section 4).**
1. Live face refresh. → code in v14; **device test pending**.
2. Face family rule. → code in v14; **device test pending**.
3. Verify B2–B5 on device with v14.

**P1 — Integrate the 20 recovered cleaned dials** (`v13-dials/cleaned/`: 8D9E, 8DA2, 9231, 9232, 929C, 929D, 929F, 92BC, 92BD, 92BE, 92DB, 92E9, 92EE, 92EF, 92F0, 92F1, 9309, 9432, 943C, 9448) into `assets/yugg/digital/`. Do only after v14 is attached and tested.

**P2 — Dial bugs:** B6 9437 minutes (v12/v13 `fixEls` — verify), 92EA date/black-glyph key (per-dial/group transparency exception); B7 month/year elements, remaining unsupported dials.

**P3 — Digital tab merge:** Digital tab = Styles merged; first style "Default" (stock digital over picture; "Move elements" becomes "Time location" opening existing activity without bottom bar, with X, tick, preview, palette icon + "Content above time"/"Content below time" buttons); last style "Custom" with zoom/resize (two-finger) and delete element (long-press > 4.5 s + confirm); buttons row Move elements, Reset, Save to collection, "Add timely elements".

**P4 — Timely elements pop-up:** day, date, month, year, AM/PM, seconds… style row + colour circle/hex; replaces existing; dustbin with confirm.

**P5 — Add elements pop-up (digital + analog):** battery, steps, distance, heart rate, blood pressure, weather, Bluetooth, app icons, progress bars, seconds; style rows, colour, dustbin; battery row has "Upload custom" tile. Needs element layout decode (donor record + image group copy, fix hdr/cnt/table). Live data from app/watch.

**P6 — "Both" mode:** "+" between Home previews opens one big preview with a switch; one face active; build last.

**P7 — 24h / raise-to-wake:** firmware ignores; keep last or drop.

---

## 12. GITHUB RELEASES

Each release: tag `vN`, title `HryFine YUGGWRLD vN`, asset `HryFine_YUGGWRLD_vN.apk` + notes. Link pattern: `https://github.com/YUGGI200/hryfine-apk/releases/download/vN/HryFine_YUGGWRLD_vN.apk`.

- **v13 LIVE** (asset 100,956,977 B, sha256 `5bd453c8…`).
- **v14 tag LIVE, asset PENDING** (https://github.com/YUGGI200/hryfine-apk/releases/tag/v14). APK to attach: 100,924,209 B, sha256 `ff6c483a95fdcb675dddb634d799a46246178acb83685aad954c4dc4f47b1c97`.
- `.github/workflows/release.yml` stayed queued with no runner on 30 Dec; do not wait on it.

**Direct upload method (no Actions):**
1. Put the APK on Google Drive. `GOOGLEDRIVE_FIND_FILE` (`name contains 'HryFine_YUGGWRLD_vN.apk'`) → `GOOGLEDRIVE_DOWNLOAD_FILE` → take `downloaded_file_content.s3url`; `s3key` = URL path after the host (no query), e.g. `project_scope/.../files/xxxx.apk`.
2. `GITHUB_CREATE_A_RELEASE` (tag `vN`, name `HryFine YUGGWRLD vN`, body = notes, `target_commitish: main`) → capture `id`.
3. `GITHUB_UPLOAD_RELEASE_ASSET` with `release_id`, `content_type: application/vnd.android.package-archive`, `asset: {name, mimetype, s3key}`.
4. Verify returned `digest` = APK sha256 and `size` = file size.

**Note (31 Dec 2026):** the asset upload tool rejects local workspace paths and Drive `s3url`s from other sessions (Apollo 403 "file key does not belong to this project or session"). Only a file obtained by a Drive download in the current session worked before (v13).

---

## 13. LESSONS

- Write this MD before credits run low (Lovable failed here; Antigravity wasted credits re-reading).
- Old "20 dials" attachments were old versions — use `v13-dials/cleaned/`.
- "Relighting" glyphs caused blank time in an early v13 build — removed. Do not reintroduce without a watch test.
- Watch reports face codes differently for DIY faces — accept the new code reported after a push.
- Watch firmware ignores 24h / raise-to-wake.
- Never break the same-key rule: a differently signed APK will not install over the old build.
- Never claim watch-tested without a real test.
- The old `context/yugg.keystore` does not open; the working key is `context/yuggwrldkeystore.p12` (same cert as v13).

---

## 14. CHANGELOG / SESSION LOG

- **28 Dec 2026 — v13 built** (Lovable + Claude).
- **30 Dec 2026 — repo cleanup + handoff**, v13 GitHub Release published (asset attached, sha256 verified).
- **31 Dec 2026 — Antigravity login-loop checkpoint:** no Antigravity code commit or v14 APK found; rebuild from v13 release APK.
- **31 Dec 2026 — V13 APK verified + P0 source review** (full text in git history).
- **31 Dec 2026 — v14 built + signed:** P0-A/P0-B fixed in `YuggV12.java`/`YuggHome.java`, `classes7.dex` rebuilt, v14 APK signed with the new working keystore (same cert as v13), Release `v14` created with notes, sources and build notes committed under `src/v14/`. APK asset still pending (see checkpoint).
