---
title: "garnet → LineageOS 24.0 (Android 17)"
date: 2026-11-15
tags:
  - smartphones
  - android-systems
  - lineageos
  - hardware-projects
  - tinkering
---

Upgraded the [[redmi-note-13-pro-5g|garnet]] from LineageOS 23.2 → **24.0** (Android 17, patch 2026-11-01), fully over adb from the workstation.

- **Manual sideload is the only path across major versions** — the LineageOS Updater app blocks installs of a different version. Recovery sideload of the full OTA preserved all data and apps.
- **The root dance worked as predicted**: patch the matching `boot.img` in Magisk → sideload ROM + version-matched MindTheGapps (17.0.0-arm64) before first boot → `fastboot flash boot` the patched image. Confirmed again that every LineageOS upgrade replaces the boot image and silently eats root if you skip it.
- **Subtle trap: the sideload switches the active slot** (`_a` → `_b`). ROM, GApps and Magisk must all land on the same slot or you boot an unrooted system.
- **A killed sideload stream wedges recovery's adb** — even `adb reboot recovery` hangs. `adb kill-server` + a fresh `adb sideload` run fixes it; `adb: failed to read command: Success` means success, not failure.
- Android 17 itself is mostly privacy/security tightening for users: E2EE messages locked away from most apps, OTPs delayed for non-priority apps, local-network access now a real permission, Certificate Transparency and Encrypted Client Hello on by default — plus new toys like **Handoff**, a permission-free **contacts picker**, **WebGPU**, Bluetooth auto re-pairing, and post-quantum APK signing.

## Related

- [[garnet-mobile-status]] — refreshed live snapshot after the upgrade
- [[setup-magisk-play-integrity-garnet]] — full upgrade session log and learnings
