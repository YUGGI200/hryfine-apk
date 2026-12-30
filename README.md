# HryFine YUGGWRLD — modded HryFine APK (i8 Pro Max)

Modded HryFine / HryFit APK (`com.lianhezhuli.hyfit` v3.8.26) for Yugg's i8 Pro Max watch (128×160).

## Download the APK

- Latest release: **https://github.com/YUGGI200/hryfine-apk/releases/latest**
- All releases: **https://github.com/YUGGI200/hryfine-apk/releases**

Install a new release over the older build (same signing key, so login/pairing are kept).

## For AI agents

Read **`HANDOFF.md`** before doing anything. It is the single source of truth (current state, device facts, build steps, dial format, pending work, release steps). **`AGENTS.md`** has the short mandatory rules. Updating `HANDOFF.md` is compulsory at the end of every session — do it before credits run low.

## Repository layout

- `HANDOFF.md` — universal handoff (all AI agents)
- `AGENTS.md` — short mandatory rules
- `HryFine_V13_handoff.md` — archive: v12/v13 source dumps + scripts (long; search it, don't read it whole)
- `v13-dials/` — 20 recovered dials (source `.bin`, restored `.dial`, cleaned `.dial`), cleaner scripts, QA report
- `context/` — signing keystore, split v13 zip, Watch V6 backup, notes
- `release/` — release notes and APK parts for the release workflow
- `.github/workflows/release.yml` — publishes APKs as GitHub Releases
