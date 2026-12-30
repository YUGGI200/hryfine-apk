# v14 build notes (30 Dec 2026)

How v14 was built from the v13 release APK.

## Inputs
- `HryFine_YUGGWRLD_v13.apk` (sha256 `5bd453c80827259f33257ebcfb0fa7c9980c5fc7147c3bab3c0b65873b375242`).
- Java sources in this folder: `com/yugg/backup/YuggV12.java`, `YuggHome.java` (changed for v14), `YuggPickActivity.java` (unchanged from v13).

## Tools used
- JDK 8 (`javac -cp android-23.jar`), `apktool.jar` 2.9.3 (shaded baksmali / `brut.androlib.src.SmaliBuilder`), Android build-tools r30.0.3 `dx`, `zipalign`, `apksigner`.
- `DexTool.java`: `dis <dex> <dir>` and `asm <smaliDir> <out.dex> 24` using apktool's shaded smali classes.

## Steps
1. Decode v13 keeping dex intact: `apktool d -s -f HryFine_YUGGWRLD_v13.apk`; take `classes7.dex`.
2. Disassemble `classes7.dex` (`DexTool dis`) to smali; replace `com/yugg/backup/YuggV12.smali` and `YuggHome.smali` with smali built from the new Java (see below). Other classes (including `YuggPickActivity`) stay byte-identical.
3. Compile the changed Java against stubs of the other `com.yugg.backup` classes plus `android-23.jar`, run `dx --dex` on the classes, disassemble with `DexTool dis`, copy the two new smali trees over the decoded smali, reassemble with `DexTool asm` (api 24) -> new `classes7.dex` (151,620 bytes, sha256 `8ee946540bbf331031d577795a3835545b276763993d6925610a1c7ef8727e3f`).
4. Repack: copy the original v13 APK zip, replace only `classes7.dex` with the new file (all other entries byte-identical).
5. Align: `zipalign -p -f 4`.
6. Sign with the working keystore (same key/cert as v13):
   `apksigner sign --ks yuggwrldkeystore.p12 --ks-type PKCS12 --ks-pass pass:Yugg!1256 --key-pass pass:Yugg!1256 --ks-key-alias yuggwrldkeystore --out HryFine_YUGGWRLD_v14.apk aligned.apk`
   - Keystore: `context/yuggwrldkeystore.p12.b64` (`base64 -d` -> `yuggwrldkeystore.p12`, size 2703, sha256 `a50c9beb6f03e6fbe8fa217db2b3a1aad5c40b01184d20e99675481b64b1a05f`). Alias `yuggwrldkeystore`.
   - The old `context/yugg.keystore` does NOT open with `Yugg!1256` (corrupt or wrong password). Do not use it.

## Result
- `HryFine_YUGGWRLD_v14.apk`: 100,924,209 bytes, sha256 `ff6c483a95fdcb675dddb634d799a46246178acb83685aad954c4dc4f47b1c97`.
- apksigner verify: OK (v2 + v3 schemes). Signer cert SHA-256 `d04645964dff26ac2abce3e8a81a1619cce26d82622e1a68a8f0f2c346c67959` = v13 cert.
- `zipalign -c -p 4`: OK. `unzip -t`: no errors. `classes7.dex` present (151,620 bytes).

## What changed in the code
- `YuggV12`: added broadcast receiver for `watch_face_update`, `Application.ActivityLifecycleCallbacks` (onResume of `WatchFaceEditActivity` / `NewDialActivity` -> `onFaceChanged()` + forced query), `faceQuery(boolean force)`; `sync()` no longer returns early before `listen()` and on the Home page calls `YuggHome.onWatchCheck()`; `Holder.run` queries periodically; `invalidate()` also calls `YuggHome.onWatchCheck()`; `sent()` stores the pre-push code as `apre` and queries again; `analogOnWatch()` no longer treats a missing code as analog and accepts a new code only within 120 s after an analog push (or the pushed dial id), clearing the override when the code changes.
- `YuggHome`: `sentStyle()`/`sentDiy()` call `digitalSent()` which clears the analog override (`YuggAnalog.deactivate()`) and queries the face again; added `onWatchCheck()` and `Ui.force()`; the 1 s ticker now redraws Home every tick (no window-focus gate).
