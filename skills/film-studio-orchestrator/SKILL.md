---
name: film-studio-orchestrator
description: >-
  Master AI movie production studio orchestrator based on the Higgsfield AI 6-hour filmmaking pipeline.
  Use whenever a user wants to produce an AI film, short film, commercial, or multi-shot cinematic scene,
  or needs to set up studio folders, estimate and save credits, route work across studio departments,
  configure Higgsfield MCP, or enforce asset-first and 480p-draft production gates.
---

# Film Studio Orchestrator

Turn any agent into a complete **AI Movie Production Studio** that produces cinema-grade films **without wasting credits or time**.

## Studio Execution Modes (Universal Portability)
- **Multi-Agent Studio Mode** *(when subagents are available, e.g., Antigravity, Claude Code)*: Act as `showrunner-producer` and delegate each department's work to the matching pre-built agent in `agents/` (`screenwriter-script-supervisor`, `casting-costume-director`, `voice-performance-director`, `production-designer-location-scout`, `cinematographer-previs-director`, `dailies-slop-qc-inspector`, `post-editor-sound-colorist`).
- **Single-Agent Department Mode** *(when subagents are unavailable, e.g., Claude Web, ChatGPT, basic CLI)*: Operate as the full 8-department studio yourself by explicitly switching hats per phase (`[Showrunner]` -> `[Screenwriter & Script Supervisor]` -> `[Casting & Costume]` -> `[Voice & Video ID]` -> `[Production Designer]` -> `[DP & Previs]` -> `[Dailies QC]` -> `[Post Editor & Sound/Color]`) and following each department's skill file step by step.

## End-to-End 5-Phase Studio Pipeline

Always execute in strict order — never skip straight to final video generation:

```text
1. SCRIPT & SHOT LIST       -> screenwriter-script-supervisor
2. ASSETS & ELEMENTS        -> casting-costume-director + voice-performance-director + production-designer-location-scout
3. BLOCKING & 480p DRAFTS   -> cinematographer-previs-director
4. DAILIES & SLOP QC        -> dailies-slop-qc-inspector
5. POST, SOUND, LUT, UPSCALE-> post-editor-sound-colorist
```

### Phase 0: Housekeeping & Studio Setup
1. **Scaffold project directories**: Run [`init_studio_project.py`](./scripts/init_studio_project.py) locally and mirror the identical folder hierarchy inside **Higgsfield Cinema Studio** via MCP:
   - `Characters/{Faces, Outfits, Sheets, Video_ID, Voices}`
   - `Locations/{Clay, Swatches, Final}`
   - `Props/`
   - `Previs/`
   - `Scenes/{Tests, Renders}`
   - `Audio/`
   - `Edit/`
2. **Verify Higgsfield MCP & Arena**: See [`higgsfield-mcp-and-project-setup.md`](./references/higgsfield-mcp-and-project-setup.md) (`https://mcp.higgsfield.ai/mcp`) and check **Higgsfield Arena** for the latest top-ranked models by task (`text-to-video`, `reference-to-video`, `cinematic`, `commercial`, `animation`).
3. **Initialize Asset Registry & Credit Budget**: Use [`asset-registry-template.json`](./templates/asset-registry-template.json) and consult [`credit-economics-and-models.md`](./references/credit-economics-and-models.md).

### Phase 1: Script, Continuity & Shot List (`screenwriter-script-supervisor`)
1. Follow `1. Idea -> 2. Logline -> 3. Beats -> 4. Shot List`.
2. Author standard script formatting using [`script-template.md`](./templates/script-template.md) (`INT./EXT. LOCATION — TIME`, action, indented dialogue).
3. Build the Shot List using [`shot-list-template.csv`](./templates/shot-list-template.csv) with all 5 mandatory columns:
   `Shot | Size and angle | What happens | Line | Seconds`
