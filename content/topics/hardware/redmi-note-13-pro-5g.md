---
title: "Redmi Note 13 Pro 5G (LineageOS Build)"
date: 2026-09-20
tags:
  - smartphones
  - hardware-projects
  - android-systems
  - lineageos
  - tinkering
---

The **Redmi Note 13 Pro 5G** (model `2312DRA50G`, board/codename `garnet`, platform `parrot`) is a mid-range Qualcomm Snapdragon device released in early 2024. This device serves as the primary mobile workstation and daily driver, running official **LineageOS 24.0** (Android 17) with **MindTheGapps** and management via **ADB** and **scrcpy**.

## Current Specs (Audited November 2026)

| Component              | Detail                                                                                                      |
| ---------------------- | ----------------------------------------------------------------------------------------------------------- |
| **Model**              | Redmi Note 13 Pro 5G (`2312DRA50G` / `garnet_global`)                                                       |
| **SoC**                | Qualcomm Snapdragon 7s Gen 2 (`SM7435`, 4× Cortex-A78 @ 2.40 GHz + 4× Cortex-A55 @ 1.95 GHz, 4nm)           |
| **GPU**                | Adreno 710                                                                                                  |
| **RAM**                | 12 GB LPDDR4X                                                                                               |
| **Storage**            | 512 GB UFS 2.2 (~462 GB usable data partition, 164 GB / 36% used)                                           |
| **Display**            | 6.67" Flow AMOLED CrystalRes (1220×2712 px, 480 dpi, 120 Hz, Dolby Vision, Gorilla Glass Victus)            |
| **Battery**            | 5100 mAh Li-poly (4893 mAh audited maximum capacity, **95.9% health**, 67W fast charging)                   |
| **OS**                 | LineageOS 24.0 (`24.0-20261216` nightly, build `581d030ea3`)                                                |
| **Android Version**    | Android 17 / SDK 37 (Build `CP2A.260605.016`, Security Patch `2026-11-01`)                                  |
| **Kernel**             | Linux `5.10.269-gki-g5914233baabc` (AArch64, GKI)                                                           |
| **Bootloader / State** | Unlocked (hardware unlocked; `ro.boot.verifiedbootstate=green` spoofed in userspace via `bootprops` module) |
| **Partition Scheme**   | A/B system slots (`boot_a` / `boot_b`, no `init_boot` partition; active slot: `_b`)                         |
| **GApps**              | MindTheGapps 17.0.0-arm64 (`com.google.android.gms` in `/product/priv-app/GmsCore`, `com.android.vending`)  |
| **Connectivity**       | 5G Sub6, Wi-Fi 6 (802.11ax), Bluetooth 5.2, Dual SIM (Personal AR), NFC, IR Blaster, 3.5mm jack             |
| **Workstation Link**   | USB ADB (`5d7f0a9e`) + optional Network ADB (`192.168.0.16:5555`, off by default) + `scrcpy`                |

---

## Workspace Role & Mobile Developer Environment

The device integrates directly into the [[workspace-standardization]] multi-environment fabric:

- **Wireless Headless Management**: Connected over local Wi-Fi via ADB TCP port `5555`. Low-latency display and input mirroring via `scrcpy` from both Windows and Debian laptops.
- **Termux & Dotfiles**: Android command-line layer integrated with [[dotfiles]] (`.akrista/termux/`), sharing common shell aliases, Git configurations, and SSH keys.
- **Git Sync**: On-device repository synchronization via PuppyGit and Git CLI in Termux.

---

## The Argentina Ecosystem & Integrity Challenge

Operating a custom ROM device with an unlocked bootloader in Argentina introduces critical app compatibility hurdles due to Google's **Play Integrity API** (formerly SafetyNet) and local banking/telecom security profiles.

### Affected Local Apps

1. **Mercado Pago (`com.mercadopago.wallet`)**:
   - De facto payment network and QR rail across Argentina.
   - Enforces `MEETS_DEVICE_INTEGRITY`. Rejects devices with unlocked bootloaders, modified system signatures, or unmasked root binaries (`su`).
2. **Mi Personal (`ar.com.personal`)**:
   - Telecom provider app for cellular line balance, invoice payment, and data pack management.
   - Fails or blocks access when Google Play Protect certification is missing.
3. **Banking & FinTech Apps**:
   - Argentine banking apps (Galicia, Santander, BBVA, Brubank, Lemon) actively probe for unlocked bootloader states, hardware-backed keystore attestation, and developer/debugging flags.

### Integrity Levels Breakdown

```
+-------------------------------------------------------------+
| Play Integrity API Verification Tiers                      |
+-------------------------------------------------------------+
| [PASS] MEETS_BASIC_INTEGRITY  -> System runs basic Android  |
| [FAIL] MEETS_DEVICE_INTEGRITY -> Unlocked bootloader flag   |
| [FAIL] MEETS_STRONG_INTEGRITY -> Hardware key attestation   |
+-------------------------------------------------------------+
```

---

## Magisk & Integrity Bypass Architecture

To restore full compatibility without returning to stock Xiaomi HyperOS, root access via **Magisk** is used not for arbitrary system modifications, but as a stealth substrate to inject integrity fixes and hide bootloader state from target applications.

### Architecture Components

```
+---------------------------------------------------------------+
|                       Target Apps                             |
|          [Mercado Pago]              [Mi Personal]            |
+---------------------------------------------------------------+
                               |
                        Isolated Sandbox
                               |
+---------------------------------------------------------------+
|                      Zygote Process                           |
|       +-----------------------------------------------+       |
|       |               Zygisk Framework                |       |
|       |  +---------------------+ +------------------+ |       |
|       |  | Play Integrity Fix  | |  Shamiko Hide    | |       |
|       |  | (Fingerprint Spoof) | |  (DenyList Enforce) |      |
|       |  +---------------------+ +------------------+ |       |
|       +-----------------------------------------------+       |
+---------------------------------------------------------------+
                               |
+---------------------------------------------------------------+
|                 Magisk Kernel / Boot Patch                    |
|             (Patched boot_b partition / ramdisk)              |
+---------------------------------------------------------------+
```

