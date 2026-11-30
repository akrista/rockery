---
title: "Setup Magisk and Play Integrity Fix on Redmi Note 13 Pro 5G"
status: done
tags:
  - tasks
  - status/done
  - hardware-projects
  - smartphones
  - android
---

Install Magisk root and configure Play Integrity bypass modules on the **Redmi Note 13 Pro 5G (`garnet`)** running **LineageOS 23.2** (Android 16). The goal is to provide a stealth root environment with Shamiko so critical local apps in Argentina (such as **Mercado Pago** and **Mi Personal**) operate without restrictions.

## Context & Objectives

- **Target Device**: Redmi Note 13 Pro 5G (`2312DRA50G` / `garnet`), active slot `_b`.
- **Target OS**: LineageOS 23.2 Nightly (`23.2-20260916-NIGHTLY-garnet`), Android 16.
- **Problem**: Unlocked bootloader fails Google Play Integrity checks, causing banking, telecom, and payment apps to refuse execution or restrict core features.
- **Affected Apps**:
  - **Mercado Pago** (`com.mercadopago.wallet`); QR payments and transfers.
  - **Mi Personal** (`ar.com.personal`); mobile line management and payments.
  - Local banking apps (Galicia, Santander, Brubank).

## Action Plan

### 1. Boot Image Preparation & Patching

- [x] Obtain matching LineageOS 23.2 (`20260916`) `boot.img` directly from LineageOS download mirrors.
- [x] Push `boot.img` to device: `adb push boot.img /sdcard/Download/`.
- [x] Install latest **Magisk v30.7** APK on device.
- [x] Patch `boot.img` within Magisk app.
- [x] Pull patched file to workstation scratch: `adb pull /sdcard/Download/magisk_patched-30700_rG9XU.img`.

### 2. Flashing & Initial Root Boot

- [x] Connect device via physical USB cable.
- [x] Reboot to fastboot: `adb reboot bootloader`.
- [x] Flash patched boot image to active slot `_b`: `fastboot flash boot magisk_patched.img`.
- [x] Reboot system: `fastboot reboot`.
- [x] Grant superuser rights to Shell/ADB in Magisk Settings.

### 3. Zygisk & Stealth Layer

- [x] In Magisk settings: enable **Zygisk** (`zygisk|1`).
- [x] Flash **Shamiko v1.2.5** module in Magisk.
- [x] Keep native "Enforce DenyList" toggled **OFF** so Shamiko runs in stealth blacklist mode.
- [x] Configure DenyList with target applications:
  - Google Play Services (`com.google.android.gms` , all processes)
  - Google Play Store (`com.android.vending`)
  - Mercado Pago (`com.mercadopago.wallet`)
  - Mi Personal (`ar.com.personal`)
- [ ] Optional: Hide Magisk app with stub repackaging if apps inspect installed packages.

### 4. Play Integrity Fix (PIF) & Attestation Tuning

- [x] Install **PlayIntegrityFork v18** module by osm0sis.
- [x] Run `autopif4.sh` via root shell to crawl and apply certified Pixel build properties and security patch.
- [x] Update `/data/adb/modules/playintegrityfix/custom.pif.prop` with `spoofVendingFinger=1` to ensure Play Store reflects spoofed identity.
- [x] ~~Evaluate TrickyStore...~~ → **reversed in Oct 2026**: TrickyStore + a public hardware keybox works; see 2026-10 keybox session below.
- [x] Clear app data for Google Play Store and restart Google Play Services.
- [x] Confirm `MEETS_BASIC_INTEGRITY` passing.
- [x] Verify full authentication and operation of **Mercado Pago** and **Mi Personal** without blocks.

## Findings & Architecture Notes

1. **App Enforcement Reality**: Neither Mercado Pago nor Mi Personal requires hardware-backed `MEETS_STRONG_INTEGRITY` or strict Google Play Protect certification in current builds. They enforce absence of exposed root binaries, modified zygote hooks, and unlocked bootloader flags in their process sandbox.
2. **Shamiko Effectiveness**: Shamiko running in blacklist mode successfully hides `su` and Zygisk hooks from both Mercado Pago and Mi Personal, satisfying their integrity constraints.
3. **Android 16 Keymint Constraints**: On Android 16, Google rejects software attestation for newer Pixel fingerprints when hardware Keymint is expected. Using TrickyStore without an authentic private OEM keybox causes complete attestation failure (`Labels: []`). Pure software spoofing via PlayIntegrityFork + Shamiko maintains `MEETS_BASIC_INTEGRITY` and app compatibility reliably.

## 2026-10 Audit (adb, live device)

| Property                                     | Verified value                                                                         |
| -------------------------------------------- | -------------------------------------------------------------------------------------- |
| OS / LineageOS                               | Android 16, `ro.lineage.build.version` = 23.2                                          |
| Security patch                               | 2026-09-01                                                                             |
| Fingerprint                                  | `Redmi/garnet_global/garnet:16/BP2A.250605.031.A3/OS3.0.5.0.WNRMIXM:user/release-keys` |
| Magisk                                       | **v31.0** (`magisk -v` → `31.0:MAGISK:R` — newer than the v30.7 noted at install time) |
| `com.topjohnwu.magisk` in `pm list packages` | not listed (hidden / no longer package-listed)                                         |

