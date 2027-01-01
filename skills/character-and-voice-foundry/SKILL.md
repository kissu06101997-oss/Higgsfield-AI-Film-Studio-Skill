---
name: character-and-voice-foundry
description: >-
  End-to-end character casting, wardrobe exploration, 3-panel headless 4K Character Sheet generation,
  One-Pass Masked Editing, Seed Audio 1.5 voice design, HappyWan Prime Video ID creation, and
  recurring Prop Sheet authoring. Use for any character, actor upload, outfit swap, state variant,
  voice design, or recurring prop (>2 shots).
---

# Character, Voice & Prop Foundry

Build consistent, non-slop characters, voices, and recurring props before spending a single credit on scene video.

## 1. Casting & Wardrobe Pipeline (Cheap Exploration First)

### Step A — Cast Faces (`Soul 2`, Neutral Grey Background)
- Generate **20–100 close-up faces** in `Soul 2` (`8 images = 1 credit`, `~12.5 credits` for `100` options, `<30s` run).
- Prompt only the essential brief first so the model delivers high variety: age range, ethnicity/heritage, hair, demeanor/vibe, **"close-up of face only on a neutral grey background"**, plus world context (e.g., *"post-apocalyptic survivor"*).
- **For real actors / yourself**: Skip Step A and upload a clean front/3/4 portrait photo instead.
- User picks the winning face -> lock it.

### Step B — Explore Outfits (`Soul 2`, Neutral Grey Background)
- Generate **20–100 full-body outfit options** in `Soul 2` on a **neutral grey background** (e.g. `100` for hero look; `20` for secondary/office/smart-casual look).
- Describe specific silhouettes, fabrics, wear/weathering, or fit (e.g., *"oversized jacket, barrel-cut cargo pants, scuffed boots"*), or give only world context if exploring freely.
- User picks the winning outfit -> lock it.

### Step C — Build the 3-Panel Headless Character Sheet (`Seedream 5.5` at `4K`)
Combine the locked face + locked outfit into **strictly 3 panels** on a **dark neutral grey background** in `Seedream 5.5` at **4K**. See exact rules in [`character-sheet-spec.md`](./references/character-sheet-spec.md):
1. **Dark neutral grey background** (no background bleed).
2. **3/4 portrait close-up** occupying **~25–30% of the sheet** (right side).
3. **Full-body front & back views cut at the neck (headless)** (left side) + optional tiny detail inset (e.g. chest emblem). *Why headless?* Video models grab low-res heads from wide full-body panels and cause face drift in wide shots; cutting at the neck forces the model to always use the crisp portrait face.
4. **Catchlight + readable iris color**.
5. **Asymmetric face + natural skin** (pores, moles, birthmarks, uneven brows — avoids uncanny valley).
6. **No colored rim light, no 3D-render look**.

## 2. One-Pass Masked Edit Rule & State Variants
- **NEVER edit an already-edited sheet** (5 sequential passes cause waxy skin, wrong eye color, and texture mush).
- For **fixes or accessories**: Return to the clean original image, mark the target area, generate in `Seedream 5.5`, and mask **only** the edited patch onto the clean original.
- For **alternate outfits / Script Supervisor states** (`_scar`, `_flamethrower`, `_smart`, `_injured`): Always combine the **original clean base face** + the new outfit/state in `Seedream 5.5 4K`, never the previously edited full sheet.

## 3. Voice Design (`Seed Audio 1.5`)
- Generate **4 voice options from scratch** — **never use preset voices**.
- Prompt the **person, attitude, and backstory** (*"calm, collected, witty survivor"* or *"weary gravel-voiced bartender"*), **not** acoustic pitch/speed sliders.
- For human voice cloning/redubbing: supply a **15-second clean sample** (usable as Video ID input or post-redub in `Seed Audio 1.5`).

## 4. Character Video ID (`HappyWan Prime`, `1080p`, `1920x1080`, `10–15s`)
Create a **2-panel Video Character Reference** on neutral grey background:
- **Left panel**: Close-up of the character speaking a characteristic line in-character (locks voice timbre, lip-sync, eyebrow/jaw quirks, micro-expressions).
- **Right panel**: Silent full-body view turning or performing a signature movement (e.g., weapon flourish).
- **Model Tip**: Run `4 takes` per row (or `2` on lean budget). Test **with** vs **without** Seed Audio input when adopting a new video model (`Seedance 2.5` needs Seed Audio to avoid generic voices; `HappyWan Prime` often produces strong native voices, though Seed Audio locks exact timbre).
- Save the winning Video ID in `Characters/Video_ID/` and register as `@char_<proj>_<name>_v<N>`.

## 5. Recurring Props (`>2` Shots)
- Any prop appearing **more than twice** across different shots (weapons, earpieces, vehicles, hero gadgets) gets its own multi-angle isolated **Prop Sheet** on grey background (`@prop_<proj>_<name>_v1`).
- Complex transforming/mechanical props (e.g., a jukebox with rising pearls) also get a short **Prop Mechanics Video ID** showing how it moves so parts stop morphing across cuts.

For copy-ready prompts, see [`prompt-recipes.md`](./references/prompt-recipes.md).
