# Credit Economics & Model Routing Guide

## 1. Real Production Cost Benchmarks
- **Image exploration (`Soul 2` / `Soul Cinema`)**: `8 images = 1 credit` (`~0.125 credits/image`). A 100-image casting or wardrobe batch costs **~12.5 credits** and runs in `<30 seconds`.
- **Video Generation (30-second reference benchmark)**:

| Model | Max Clip Length | Max Resolution | 480p Draft (30s) | 1080p Final (30s) | Draft Savings | Best Use Case |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **HappyWan Prime** | **45s** | 1080p | **30 credits** | **120 credits** | **4.0x** | Multi-shot directing, acting/emotion, dynamic camera cuts, strong native voices |
| **Seedance 2.5** | **30s** | **4K** | **90 credits** | **480 credits** | **5.33x** | 4K finishing, `Log` color workflow (watch for unwanted background music/white noise) |
| **Meta Muse Video 2** | Varies | High | — | — | — | Contextual reasoning with **short prompts**; consistent on-screen text/subtitles/labels |

> **Proof Point from Workshop**: *Anthropy* won the **$200,000** grand prize in the Higgsfield Talent Contest spending only **$320 (~6,000 credits)** on a 7-minute film. High quality comes from asset discipline and directing — not brute-force 1080p retries.

---

## 2. Five Golden Rules to Never Waste Credits or Time

1. **Draft Every Video at 480p**: Iterate camera, timing, and acting in 480p. Only upscale or re-render **locked timeline clips** to 1080p/4K after editorial approval.
2. **Iterate in Images (`Soul 2`), Never in Video**: Generating 100 faces + 100 outfits in `Soul 2` costs ~25 credits total — less than a single 480p Seedance video take.
3. **Never Run 100-Option Batches on `Seedream 5.5`**: `Seedream 5.5` is pricier than `Soul 2`. Use `Seedream 5.5` for `1–4` high-precision character sheets or `20` gray-clay location layouts, not 100-image brainstorming.
4. **Two-Strike Previs Rule**: If a prompt fails to nail complex blocking or camera movement in **2 attempts**, stop generating video. Build a **Top-Down Clock Map**, **2-Second Contact Shot**, or **Three.js / Blender Gray-Box Previs** at zero video credit cost.
5. **Parallelize Wait Times**: Video takes take minutes to render. While waiting, run the next character's face/outfit batch, write the next scene's shot list, or review dailies on the timeline.

---

## 3. Model Selection Cheat Sheet & Higgsfield Arena

Because frontier video and image models evolve weekly, check **Higgsfield Arena** (`higgsfield.ai` leaderboard) before locking a long production run:
- Filter by generation mode: `Text-to-Video` vs `Reference-to-Video`.
- Filter by category: `Cinematic`, `Marketing / Commercial`, `Animation`.

### Current Baseline Stack
- **LLM Prompt & Orchestration**: Claude (Sonnet/Opus), `Fable 5.2`, or `Astra 6.3` (also accessible via Higgsfield **Supercomputer / Agentic** tab).
- **Base Cinema Stills / Casting / Outfits / Texture Swatches**: `Soul Cinema` / `Soul 2`.
- **Precision Image Edits / 4K Character Sheets / Gray-Clay + Swatches**: `Seedream 5.5` (`4K`).
- **Avoid for Realistic Film Stills**:
  - `GPT Image 2.6`: Over-sharpened edges, warm skin cast, hyper-crisp detail that halos/shimmers in video.
  - `Nano Banana` / `Nano Banana 3`: Flat light, waxy/rubbery skin with repeating pores, generic symmetrical face drift.
- **Voice Design & Redubbing**: `Seed Audio 1.5` (from scratch, never presets).
- **Narrative Multi-Shot Video**: `HappyWan Prime` (default) or `Seedance 2.5` (when 4K or Log pipeline is required) or `Meta Muse Video 2` (high contextual reasoning / legible on-screen text).
- **NSFW False Positives**: Credits are automatically refunded when an NSFW filter triggers; adjust phrasing or inspect the triggering asset before retrying.
