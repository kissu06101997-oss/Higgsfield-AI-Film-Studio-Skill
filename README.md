# Higgsfield AI Film Studio (`higgsfield-film-studio`)

Turn any AI agent into a **universal, end-to-end movie production studio** built on the complete production pipeline, credit-saving economics, quality-control systems, and multi-department workflows taught in Higgsfield AI's 6-hour filmmaking workshop.

Works across **Antigravity**, **Claude Code / Claude Desktop**, **Cursor**, **Codex**, **Gemini CLI**, and **any project workspace**.

---

## What This Repository Includes

| Layer | Contents | Purpose |
| :--- | :--- | :--- |
| **Plugin & MCP** | [`plugin.json`](./plugin.json), [`mcp_config.json`](./mcp_config.json) | Single-unit plugin manifest + Higgsfield MCP (`https://mcp.higgsfield.ai/mcp`) |
| **Studio Rules** | [`rules/AGENTS.md`](./rules/AGENTS.md) | Always-on production invariants (Asset-First, 480p Draft Gate, One-Pass Masked Edit, Slop Hierarchy) |
| **8 Studio Department Agents** | [`agents/`](./agents/) | Pre-built specialist subagents for every studio department |
| **6 Production Skills** | [`skills/`](./skills/) | Progressive-disclosure runbooks, prompt recipes, templates, Three.js previs viewer, and Python budget/scaffold scripts |

---

## Studio Department Roster (`agents/`)

1. **`showrunner-producer`** — Executive Producer & Studio Showrunner: scaffolds folders, tracks credit budget, enforces 480p draft gates, routes work across departments, checks Higgsfield Arena leaderboard.
2. **`screenwriter-script-supervisor`** — Screenwriter & Script Supervisor: converts Idea -> Logline -> Beats -> Screenplay -> Shot List (`Shot | Size and angle | What happens | Line | Seconds`), buckets clips (`<=30s` Seedance / `<=45s` HappyWan), and tracks state continuity (scars, outfits, weapons).
3. **`casting-costume-director`** — Casting, Wardrobe & Prop Director: batch casting (`Soul 2`), outfit exploration, **3-panel headless 4K Character Sheets** (`Seedream 5.5`), One-Pass Masked Edits, and recurring Prop Sheets (`>2` appearances).
4. **`voice-performance-director`** — Voice & Video ID Director: from-scratch voice design (`Seed Audio 1.5`), persona-based voice prompting, and **2-panel 1080p Character Video IDs** (`HappyWan Prime`, 10–15s).
5. **`production-designer-location-scout`** — Production Designer & Location Scout: enforces the 3 Location Rules (Motivated Light, Anchor, 3/4 Angle + Back View), Classic Photo or Gray Clay + Soul 2 Swatches 4K pipeline, and the mandatory **8s 2-shot video consistency test**.
6. **`cinematographer-previs-director`** — DP & 3D Previs Lead: 4 shot sizes, 4 angles, First-Line Rule, model-specific prompting (`Seedance 2.5`, `HappyWan Prime`, `Meta Muse Video 2`), Top-Down Clock Maps, 2s Contact Shots, and interactive **Three.js / Blender Gray-Box Previs**.
7. **`dailies-slop-qc-inspector`** — Dailies Reviewer & Slop QC: audits takes against the 3-tier Slop Hierarchy (`Integrity > Logic > Cinema`), 6 visual tells, model artifacts, and builds cross-take splice plans.
8. **`post-editor-sound-colorist`** — Editor, Sound Designer & Colorist: dead-space trimming, intercutting takes, optical-flow speed ramps, **3-Track Audio Mix** (`A1` clip audio, `A2` designed SFX, `A3` music `-4 dB`, `-1.5 dB` master peak), clip-level DaVinci LUTs, and final 1080p/4K upscaling.

*(In single-agent environments without subagent delegation, `film-studio-orchestrator` steps through each department role sequentially so every user gets the identical studio pipeline.)*

---

## Universal Installation

### 1. Antigravity Plugin (Global — All Projects)
**Windows (PowerShell):**
```powershell
git clone https://github.com/kissu06101997-oss/Higgsfield-AI-Film-Studio-Skill.git
cd Higgsfield-AI-Film-Studio-Skill
./install.ps1 -Target antigravity
```
**macOS / Linux:**
```bash
git clone https://github.com/kissu06101997-oss/Higgsfield-AI-Film-Studio-Skill.git
cd Higgsfield-AI-Film-Studio-Skill
chmod +x install.sh && ./install.sh antigravity
```

### 2. Any Specific Film Project Workspace (`.agents/`)
**Windows:**
```powershell
./install.ps1 -Target workspace -WorkspacePath "path/to/your-film-project"
```
**macOS / Linux:**
```bash
./install.sh workspace /path/to/your-film-project
```

### 3. `npx skills` / Claude Code / Claude Desktop / Codex / ChatGPT
- Install skills directly from GitHub:
  ```bash
  npx skills add kissu06101997-oss/Higgsfield-AI-Film-Studio-Skill
  ```
- Or install skills + agents into `~/.claude/` via `./install.ps1 -Target claude` (Windows) or `./install.sh claude` (macOS/Linux).
- **Connect Higgsfield MCP**: Open `https://higgsfield.ai/mcp` (or in Claude Web/Desktop go to `claude.ai/customize/connectors` -> Add custom connector -> Name `Higgsfield` -> URL `https://mcp.higgsfield.ai/mcp` -> Sign in).

---

## Quick Start Inside Any Film Project

1. Initialize local studio folders & registry:
   ```bash
   python skills/film-studio-orchestrator/scripts/init_studio_project.py ./my-film --name "My Film" --code "MF1"
   ```
2. Validate your Shot List durations & estimate draft vs final credits:
   ```bash
   python skills/film-studio-orchestrator/scripts/validate_shot_buckets.py ./my-film/Edit/shot_list.csv --model happywan --takes 4
   ```
3. Prompt your agent:
   > *"Act as the Film Studio. Turn this logline into a 30-second 3-shot scene: cast the character, build the location, run the 8s test, draft at 480p, run slop QC, and prep the edit."*

---

## Credit-Saving Economics At a Glance

| Stage | Cheap Exploration / Draft | Expensive Mistake Avoided | Savings |
| :--- | :--- | :--- | :--- |
| Casting & Outfits | `Soul 2` (~0.125 credits/img; 100 imgs = 12.5 cr) | Exploring looks in video or Seedream 4K | **10x–40x** |
| HappyWan Video Drafts | 480p @ **30 credits / 30s** | 1080p drafts @ **120 credits / 30s** | **4x** |
| Seedance 2.5 Drafts | 480p @ **90 credits / 30s** | 1080p drafts @ **480 credits / 30s** | **5.33x** |
| Complex Camera / Blocking | Three.js / Blender Gray-Box Previs (**0 video credits**) | 40+ prompt-lottery video retries | **Up to 40x** |
| Sheet / Location Fixes | One-Pass Masked Edit on Clean Original | 5-pass full-image degradation + redo | **Zero rework** |
