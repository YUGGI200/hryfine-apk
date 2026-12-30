# HryFine YUGGWRLD v14

Download **`HryFine_YUGGWRLD_v14.apk`** from the Assets below and install it over v13. It is signed with the same key as v13, so login and pairing are kept.

- Size: 100,924,209 bytes
- SHA-256: `ff6c483a95fdcb675dddb634d799a46246178acb83685aad954c4dc4f47b1c97`
- Signing cert SHA-256: `d04645964dff26ac2abce3e8a81a1619cce26d82622e1a68a8f0f2c346c67959` (same as v13)
- Built 30 Dec 2026. Not yet tested on a phone or watch.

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

All v11/v12/v13 features are kept.

## Test checklist

1. **Install**: install over v13 (no uninstall). Login and pairing should stay.
2. **Live Home preview**: on the Home page, change the picture or send from Home. The preview should update without leaving the page.
3. **Digital over digital**: send a digital style, then send a DIY face. Each should replace the other as the current digital face.
4. **Analog stays separate**: send a digital face, then send an analog face. The analog preview should show only on an analog face. Send a digital face again; the analog preview should go away and digital should come back.
5. **Watch check**: the face shown on the watch should match the preview in the app.

Reply with what worked and what did not.
