#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-antigravity}"
WORKSPACE_PATH="${2:-$(pwd)}"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

install_antigravity() {
  local dest="$HOME/.gemini/config/plugins/higgsfield-film-studio"
  mkdir -p "$dest"
  cp -f "$REPO_ROOT/plugin.json" "$REPO_ROOT/mcp_config.json" "$REPO_ROOT/README.md" "$REPO_ROOT/LICENSE" "$dest/"
  cp -rf "$REPO_ROOT/assets" "$REPO_ROOT/rules" "$REPO_ROOT/agents" "$REPO_ROOT/skills" "$dest/"
  echo "[OK] Installed Antigravity plugin to: $dest"
}

install_claude() {
  mkdir -p "$HOME/.claude/skills" "$HOME/.claude/agents"
  cp -rf "$REPO_ROOT/skills/"* "$HOME/.claude/skills/"
  cp -rf "$REPO_ROOT/agents/"* "$HOME/.claude/agents/"
  echo "[OK] Installed skills and agents to: $HOME/.claude/"
}

install_workspace() {
  local dest="$WORKSPACE_PATH/.agents"
  mkdir -p "$dest/skills" "$dest/agents" "$dest/rules"
  cp -rf "$REPO_ROOT/skills/"* "$dest/skills/"
  cp -rf "$REPO_ROOT/agents/"* "$dest/agents/"
  cp -f "$REPO_ROOT/rules/AGENTS.md" "$dest/rules/higgsfield-film-studio.md"
  echo "[OK] Installed skills, agents, and rules into workspace: $dest"
}

case "$TARGET" in
  antigravity|--antigravity) install_antigravity ;;
  claude|--claude) install_claude ;;
  workspace|--workspace) install_workspace ;;
  all|--all) install_antigravity; install_claude ;;
  *) echo "Usage: $0 [antigravity|claude|workspace|all] [workspace_path]"; exit 1 ;;
esac

echo "Next: Connect Higgsfield MCP at https://mcp.higgsfield.ai/mcp (see README.md)."