## 2026-10 Keybox Session (Tricky Store + fintech hardening)

- [x] Install **Tricky Store v1.4.1** with a **public Yurikey keybox** (`github.com/Yurii0307/yurikey`, leaf chain → genuine Google hardware attestation root `f92009e853b6b045`; non-revoked per Google CRL).
- [x] KeyAttestation now shows the hardware Google root chain; SPIC Play Integrity check upgraded to **`MEETS_DEVICE_INTEGRITY`** (2/3 pips, STRONG still out of reach).
- [x] DenyList additions verified working: **Binance** (`com.binance.dev` — root banner gone), **Card Suite Lite**, **Prex**, **PayPal**. Binance fully functional.
- [x] PayPal (`com.paypal.android.p2pmobile`) — **unresolved**: Oslo RASP still throws `RootDetectionSecurityException: s=root` (~2–30 s after launch) despite full vector coverage.
- [x] Installed camera: **Shamim's SGCam 8.5.300** via adb (config `Redmi-Note-13-Pro.xml` at `/sdcard/SGCAM/8.5.300/XML/`; one-time in-app import; Aperture kept as fallback).

### Why PayPal still refuses (vector checklist)

Hardware attestation (MEETS_DEVICE), clean props, mount-clean/unmapped processes (incl. `_zygote` sub-entry and IsolatedProcess), `chmod 000 /proc/net/unix` persisted in `/data/adb/service.d/bootudsbypass.sh`, correct patch in Tricky Store, fresh PIF fingerprints — all verified, detection persists. Remaining suspects: private Oslo signal or server-side device-history verdict. **Decision: use PayPal via browser; app left as-is.** Zygisk Next 1.5.0 was tried in place of built-in Zygisk and left installed (no measurable benefit either way).

### Operational learnings

1. **Tricky Store keybox format is finicky**: the upstream Yurikey `key` file has mangled PEM markers — rebuild `keybox.xml` element-by-element (`-----BEGIN X-----` + 64-char wrapped body + `-----END X-----`), never bulk-strip text (marker words fold into base64).
2. **Wipe `/data/adb/tricky_store/key_db`** whenever `keybox.xml` changes — TS caches generated attest keys in sqlite and keeps serving software chains from stale cache.
3. **Shamiko snapshots the denylist at zygote boot** — denylist edits need a reboot before new (incl. app-zygote) processes honor them.
4. Tricky Store's daemon runs detached (`nohup ./daemon &`); the Oct 3 reboot storm stays inconclusive (pstore wiped by reboots; diagnostic recipe noted in maintenance log).

## 2026-10 GMS RoleHolder Session (YouTube/Maps auth broken)

Symptom: YouTube/Maps getToken → `AUTH_SECURITY_ERROR` / add-account loop, caused by `SecurityException: getRoleHoldersAsUser` (GMS lacks `GET/OBSERVE/MANAGE_ROLE_HOLDERS`) — the MindTheGapps privapp whitelist (`/product/etc/permissions/privapp-permissions-google-product.xml`) never listed them. Resolved in one session; sequence of blockers, each masking the next:

1. **Nightly update ate root**: the Oct-14 LineageOS nightly (`862414812a`, kernel `5.10.269-gki-g5a95bbe47a3d`) overwrote `boot_b` with stock boot → root gone, Magisk stub errored "root was lost". Fix: pull the _matching_ `boot.img` from the exact nightly mirror (`mirrors.dotsrc.org/lineageos/full/garnet/20261014/`), re-patch with Magisk (v30.7 stable; app repack fails when hidden), flash `boot_b` via fastboot. Rooted Magisk is OTA-fragile on A/B devices — assume every nightly does this. Auth slot `_b` (51-bit vbmeta prebaked) explains why TWRP-less Magisk can't temporarily disable recovery ramdisk patching on this device.
2. **restricted networking mode**: `settings global restricted_networking_mode 1` (Android 16 default) made GMS hit ECONNREFUSED to VPN-bypassed endpoints → add-account "no network connection". Set `0`.
3. **RoleHolder permissions**: appended `GET_ROLE_HOLDERS`/`OBSERVE_ROLE_HOLDERS` to GMS's block in that whitelist (`MANAGE_ROLE_HOLDERS` is `signature|installer|module` — not whitelistable; GET granted suffices, crash triggers "at least one of").
4. **The real lesson — partition matters**: a Play-updated GMS in `/data` shadowing the priv-app copy does **not** get the /product whitelist (whitelist grant is per-partition privateFlags, not package name). Enforcing-off (`ro.control_privapp_permissions=0` via bootprops module) doesn't help either. Durable fix: copy the Play-signed GMS 26.40 base + splits into `/product/priv-app/GmsCore/` (remount rw, chown root:root, restorecon), `pm uninstall com.google.android.gms` to drop the /data stub, reboot. Whitelist then applies to the /data shadower too (PRIVILEGED PRODUCT via base on /product).

