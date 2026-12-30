# HryFine APK — Universal Handoff (all AI agents)

**Last updated:** 31 Dec 2026
**Current build:** v13 — `HryFine_YUGGWRLD_v13.apk` (GitHub Release `v13`, APK asset attached)
**Next build:** v14
**Testing status:** Yugg tested v13 on the phone/watch and reported P0-A/P0-B in Section 4. The uploaded v13 APK's SHA-256 and ZIP CRCs were verified. v14 has not been built or device-tested.
**Active task:** Fix P0-A live refresh and P0-B digital/analog family tracking using the actual v13 APK as the rebuild source.
**Next step:** Use a build-capable environment with the Android APK toolchain, decode the attached/release v13 APK using Section 6, apply the P0 fixes, and verify the rebuilt APK before publishing v14.

### Latest session checkpoint — 31 Dec 2026 (V13 APK verified; source-level P0 review)

**Done**
- Yugg attached `HryFine_YUGGWRLD_v13.apk`; verified its SHA-256 exactly matches the official GitHub v13 release digest: `5bd453c80827259f33257ebcfb0fa7c9980c5fc7147c3bab3c0b65873b375242`.
- Verified ZIP integrity (all entries pass CRC); 4,402 entries; seven DEX files.
- Confirmed `classes7.dex` contains the injected `com.yugg.backup` class identifiers and relevant strings. The DEX was not disassembled in this runtime; method-level findings below are cross-checked against the V13 source and patch snippets embedded in `HryFine_V13_handoff.md`.
- Extracted the certificate from `META-INF/YUGGWRLD.RSA`; SHA-256 fingerprint is `D04645964DFF26AC2ABCE3E8A81A1619CCE26D82622E1A68A8F0F2C346C67959`. The keystore-to-APK certificate match has not yet been checked. Standard `jarsigner` output includes warnings for entries not signed in its JarInputStream pass; a full Android APK signature verification with `apksigner` has not been run because `apksigner` is unavailable here.
- Confirmed APK assets: 79 digital dials, 31 analog dials, and 17 numeral layers. All 20 recovered cleaned dials listed in Section 11 are absent from this v13 APK, as expected for P1.
- Cross-checked P0-A source-level causes:
  - V13's patch script prepends an early return to `YuggV12.sync(Activity)` for `WatchFaceEditActivity` (DIY/Home). This prevents the DIY screen from attaching the `Holder` ticker and registering the SharedPreferences face listener.
  - `YuggV12.listen()` registers only a SharedPreferences listener; it does not directly register for `com.lianhezhuli.hyfit.watch_face_update`.
  - The `Holder` ticker already runs once attached, so removing the DIY early return is necessary but not sufficient: lifecycle refresh/query and broadcast-driven invalidation still need to be wired.
- Cross-checked P0-B source-level causes:
  - `analogOnWatch()` returns true when the current face code is missing and has a permissive 120-second fallback that can lock an unrelated newly reported code as analog.
  - `YuggHome.sentStyle()` and `sentDiy()` only update `dlast`; they do not clear the analog-active tracking when a digital-family send completes.
  - The fix must clear only analog-active tracking on a confirmed digital send, preserving the independent analog settings/picture for later use.

**Pending**
- P0-A: remove the DIY early return from `YuggV12.sync`; ensure holder/ticker and preference listener are active on both DIY/Home and Dial screens; query/refresh on resume and after face-info updates; add a safe direct broadcast refresh hook.
- P0-B: accept an analog code only from a post-push watch report (new code differs from pre-push, or equals the pushed analog dial ID/custom slot); show analog only while current code equals the accepted analog code; clear the override immediately when the code changes. Digital DIY/custom and digital styles remain one family.
- Verify B2–B5 and Home/Dial/DIY collection and picture flows.
- Build v14 with the existing signing identity, verify the signing certificate matches v13, publish Release `v14`, and give Yugg a TEST checklist.
- P1: integrate the 20 recovered cleaned dials after P0.

**Blockers**
- Antigravity was stuck in a login loop and did not complete/push its work.
- This runtime does not have `apktool`, `smali/baksmali`, `android-23.jar`, `dx/d8`, `zipalign`, or `apksigner`. The APK has been integrity-checked, but it has not been decoded, patched, rebuilt, or re-signed here.
- No v14 code change or APK exists yet. v13 has been device-tested by Yugg; v14 has not been built or device-tested.

**Next step**
- Continue from the uploaded/GitHub v13 APK in a build-capable environment. Follow Section 6; do not ask Yugg for a pre-existing decoded source tree. Implement and verify P0 before P1, preserve the existing signing identity, and do not publish an untested build as watch-verified.

> **READ THIS FILE FIRST — it is the single source of truth.**
> This file is written for any AI agent (Gemini, Claude, ChatGPT, Antigravity, Lovable, Freebuff…).
> Every agent MUST update this file before finishing / before credits run low. See Section 0.

---

## 0. RULES FOR EVERY AI AGENT (MANDATORY)

