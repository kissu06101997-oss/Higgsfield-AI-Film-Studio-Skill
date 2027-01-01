<#
.SYNOPSIS
Universal installer for Higgsfield AI Film Studio (Antigravity, Claude, or any project workspace).
#>
param(
    [ValidateSet("antigravity", "claude", "workspace", "all")]
    [string]$Target = "antigravity",
    [string]$WorkspacePath = (Get-Location).Path
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path

function Copy-PluginBundle($Dest) {
    New-Item -ItemType Directory -Force -Path $Dest | Out-Null
    foreach ($item in @("plugin.json", "mcp_config.json", "README.md", "LICENSE")) {
        $src = Join-Path $RepoRoot $item
        if (Test-Path $src) { Copy-Item -Force $src (Join-Path $Dest $item) }
    }
    foreach ($dir in @("assets", "rules", "agents", "skills")) {
        $src = Join-Path $RepoRoot $dir
        if (Test-Path $src) { Copy-Item -Recurse -Force $src $Dest }
    }
}

if ($Target -in @("antigravity", "all")) {
    $AgyPluginDir = Join-Path $env:USERPROFILE ".gemini\config\plugins\higgsfield-film-studio"
    Copy-PluginBundle $AgyPluginDir
    Write-Host "[OK] Installed Antigravity plugin to: $AgyPluginDir"
}

if ($Target -in @("claude", "all")) {
    $ClaudeSkills = Join-Path $env:USERPROFILE ".claude\skills"
    $ClaudeAgents = Join-Path $env:USERPROFILE ".claude\agents"
    New-Item -ItemType Directory -Force -Path $ClaudeSkills, $ClaudeAgents | Out-Null
    Copy-Item -Recurse -Force (Join-Path $RepoRoot "skills\*") $ClaudeSkills
    Copy-Item -Recurse -Force (Join-Path $RepoRoot "agents\*") $ClaudeAgents
    Write-Host "[OK] Installed skills and agents to: $env:USERPROFILE\.claude\"
}

if ($Target -eq "workspace") {
    $AgentDir = Join-Path $WorkspacePath ".agents"
    New-Item -ItemType Directory -Force -Path (Join-Path $AgentDir "skills"), (Join-Path $AgentDir "agents"), (Join-Path $AgentDir "rules") | Out-Null
    Copy-Item -Recurse -Force (Join-Path $RepoRoot "skills\*") (Join-Path $AgentDir "skills")
    Copy-Item -Recurse -Force (Join-Path $RepoRoot "agents\*") (Join-Path $AgentDir "agents")
    Copy-Item -Force (Join-Path $RepoRoot "rules\AGENTS.md") (Join-Path $AgentDir "rules\higgsfield-film-studio.md")
    Write-Host "[OK] Installed skills, agents, and rules into workspace: $AgentDir"
}

Write-Host "Next: Connect Higgsfield MCP at https://mcp.higgsfield.ai/mcp (see README.md)."