### Key Modules & Requirements

1. **Magisk Installation**:
   - Because `garnet` uses Snapdragon 7s Gen 2 with a standard GKI layout (no `init_boot`), the ramdisk resides in `boot.img`.
   - Patching requires the matching nightly's standalone `boot.img` from the LineageOS mirror (currently `24.0-20261216`), patched on-device via `/data/adb/magisk/boot_patch.sh`, and fastboot-flashed to the newly active slot (both slots since 2026-12-20, so future OTAs don't eat root).
2. **Zygisk & Stealth**:
   - Enable **Zygisk** inside Magisk settings.
   - Intended stealth design pairs **Shamiko** with native DenyList enforcement turned off; see the November 2026 audit note below for the current `denylist=1` / `zygisk=1` module conflict.
3. **Play Integrity Fix (PIF) & Keystore**:
   - **PlayIntegrityFork** (`v19`) spoofs certified Pixel Canary build properties (`ZP11.261016.008`, patch `2026-11-05`) to Google Play Services (`com.google.android.gms`).
   - **Tricky Store** (`v1.4.1`) supplies hardware keystore attestation (`teeBroken=false`), and **BetterKnownInstalled** (`v1.6.1`) normalizes package installer metadata to `com.android.vending`.
4. **Google Play Protect & App Compatibility**:
   - Argentine fintech and telecom apps (Mercado Pago, Mi Personal, Brubank, Prex) enforce root hiding and environment hygiene rather than `MEETS_STRONG_INTEGRITY`.

---

## Current Status & Verification

Completed implementation tracked in [[setup-magisk-play-integrity-garnet]]:

- [x] Extracted `boot.img` and patched via Magisk v30.7 (upgraded to v31.0).
- [x] Flashed patched boot to active slot `_b` via Fastboot.
- [x] Configured Zygisk, Shamiko, PlayIntegrityFork, and Tricky Store.
- [x] Added Mercado Pago, Mi Personal, Brubank, Prex, Binance, and Card Suite Lite to DenyList.
- [x] Verified execution of Mercado Pago and Mi Personal without root detection.

Witnessed live via `adb` (2026-10): LineageOS 23.2 / Android 16, security patch `2026-09-01`, Magisk **v31.0** (upgraded from v30.7 post-flash), fingerprint `BP2A.250605.031.A3 / OS3.0.5.0.WNRMIXM`. Later that month: **Tricky Store + public hardware keybox** → `MEETS_DEVICE_INTEGRITY`; Binance/Card Suite/Prex hidden via DenyList; PayPal app still refuses (`s=root`) → browser use (subsequently uninstalled). Camera swapped to **Shamim's SGCam 8.5.300** (Aperture as fallback). Details in [[setup-magisk-play-integrity-garnet]].

**2026-10 update**: LineageOS moved to the Oct-14 nightly (`862414812a`, kernel `5.10.269-gki-g5a95bbe47a3d`); nightly updates overwrite `boot_b` and erase Magisk root, requiring a re-patch each time. GMS relocated into `/product/priv-app/GmsCore` (Play-signed 26.40.32) with RoleHolder privapp whitelist fix (`gms_privapp` v1) so GMS auth (YouTube/Maps sign-in) works; see [[setup-magisk-play-integrity-garnet]].

**2026-11 update**: Upgraded on Nov 15 to **LineageOS 24.0** (`24.0-20261114-NIGHTLY-garnet`, Android 17 / SDK 37, build `CP2A.260605.016`, kernel `5.10.269-gki-g5914233baabc`) via recovery sideload alongside **MindTheGapps 17.0.0-arm64** and a Magisk 31.0 re-patched `boot.img` on slot `_b`. Live audit on `2026-11-29` confirmed 7 installed Magisk modules (`PlayIntegrityFork v19`, `Tricky Store v1.4.1`, `BetterKnownInstalled v1.6.1`, `bootprops 1.0`, `gms_privapp v1`, `Shamiko v1.2.5`, `Zygisk Next 1.5.0`), with an active settings conflict (`zygisk=1` and `denylist=1` both enabled in Magisk) leaving Shamiko and Zygisk Next inactive while native Magisk DenyList enforces hiding.

**2026-12 update**: On `24.0-20261216` (patch `2026-12-01`, slot `_a`), Magisk-patched boot flashed to **both** slots so nightly OTAs no longer eat root. Zygisk conflict resolved: built-in zygisk **off**, Zygisk Next active (`zygote_next` service) with Shamiko in stealth blacklist mode (`denylist=0`, entries kept as config). **Play Integrity fully restored (`MEETS_DEVICE_INTEGRITY`, 2026-12-20)** — the December regression was the legacy Tricky Store keybox being **revoked** in Google's attestation CRL; replaced with an RKP-provisioned Google-signed keybox (device provisions via `remote_provisioning.hostname` prop restored at boot by a service.d script; the Tricky Store keybox renews manually ~every 10 days). Details in [[setup-magisk-play-integrity-garnet]].

## Related

- [[garnet-mobile-status]]: live app inventory and device status snapshot
- [[setup-magisk-play-integrity-garnet]]: task tracking Magisk deployment and integrity configuration
- [[workspace-standardization]]: multi-environment workspace documentation
- [[dotfiles]]: Android Termux configuration
- [[t480-ultimate-build]]: companion laptop hardware build
