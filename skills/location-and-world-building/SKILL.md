---
name: location-and-world-building
description: >-
  Production design and location creation pipeline for AI films. Use to build locations
  that drive 70% of final video quality using Soul Cinema / Soul 2 and Seedream 5.5 4K
  (Classic Photo Prompt or Gray-Clay + Texture Swatches composite), enforce Motivated Light,
  Anchors, and 3/4 Angles + Back Views, and run the mandatory 8s 2-shot consistency test.
---

# Location & World Building

**70% of AI video quality comes from the location image.** Video models do not fix sloppy location inputs — they amplify flat lighting, bad textures, and illogical geometry across every frame.

## 1. The 3 Non-Negotiable Rules of a Good Location
Before approving any location image, verify all three:
1. **Motivated Light**: Every bright area in the frame must trace to a clear light source (sun through window/blinds, practical lamp, doorway). Areas away from the source must fall into believable shadow. Never approve flat fill.
2. **Prominent Anchor Object**: Include at least one unmistakable spatial landmark (couch, stage, rusted truck, spire installation, jukebox, stone archway) so you can anchor blocking prompts (*"standing to the right of the couch"*).
3. **3/4 Angle (+ Back View)**: Compose the location at a **3/4 angle** (not dead-on flat) to reveal room volume and depth so the video model invents less geometry. Generate a matching **Back View** (`@loc_<proj>_<name>_back_v1`) whenever scenes include reverse shots.

## 2. Choose Your Build Pipeline

### Pipeline A — Classic Photographic (`Soul Cinema` -> `Seedream 5.5` Masked Fix)
Best for architectural interiors, atmospheric rooms, and fast single-pass environments:
1. Write a rich **2,000–5,000 character photographic prompt** in your LLM specifying: aspect ratio (`2.39:1`), camera height & distance, focal length & aperture (`21mm full-frame-equivalent at f/5.6`), depth of focus, motivated lighting in stops, micro-materials/wear, strict exclusions (`No people, no banners, no text, no props`), and `35mm film negative look, fine grain, soft highlight roll-off`.
2. Iterate in **`Soul Cinema`** (`Soul 2`) until lighting, anchor, and 3/4 composition lock.
3. If minor noise or unwanted objects remain, run **One-Pass Masked Edit** in **`Seedream 5.5`** (mark defects -> generate clean patch -> mask ONLY the patch onto the original).
4. Generate the matching **Back View** matching the same light direction and materials.

### Pipeline B — Gray Clay + Texture Swatches (`Seedream 5.5 4K` + `Soul 2`)
Best for complex, original, or custom-designed environments where `Seedream`/`Nano Banana`/`GPT` would otherwise produce plastic or oversharpened textures:
1. **Gray Clay Layouts (`Seedream 5.5`, `4K`, `4384x1872` for 2.35:1)**: Generate `20` untextured grey clay 3D model renders in `Locations/Clay/`. Pick the winning spatial layout, anchor placement, and 3/4 framing.
2. **Texture Swatches (`Soul 2`)**: Generate `6–8` close-up material/texture swatches matching every surface in the clay layout (e.g., desert sand ripples, rusted corrugated steel, sun-bleached paint with graffiti, bundled cables, weathered concrete) into `Locations/Swatches/`.
3. **4K Composite (`Seedream 5.5`, `4K`)**: Pass **Image 1 = Gray Clay Layout** + **Images 2..9 = Soul 2 Swatches** with explicit instruction to turn Image 1 into a real photograph keeping **exact layout, camera angle, framing, shapes, sizes, and positions** while applying realistic dust, rust, and motivated shadows -> save to `Locations/Final/`.

## 3. Mandatory 8-Second Location Consistency Video Test
Never send an untested location into scene production:
1. Generate a **480p 8-second 2-shot test** pairing the location with an approved character (`Scenes/Tests/`):
   - **Shot 1**: Close-up of character looking out across the location.
   - **Shot 2**: Side-on / 3/4 medium shot of character walking past the anchor object.
   - **Audio**: Natural wind and footsteps only (no dialogue).
2. Inspect for: texture stability (no crawling/mush), object anchoring (no drifting furniture), consistent light direction, and faithful character integration.
3. Only after passing this test, register `@loc_<proj>_<name>_v1` in `asset_registry.json`.

For exact prompts, see [`location-prompt-recipes.md`](./references/location-prompt-recipes.md).
