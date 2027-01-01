---
name: cinematography-and-previs
description: >-
  Cinematography, multi-shot video prompting, spatial blocking, and 3D Gray-Box Previs workflow.
  Use when turning a Shot List into HappyWan Prime, Seedance 2.5, or Meta Muse Video 2 prompts,
  solving camera orbits or character placement via Top-Down Clock Maps or 2-second Contact Shots,
  or building interactive Three.js / Blender gray-box previs before spending video credits.
---

# Cinematography & 3D Previs

Direct AI video models like a film DP: control shot sizes, angles, lenses, spatial blocking, and clip timing **before** generating at 480p.

## 1. Visual Grammar: Shot Sizes, Angles & First-Line Rule
Alternate intentionally across the **4 Shot Sizes** and **4 Core Angles** so your film never feels flat or repetitive:
- **4 Shot Sizes**:
  1. `Extreme Wide`: Subject barely visible; establishes geography & scale.
  2. `Wide`: Full body + surrounding location & anchor.
  3. `Medium`: Waist/chest-up; action, interactions, dialogue blocking.
  4. `Close-Up`: Face/detail; emotion, micro-expressions, critical props.
- **4 Core Angles**:
  1. `Low Angle`: Camera low shooting up -> subject feels large, dominant, menacing.
  2. `High Angle`: Camera high shooting down -> subject feels vulnerable, isolated, or exposes layout.
  3. `Three-Quarter (3/4)`: Off-axis angle revealing depth and dimensionality.
  4. `Long Lens`: Compressed background + tight subject separation.
- **The First-Line Rule**: Write **Shot Size, Angle, and Lens** as the **first line** of every shot description.

## 2. Reference-to-Video Request Structure
> **Never use static start-frame I2V for narrative cinema.** Always build approved assets (`@char_`, `@loc_`, `@prop_`) and generate via **Reference-to-Video**.

Every LLM-to-Video request must specify 4 blocks:
1. **Model + Shot Count + Total Duration**: Respect model limits (`Seedance 2.5 <= 30s`, `HappyWan Prime <= 45s`).
2. **Who + Where (`@` Elements)**: Tag every active `@char_`, `@loc_`, `@prop_` explicitly relative to location anchors.
3. **Shot-by-Shot Action + First-Line Grammar**: Numbered shots with exact seconds, camera move, and physical cause-and-effect.
4. **Spoken Dialogue + Tone**: Always wrap spoken lines in `"quotation marks"`, followed by emotional delivery (e.g., *quiet, unhurried*).

For model-specific prompting rules (`HappyWan Prime` 6,000–10,000 char detail vs `Seedance 2.5` vs `Meta Muse Video 2` concise reasoning + text), read [`video-model-prompting.md`](./references/video-model-prompting.md).

## 3. Spatial Blocking & Previs Escalation (Stop Prompt Lottery!)
**Two-Strike Rule**: If a camera orbit, crowd blocking, or spatial placement fails **2 prompt tries**, stop burning video credits and escalate immediately to one of the 3 visual control methods in [`camera-blocking-and-previs.md`](./references/camera-blocking-and-previs.md):
1. **Top-Down Clock Map**: Generate a top-down diagram of the location with the Anchor highlighted and a dotted camera trajectory labeled by clock hours (*"starts at 5 o'clock -> orbits anchor -> looks into arena"*).
2. **2-Second Contact Shot**: Open a dialogue/blocking generation with a 2-second wide establishing shot pinning characters to exact sides of an anchor (e.g., bartender behind counter, Lead A on left, Lead B on right). Trim the first 2 seconds in post to keep **28–43 seconds** of locked blocking.
3. **3D Gray-Box Previs (`Three.js` HTML or `Blender`)**:
   - Build a neutral grey-box 3D scene using [`threejs-previs-template.html`](./templates/threejs-previs-template.html) (with `Pause`, timeline scrubber, `Overview` overhead button, and second-by-second beat notes).
   - **Review and iterate the previs interactively with the user FIRST (0 video credits!)** until pacing, direction of travel, and camera distance are approved.
   - Render the approved previs to `.mp4` (21:9 or 16:9) and feed it + `@` elements to the video model.
   - **CRITICAL ANTI-SLOP RULE**: Keep previs geometry strictly **neutral grey/monochrome**. Avoid bright colored guide lines (e.g., purple veins) in the rendered previs video — otherwise the video model treats those colors as literal surface paint!

## 4. Draft Generation Discipline
- Always generate **480p drafts first** (`HappyWan`: 30 cr/30s; `Seedance 2.5`: 90 cr/30s).
- Default to **4 takes per row** (or `1–2` on tight budgets).
- Remember: Text-only MCP tools cannot "watch" rendered pixels—state clearly when takes are ready for human eye review or pass frames to `dailies-slop-qc-inspector`.