1. **MD FIRST — MD completion is compulsory.** Update this file (state block at the top + Done / Pending / Blockers / Next step) and commit it to GitHub **before** your credits or time run low. Reserve the last ~15–20 % of your credits/time for this. Do **not** spend everything on coding and leave the MD stale. Lovable did exactly that (ran out of credits before writing the handoff) — do not repeat it. If you make any code change, update the "State of vN" section in the same session.
2. **Do not burn credits reading files.** Read this file fully. Then read only the files you need. Do NOT read old chat transcripts, PDFs, or the whole 69 KB archive `HryFine_V13_handoff.md` from top to bottom — search it (grep / code_search) for the function or section you need. Antigravity burned 94 % of a week of credits just reading files. The dial format and app internals below are already verified — do not re-derive them.
3. **Version labels are sequential.** Latest shipped build is **v13**; next is **v14**. Never reuse a version number.
4. **Signing key.** Always sign with the SAME key: `context/yugg.keystore`, alias `yugg`, store/key password `Yugg!1256`. Same key keeps login/pairing when the APK installs over the old build. Never replace the keystore. V13 certificate SHA-256 starts `d04645964dff26ac`.
5. **Never break working features.** v11 baseline, v12 and v13 features listed in Section 5/6 must keep working.
6. **Verify before claiming.** Never say something works unless it was checked (JVM/parity test, or Yugg's real-watch test). If a build was not installed on a phone/watch, say so.
7. **After every build:** publish it as a GitHub Release (tag `vN`, APK asset) — Section 12 — and give Yugg a **TEST checklist**: what to do / what to expect / what to reply.
8. **On "continue":** take the next item of Section 11 in order. **On "TEST":** give the APK link + checklist.
9. **Dial file edits must be byte-safe.** After any `.dial` edit, decode the result with an independent decoder and render it. Keep original inputs.
10. **Never publish the original app or decompiled code.** This repo is private; keep it private.
11. **Talk to Yugg in plain language** (see Section 1). No PC, phone only, casual tone is fine.

### Update template (copy into the top of this file each session)

```
**Last updated:** <date>
**Current build:** vN — <apk name> (GitHub Release `vN`)
**Next build:** vN+1
**Tested on a real phone/watch?** <yes/no + what Yugg reported>
**Active task:** <one line>
**Next step:** Section 11 item <X>
```

---

## 1. WHO / ENVIRONMENT

- User: **Yugg**, Mumbai. Casual tone is fine. Plain words, short sentences. Phone only — **no PC**.
- Phone: Redmi Note 8 Pro, Android 9.
- Watch: **i8 Pro Max** — test watch (OK to break), screen **128×160**, chip very likely **Bluetrum AB568X**. A second identical watch is the main watch.
- App: **com.lianhezhuli.hyfit** (HryFit / HryFine) **v3.8.26**.
- Output the user wants: complete, ready-to-use APK + release link + test checklist.
- 24-hour switch and raise-to-wake: **the watch firmware ignores them.** User said do not spend effort. Keep last (Section 11, P7) or drop.

---

## 2. REPOSITORY MAP (`YUGGI200/hryfine-apk`, private, branch `main`)

| Path | What it is |
|---|---|
| `HANDOFF.md` | **This file** — single source of truth. Read first, update always. |
| `AGENTS.md` | Short mandatory rules + pointer to this file (auto-read by coding agents). |
| `README.md` | Short project overview + release download links. |
| `HryFine_V13_handoff.md` | Archive: Lovable's v13 handoff with **full source dumps** of YuggHome.java, YuggPickActivity.java, YuggV12.java, patches (`patch.py`), cleaner (`clean.py`), `dial.py`. Long — search it, do not read it all. |
| `v13-dials/` | **20 recovered dials** from `Watch V6.zip`: `source-bin/` (app-cache `.bin`), `original/` (restored `.dial`), `cleaned/` (edge-cleaned `.dial`), `process_missing.py`, `test_cleaned.py`, `dial.py`, `clean.py`, `QA_REPORT.md`, `cleaned/processing-report.json`. |
| `context/` | `yugg.keystore` (signing key), `HryFine_YUGGWRLD_v13.zip.001…005` (split zip that contains the v13 APK), `Watch V6.zip` (source of the 20 dials), `README.md` (notes). Old chat transcripts were removed 30 Dec 2026 (see Section 14). |
| `release/` | Release notes (`notes-vN.md`) and split APK parts for the release workflow. |
| `.github/workflows/release.yml` | Builds a GitHub Release + APK asset from `release/` (or the v13 zip in `context/`). |
| Releases | https://github.com/YUGGI200/hryfine-apk/releases — v13 APK is attached there. |

**Not in this repo:** the complete decompiled working tree / build scripts of the app. The APK is the only compiled artifact; sources for the `com.yugg.backup` classes are in `HryFine_V13_handoff.md`. Rebuild by decoding `HryFine_YUGGWRLD_v13.apk` with apktool (Section 6).

---

## 3. STATE OF v13 (built 28 Dec 2026)

- File: `HryFine_YUGGWRLD_v13.apk`, **100,956,977 bytes**
- SHA-256: `5bd453c80827259f33257ebcfb0fa7c9980c5fc7147c3bab3c0b65873b375242`
- Signed with `context/yugg.keystore` (alias `yugg`); cert SHA-256 starts `d04645964dff26ac`.
- **Published as GitHub Release `v13`** (30 Dec 2026): https://github.com/YUGGI200/hryfine-apk/releases/tag/v13 — asset `HryFine_YUGGWRLD_v13.apk`, GitHub digest matches the SHA-256 above.
- **Not run on any phone or watch yet.**

What v13 contains (per Lovable's handoff; not device-verified):
- All v12 work: analog-preview flicker fix, numeral colour circle, "remember only what was sent", DIY collection buttons/saves.
- New **Home screen** (`WatchFaceEditActivity` redesigned by `YuggHome`): Digital + Analog previews side by side, per side Select picture / Restore default / Save to collection + "Time & send" / "Hands & send", one centered "Restore from collection", bottom bar **Home | Digital | Analog**, round red ✓ send button.
- **Select picture** calls the app's own picker handler directly (system gallery), skipping the "Online wallpaper / Select picture" popup. **Online wallpaper** button added to the Dial Mall (`OnlineDialActivity`), bottom-right.
- **Analog picture is separate** (`YuggPickActivity` → UCrop 4:5 → `yugg_analog_picture.png`); `YuggHome.wallpaper()` + smali hook in `YuggAnalog.loadWallpaper` keep the two pictures apart; `YuggV12.sync` disabled on the DIY page because `YuggHome` owns it.
- **46 digital dials edge-cleaned** (old background "glue" removed); 9437 minutes fixed in memory (`YuggHome.fixEls`); 92EA date inversion handled in the cleaner. A first v13 build had blank time on some dials from "glyph relighting" — relighting was removed.
- **Not integrated yet:** the 20 recovered dials in `v13-dials/cleaned/` (Section 11, P1).

---

## 4. v13 TEST FEEDBACK FROM YUGG (30 Dec 2026) — FIX FIRST in v14

Yugg tested v13 on the watch/phone and reported (fix these first):

**P0-A — Watch face does not change "live".**
The current watch face shown in the app does not update by itself in real time. Yugg has to leave the page and come back for it to change/refresh.
Fix direction:
- Refresh immediately on `onResume`, on the broadcast `com.lianhezhuli.hyfit.watch_face_update`, on the `key_watch_face_setting` SharedPreferences change, and on a 1-second ticker (previews/clock/hands must tick without leaving the page).
- Do not wait only on the 5-second `queryFace()` gate while `act` is true; query the face after every push and while any face screen is visible.
- Make the analog/digital override and the preview images recompute on every refresh, not only on first attach.

**P0-B — Face family rule is wrong. Digital (DIY/custom) and digital styles are ONE family; Analog is a separate space.**
- The **digital family** = the stock/DIY digital face (`WatchFaceEditActivity` + `CustomizeWatchFaceBean` + `watch_face_edit_*` preview) **and** the digital styles/custom digital dial pushes (0x9FA2 / digital dials). They are equal and they **override each other**: whichever was sent last is the current digital face. There is no separate "custom" third face.
- The **analog family** is separate and has its own space (analog templates / 0x9FA1 analog custom slot, its own picture and settings). Sending analog must not change or erase the saved digital state; sending digital must not erase analog state. When the watch shows a digital face, no analog preview may be shown (and vice-versa).
- v13 detects "analog on watch" with `act` + `acode`/`apre`/`adial` in `YuggV12.analogOnWatch()`. That rule is not right yet. Rebuild it:
  - Record the watch's **new reported face code** after every push (accept it when it differs from the pre-push code or equals the pushed dial id) and store it.
  - Analog is active **only** while the watch's current face code equals that accepted analog code (or the pushed analog dial id / custom slot). Clear the analog override the moment the code changes.
  - Digital is the default family. The Home "Digital" preview must show the latest digital choice: stock/DIY (app preview) or the digital style that is on the watch — and it must follow the live watch face.
  - The override must apply on resume with no flicker.
- Also check the "custom watch face section" flows: Select picture on each side, Restore default, Save to collection, Restore from collection, Time & send / Hands & send, and the Dial/DIY pages showing the correct active face. Analog side picture must not trigger the digital `updateFaceBg(String)` push.

**Other items from the original prompt still open/buggy:**
- **B2** Numeral colour as a colour circle + hex like hand colours (`YuggV12.decorate` was added; verify).
- **B3** Remember ONLY what was last sent to the watch (style, tints, marks, wallpaper flag, moves). Unsent edits live in memory only and are lost when the app is killed. Verify on device.
- **B4** DIY collection buttons overlapped / digital save flaky (v13 Home replaced them; verify).
- **B5** Shared picture between digital DIY and analog (v13 split them; verify).
- **B6** 9437 digital dial missing minutes; 92EA date draws wrong (black glyph centre treated as transparent — glyphs are pure black there; transparency rule needs a per-dial/group exception). Investigate whether the watch really uses 0x0000 as key.
- **B7** Remaining 20 of 99 digital dials unsupported (<3 known elements) and month/year elements not recognised. The 20 missing dials are now recovered & cleaned in `v13-dials/cleaned/` (not yet in the APK).

---

## 5. VERIFIED WORKING (v11 baseline — keep it)

User confirmed on the watch: ads gone; colour wheel; draggable Export/Import/Push bar; Analog tab (31 hand styles, hand colours, wallpaper or dial art, size/slot options, numerals layer with colour, collection save/restore, long-press reset); Styles tab (79 digital dials with user wallpaper, Time/Date/Weekday colours, Move elements editor, collection); DIY page Save/Restore; sending analog and styles; watch storage fine; Move elements perfect; save to collection in Styles/Analog.

v12/v13 work is coded but **not device-confirmed** (see Section 3, Section 4).

---

## 6. BUILD PIPELINE (proven)

- Decode: `java -jar apktool.jar d -s -f <apk>` (keeps original dex untouched). Rebuild: `apktool b`.
- My code is plain Java (`com.yugg.backup`): compile `javac --release 8 -cp android-23.jar`, convert with `dx` → one extra dex `classes7.dex`, add to the APK.
- Manifest edits: ContentProvider `com.yugg.backup.YuggInit` (starts the code before `Application.onCreate`, no app-code patch needed), activity `com.yugg.backup.YuggHelperActivity` (permission/file/folder pickers), `YuggPickActivity` (translucent, analog picture picker), permission `MANAGE_EXTERNAL_STORAGE`.
- App code patched in smali (`classes5.dex`) and re-assembled with apktool's SmaliBuilder: `brut.androlib.src.SmaliBuilder.build(ExtFile dir, File dex, 24)`, then swapped into the APK. Patches so far:
  - `AdHelper.isShow*` / `isAdShow` → `false` (7 methods).
  - Both swatch screens call `YuggBackup.swatches()` / `pickColor()`.
  - `DeviceSettingActivity` forces `isShowHourUnitSwitch` and `isSupportRaiseWake` true.
  - `MBleManager.writeData` and `NotifyWriteUtils.dataHandle` call `logTx` / `logRx` (`ble_log.txt` in app files).
  - `OTAUtils` constructors call `YuggBackup.onOta(type)`.
  - v12/v13 hooks: see `v12/patch.py` and `v13/patch.py` in `HryFine_V13_handoff.md` (YuggV12 hooks into `YuggAnalog`, `YuggStyles`, `YuggBackup`; YuggHome hooks into `YuggBackup.attach`, `YuggAnalog.loadWallpaper`; YuggPickActivity added to manifest; `DigitalCodec.elements` calls `YuggHome.fixEls`).
- Package: zip `classes5.dex` + `classes7.dex` + `assets/` into the apktool-built apk, `zipalign -p 4`, `apksigner sign` with `context/yugg.keystore` (alias `yugg`, password `Yugg!1256`).
- **Assets in the APK:** `assets/yugg/analog` (31 dials), `assets/yugg/digital` (79 v11 dials, 46 edge-cleaned in v13), `assets/yugg/marks` (17 cleaned numeral layers as RGBA PNG).
- Latest shipped build: **v13** (`HryFine_YUGGWRLD_v13.apk`). Next: **v14**.
- To rebuild from this repo alone: get `HryFine_YUGGWRLD_v13.apk` from the `v13` release, `apktool d -s -f` it, patch smali + `classes7` sources (from `HryFine_V13_handoff.md`), add the 20 cleaned dials into `assets/yugg/digital/`, rebuild, align, sign with the same key.

---

## 7. VERIFIED APP INTERNALS

- Two upload channels: `OTAUtils(Context, type, mode, ...)`. Dial Mall push = `(5, 1, byte[] data, "", false)`: stored dial, takes watch storage. DIY wallpaper = `(2, 1, String path, title, false, is8Bytes)`: background image for the watch's built-in digital DIY face. `OTAUtils` starts sending in its constructor; then `setCallback(OTAUtils$Callback: progress(int), OTAFinish(), OTAError())`.
- Settings after DIY bg: `SettingIssuedUtils.setCustomWatchFace8(bean)` if `BleDataUtils.is8Bytes`, else `setCustomWatchFace(bean)` → `NotifyWriteUtils.getInstance().write(byte[])`. `CustomizeWatchFaceBean` fields: `faceCode, timeX, timeY, color, aboveTime, belowTime, bgUpdate`.
- Dial page (`NewDialActivity`): current watch face code = `WatchFaceBean.getCurrentCode()`, stored by `SpUtils.getShareData("key_watch_face_setting", WatchFaceBean.class)`. If it equals `CustomizeWatchFaceBean.faceCode`, the page shows the custom face (paper picture + time overlay), else a store dial by code. The app broadcasts `com.lianhezhuli.hyfit.watch_face_update` (global `sendBroadcast`). The app refreshes only on request (no real time).
- Key view ids: DIY page `watch_face_edit_selected_img`, `watch_face_edit_time_area_ll`, `watch_face_edit_reset_tv`, `watch_face_edit_select_tv`, `watch_face_edit_text_color_rg`, `watch_face_edit_preview_rl`, `watch_face_edit_save_tv`; Dial page `new_dial_preview_img`, `new_dial_time_area_ll`. Time location page = `WatchFaceTimeEditActivity` (`previewImg`, `swatchesColors`, `swatchesSelectColor`, `selectedColor`; private `setTimeTextColor(int)`). Shared colour palette: `R.array` `0x7f030013`, slot 116 used for custom colours.
- DIY wallpaper limit in app ≈ 30 KB compressed ("image size exceeds the limit").
- BLE frame: `df 00 <len> <crc> <group> <dir> <cmd> 00 <payload>`; ack `fd 00 05 <crc> <group> <cmd> 00 04 01`. 24h command = group 02 cmd 1a. Watch acks everything but ignores 24h / raise-to-wake (no firmware support).
- Face query command: group `0x0F`, command 1 (`IssuedUtil.getSendByte((byte)15, (byte)1)`).
- "Sending a face from the analog panel" uses dial id `0x9FA1`; digital styles custom slot = `0x9FA2`. Stored dial text encoding: replace `=` `+` `/` of base64 with md5 hex of `ZZ22` / `Z22Z` / `XGHJ`; decode by swapping tokens back.

---

## 8. DIAL FILE FORMAT (reverse-engineered, tested on 130 dials)

- `.dial` = raw container bytes (this is what `v13-dials/*` scripts parse and what `assets/yugg/*` store). The app-cache `.bin` is the encoded text form above.
- **Container:** bytes 0–1 = dial id (little-endian, e.g. `cf 92` = 0x92CF); byte 2 = layout/element-count version; `u32` at 8 = `hdr` (entry-table offset); `u32` at 12 = `cnt`. Entry table at `hdr`, `cnt` × 16 bytes; data base `B = hdr + cnt*16`. Entry: `[0]`=type (`0x0a` RLE image, `0x0b` sprite), `[1]`=colour-table bytes (`nt`), `u16 w` at 4, `u16 h` at 6, `u32 size` at 8, `u32 offset` at 12 (relative to `B`). No checksum/total-length field found; replacing one blob and shifting later offsets is safe (tested; watch accepted edited NOMOS and Styles builds).
- **Type 0x0a blob** = `[nt bytes table (RGB565 big-endian)]` + payload of `sz` bytes. Codes: `00–3F` literal N pixels (2 bytes each, BE RGB565); `40–7F` = `(code&15)` px of `table[(code>>4)&3]`; `80–BF` = `(code&63)` px of explicit colour (2 bytes follow); `C0–FF` = `table[code&63]` repeated by next byte (1–255). Runs cross rows. Table max 64 colours. Pure `0x0000` is TRANSPARENT for element images (NOT for the 128×160 background). App's own encoder: JPEG round trip then vendor RLE (`libbmp_rle`); my `DialCodec.encodeRle` is smaller and round-trips exactly.
- **Type 0x0b sprite blob** = `[cx][rows nb][nb × (x0,width,off16)][table nt][payload]`; row y = `cx + index`; same pixel codes. Entry `size` counts only payload, so blob length = `2 + 4*nb + nt + sz`. Opaque pixels only (shape = rows).
- **Analog dials** (layout 1, 49 or 33 entries): entry 0 = 128×160 background, then 3 (or 2) hands × 16 sprite frames (hour, minute, second). Frames cover the NW quadrant at 6° steps, frame 0 = 270° … frame 15 = 360°, pivot (63.5, 79.5). Other quadrants by mirroring: `x'=127-x`, `y'=159-y`. Quadrant `q=floor(angle/90)`: q3 as is; q0 flipX with θ=360−a; q1 flipXY θ=a+180; q2 flipY θ=540−a. Verified pixel-exact vs real dials.
- **Digital dials** (layout ≥ 3): header `0x80 .. hdr` holds 80-byte element records. Find records by scanning `u16` values `0x8000–0x80FF` at `+14` of each record. Record fields (`u16` words): `w0` low byte = kind; words 10,11,12,13 = x,y,w,h (byte offsets +20,+22,+24,+26). Known kinds: 1 hour digits, 2 minute digits, 4 colon, 8 date (day of month), 9 weekday (images Sunday-first). Images grouped by consecutive entries with identical size: 10 images = digits 0–9, 7 = weekday labels, 1 = colon. Group chosen by size match. Many other kinds exist (~245 variants: seconds, month, year, AM/PM, battery, steps, weather, bluetooth… ) — NOT decoded yet. 79 of 99 digital dials draw ≥3 known elements.
- Dial ids for custom pushes: `0x9FA1` analog custom slot, `0x9FA2` digital styles custom slot.
- Background size rule: library max background blob = 31,530 bytes; my limit 31,000 (small mode 14,000); `DialCodec.fitLevel/quantize` drop colour bits to fit.

---

## 9. MY CODE (package `com.yugg.backup`)

Sources are inside `HryFine_V13_handoff.md` (search for the file names):
- **v11:** `DialCodec` (container parse, RLE decode/encode, `withBackground(entry 0)`, sprites, `recolorHand`, `renderHands`, `extractMarks`/`overlay`), `DigitalCodec` (elements, groups, render with time/date/weekday, recolor by role, `withMoves`/`groupBox`), `YuggBackup` (bar Export/Import/Push/X draggable, dialogs, progress, colour wheel + hex, BLE log, `doPush`+`onOk`, restore plumbing), `YuggAnalog` (tabs bar, Analog panel, collection list, screen sync, digital DIY save/restore), `YuggStyles` (Styles panel, move editor, style collection), `YuggInit`, `YuggHelperActivity`.
- **v12:** `YuggV12` — face-aware analog preview override (`Holder`, `analogOnWatch`, `listen`, `queryFace`, `queryLater`, `sync`, `invalidate`), send-only persistence (`beforePush`, `markActive`, `markActiveSaved`, `sent`, `persistStyle`, `persistStaged`), DIY collection buttons (`inject`, `saveDigital`, `picture`), numeral colour circle (`decorate`, `paintDot`). `v12/patch.py` disables `YuggAnalog.saveCfg`, `YuggStyles.save`, `saveMv` and hooks the send paths.
- **v13:** `YuggHome` (Home screen UI implementing `Ui`, bottom nav, send button; picture split via `wallpaper`/`analogPicked`/`writeAnalog`/`analogSent`/`analogSentSaved`; `fixEls` for 9437; `paperButton` on `OnlineDialActivity`; `pickDigital` reflective call to the app's picker; `saveDigital`; `styleOnShow`/`last`/`sentStyle`/`sentDiy`; `handles`/`isDiy`), `YuggPickActivity` (system `ACTION_GET_CONTENT` picker + UCrop 4:5 crop → 128×160 → `yugg_analog_picture.png`), `v13/patch.py`.
- Engine is pure Java; tested on JVM against Python references (render parity 31/31 analog, 79/79 digital) for v11. Test engine changes on JVM/Python parity scripts before building the APK.

---

## 10. DIAL EDGE-CLEAN-UP (background "glue" around glyphs)

Digits/labels were drawn over each dial's own art, so edge pixels carry the old background colour (a halo on other wallpapers). Defringe offline: keep main glyph colours, drop or snap fringe pixels, re-encode with blob replacement, rebundle assets, verify on red/green/white wallpapers.

- v13 cleaned **46 dials** (list/roles in `clean.py` in `HryFine_V13_handoff.md`).
- The 20 recovered dials were cleaned with `v13-dials/process_missing.py` (metadata-classified **time** layers only; other layers preserved). 194 time-layer images changed; 55 already-transparent time layers kept as-is; 211 non-time payloads byte-identical; `8D9E` and `8DA2` kept fully as provided. All decode checks pass. **Not yet inside the APK.**
- Per the original prompt, remaining dials/roles to clean (roles = which groups have the halo): 9274 glue; 9275 glue; 9292 yellow; 9293 pink; 9295 purple text; 9297, 9299, 929A, 929B, 929E same; 92A1 side colour; 92A2 red at sides; 92A4 blue; 92BA white; 92BB day only; 92DB like 92BB; 92D9 day + time; 92DA, 92DC, 92DD, 92DE, 92DF like 92D9; 92E0 date + time; 92E1 time; 92EA time fine, day heavy borders, date inverted (B6); 92EB time fine, day + date; 92ED time; 9306 time + date; 9308 time; 942B, 942C, 942D, 942E time + date; 942F time + day; 9430 time + day + date; 9431, 9434, 943B time; 944B, 944F, 9454, 9455, 9457 time; 944E time + date; 9450 time + day; 9433, 9436 time + day; 9437 minutes missing. Analog numeral layers are already cleaned (`assets/yugg/marks`, 17 layers).

---

## 11. PENDING WORK — ORDERED (v14 onwards)

**P0 — Fix v13 issues reported by Yugg (Section 4).**
1. Live face refresh (no page change needed): broadcast + pref listener + resume + ticker; previews and watch-face state update live.
2. Face family rule: digital (DIY/custom + digital styles are ONE family, override each other) vs analog (separate space). Rebuild state tracking; Home left = digital, right = analog; no cross-family picture/settings leakage.
3. Verify B2–B5 items (numeral circle, send-only memory, collection buttons, separate pictures).

**P1 — Integrate the 20 recovered cleaned dials.** Copy `v13-dials/cleaned/*.dial` (8D9E, 8DA2, 9231, 9232, 929C, 929D, 929F, 92BC, 92BD, 92BE, 92DB, 92E9, 92EE, 92EF, 92F0, 92F1, 9309, 9432, 943C, 9448) into `assets/yugg/digital/` of the decoded v13 tree, rebuild, verify each decodes/renders, test on watch.

**P2 — Remaining dial bugs.** B6: 9437 minutes (v13 `fixEls` workaround — verify on watch), 92EA date/black-glyph key (per-dial/group transparency exception; check for colour key in header). B7: month/year elements; remaining unsupported dials. Finish edge clean-up list in Section 10 if any leftovers.

**P3 — Digital tab merge (UI spec):**
- Digital tab = Styles panel merged (digital + styles).
- FIRST style = **"Default"** (stock firmware digital time over the picture, same font as current DIY preview). While Default is selected, "Move elements" is renamed **"Time location"** and opens the EXISTING Time location activity unchanged except: no bottom nav bar; keep X, tick, watch preview and colour palette icon; ADD two buttons **"Content above time"** and **"Content below time"** at bottom centre (same line as palette icon, stacked as in Yugg's screenshot) opening the same pop-ups as today (Hide / date / steps / heart rate …; restyle slightly). After tick, the Digital tab preview must show the result. Optional element colour option.
- LAST style = **"Custom"**: Move elements plus ZOOM/RESIZE (two-finger) and DELETE element (long-press > 4.5 s on an element; confirm). Resize = re-render glyph images at a new scale and re-encode; delete = drop the element record.
- Buttons row: Move elements, Reset, Save to collection, **"Add timely elements"**.

**P4 — Add timely elements pop-up:** day, date, month, year, AM/PM, seconds… Tapping one opens a horizontal row of that element's styles with colour circle + hex; if the style already has that element, the row replaces it. Each added row has a red dustbin icon with confirm pop-up (Cancel / OK).

**P5 — Add elements pop-up (digital AND analog):** battery, pedometer/steps, distance meter (phone-to-watch), heart rate, blood pressure, weather (degree + condition icons), Bluetooth status icons, notification app icons (WhatsApp, Facebook, messages, Twitter… several styles each), round progress bars, seconds. Each has a horizontal style-variant row (taken from the dial library), colour circle + hex, dustbin with confirm. **Battery row ends with an empty "Upload custom" tile (battery only for now)** to test a custom image. Live data comes from the app/watch; only the look is ours. Needs element layout decode: copy a donor dial's record + image group into the target and fix `hdr`/`cnt`/entry table.
- Custom fonts with upload: later.
- Analog tab keeps its current panel + Add elements pop-up + numeral circle.

**P6 — "Both" mode:** a "+" icon between the Home previews opens ONE big preview with a switch; every element type allowed; only ONE face active on the watch; switch off returns to normal. Build last.

**P7 — 24-hour switch and raise-to-wake:** watch firmware ignores them; user said do not spend effort. Keep last or drop.

**Original Home/tab requirements (already built in v13 — verify/adjust):** Home = `WatchFaceEditActivity` redesigned; two previews (left current digital face, right current analog face); under each: Select picture, Restore default, Save to collection; one centered Restore from collection below; remove old Text color / Time location / Content above-below / Save-and-use rows; Select picture opens system picker directly; Online wallpaper button in Dial Mall bottom-right (no third tab); analog picture must not trigger digital `updateFaceBg(String)`; freshen the look but keep buttons recognisable; bottom nav Home | Digital | Analog; remove the injected tab bar from Time location page.

---

## 12. GITHUB RELEASES (how Yugg downloads every APK)

Yugg wants every build as a **GitHub Release** so he can download it any time. Each release: tag `vN`, title `HryFine YUGGWRLD vN`, asset `HryFine_YUGGWRLD_vN.apk` (plus notes).

- Releases page: https://github.com/YUGGI200/hryfine-apk/releases
- Download link pattern: `https://github.com/YUGGI200/hryfine-apk/releases/download/vN/HryFine_YUGGWRLD_vN.apk`
- **v13 release is LIVE:** https://github.com/YUGGI200/hryfine-apk/releases/tag/v13 — asset `HryFine_YUGGWRLD_v13.apk` (100,956,977 bytes; GitHub digest `sha256:5bd453c80827259f33257ebcfb0fa7c9980c5fc7147c3bab3c0b65873b375242`, matches the APK).
- `.github/workflows/release.yml` exists for future builds, but its first run (30 Dec 2026) stayed **queued with no runner** (private-repo Actions minutes/billing not confirmed). Do not wait on it: if the job is still queued after ~5 minutes, publish directly with the method below.

**Direct upload method (no Actions needed) — used for v13:**
1. Stage the APK as a tool-downloadable file. If Yugg put it on Google Drive: `GOOGLEDRIVE_FIND_FILE` (`name contains 'HryFine_YUGGWRLD_vN.apk'`) → `GOOGLEDRIVE_DOWNLOAD_FILE` → response field `downloaded_file_content.s3url`. The `s3key` is the URL **path** after the host (drop `?…`), e.g. `project_scope/ok_bkBnOA7zWt4E/pr_HH0KLGeox_X0/files/ukmm0w038dqj.apk`.
2. `GITHUB_CREATE_A_RELEASE` with `tag_name: vN`, `name: "HryFine YUGGWRLD vN"`, body = `release/notes-vN.md` text, `target_commitish: main`; capture `id`.
3. `GITHUB_UPLOAD_RELEASE_ASSET` with `release_id: <id>`, `content_type: application/vnd.android.package-archive`, `label: "HryFine YUGGWRLD vN APK"`, `asset: {name: "HryFine_YUGGWRLD_vN.apk", mimetype: "application/vnd.android.package-archive", s3key: <path from step 1>}`.
4. Verify: returned `digest` (`sha256:…`) equals the APK's SHA-256 and `size` equals the file size.
If the APK exists only as split parts/zip in the repo, join them first or ask Yugg to upload the single APK to Google Drive.

**For future builds (preferred order):**
1. Build and test the APK.
2. Put it in `release/`: single `release/HryFine_YUGGWRLD_vN.apk` if your tool can upload < 100 MB, else split with `split -b 20000000 -d -a 3 HryFine_YUGGWRLD_vN.apk release/HryFine_YUGGWRLD_vN.apk.` → `.001`, `.002`, …
3. Add `release/notes-vN.md` (what changed + install notes + SHA-256 + test checklist).
4. Commit to `main`. The **Publish APK release** workflow runs on any change under `release/` (or the workflow file), finds the newest APK / split parts, reads `vN` from the filename, and creates the release + asset. It can also be run manually from the Actions tab (input `version`). If it stays queued, use the direct upload method above.
5. Update this file's state block + Done list.

---

## 13. LESSONS — MISTAKES NOT TO REPEAT

- **Lovable** did the maximum coding and then ran out of credits before writing the MD. → Always finish the MD **first** (Section 0).
- **Antigravity** used 94 % of a full week of credits just reading files (the 148k-char chat PDF, old transcripts, whole archive). → Read this file first; do not read old transcripts (they were deleted from `context/`); search `HryFine_V13_handoff.md` instead of reading it end to end.
- Old "20 dials" attachments from the Lovable chat were the OLD versions. The new recovered, cleaned 20 dials are in `v13-dials/cleaned/`. Use those.
- "Relighting" glyphs to the old block colour made blank time on some dials in an early v13 build. It was removed. Do not reintroduce without a watch test.
- The watch reports face codes differently for DIY faces; do not assume the pushed dial id is the reported code (accept the new code reported after push). This is the root of the live-face/family problems (Section 4).
- Watch firmware ignores 24-hour and raise-to-wake. Do not burn time there.
- Do not break the same-signing-key rule; a differently signed APK will not install over the old one.
- Do not trust `README.md` boilerplate from Lovable; it was replaced.
- Never claim watch-tested when only JVM/parity tests were run.
- On 30 Dec 2026 the GitHub Actions job stayed queued (no runner). Releases can still be attached directly: `GITHUB_UPLOAD_RELEASE_ASSET` with the `s3key` path from a Google Drive download (Section 12).
- Tooling gotcha: the prebuilt APK can live in Google Drive (`.../HryFine/v13/HryFine_YUGGWRLD_v13.apk`) as well as in the repo zip. Use whichever is faster.

---

## 14. CHANGELOG / SESSION LOG
- **28 Dec 2026 — v13 built** (Lovable + Claude work). Not device-tested.
- **30 Dec 2026 — repo cleanup + handoff:** created this universal `HANDOFF.md`; rewrote `AGENTS.md` and `README.md`; removed `context/CHAT CONTEXT 1.pdf`, `context/CHAT CONTEXT 2.txt` and replaced `context/README.md`; added release workflow; recorded Yugg's v13 test feedback (Section 4) and the 20 recovered cleaned dials (`v13-dials/`).
- **30 Dec 2026 — v13 GitHub Release published** with the APK asset (sha256 verified).
- **31 Dec 2026 — Antigravity login-loop checkpoint (corrected):** Antigravity could not get past its login loop. GitHub audit found no Antigravity code commit or v14 APK in the audited state. Yugg had already tested v13 and reported P0-A/P0-B in Section 4; only v14 remains unbuilt and untested. Rebuild must start from the v13 GitHub Release APK per Section 6, not from a requested pre-existing decoded source tree. See the latest checkpoint at the top of this file.
- **31 Dec 2026 — V13 APK verified + P0 source review:** Yugg uploaded the 100,956,977-byte v13 APK; its SHA-256 matches the GitHub release digest and ZIP CRC checks pass. Confirmed seven DEX files, injected class identifiers in `classes7.dex`, and asset counts of 79 digital / 31 analog / 17 marks; all 20 P1 dials are absent. Cross-checked the P0 causes against the V13 Java/patch snippets in `HryFine_V13_handoff.md` (not a full DEX disassembly): DIY early return in `YuggV12.sync`, no direct broadcast receiver, permissive analog detection, and digital send hooks that do not clear analog-active tracking. Extracted the signing certificate fingerprint; keystore match and full apksigner verification remain pending. No code fix or v14 build yet because this runtime lacks apktool, Android SDK build tools, smali/baksmali, zipalign and apksigner. See the top checkpoint for exact findings and blockers.
