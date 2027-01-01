---
name: slop-qc-and-dailies-review
description: >-
  Dailies review and AI slop diagnostic workflow. Use to inspect generated images, Video IDs,
  and 480p video takes against the 3-tier Slop Hierarchy (Integrity > Logic > Cinema), identify
  model artifacts (GPT Image, Nano Banana, Seedance), prescribe single-variable fixes, and
  assemble a cross-take splice matrix before 1080p/4K upscaling.
---

# Slop QC & Dailies Review

What separates an amateur AI generator from a film director is **spotting slop accurately, naming the exact layer where it broke, and fixing one variable at a time** before burning 1080p/4K credits.

## 1. Bottom-Up 3-Tier Slop Hierarchy ("Fix from the Bottom Up")
Never try to "direct around" broken physics or continuity. Audit in strict order:

| Tier | Failure Mode | Examples | Rule |
| :--- | :--- | :--- | :--- |
| **1. Integrity** *(Critical)* | Morphing, broken physics, size drift, missed contact | Objects passing through objects, character frozen mid-air, weapon shrinking between shots | **If Tier 1 fails, directing doesn't matter.** Reject or splice out immediately. |
| **2. Logic** *(Required)* | Cause-and-effect break, forgotten state, unmotivated light | Hit leaves no blood/mark, scar disappears, monsters visible outside dust before reveal shot, bartender in front of bar | Fix via **State Sheet**, **Blocking/Previs**, or regenerating the specific shot slice. |
| **3. Cinema** *(Polish)* | Weak blocking, wooden acting, flat framing, generic look | Dead-on symmetrical camera, over-lit flat room, repetitive shot sizes, generic voice | Fix via **First-Line lens/angle changes**, **Video ID**, or **NLE pacing**. |

## 2. Six Visual Slop Tells & Model Artifacts
Consult [`slop-diagnostic-matrix.md`](./references/slop-diagnostic-matrix.md) to classify visual defects:
1. **Flat Fill**: Everything equally bright with no motivated light source.
2. **Waxy / Plastic Skin**: Doll-like sheen, no catchlight in eyes (classic `Nano Banana` / bad lighting tell).
3. **Oversharpening / Halos**: Hyper-crisp lashes, hair edges, warm cast (`GPT Image 2.6` tell) that shimmers in video.
4. **Mush in Fine Detail**: Background crowds, hands, or text melting when zoomed in.
5. **No Depth**: Foreground and background equally razor-sharp (unlike a real cinema lens).
6. **CG / Game Look & Neon Cliché**: Plastic stock textures or gratuitous cyberpunk neon signs unless explicitly stylistically intended.

### Additional Audio / Filter Tells
- **Seedance 2.5 Audio Bleed**: Unwanted background music or white noise despite prompting "no music" -> mute/replace on `A1` in post.
- **NSFW False Positives**: Automatic credit refund occurs; identify whether a prompt verb (e.g., graphic gore wording) or asset triggered it and rephrase cleanly.

## 3. Single-Variable Debugging & Take Splicing
1. **Change ONE variable at a time**: Decide whether the root cause is `Asset Slop` -> `Missing State Sheet` -> `Prompt Clarity` -> `Missing Blocking/Previs` -> `Wrong Model`.
2. **Cross-Take Intercutting (Save Credits!)**: Because all takes use the same `@char_` and `@loc_` elements, **do not throw away a take just because 1 of its 7 shots failed**:
   - Build a **Take Selection Matrix** (`Shot # | Best Take | In-Out | Action (Keep / Trim / Regenerate Only This Shot)`).
   - Example: Take 1 has crisp Shot 1–2 & Shot 6–7, while Take 2 has the cleanest Shot 3–5 reveal -> intercut them on the timeline and regenerate **only** any remaining broken beat.
3. **Upscale Gate**: Approve **only** the winning trimmed segments for 1080p/4K upscale.
