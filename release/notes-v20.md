# HryFine YUGGWRLD v20

**Build:** `HryFine_YUGGWRLD_v20.apk`
- Size: `101,511,485` bytes
- SHA-256: `e4bd1961868384d81120a2812c9f7b5b385fb4d6c715d8a4a95c42f9f851bfae`
- Signed with the same key (`yuggwrldkeystore.p12`, cert SHA-256 `d04645964dff26ac2abce3e8a81a1619cce26d82622e1a68a8f0f2c346c67959`, apksigner v2+v3 verified).
- **NOT device-tested yet.**

## Root cause found (v17–v19)
- In `DigitalCodec.render(Dial, int[], int, int, int, int, int, int)` (introduced in **v17**, carried into **v18** and **v19**), register `v6` holds `List<DigitalCodec$Group>` from `DigitalCodec.groups(p0)`.
- The v17 year/digit-count patch overwrote `v6` with integer `4` or `2` (`const/4 v6, 0x4` / `const/4 v6, 0x2`), then looped back to `:goto_11` where `v6` is invoked as `Ljava/util/List;->iterator()`.
- Android's ART verifier rejects `DigitalCodec.render()` with `java.lang.VerifyError` (merging `List` and `int` in `v6`).
- Also note: `v18` shipped with the exact same `classes7.dex` as `v17` (it never actually contained the `public` modifier fix on `YuggHome`). `v19` was the first build that actually had `public final class YuggHome`.
- `WatchFaceTimeEditActivity` itself, its manifest entry, `resources.arsc`, and its two hooks (`YuggBackup.swatches`, `YuggBackup.pickColor`) are unchanged since v11 (`HryFine.zip`).

## Changes in v20 (`classes7.dex` only)
1. **`DigitalCodec.smali`** — bumped `.locals 11` → `.locals 12` (`.registers 19` → `.registers 20`), stored digit count in `v11` instead of `v6`, and updated `p4`/`p5` moves to `move/from16` (`v16`/`v17`). `v6` now stays `List<Group>` throughout the method. Re-disassembled and checked across all 163 classes: 0 register-type issues.
2. **`YuggCrash.java` + `YuggCrash.smali` + `YuggInit.smali`** — added a passive uncaught-exception handler (installed in `YuggInit.onCreate()` before `YuggBackup.init()`) that writes any crash stack trace, timestamp, device/Android version, and `YuggBackup.current` activity name to:
   - Primary: `Android/data/com.lianhezhuli.hyfit/files/yugg_crash.txt` (no storage permission needed)
   - Fallback: app internal `files/yugg_crash.txt`
   and then delegates to the previous default handler.

Untouched: DIY (`WatchFaceEditActivity`), `WatchFaceTimeEditActivity`, `NewDialActivity`, Dial Mall, `classes.dex`–`classes6.dex`, manifest, resources, assets.

## Test checklist (real phone + watch)
1. Install `HryFine_YUGGWRLD_v20.apk` over v19 (same key, keeps login/pairing).
2. Open the DIY / Watch faces page — verify Home loads cleanly.
3. Tap the **Digital** tab — verify the digital style list/preview loads with no error or crash.
4. Inside **Digital**, tap **Move elements** and drag time/date/weekday — verify no crash.
5. Go back to Home → tap **Time & send** → tap the time preview to open **WatchFaceTimeEditActivity** (elements above/below time) — verify it opens, changes colour/elements, and returns without crashing.
6. Check if a digital face renders month (`kind 17`) / year (`kind 25`) without crashing (e.g., `92EA`).
7. **If it still crashes anywhere:** send back `Android/data/com.lianhezhuli.hyfit/files/yugg_crash.txt` and say the exact button you tapped right before it closed.
