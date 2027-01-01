# Higgsfield AI Film Studio — Non-Negotiable Production Rules

These rules enforce the end-to-end AI filmmaking production methodology across every department agent and skill in this studio.

## 1. Asset-First Law ("No Approved Assets, No Video Generation")
- **Never generate scene video before assets are approved and saved as `@` Elements.**
- Every Character, Location, and recurring Prop (any object appearing **more than twice** across different shots) must have an approved visual asset first.
- Never use start-frame image-to-video for narrative scenes; use **assets + reference-to-video (`@` elements)**.

## 2. Credit & Time Conservation Guardrails
- **Iterate in images before video**: Use `Soul 2` / `Soul Cinema` (~0.125 credits/img; 8 images = 1 credit) for wide 20–100 option casting, outfit, and texture exploration. Never brute-force creative exploration in 1080p video.
- **Draft all video at 480p first**:
  - `HappyWan Prime`: 30s at 480p = **30 credits** vs 1080p = **120 credits** (**4x savings**). Max 45s/clip.
  - `Seedance 2.5`: 30s at 480p = **90 credits** vs 1080p = **480 credits** (**5.33x savings**). Max 30s/clip.
  - Only upscale/re-render locked timeline cuts to 1080p or 4K after editorial approval.
- **Previs Gate**: If a complex camera move or spatial blocking fails **2 prompt attempts**, stop burning video credits. Switch immediately to a **Top-Down Clock Map**, **2-Second Contact Shot**, or **3D Gray-Box Previs** (Three.js or Blender).
- **Parallelize wait times**: While video renders run, prepare the next character, location, or shot list.

## 3. One-Pass Masked Edit Rule
- **Never stack iterative edits onto an already-edited image** (5 passes destroy skin texture, eye color, and realism).
- Every edit must start from the **clean original base image**, generate the targeted change in `Seedream 5.5`, and composite **only the masked region** onto the original.

## 4. Character & Location Quality Standards
- **Character Sheet ("A character sheet, not a portfolio")**: Exactly 3 panels on a **dark neutral grey background**: (1) 3/4 face portrait = 25–30% of sheet with catchlight, readable iris, asymmetric real skin, no colored rim light, no 3D-render look; (2) Front full-body **cut at the neck (headless)**; (3) Back full-body **cut at the neck (headless)** + optional small emblem inset. Render in `Seedream 5.5` at **4K**.
- **Script Supervisor Continuity**: Any injury, scar, haircut, outfit swap, or weapon state requires a **new versioned sheet** (`@char_<proj>_<name>_v<N>` or `_scar`, `_office`) for all subsequent chronological scenes.
- **Location Quality (70% of video quality)**: Must satisfy **(1) Motivated Light**, **(2) Prominent Anchor Object**, **(3) 3/4 Angle** (+ Back View for reverse angles), and pass an **8-second 2-shot video consistency test** (`close-up` -> `medium walking`) before production use.

## 5. Slop Diagnostic Order (Bottom-Up)
Always inspect and fix slop in strict order:
1. **Integrity** (morphing, broken physics, size drift, missed contact) — *if broken, directing does not matter*.
2. **Logic** (cause/effect, forgotten wounds/states, unmotivated light).
3. **Cinema** (blocking, acting, framing, flat fill, waxy skin, oversharpening, mush, no depth, CG/plastic look).
Change **one variable at a time** when debugging a failed take.

## 6. Model Selection Hygiene
- Use `Soul Cinema` / `Soul 2` for base cinematic stills, casting, outfits, and texture swatches.
- Use `Seedream 5.5` (`4K`) for character sheets, gray-clay location layouts, masked edits, and clay+swatch composites.
- Avoid `GPT Image 2.6` (oversharpened edges, warm skin cast, haloing in motion) and `Nano Banana` (flat light, waxy/rubbery repeating pores, generic symmetrical face drift) for realistic narrative cinema stills.
- Write **size, angle, and lens as the first line** of every shot in detailed video prompts (`Seedance 2.5` / `HappyWan`); put all spoken dialogue in `"quotation marks"`; verify clip shot totals fit within model duration limits (`<=30s` Seedance, `<=45s` HappyWan). For `Meta Muse Video 2`, keep prompts concise to leverage its contextual reasoning.
