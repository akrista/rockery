---
title: "Redmi Note 9S (Secondary Line Keeper)"
date: 2026-12-23
tags:
  - smartphones
  - hardware-projects
  - android-systems
  - lineageos
  - tinkering
---

The **Redmi Note 9S** (codename `curtana`, platform `atoll`) is the secondary dual-SIM device, dedicated to the non-daily mobile lines (Spain and Argentina) while the [[redmi-note-13-pro-5g|garnet]] remains the daily driver. It runs stock-adjacent **LineageOS 22.2** (Android 15) with no root and a minimal install, managed over ADB.

## Current Specs (Audited December 2026)

| Component              | Detail                                                                                                                 |
| ---------------------- | ---------------------------------------------------------------------------------------------------------------------- |
| **Model**              | Xiaomi Redmi Note 9S (`curtana`, board `atoll`, model `M2003J6A1G`)                                                    |
| **SoC**                | Qualcomm Snapdragon 720G (`SM7125`, 8 nm; 2× Cortex-A76 @ 2.3 GHz + 6× A55)                                            |
| **GPU**                | Adreno 618                                                                                                             |
| **RAM**                | 4 GB LPDDR4X (`MemTotal` ~3.5 GB usable)                                                                               |
| **Storage**            | 64 GB UFS 2.1, ~45 GB usable data partition (25 GB / 56 % used)                                                        |
| **Display**            | 6.67" IPS LCD (1080×2400 px, 440 dpi)                                                                                  |
| **Battery**            | 5020 mAh Li-poly, 18 W fast charging; charge counter 4,823 mAh (**~96 % health**, 2026-12-23)                          |
| **OS**                 | LineageOS 22.2 (`lineage_miatoll` build `BP1A.250505.005` / `584a9cc7c3`)                                              |
| **Android Version**    | Android 15 / SDK 35 (launched at API 29 / Android 10)                                                                  |
| **Kernel**             | Linux `4.14.336-g803b55865869` (aarch64)                                                                               |
| **Security Patch**     | `2026-12-01`                                                                                                           |
| **Bootloader / State** | Unlocked (`ro.boot.verifiedbootstate=orange`), file-based **encrypted**                                                |
| **Root**               | **None**: no Magisk, no `su`; no integrity bypass needed on this device                                                |
| **GApps**              | Google Play Services and Play Store present (GMS installed under `/data/app`, not priv-app)                            |
| **Connectivity**       | LTE only (no 5G), Wi-Fi 5 (802.11ac), Bluetooth 5.0, dual SIM, NFC, IR blaster, 3.5 mm jack, microSD, side fingerprint |
| **Workstation Link**   | USB ADB (`62e4ec8c`), LAN Wi-Fi `192.168.1.9` (192.168.1.0/24)                                                         |

## Role: Secondary Line Keeper

The device exists to hold and keep alive the SIMs that the daily driver does not carry:

- **Spain line** (Orange) is resident for roaming, verification SMS, and Wi-Fi calling while abroad.
- **Argentina line** (Personal) stays registered as the home-country fallback number.
- Kept minimal on purpose: 23 third-party packages, no banking or fintech apps, no Play Integrity games.

## Mobile Lines

Snapshot 2026-12-23 (`gsm.sim.state = LOADED,LOADED`, network `LTE,IWLAN`):

| Slot | Carrier                         | Status                  | Notes                                             |
| ---- | ------------------------------- | ----------------------- | ------------------------------------------------- |
| 1    | **Personal** (AR, PLMN `72234`) | Registered, LTE + IWLAN | Home-country fallback line; Wi-Fi calling capable |
| 2    | **Orange** (ES, PLMN `21403`)   | Registered, LTE + IWLAN | Spain line; Wi-Fi calling preferred               |

- A dormant **movistar VE** (PLMN `73404`) subscription profile is still known to the telephony stack but has no slot installed; it can be ignored or cleaned on a future re-flash.
- Both live lines prefer Wi-Fi calling (`WIFI_PREFERRED`), so voice and SMS work over LAN even with weak indoor LTE.

## Installed Apps

Deliberately tiny install (23 third-party packages, 2026-12-23). Play-signed user-space components (Gboard, safetycore/contactkeys/verifier, ARCore) are omitted as they come with the Play stack.

| App / Package                                           | Description                            |
| ------------------------------------------------------- | -------------------------------------- |
| Termux · `com.termux`                                   | Linux terminal, on-device tooling      |
| Termux:API · `com.termux.api`                           | Android API bridge for Termux          |
| Termux:Boot · `com.termux.boot`                         | Scripts at device boot                 |
| PlainApp · `com.ismartcoding.plain`                     | Web-based file/device manager          |
| Syncthing-Fork · `com.github.catfriend1.syncthingfork`  | P2P folder sync (private vault folder)  |
| RustDesk · `com.carriez.flutter_hbb`                    | Remote desktop                         |
| Bitwarden · `com.x8bit.bitwarden`                       | Password manager                       |
| Bitwarden Authenticator · `com.bitwarden.authenticator` | TOTP                                   |
| Firefox · `org.mozilla.firefox`                         | Browser                                |
| Telegram · `org.telegram.messenger.web`                 | Messaging                              |
| WhatsApp Business · `com.whatsapp.w4b`                  | Second-number chats (Spain line)       |
| Kotatsu · `io.github.kotatsuredo.kotatsu`               | Manga reader                           |
| SD Maid SE · `eu.darken.sdmse`                          | Storage cleaner                        |
| Droid-ify · `com.looker.droidify`                       | F-Droid client                         |
| F-Droid · `org.fdroid.fdroid`                           | FOSS catalog                           |
| Pana · `com.notakrista.pana`                            | Own build of the [[pana-superapp]]     |
| Phonebox Deskpanel · `net.oxog.phonebox.deskpanel`      | Desk/phone companion panel (?)         |
| DroidPod · `me.hyunseob.droidpod`                       | Podcast app (?)                        |

## Device Status Snapshot

Live audit 2026-12-23 over ADB:

- Battery: 100 %, on AC, health counter ~96 %, temperature 30.7 °C.
- Storage: 25 GB / 45 GB used (56 %) on the usable data partition.
- SIMs: both slots loaded (Personal AR + Orange ES), LTE with IWLAN on both.
- No pending integrity concerns: stock-adjacent ROM, unlocked-but-orange bootloader without root, banking apps intentionally absent.

## Hygiene

Routine snapshots use the same commands as [[garnet-mobile-status]]: `adb shell dumpsys battery`, `getprop gsm.sim.operator.alpha`, `gsm.sim.state`, and `adb shell pm list packages -3`. Because this device carries foreign SIMs long-term, keep the install list short; new sideloads should justify themselves or be removed.

## Related

- [[redmi-note-13-pro-5g]] — daily driver hardware reference
- [[garnet-mobile-status]] — daily driver live app inventory and status
- [[pana-superapp]] — own app currently under test on this device
