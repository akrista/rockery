---
title: "Pixel Art from Geometry"
date: 2026-12-18
tags:
  - game-designs
  - pixel-arts
  - procedurals
  - knowledge-bases
---

Programmers without art skills can produce convincing pixel art by describing game assets as code-generated geometry, then converting that geometry through a fixed pixel-art pipeline. Demonstrated by [Jonas Hietala](https://www.jonashietala.se/blog/2026/12/14/pixel_art_for_an_incompetent_artist/) on a Martian tycoon prototype; builds on [Emberwick](https://xikhar.github.io/emberwick-demo/) and [How to Make Real Pixel Art Games with AI](https://mopan.ai/blog/how-to-make-real-pixel-art-games-with-ai).

## The Core Idea

- Buildings (or any assets) are described by their **geometry in code**: helper functions (`terraces()`, `greenhouse()`, `tank()`) wrap low-level primitives like `box()` implemented in Rust.
- This gives **determinism** and easy **variation**: change `steps` or `setback` parameters and get a new building — impossible to control when an LLM generates pixel art directly.
- Analogy: like a cookie cutter — the recipe (code) is fixed, but changing the mold parameters stamps out endless different cookies.

## The Pipeline (Geometry → Pixel Art)

Nine stages applied to each building:

1. **Geometry** — raw 3D shapes from code
2. **Voxelization** — shapes become blocks
3. **Identify pixels** — map voxels to screen pixels with materials
4. **Surface direction** — normal per pixel
5. **Light** — shade by direction
6. **Shadow** — cast shadows
7. **Edges** — outline pass
8. **Quantize to six steps** — limited palette ramp
9. **Add color** — final palette

## Dynamic Scenes

Because art is generated at runtime, the scene itself can be dynamic:

- Animated smoke, moving light sources (a drone circling a building)
- Weather simulation: a Martian dust storm that leaves realistic sand deposits — Claude found prior art (a wind-sand transport model from a paper) and implemented it in the prototype
- Heightmap + per-pixel surface direction are already computed, so lighting effects come almost free

## Takeaways for Game Projects

- The "I can't draw" roadblock to solo gamedev has largely evaporated: code-driven geometry plus AI pairing yields "good enough" pixel art in a weekend of prompting.
- Deterministic, parameterized generators beat one-off generated images: tweakable, versionable, infinitely variable.
- Compute height/direction maps once, reuse them for lighting, shadows, and dynamic effects.
