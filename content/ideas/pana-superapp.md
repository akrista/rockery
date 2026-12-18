---
title: "Pana — a Super App for Venezuela"
date: 2026-12-16
tags:
  - ideas
  - rust
  - laravel
  - android
  - venezuela
---

A **super app for Venezuela**, built with **Laravel Rust running on-device via LaraNative** — native screens on Android/iOS, offline-first SQLite. First milestone: publish an Android app on Google Play **before Dec 31, 2026**.

## Why on-device

Venezuela means blackouts and unreliable data. LaraNative runs the whole laravel-rust app on the phone (routes, middleware, queues, SQLite), with native screens drawn by Jetpack Compose/SwiftUI. Server only for sync + crowd data.

## Roadmap

1. **v1 (Dec 2026)**: money hub — dual-currency wallet (Bs/$), BCV + parallel rates, expense log, budget.
2. **v2**: *Canasta* — personal inflation tracker (log prices of everyday basket → personal inflation rate; crowd-sourced index later) + remittance calculator.
3. **v3**: transporte; merchant side for small shops (sales, inventory, change calc in Bs/$).
4. **v4+**: delivery, marketplace — the "super" layer only after the daily money habit is owned.

Payments/regulated rails: deliberately deferred (Sudeban licensing minefield).

## Naming

- **Chosen: Pana** (buddy/friend — warm, viral-friendly). Crowded in fintech: verify availability.
- **Runner-up: Tepuy** — "the platform everything stands on"; module-per-tepuy branding (*Tepuy Canaima* = canasta, *Tepuy Waku* = transporte, *Tepuy Auyán* = dinero).
- Also considered: Roraima (crowded), Auyán, Turpial (old Linux client), Chigüire (meme), Guacamaya (crowded), Canaima (distro conflict), Kerepa (hard to spell).

## Risks / open questions

- **Google Play**: new personal developer accounts require a 14-day closed test with 12 testers before production — verify account status first; it can defeat the deadline.
- **LaraNative is beta** (released ~Dec 2026): pilot-first approach.
- Trademark (SAPI), Play name, domain: unverified.
- Rate source (BCV + parallel) API availability/ToS: unverified.

## Rejected candidates for the December app

- **bevy-game** (Wakfu-style MMORPG in Bevy): too big for the deadline.
- **rockery companion app** and **cert-runner** (exam-grinding automation): excluded.
- Canasta-only app, Dolar+ converter (crowded), blackout companion (shallow): folded into the roadmap above.

## Tooling notes

- `laranative` CLI installed from prebuilt release (v0.1.1) at `~/.local/bin/laranative`; `cargo-tauri 2.9.6` prebuilt in `~/.cargo/bin`; Android rust targets added; `ANDROID_HOME` exported in `~/.zshrc`.
- SDK quirks: platform dir renamed `android-37.0` → `android-37` (LaraNative's doctor parses integer names); `sources/` deleted to save space; NDK still missing (~2–3GB, install via Android Studio → SDK Tools → NDK Side by side).

## Related

- [[2026-12-16-pana-superapp-session]] — full planning session log with tooling state and next steps
