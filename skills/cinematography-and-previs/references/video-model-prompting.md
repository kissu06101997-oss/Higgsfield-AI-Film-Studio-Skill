# Video Model Prompting Guide

## 1. HappyWan Prime (Default Narrative Multi-Shot Workhorse)
- **Specs**: Up to **45 seconds** per clip; **480p draft = 30 cr / 30s**, **1080p = 120 cr / 30s**.
- **Strengths**: Strong directing, multi-shot cut coherence, emotional micro-acting, dynamic camera orbits/zooms, expressive native voices. Does NOT require Log workflow.
- **Prompt Structure** (LLM expands plain-English shot list to **6,000–10,000 characters**):
  - Specify model, resolution (`480p` draft), total seconds, number of shots, and `@` elements.
  - For each shot `1..N`:
    1. **Line 1**: Shot Size + Camera Angle + Lens (e.g., `Close-up, profile from left, 50mm lens`).
    2. **Blocking & Anchor**: Exact placement relative to anchor (*"lying atop the rusted truck roof"*).
    3. **Physical Action & Camera Motion**: Exact verb + hand/side + camera move (*"clicks scope dial; fast zoom into dust wall"*).
    4. **Dialogue**: Exact line in `"quotation marks"` + delivery (*"taps earpiece with left fingers and says: 'Here they come.' Quiet, tense."*).
    5. **Sound Rule**: State whether SFX/ambience only or dialogue + natural foley (avoid unwanted music).

### Example Plain-English Request -> LLM Expansion (from *Rave* 7-shot build)
```text
Use HappyWan Prime at 480p, 4 takes. 7-shot sequence (~21 seconds total) using @char_rv1_hadi_v1, @loc_rv1_minefield_v1, @prop_rv1_rifle_v1, @prop_rv1_earpiece_v1, @char_rv1_runner_v1:
- Shot 1 (3s): Close-up on @char_rv1_hadi_v1 shot from her left, 50mm. Positioned on top of the truck roof with @prop_rv1_rifle_v1 and a cigarette in her mouth. She clicks the dial on her scope.
- Shot 2 (3s): Wide POV toward the mountains of @loc_rv1_minefield_v1, 85mm, with dust wall moving toward us. Fast zoom into the dust.
- Shot 3 (3s): Back to @char_rv1_hadi_v1, same left profile, 50mm. She pulls the cigarette from her mouth with her left hand, taps @prop_rv1_earpiece_v1 with the same two fingers, and says: "Here they come."
- Shot 4 (4s): Low ground angle positioned inside the dust, 24mm. One @char_rv1_runner_v1 sprints fast past camera to the right out of the dust, with more emerging behind it.
- Shot 5 (3s): Medium-wide, 35mm, slow-mo. One @char_rv1_runner_v1 leaps out of the dust straight toward camera.
- Shot 6 (3s): Close-up, 35mm. Dynamic quick orbit around @char_rv1_hadi_v1 as she locks aim and fires @prop_rv1_rifle_v1 with sharp pullback.
- Shot 7 (2s): Close-up, 50mm. Same @char_rv1_runner_v1 struck mid-air by the shot.
Natural desert wind, foley, and crisp gunshot only — NO background music.
```

---

## 2. Seedance 2.5 (4K Finishing & Log Pipeline)
- **Specs**: Up to **30 seconds** per clip; **480p draft = 90 cr / 30s**, **1080p = 480 cr / 30s**, upscales to **4K**.
- **Strengths**: 4K detail, `Log` color workflow for heavy DaVinci grading.
- **Watch-outs**:
  - Needs **Seed Audio 1.5 Video ID** to prevent generic flat voices.
  - Tends to hallucinate background music/white noise even when asked not to -> strip/replace on Track A1/A2 in post.
- **Request Format**:
  ```text
  Seedance 2.5, 480p draft, 1 shot, 10 seconds.
  @nisa_v1 at the @jukebox in the @bar.
  Close-up three-quarter, 50mm. She slides a record into the slot.
  She says: "It's an archive. A planet loses — its record ends up here." Quiet, unhurried.
  ```

---

## 3. Meta Muse Video 2 (Contextual Reasoning & On-Screen Text)
- **Strengths**: Exceptional contextual reasoning, physics/reaction comedy/drama, and **legible, non-garbled on-screen text/subtitles/labels**.
- **Prompt Rule (Opposite of Seedance/HappyWan!)**: Keep prompts **short and concise**. Do NOT write 6,000-char micro-instructions; describe the core story situation, character intent, and exact on-screen text if desired (or explicitly prompt *"no subtitles"* if you don't want burned-in captions).
