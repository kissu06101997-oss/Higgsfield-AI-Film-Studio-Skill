# DaVinci Resolve, Sound Mix & Speed-Ramp Reference

## 1. Example Beat-Synced Speed Ramp Blueprint (from *Rave* Edit)
| Segment | Speed | Retime Mode | Musical Sync Cue |
| :--- | :--- | :--- | :--- |
| Empty sky flyover | `3.0x` | Optical Flow | Intro build |
| Approach over desert | `1.6x` | Optical Flow | Pre-drop momentum |
| Hero vehicle wheelie pass | `0.3x` -> ramp `1.0x` | Optical Flow | Accent beat |
| Dust wall & smoke exhale | `0.8x` / `0.5x` | Optical Flow | Tension hold |
| Monster leap / lunge | `0.35x` | Optical Flow | **Lands on music drop** |
| Sniper aim & gunshot + blood burst | `0.36x` -> `1.0x` -> `0.3x` | Optical Flow | **Gunshot lands on music big hit** |

---

## 2. 3-Track Audio Levels & Engineering Spec
| Track | Role | Processing / Gain |
| :--- | :--- | :--- |
| **A1** | Clip Audio (Dialogue + Native Foley) | Retimed with picture (slow-motion drops pitch); mute/replace if Seedance added unwanted background music |
| **A2** | Designed SFX (Ambience, Risers, Sub-Booms, Layered Impacts) | Build continuous stereo bed + transient hits aligned to visual frames; ride track fader cleanly against A1/A3 |
| **A3** | Music Stem | Pull `0 dB` mastered tracks down **`-4.0 dB`**; add clean fade-out on tail |
| **Master** | Final Mix Bus | Peak ceiling **`-1.5 dB`** |

---

## 3. DaVinci Resolve Automation Gotchas
- **Timeline Nodes Limitation**: Resolve's Python/agentic scripting API cannot create timeline-level color nodes. Apply the project `.cube` LUT **per clip** across all timeline clips instead, and confirm the LUT is registered in Resolve's LUT browser.
- **Single-File A2 Stems vs Discrete Clips**: If an automated SFX pass renders `A2` as a single bounced stem file, individual sound events cannot be nudged in Resolve without re-rendering — keep discrete SFX events on sub-tracks when manual timing tweaks are expected, or ride track level for fast previews.
- **15s Voice Reference Redubbing**: When swapping a character's voice in post, pass the rendered scene clip + a clean `15s` voice sample to `Seed Audio 1.5` (or the video model) to preserve lip-sync while replacing timbre.
