---
title: notakrista.com
date: 2026-07-04
tags:
  - project
  - portfolio
  - laravel
  - rust
  - web-development
---

# notakrista.com

A unified personal brand, landing page, and application hub for Jorge Thomas (akrista). This project consolidates standalone tools, personal ledgers, and profiles into a single production application running on Laravel for Rust (`laravel-rust`) and Inertia React, evolving from the earlier PHP Laravel 13 and Astro architectures.

## Overview

The primary goal of `notakrista.com` is to serve as the canonical entry point for my online identity, hosting tools, project showcases, and personal support pages.

Due to structural damages sustained during the 2026-06-24 earthquake in Venezuela, the site includes historical documentation of the recovery work.

Additionally, the project involves migrating and consolidating existing standalone tools; such as the Todoticket calculator currently built in Astro; into a single Laravel backend to simplify deployment and maintenance.

## Goals

### P0: Critical & Immediate

- [x] **Laravel Foundation & Rust Cutover**: Initialize the application stack, port all public, user, and back-office surfaces to `laravel-rust` + Inertia React, and deploy to the Contabo VPS (`notakrista`).

### P1: Core Features

- [x] **Personal Brand Landing Page**: Design and implement the Gruvbox "Working Bench" landing page detailing professional experience, consulting scopes, and skills.
- [x] **Migrate Todoticket Calculator**: Port the Todoticket calculator logic from Astro into Laravel and subsequently into Rust (`src/services/todoticket_calculator.rs`).
- [x] **Project Showcase Directory**: Ship `/foundry` highlighting open-source starter kits, database collaborations, and hosted tools.

### P2: Enhancements

- [x] **Private Back-of-House & Auth Gateway**: Implement WebAuthn passkeys, TOTP 2FA, Spatie RBAC (`142` permissions), and `/admin` back-of-house management.
- [x] **Analytics & Privacy Disclosure**: Integrate Google Analytics and Microsoft Clarity with a visible first-visit privacy disclosure banner.

## Architecture / Tech Stack

- **Backend**: Rust (`laravel-rust 0.1`, `laravel-passkey`, `spatie-laravel-permission`, `lettre`)
- **Frontend**: React 19, Inertia v3, TypeScript, Tailwind CSS v4 (Gruvbox OKLCH "Working Bench" system)
- **Database & Cache**: PostgreSQL 18 (`postgis`) and Valkey
- **Deployment Host**: Contabo VPS (`notakrista`: `notakrista-app`, `notakrista-scheduler`, `notakrista-queue`)
- **Retired Stacks**: PHP Laravel 13 / Filament v5 / Livewire v4 (July to December 2026) and Astro SSG (pre-July 2026)

## Progress

### 2026-12-06

- Aligned public workbench copy with Rockery: retired the emergency earthquake appeal on `/` and reframed `/donations` around historical recovery documentation, added `cal.com/akrista/30min` booking and fixed-scope consulting tracks, and updated skills to include BI/Data Engineering leadership and EFSET C2 English.

### 2026-12-04

- Cut over production `www.notakrista.com` from PHP Laravel 13 to `laravel-rust 0.1` + React 19 + Inertia v3 (`56a5595`), unifying the HTTP server, scheduler, and queue worker in a single Rust container image and retiring the temporary `new.notakrista.com` staging stack.

### 2026-07-21

- Successfully migrated the Todoticket calculator to Laravel at [todoticket](https://www.notakrista.com/todoticket).

### 2026-07-04

- Initiated the project organization and drafted the initial project outline.
- Defined the target stack transition from Astro to Laravel.
- Recorded the earthquake recovery work as part of the site's project history.

## Related

- [[projects/notakrista-com/brand-assets|Personal Brand Assets & Identity Media]]
- [[resume]]: Live Curriculum Vitae (English)
- [[resume/es]]: Live Curriculum Vitae (Español)
- [[projects/notakrista-com/linkedin|LinkedIn Profile Blueprint & Staging]]
- [[infrastructure-tuning]]: Contabo VPS deployment host environment
- [[laravel]]: Laravel development guide
