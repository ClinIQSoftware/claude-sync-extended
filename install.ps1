# Claude Sync Extended - Windows Installation Script
# Syncs commands, skills, plugins, settings, and more across computers

param(
    [string]$RepoUrl = ""
)

$ErrorActionPreference = "Stop"

Write-Host "========================================"
Write-Host "  Claude Sync Extended - Installer"
Write-Host "========================================"

# Check dependencies
Write-Host "Checking dependencies..."
try {
    python --version | Out-Null
    Write-Host "✓ Python OK"
} catch {
    Write-Host "❌ Python is required"
    exit 1
}

try {
    git --version | Out-Null
    Write-Host "✓ Git OK"
} catch {
    Write-Host "❌ Git is required"
    exit 1
}

# Set paths
$ClaudeDir = "$env:USERPROFILE\.claude"
$PluginDir = "$ClaudeDir\plugins\claude-sync"
$CommandsDir = "$ClaudeDir\commands"
$SkillsDir = "$ClaudeDir\skills"

# Create directories
Write-Host "Creating directories..."
New-Item -ItemType Directory -Force -Path $PluginDir | Out-Null
New-Item -ItemType Directory -Force -Path $CommandsDir | Out-Null
New-Item -ItemType Directory -Force -Path $SkillsDir | Out-Null

# Copy or download the sync script
Write-Host "Installing claude-sync-extended.py..."
$ScriptPath = Join-Path $PSScriptRoot "claude-sync-extended.py"
if (Test-Path $ScriptPath) {
    Copy-Item $ScriptPath -Destination $PluginDir -Force
} else {
    Invoke-WebRequest -Uri "https://raw.githubusercontent.com/YOUR_USERNAME/claude-sync-extended/main/claude-sync-extended.py" -OutFile "$PluginDir\claude-sync-extended.py"
}
Write-Host "✓ Sync script installed"

# Install slash commands
Write-Host "Installing slash commands..."

$SyncFull = @"
# Claude Sync Full

Perform bidirectional sync of all Claude Code data with the GitHub repository.

Run the following command:
``````bash
PYTHONIOENCODING=utf-8 python ~/.claude/plugins/claude-sync/claude-sync-extended.py sync --level full
``````
"@

$SyncPush = @"
# Claude Sync Push Full

Push all Claude Code data to the GitHub repository.

Run the following command:
``````bash
PYTHONIOENCODING=utf-8 python ~/.claude/plugins/claude-sync/claude-sync-extended.py push --level full
``````
"@

$SyncPull = @"
# Claude Sync Pull Full

Pull all Claude Code data from the GitHub repository.

Run the following command:
``````bash
PYTHONIOENCODING=utf-8 python ~/.claude/plugins/claude-sync/claude-sync-extended.py pull --level full
``````
"@

$SyncStatus = @"
# Claude Sync Status

Show current sync configuration and status.

Run the following command:
``````bash
PYTHONIOENCODING=utf-8 python ~/.claude/plugins/claude-sync/claude-sync-extended.py status
``````
"@

$SyncFull | Out-File -FilePath "$CommandsDir\sync-full.md" -Encoding utf8
$SyncPush | Out-File -FilePath "$CommandsDir\sync-push-full.md" -Encoding utf8
$SyncPull | Out-File -FilePath "$CommandsDir\sync-pull-full.md" -Encoding utf8
$SyncStatus | Out-File -FilePath "$CommandsDir\sync-status.md" -Encoding utf8

Write-Host "✓ Slash commands installed"

# Configure sync repository if provided
if ($RepoUrl -ne "") {
    Write-Host "Configuring sync repository..."
    python "$PluginDir\claude-sync-extended.py" setup --git-repo $RepoUrl --level full
    Write-Host "✓ Repository configured"
}

Write-Host ""
Write-Host "========================================"
Write-Host "  Installation Complete!"
Write-Host "========================================"
Write-Host ""
Write-Host "What's synced (essential):"
Write-Host "  - ~/.claude/settings.json"
Write-Host "  - ~/.claude/commands/"
Write-Host "  - ~/.claude/skills/"
Write-Host "  - ~/.claude/projects/"
Write-Host "  - ~/.claude/todos/"
Write-Host ""
Write-Host "What's synced (full):"
Write-Host "  - All essential items above"
Write-Host "  - ~/.claude/plugins/"
Write-Host ""
Write-Host "Next steps:"
if ($RepoUrl -eq "") {
    Write-Host "  1. Create a private GitHub repo for syncing"
    Write-Host "  2. Run: python ~/.claude/plugins/claude-sync/claude-sync-extended.py setup --git-repo YOUR_REPO_URL --level full"
    Write-Host "  3. Restart Claude Code"
    Write-Host "  4. Use /sync-full to sync"
} else {
    Write-Host "  1. Restart Claude Code"
    Write-Host "  2. Use /sync-full to sync"
}
Write-Host ""
