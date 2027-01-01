---
name: post-edit-sound-and-color
description: >-
  Post-production editing, beat-synced optical-flow speed ramping, 3-track sound design and mixing,
  DaVinci Resolve LUT color grading, and final 1080p/4K upscaling. Use after 480p video takes are
  approved to assemble the final cut without upscaling unused footage.
---

# Post-Production: Edit, Sound Design, Color & Upscale

In AI filmmaking, **production and post-production happen together**: bring takes onto your NLE timeline (e.g., DaVinci Resolve) as you go so you immediately see what works, what can be intercut, and what single shot still needs a pickup.

## 1. Timeline Assembly & Surgical Cutting
1. **Intercut Across Takes**: Place winning 480p takes on the timeline and splice the best individual shots together (shared `@` elements keep lighting and identity consistent).
2. **Trim Dead Space Aggressively**:
   - Cut *mid-action* to create cinematic snap (e.g., cut while the character turns a rifle scope dial straight into the fast zoom-in rather than waiting for their hand to drop).
   - Trim **2-Second Contact Shots** off the front of blocking clips.
   - Inspect every cut frame-by-frame to eliminate stray single-frame flashes at shot boundaries.
3. **Optical Flow Speed Ramps**:
   - Enable **Optical Flow** retiming on all speed changes.
   - Ramp down empty travel (`1.6x–3.0x`) and drop into slow motion (`0.3x–0.36x`) on hero actions, lunges, and impacts synced directly to music hits/drops.

## 2. 3-Track Sound Design & Mix Architecture (`-1.5 dB` Master Peak)
Build or automate (via DaVinci Resolve / Fairlight / FFmpeg) using a clean **3-Track Bus**:
- **Track A1 — Production / Clip Audio**: Keep retimed clip audio for natural dialogue and slowed-down pitch weight during slow-mo ramps. Strip/duck `Seedance 2.5` unwanted background noise/music when needed.
- **Track A2 — Designed SFX Layer**: Layer atmospheric beds (desert wind), transitions (whooshes), impacts (sub-booms on drops/leaps, risers into gunshots, layered gunshot + ear-ring, bullet hit, body landing) using Higgsfield SFX library, licensed libraries, or `Seed Audio 1.5`.
  - *Voice Redubbing*: If a line needs a sharper delivery or custom actor voice, supply a **15-second voice sample** and redub via `Seed Audio 1.5`.
- **Track A3 — Music**: Pull mastered `0 dB` music down **`-4 dB`** with an end fade-out so dialogue and SFX stay clear.
- **Master Output**: Target **`-1.5 dB`** full-mix peak.

## 3. Color Grading & DaVinci Resolve LUT Workflow
- **Clip-Level LUT Application**: Apply the show LUT (e.g., `1118_RAVE.cube`) directly to **each clip** on the timeline (important when automating DaVinci Resolve via scripts, because Resolve scripting APIs cannot create timeline-level nodes).
- **Log vs Native Grade**:
  - `Seedance 2.5` (`Log` workflow): Apply Log-to-Rec.709 conversion + creative LUT for maximum dynamic range.
  - `HappyWan Prime`: Produces rich native contrast/grade out of the box; skip Log conversion and apply subtle show LUT only for cross-scene unity.

## 4. Final 1080p / 4K Upscale Gate
- **ONLY upscale/re-render the exact trimmed clip ranges that survived onto the locked timeline** (never upscale discarded takes or unused tail handles).
- Render final master (`1080p` / `4K`, `24fps` or `30fps` matching project, `2.39:1` / `16:9`).

For exact DaVinci / FFmpeg mixing specs and automation notes, see [`davinci-and-audio-mix-guide.md`](./references/davinci-and-audio-mix-guide.md).
