---
title: "Pana super app — planning session log"
date: 2026-12-16
tags:
  - ideas
  - rust
  - laravel
  - android
  - venezuela
  - session-log
---

Session log for the **Pana** planning session (opened in `dx-status` repo by mistake — context lives here on the rockery now). The canonical idea note is [[pana-superapp]]; this is the working session record so a fresh session in this folder can continue seamlessly.

## What this session decided

- **Goal**: ship an Android app to Google Play **before Dec 31, 2026** — any app, wanted it relevant + passion-driven.
- Surveyed personal projects in `~/Projects/notakrista/` (bevy-game, rockery, cert-runner, ensenada, maga, jira-mcp, Velin, keystone, tetra…). rockery companion app and bevy-game excluded by choice; cert-runner = exam-grinding Playwright automation; ensenada = PythonNative hello-world scratch.
- Learned **LaraNative** (stackrats, beta, Dec 2026): laravel-rust **runs on-device** (routes → native Jetpack Compose/SwiftUI screens, SQLite local, no server), plugins (biometrics, scanner, geolocation, maps, photos, notifications, sync…). Homepage laranative.com, repo `stackrats/laranative`. Chose it over Dioxus/UniFFI.
- **Project: Pana** — super app for Venezuela: v1 money hub (dual-currency wallet, BCV+parallel rates, expense log, budget) → v2 Canasta inflation tracker + remittance calc → v3 transporte + merchant (small shops, Bs/$ change) → v4+ delivery/marketplace. Payments/regulated rails deferred (Sudeban).
- **Name: Pana** (Tepuy runner-up, module-per-tepuy branding). Availability unverified.

## Tooling state (workstation)

- `laranative` CLI **v0.1.1** from prebuilt release → `~/.local/bin/laranative` (sha256-verified, no compile).
- `cargo-tauri` **2.9.6** prebuilt → `~/.cargo/bin` (npm @tauri-apps/cli doesn't work for `cargo tauri`; used the GitHub release `cargo-tauri-x86_64-unknown-linux-gnu.tgz`).
- `rustup target add aarch64-linux-android x86_64-linux-android` ✅.
- `ANDROID_HOME=$HOME/Android/Sdk` exported in `~/.zshrc`.
- Renamed `~/Android/Sdk/platforms/android-37.0` → `android-37` (LaraNative's doctor parses `android-<u32>`; doctor showed "no platforms" otherwise). Watch this if Studio re-adds it.
- Deleted `~/Android/Sdk/sources/` (251M, re-downloadable). Emulator (821M) still present, optional delete — real phone or LaraNative Dev over Wi-Fi works instead.
- `laranative doctor`: everything ✅ except **NDK missing** (user is installing it via Android Studio → SDK Tools → NDK Side by side, ~2–3GB) and no device connected.

## Next steps

1. Finish NDK install → rerun `laranative doctor` (expect all green).
2. **Verify Google Play account status** — new personal accounts need a 14-day closed test with 12 testers before production; this can defeat the deadline.
3. Check "Pana" availability: SAPI trademark, Play Store name, domain.
4. Rate source check: BCV + parallel API (availability/ToS).
5. Scaffold: `laranative new` (folder `~/Projects/notakrista/pana/` again), then spec v1: screens (wallet, rates, expense log, budget) + data model.
6. Consider a small non-trivial-logic self-check per house rules (inflation calc) once code starts.

## Related

- [[pana-superapp]] — the idea note (canonical)
