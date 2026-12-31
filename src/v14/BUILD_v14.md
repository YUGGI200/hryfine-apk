# v14 build notes (31 Dec 2026)

How v14 was built from the v13 release APK.

## Inputs
- `HryFine_YUGGWRLD_v13.apk` (sha256 `5bd453c80827259f33257ebcfb0fa7c9980c5fc7147c3bab3c0b65873b375242`).
- Java sources in this folder: `com/yugg/backup/YuggV12.java`, `YuggHome.java` (changed for v14), `YuggPickActivity.java` (unchanged from v13).

## Tools used
- JDK 8 (`javac -cp android-23.jar`), `apktool.jar` 2.9.3 (shaded baksmali / `brut.androlib.src.SmaliBuilder`), Android build-tools r30.0.3 `dx`, `zipalign`, `apksigner`.
- `DexTool.java`: `dis <dex> <dir>` and `asm <smaliDir> <out.dex> 24` using apktool's shaded smali classes.

## Steps
1. Decode v13 keeping dex intact: `apktool d -s -f HryFine_YUGGWRLD_v13.apk`; take `classes7.dex`.
2. Disassemble `classes7.dex` (`DexTool dis`) to smali. Only `com/yugg/backup/YuggV12*.smali` and `YuggHome*.smali` are replaced with smali built from the new Java. Other classes (`YuggPickActivity`, `YuggStyles`, `YuggAnalog`, `YuggBackup`, `DigitalCodec`) stay byte-identical to v13.
3. Compile the changed Java against stubs of the other `com.yugg.backup` classes plus `android-23.jar`, run `dx --dex` on the classes, disassemble with `DexTool dis`, delete the old `YuggV12*.smali`/`YuggHome*.smali` from the decoded smali tree, copy the new ones in, reassemble with `DexTool asm` (api 24) -> new `classes7.dex` (151,652 bytes, sha256 `805da4cc73a75dc50f9af0923d735caca941986c42690526c6a193dce04b9a4c`).
4. Repack: copy the original v13 APK zip, replace only `classes7.dex` (all other entries byte-identical).
5. Align: `zipalign -p -f 4`.
6. Sign: `apksigner sign --ks yuggwrldkeystore.p12 --ks-type PKCS12 --ks-pass pass:Yugg!1256 --key-pass pass:Yugg!1256 --ks-key-alias yuggwrldkeystore --out HryFine_YUGGWRLD_v14.apk aligned.apk`
   - Keystore: `context/yuggwrldkeystore.p12` (2703 B, sha256 `a50c9beb6f03e6fbe8fa217db2b3a1aad5c40b01184d20e99675481b64b1a05f`), alias `yuggwrldkeystore`.
   - Old `context/yugg.keystore` does NOT open with `Yugg!1256`. Do not use it.

## Result (final v14 build)
- `HryFine_YUGGWRLD_v14.apk`: 100,924,209 bytes, sha256 `4333430ba59b278bd27dee523c8feb337bce9b9a2e6940aafa70a92e4f0bc370`.
- apksigner verify: OK (v2 + v3). Signer cert SHA-256 `d04645964dff26ac2abce3e8a81a1619cce26d82622e1a68a8f0f2c346c67959` = v13 cert.
- `zipalign -c -p 4`: OK. `unzip -t`: no errors. `classes7.dex` present (151,652 bytes).

## What changed in the code
- `YuggV12`: broadcast receiver for `watch_face_update`; `ActivityLifecycleCallbacks` (onResume of `WatchFaceEditActivity`/`NewDialActivity` -> `onFaceChanged()` + forced query); `faceQuery(boolean force)`; `sync()` no longer returns early before `listen()` and on Home calls `YuggHome.onWatchCheck()`; `Holder.run` queries periodically; `invalidate()` calls `YuggHome.onWatchCheck()`; `sent()` stores `apre` and queries again; `analogOnWatch()` no longer treats a missing code as analog, accepts a new code only within 120 s after an analog push (or the pushed dial id), clears override on code change.
- `YuggV12` hooks restored from v13 (lost when rebuilt from source): `markActive()` -> `YuggHome.analogSent(wall)`, `markActiveSaved()` -> `YuggHome.analogSentSaved(wall)`, `persistStyle()` and `persistStaged()` -> `YuggHome.sentStyle()`.
- `YuggHome`: `sentStyle()`/`sentDiy()` call `digitalSent()` (clears analog override, queries face); added `onWatchCheck()` and `Ui.force()`; 1 s ticker redraws Home every tick (no window-focus gate).

## Face rule
- DIY and Digital tab = ONE digital space (last sent wins; Home Digital preview follows it).
- Analog = separate space (own picture, own settings; never erased by digital sends; its view turns off when a digital face is sent or the watch reports another code).

## Third build (final, 31 Dec 2026) — analog uses the digital picker
- Disassembled v13 `classes5.dex` (DexTool dis) to a smali tree; ran `src/v14/patch5.py` (3 prepends in `WatchFaceEditActivity.smali`: `setFilePath`, `lambda$new$0(Uri)`, `onActivityResult`); reassembled with `DexTool asm` (api 24) -> `classes5.dex` (9,566,092 bytes). Unpatched round-trip gives the same size as v13 `classes5.dex`.
- Rebuilt `YuggHome.java` (picker capture methods + analog button calls `pickAnalog()`, `pickDigital()` clears the analog flag) -> `classes7.dex` (153,396 bytes). `YuggV12.java` unchanged from build 2.
- Repacked the v13 APK zip with the new `classes5.dex` and `classes7.dex`; `zipalign -p -f 4`; `apksigner sign` (same key).
- Result: `HryFine_YUGGWRLD_v14.apk`, 100,932,401 bytes, sha256 `61d34ebe5cfd93089a592765f8ef89138764e829bfedd733be4b82f1e76c878a`. apksigner verify OK (v2+v3), cert = v13 cert, zipalign OK, unzip OK. Not device-tested.
- Published: Drive `LOVABLE/HryFine/v14/HryFine_YUGGWRLD_v14.apk` (id `1TkpM6aVWnuhkL6fnK7W2ADMO-CKrlF-C`, md5 `ab6b2631b131c97db3143cd9372a0c78`), GitHub Release `v14` asset (id `974821060`, size 100,932,401, digest `sha256:61d34ebe...`).
