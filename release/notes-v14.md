# HryFine YUGGWRLD v14

Download **`HryFine_YUGGWRLD_v14.apk`** from the Assets below and install it over v13. It is signed with the same key as v13, so login and pairing are kept.

- Size: 100,932,401 bytes
- SHA-256: `61d34ebe5cfd93089a592765f8ef89138764e829bfedd733be4b82f1e76c878a`
- Signing cert SHA-256: `d04645964dff26ac2abce3e8a81a1619cce26d82622e1a68a8f0f2c346c67959` (same as v13)
- Built 30 Dec 2026. Not yet tested on a phone or watch.

## What the three faces are

- **DIY** and **Digital** (the digital styles panel) are ONE space. Whichever digital face you send last is the current digital face, and the Home Digital preview follows it.
- **Analog** is a separate space. It has its own picture and settings. Sending digital clears the analog view; sending analog does not erase the digital state.
- **Select picture** uses the same picker and the same crop screen on DIY, Digital and Analog. On Analog, the chosen picture goes only to the analog picture.

## What changed in v14

### P0-A — Live watch-face refresh
- The app now listens for the watch-face update broadcast (`com.lianhezhuli.hyfit.watch_face_update`) and for the face preference change, in addition to the existing ticker.
- The watch face is queried again after every send and when face screens come back to the front (onResume).
- The Home preview now redraws on every tick without leaving the page.
- The Home (DIY) page is no longer skipped by the sync code; it gets its own face check.

### P0-B — Digital vs Analog family rule
- Digital (DIY picture + digital styles) is one family. Sending a digital style or a DIY face marks the digital family as current and clears any analog override.
- Analog is a separate space. It is shown only when the watch reports a new face code after an analog push (code differs from the pre-push code, or equals the pushed analog id).
- A missing face code is no longer treated as "analog".
- The analog override is cleared when the watch reports a different face code.
- Sending a Digital-tab style runs the same "sent" path as DIY. Sending an analog face from the panel or the collection again saves its separate analog picture.

### Analog picture picker
- The Analog **Select picture** button now opens the same photo picker as DIY and Digital (the app's own picker and 4:5 crop screen), not a separate one.
- The picture is used only for Analog: the Digital picture and its settings do not change. Cancelling the picker or crop leaves both faces unchanged.

All v11/v12/v13 features are kept.

## Test checklist

1. **Install**: install over v13 (no uninstall). Login and pairing should stay.
2. **Live Home preview**: on the Home page, change the picture or send from Home. The preview should update without leaving the page.
3. **Digital = DIY space**: send a Digital-tab style, then send a DIY face. Each should replace the other as the current digital face. The Home Digital preview should show the last one sent.
4. **Analog stays separate**: send a digital face, then an analog face. The analog preview should show only on an analog face. Send a digital face again; the analog preview should go away and digital should come back.
5. **Same picker on Analog**: tap Select picture under Digital, then under Analog. Both should open the same phone photo picker and the same crop screen. Pick an analog picture; the Analog preview changes and the Digital picture stays the same. Also try cancelling the picker and cancelling the crop.
6. **Analog picture**: pick an analog picture and send analog. It should stay as the analog picture.
7. **Watch check**: the face shown on the watch should match the preview in the app.

Reply with what worked and what did not.
