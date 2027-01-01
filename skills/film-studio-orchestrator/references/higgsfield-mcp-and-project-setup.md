# Higgsfield MCP, Supercomputer & Project Setup

## 1. Connecting Higgsfield MCP
Instead of manually copy-pasting prompts between your LLM and the browser UI, connect Higgsfield's Streamable HTTP MCP server so your agent can organize folders, upload/tag `@` elements, and batch-generate directly inside your project.

- **MCP Endpoint**: `https://mcp.higgsfield.ai/mcp`
- **Setup Guide**: `https://higgsfield.ai/mcp` (supports Claude, ChatGPT, Claude Code, Claude Duel, CLI, and Antigravity).
- **In Claude Web/Desktop**:
  1. Open `claude.ai/customize/connectors`
  2. Click **Add a custom connector**
  3. Name it `Higgsfield` and paste `https://mcp.higgsfield.ai/mcp`
  4. Click **Add -> Connect** and sign in with your Higgsfield account.
- **In Antigravity**: Included automatically in this plugin's `mcp_config.json` (`higgsfield-film-studio` -> `https://mcp.higgsfield.ai/mcp`).
- **No External LLM Subscription?** Use the **Agentic** tab in Higgsfield (`Supercomputer`), which provides unified access to frontier models (Claude, Gemini, OpenAI, Fable 5.2, Astra 6.3).

---

## 2. Cinema Studio Folder Structure
Mirror this structure inside your Higgsfield Cinema Studio project (and locally via `init_studio_project.py`):

```text
<Project Name>/
├── Characters/
│   ├── Faces/         # 20–100 Soul 2 close-up casting candidates
│   ├── Outfits/       # 20–100 Soul 2 wardrobe candidates
│   ├── Sheets/        # Approved 3-panel headless 4K Seedream 5.5 sheets
│   ├── Video_ID/      # Approved 2-panel 1080p HappyWan Video IDs
│   └── Voices/        # 4 Seed Audio 1.5 voice candidates per character
├── Locations/
│   ├── Clay/          # 20 untextured grey clay 4K layouts (Seedream 5.5)
│   ├── Swatches/      # 6–8 Soul 2 texture/material swatches per location
│   └── Final/         # Composited 4K locations + Back Views
├── Props/             # Isolated multi-angle prop sheets + prop Video IDs
├── Previs/            # Top-down clock maps, Three.js HTML, Blender renders
├── Scenes/
│   ├── Tests/         # Mandatory 8s 2-shot location tests & look tests
│   └── Renders/       # Scene 480p drafts (4 takes/row) & 1080p/4K finals
├── Audio/             # Music stems (A3), SFX beds (A2), voice redubs
└── Edit/              # Shot lists, splice matrices, LUTs (.cube), NLE timelines
```

## 3. Row-of-4 Viewing Discipline
Configure Cinema Studio grid view to **4 columns per row**. Instruct the agent to submit **4 takes per generation batch** (or 1–2 takes on lean budgets) so each row equals one complete take set for fast side-by-side comparison.
