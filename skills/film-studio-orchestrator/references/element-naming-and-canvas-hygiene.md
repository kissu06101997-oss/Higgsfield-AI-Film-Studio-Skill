# Element Naming & Canvas Hygiene

## 1. Saving & Invoking `@` Elements
Once an asset passes QC, save it in Higgsfield as an **Element** (`Character`, `Location`, or `Prop`) so you never re-upload files or lose identity across scenes:
- **Invoke in any prompt with `@`**: e.g., `@char_rv1_hadi_v1`, `@loc_rv1_minefield_v1`, `@prop_rv1_rifle_v1`.
- **Single-Element vs Multi-Element Chats**: When opening a new LLM session for an existing film, import ONLY the elements needed for the current scene (to protect context window and prevent spoilers/confusion) and instruct the agent: *"Study all elements: X is lead, Y is location, Z is prop."*

## 2. Canonical Naming Convention
Use lowercase/snake_case with project prefix, type, name, state/view, and version:

| Asset Type | Pattern | Examples |
| :--- | :--- | :--- |
| **Character (base)** | `@char_<proj>_<name>_v<N>` | `@char_az2_leo_v7`, `@char_rv1_selena_v1` |
| **Character (state)** | `@char_<proj>_<name>_<state>_v<N>` | `@char_az2_leo_flamethrower_v1`, `@char_az2_leo_scar_v1`, `@char_rv1_selena_smart_v1` |
| **Location (main)** | `@loc_<proj>_<name>_v<N>` | `@loc_rv1_minefield_v1`, `@loc_rv1_desert_stage_v1` |
| **Location (reverse)** | `@loc_<proj>_<name>_back_v<N>` | `@loc_az2_bar_back_v1` |
| **Prop (>2 shots)** | `@prop_<proj>_<name>_v<N>` | `@prop_az2_jaxflamethrower_v1`, `@prop_rv1_earpiece_v1`, `@prop_rv1_rifle_v1` |

## 3. Canvas Organization (Feature / Series Scale)
For films with 10+ characters or multiple episodes (e.g., *Hell Grind*, *Arena Zero 2*, *Rave*), maintain **3 Canvas Boards**:
1. **Character Board**: All `@char_` sheets lined up chronologically by state (`_v1` initial -> `_injured` -> `_transformed` -> `_after_battle`).
2. **Location & Prop Board**: All `@loc_` front/back views paired with their anchors and `@prop_` sheets.
3. **Scene Asset Map**: Scene-by-scene cards listing exact `@char_`, `@loc_`, and `@prop_` element IDs permitted in that scene so every team member pulls identical versions.
