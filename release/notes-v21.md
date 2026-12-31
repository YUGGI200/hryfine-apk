# HryFine YUGGWRLD v21

**Build:** `HryFine_YUGGWRLD_v21.apk`
- Size: `101,511,485` bytes
- SHA-256: `730812376e3a073f635fd1176b5506f8705a5f18ebaeea22f693cc46b03c921a`
- Signed with the same key (`yuggwrldkeystore.p12`, cert SHA-256 `d04645964dff26ac2abce3e8a81a1619cce26d82622e1a68a8f0f2c346c67959`, apksigner v2+v3 verified, zipalign OK, unzip OK).
- Includes all **v20** fixes (`DigitalCodec.render` `v6` `VerifyError` fix + passive `YuggCrash` logger saving stack traces to `Android/data/com.lianhezhuli.hyfit/files/yugg_crash.txt`).
- **NOT device-tested yet.**

## Root causes found (NewDialActivity analog preview)
1. **Stale pre-push code wiped `act=false` immediately after send (`YuggV12.analogOnWatch()`):** `sent()` called `invalidate()` synchronously before the watch replied to the BLE face query. Because `cur` still equaled `pre` (old face code), `analogOnWatch()` fell through to `YuggAnalog.deactivate()` and immediately disabled the custom analog preview.
2. **Recursive `faceQuery(true)` + Dial Mall overwrite (`YuggV12.onFaceChanged()` in v19):** every `watch_face_update` triggered `faceQuery(true)` (looping BLE queries) and reflectively called `NewDialActivity.initShow()` even when analog was active, firing an async `getDetail()` HTTP request whose Glide load replaced the custom preview with the Dial Mall template (e.g. Nomos).
3. **`NewDialActivity.initShow()` never checked custom analog state:** it always fell back to `getDetail(currentCode)` for non-DIY faces and never read `yugg_active_wall.png`.
4. **Custom slot IDs verified in code:**
   - Analog custom slot: `YuggAnalog.OWN_ID = 0x9FA1` (LE bytes `A1 9F` / `"a19f"`).
   - Digital custom slot: `YuggStyles.STYLE_ID = 0x9FA2` (LE bytes `A2 9F` / `"a29f"`).

## Changes in v21 (`classes5.dex` + `classes7.dex` only)
- **`src/v21/com/yugg/backup/YuggPreview.java` + `YuggPreview.smali`** — pure-Java decision policy (`decideAnalog`, `isDial`, `normalizeCode`, `isDigitalCustomSlot`) + `applyNewDialAnalog(Activity)` hook. Waits calmly when `pre.equals(cur)` within `ACCEPT_MS` (120 s) instead of deactivating; immediately deactivates on `0x9FA2` (digital custom slot) or a different watch code; keeps custom analog across app restart when `acode` matches.
- **`src/v21/patch5_newdial.py` (`NewDialActivity.initShow()` in `classes5.dex`)** — 4-line prepend calling `YuggPreview.applyNewDialAnalog(this)`. When custom analog renders, skips `initShow()`'s Mall `getDetail()` fetch; otherwise runs the original `initShow()` untouched.
- **`YuggV12.smali` + `YuggV12$1.smali` + `src/v14/com/yugg/backup/YuggV12.java`** — delegates `currentCode()`, `isDial()`, and `analogOnWatch()` to `YuggPreview`; drops recursive `faceQuery(true)` in `onFaceChanged()`; only invokes `NewDialActivity.initShow()` when analog is NOT active.
- **`src/v21/TestPreviewPolicy.java`** — JVM unit tests: **18/18 passed** (custom analog `0x9FA1`, template analog, stale pre-push wait, timeout, app restart, mall dial switch, digital `0x9FA2`).
- **Kept untouched:** v20's `DigitalCodec.render()` fix, `YuggCrash`, `YuggInit`, DIY (`WatchFaceEditActivity`), `WatchFaceTimeEditActivity`, Dial Mall itself.

## Morning test checklist (phone + watch)
1. Install `HryFine_YUGGWRLD_v21.apk` over v19/v20 (same key, keeps login/pairing).
2. **Digital crash check (from v20):** open **Digital** tab → **Move elements** → drag time/date/weekday; also open **Time & send** → time preview (`WatchFaceTimeEditActivity`). Confirm no crash.
3. **Custom analog preview (slot `0x9FA1`):** upload a picture on Analog, pick hand colours, send to watch → go to main Dial screen (`NewDialActivity`). Confirm your picture + chosen hand colours show (not Nomos / mall template, not blank).
4. **App restart persistence:** force-close HryFine, reopen, go to main Dial screen. Confirm your custom analog picture + hand colours still show.
5. **Template analog (`slot 0`):** send an analog face using a Dial Mall template + your uploaded picture. Confirm the preview shows **your** picture + hands, not the mall template image.
6. **Live switching:** send a Digital DIY or Digital style face (`0x9FA2`) and check main Dial screen updates live to the digital face without leaving/reopening. Then switch to a Mall dial and confirm the Mall dial shows live.
7. If anything crashes: send `Android/data/com.lianhezhuli.hyfit/files/yugg_crash.txt` and tell me which button you tapped right before it closed.
