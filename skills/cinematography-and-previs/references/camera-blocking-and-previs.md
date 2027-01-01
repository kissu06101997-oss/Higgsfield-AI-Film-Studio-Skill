# Spatial Blocking & 3D Gray-Box Previs Guide

## Method 1: Top-Down Clock Map (Camera Path Control)
Use when an orbiting or multi-point camera path around a landmark keeps failing via text prompts:
1. Pass the approved `@loc_` image to your LLM and ask for a **clean top-down schematic map** marking the primary Anchor Object in a clear shape (e.g., red box).
2. Plot the camera trajectory using **clock positions** (`12 o'clock` top, `3` right, `6` bottom, `9` left) with a dotted arrow:
   - Example: *"Camera starts at 5 o'clock, sweeps counter-clockwise around the arena perimeter behind Zikki's box at 2 o'clock, then pushes inward toward 10 o'clock."*
3. Pass the Top-Down Map + `@loc_` + `@char_` as visual references to the video model. *(Note: Keep storyboard hand-sketches as LLM prompt guides only unless formatted cleanly as a spatial map).*

---

## Method 2: 2-Second Contact Shot (Character Placement Lock)
Use when AI video models misplace characters (e.g., putting a bartender in front of the bar instead of behind it, or swapping left/right screen sides):
1. Allocate **0.0–2.0s** of the clip to a **wide establishing shot** clearly showing every character in their exact spatial position relative to the location Anchor.
2. At `2.0s`, cut cleanly into your desired `Medium` or `Close-Up` coverage for the remaining `28–43 seconds`.
3. In post-production, **trim off the first 2.0 seconds**. You sacrifice 2 seconds of clip length to lock 100% consistent eye-lines, screen direction, and lighting for the entire scene.

---

## Method 3: Three.js Gray-Box Previs (Complex One-Takes & Action)
Use for multi-beat continuous camera moves, vehicle chases, speed ramps, or multi-room transitions:
1. Copy [`threejs-previs-template.html`](../templates/threejs-previs-template.html) into `Previs/<shot_name>_previs.html`.
2. Model simple grey boxes/cylinders/ramps for:
   - Location anchors (stage, speaker wall, mountain, room doors)
   - Moving subjects (vehicles, characters, creatures)
   - Exact camera path & focal length changes second-by-second
3. Open in browser / review with user using **Pause**, **Scrubber**, **Overview** toggle, and **Second-by-Second Move Breakdown**:
   - Check travel direction (*"bike drives toward camera, not away"*).
   - Check transition timing (*"shorten sky flyover"*).
   - Check framing distance (*"pull camera slightly farther from mountain"*).
4. Only after **explicit user approval**, capture/render to `Previs/<shot_name>_v2_previs.mp4` (`21:9` or `16:9`) and submit to `HappyWan Prime` / `Seedance 2.5` at `480p` alongside `@char_` and `@loc_` elements.

### Neutral-Color Previs Rule
Do **NOT** put saturated neon or artificial accent colors (like bright purple lines) on hero environment meshes in the final rendered previs clip unless you actually want those literal colors painted onto your final film location. Keep the rendered pass neutral grey clay; keep color-coding confined to the HTML legend/UI overlay during review!

---

## Method 4: Blender Gray-Box + Handheld Phone Camera Rig
When you want authentic human **handheld camera shake and organic timing**:
1. Block gray-box room/props in Blender.
2. Stream phone gyro/motion to the Blender camera and physically walk/pan the shot with your phone.
3. Export the shaky gray-box render and pass it + `@char_` + `@loc_` to the video model -> yields natural handheld energy with zero AI camera drift.