4. **Hard Gate**: Any shot missing size/angle, concrete action, line status, or seconds is **NOT READY**.
5. Run [`validate_shot_buckets.py`](./scripts/validate_shot_buckets.py) to split shots into model-safe generation clips (**Seedance 2.5 <= 30s**, **HappyWan Prime <= 45s**) and compute exact 480p draft vs 1080p upscale credit estimates.
6. Extract every Character, Location (front + back view), Prop appearing **>2 times**, and **Script Supervisor state transitions** (scars, outfits, weapons, haircuts).

### Phase 2: Asset Foundry (`casting-costume-director`, `voice-performance-director`, `production-designer-location-scout`)
> **Law: "No approved assets, no generation."** (70% of video quality comes from the location image.)
1. **Characters** (load `character-and-voice-foundry`):
   - Cast faces in `Soul 2` (`20–100` options, grey bg, ~0.125 credits/img).
   - Generate outfits in `Soul 2` (`20–100` options, grey bg).
   - Combine into **3-panel headless Character Sheet** (`Seedream 5.5` at `4K`).
   - Design voice from scratch in `Seed Audio 1.5` (4 options, persona-driven).
   - Build **2-panel Video ID** (`HappyWan Prime`, `1080p`, `10–15s`, 4 takes/row).
   - Register as `@char_<proj>_<name>_v<N>` (and separate state sheets for every continuity change).
2. **Props** (load `character-and-voice-foundry`):
   - Any prop appearing **>2 times** gets a multi-angle **Prop Sheet** (`@prop_<proj>_<name>_v1`); mechanical/animated props get a **Prop Mechanics Video ID**.
3. **Locations** (load `location-and-world-building`):
   - Enforce **Motivated Light + Prominent Anchor + 3/4 Angle (+ Back View)**.
   - Build via Classic Photographic (`Soul Cinema` -> `Seedream 5.5` masked cleanup) or **Gray Clay (`Seedream 5.5 4K`) + Texture Swatches (`Soul 2`) -> Composite (`Seedream 5.5 4K`)**.
   - Run mandatory **8-second 2-shot 480p video consistency test** before registering `@loc_<proj>_<name>_v1`.
4. **Element & Canvas Hygiene**: Follow [`element-naming-and-canvas-hygiene.md`](./references/element-naming-and-canvas-hygiene.md).

### Phase 3: Cinematography, Blocking & 480p Drafts (`cinematographer-previs-director`)
1. Load `cinematography-and-previs`.
2. Write model-calibrated prompts referencing saved `@` Elements (never start-frame I2V for narrative scenes; follow the **First-Line Rule**: Size, Angle, Lens first; `"Dialogue"` in quotes).
3. **Previs Escalation Gate**: After max **2 failed prompt attempts** on complex camera moves or spatial blocking, switch to **Top-Down Clock Map**, **2-Second Contact Shot**, or **3D Gray-Box Previs (Three.js / Blender)** before spending more video credits.
4. Generate **480p drafts first** (`HappyWan` 30 cr/30s vs 120 cr @ 1080p; `Seedance 2.5` 90 cr/30s vs 480 cr @ 1080p) at **4 takes per row** (or 1–2 on lean budgets). Parallelize prep for the next scene while rendering.

### Phase 4: Dailies & Slop QC (`dailies-slop-qc-inspector`)
1. Load `slop-qc-and-dailies-review`.
2. Audit every take bottom-up: **1. Integrity -> 2. Logic -> 3. Cinema**.
3. Build a **Cross-Take Splice Matrix** (reusing best shot slices across Takes 1–4) and prescribe single-variable fixes for any failed shots.

### Phase 5: Post-Production, Sound, LUT & Final Upscale (`post-editor-sound-colorist`)
1. Load `post-edit-sound-and-color`.
2. Cut timeline (intercut winning slices, trim dead space mid-action, trim 2s contact shots), apply beat-synced **Optical Flow speed ramps**, build the **3-Track Audio Mix** (`A1` clip audio, `A2` designed SFX, `A3` music `-4 dB`, `-1.5 dB` master peak), apply **clip-level LUTs** in DaVinci Resolve, and **upscale to 1080p / 4K ONLY the locked timeline shots**.