Operational learnings:

5. Verify blocker-by-blocker with **live logcat during the failing action** —/AuthPII lines distinguish SecurityException (permission) vs BadAuthentication (stale long-lived credential → full re-add with password) vs ECONNREFUSED (network gating). Errors layer: fixing #1 revealed #2, fixing #2 revealed #3.
6. `pm clear com.google.android.gms` + full re-add accounts after GMS surgery; Play Store auto-update off (it re-shadows GMS into /data → broken again).

## 2026-10-22 Reboot Diagnosis Session (adb, live device)

Symptom: "crashing a lot since yesterday" — turned out to be two distinct things.

1. **GMS crash storm (Oct 20)**: `com.google.android.gms.ui` ×~14 with `getRoleHoldersAsUser` SecurityException + `com.android.vending` crashing on missing `com.google.android.gsf.gservices` provider — already fixed by the GMS/RoleHolder surgery above. Live re-verify: `GET/OBSERVE_ROLE_HOLDERS granted=true`, `/product/priv-app/GmsCore` intact, GMS clean all day.
2. **Spontaneous clean sysreboots** (Oct 20 morning ×7 during the storm window; Oct 22 07:30 + 07:56): `sys.boot.reason=reboot`, kernel pstore/ramoops **empty** (no panic — a deliberate software-reboot), zero watchdog traces in `/data/anr`, no reboot-calling scripts in modules, no Termux cron/scripts, no reboot alarms. Manual `adb reboot` did **not** reproduce → trigger is contextual (morning first-boot/overnight-charge window), self-stabilizes after 2–7 attempts.

Open suspects (in order): **dual Zygisk** (Magisk v30.7 built-in `zygisk=1` + Zygisk Next 1.5.0 still installed) — consistent with the native crashes at process spawn that accompanied the storms (Contacts 2026-10-22 `art::Thread::Attach` `pc <unknown>`; Boo dating app Oct 20, app-side unlikely suspect next).

### Reboot trap (deployed 2026-10-22)

- On-device rotating logcat via root: `/data/adb/service.d/reboottap.sh` → `/data/local/tmp/reboottap.log` (8 MB × 10, `system,main,crash` buffers, `=== BOOT <ts> reason=...` marker at each boot). **Remove by deleting that file** (kill `logcat` PIDs whose cmdline has `reboottap`).
- Read out after a spontaneous reboot: find the **last** `=== BOOT` marker _before_ the reboot marker, then read 1–2 min backwards for the trigger (Watchdog/framework fatal/thermal).
- Tethered streaming trap also runs from the workstation: `content/private/scratch/reboot-trap.sh` → `/tmp/opencode/garnet-trap/`.
- Lesson: the "diagnostic recipe noted in maintenance log" (above) was never actually written — it is this trap section now. Also: build `ro.build.date` Oct 14 but `magisk -v` = **v30.7**, not v31.0 as the Sept audit noted → re-patch after each nightly uses v30.7 stable.

## 2026-11-15 LineageOS 24.0 Upgrade Session (adb, live device)

- [x] Upgraded 23.2 → **24.0** (20261114 nightly, Android 17, patch 2026-11-01) via recovery sideload — the Updater app blocks cross-version installs, so manual sideload is the only path. Data preserved.
- [x] Sideloaded **MindTheGapps 17.0.0-arm64** (20261022) immediately after the ROM, before first boot — GApps are version-locked, and booting 24.0 on the old 16.0.0 GApps would have forced a factory reset.
- [x] Re-patched the matching 24.0 `boot.img` (SHA-256-verified against the official mirror) in Magisk, flashed via fastboot → root intact. Confirms the Oct-14 lesson: _every_ LineageOS upgrade replaces the boot image and eats root.
- [x] Magisk now reports **v31.0**; all 7 modules survived and none auto-disabled on first boot.

### Learnings

1. **Sideload switches the slot**: the 24.0 payload installed to the inactive slot and the active slot flipped `_a` → `_b`; the Magisk-patched boot must be flashed _after_ the ROM lands, and `fastboot flash boot` targets the then-active slot — all three pieces (ROM, GApps, Magisk) must end up on the same slot.
2. **Recovery adb wedges on a stalled sideload**: when the host stream dies mid-transfer (my 15-min timeout killed it at ~47%), the device hangs in `sideload` state and even `adb reboot recovery` hangs. Fix: `adb kill-server && adb start-server`, then re-run `adb sideload` with a big timeout — the full 1.6 GB payload needs ~25 min over this USB link, and re-sideloading a full OTA is safe/idempotent.
3. `adb: failed to read command: Success` at the end of a sideload is the documented **success** quirk, not an error. `Total xfer: 1.00x` on GApps is the clean-exit form.
4. Pending: verify Play Integrity / fintech apps under Android 17 — PIF/Tricky Store fingerprints may need updates for API 37.

## Related

- [[redmi-note-13-pro-5g]]: hardware specs and build audit
- [[workspace-standardization]]: workspace environment inventory
