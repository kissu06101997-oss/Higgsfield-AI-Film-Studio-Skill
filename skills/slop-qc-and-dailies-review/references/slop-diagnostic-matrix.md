# Slop Diagnostic & Root-Cause Matrix

## Image & Video Artifact Lookup

| Observed Symptom | Likely Model / Cause | Exact Fix |
| :--- | :--- | :--- |
| Hyper-crisp lashes/hair edges, warm skin cast, shimmering halos in video | Generated or edited in `GPT Image 2.6` | Regenerate base still in `Soul Cinema` / `Soul 2`; edit via One-Pass Masked Edit in `Seedream 5.5` |
| Waxy/rubbery cheeks, repeating pore texture, generic symmetrical head-on face, flat light | Generated in `Nano Banana` | Recast in `Soul 2` with natural asymmetry + catchlight + motivated directional light |
| Degraded skin, wrong eye color, mushy details after several tweaks | Multi-pass editing over an already-edited image (5-pass rot) | Revert to clean original image; execute **One-Pass Masked Edit** in `Seedream 5.5` |
| Face changes between close-up and wide shot | Full-body panels on Character Sheet had heads/faces | Regenerate 3-panel 4K sheet in `Seedream 5.5` with full-body front/back **cut at the neck (headless)** |
| Generic, flat, boring character voice | No Video ID / `Seedance 2.5` default voice | Build `Seed Audio 1.5` voice from scratch -> 2-panel `HappyWan Prime` 1080p Video ID |
| Characters placed in wrong part of room (e.g., bartender outside bar) | Missing spatial anchor or blocking control | Add **2-Second Contact Shot** opener or **Three.js / Blender Gray-Box Previs** |
| Camera ignores complex orbit or multi-room path | Prompt-only spatial description | Build **Top-Down Clock Map** or **Three.js Gray-Box Previs** |
| Strange neon/purple artifacts painted onto terrain from previs | Colored guide lines in Three.js previs MP4 | Strip colored guide lines from previs render; keep previs strictly neutral grey clay |
| Monsters/objects appear too early before reveal | Cut timing / prompt ambiguity between adjacent shots | Regenerate just that shot slice or intercut from an alternate take where reveal timing is clean |

## Take Selection Matrix Template
```markdown
| Shot | Take 1 | Take 2 | Take 3 | Take 4 | Selected | Trim / Fix Note |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | Crisp dial | Too much fiddle | — | — | Take 1 | Cut mid-dial turn directly into Shot 2 zoom |
| 2 | Sharp zoom | Slow zoom | — | — | Take 1 | Keep |
| 3 | Right hand cig | Clean left angle | — | — | Take 2 | Cut extra boundary frame |
| 4 | Monsters already out | Clean emerge from dust | — | — | Take 2 | Keep |
```
