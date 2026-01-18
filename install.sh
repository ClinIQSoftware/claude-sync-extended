#!/bin/bash
# Claude Sync Extended - Installation Script
# Syncs commands, skills, plugins, settings, and more across computers

set -e

REPO_URL="${1:-}"
CLAUDE_DIR="$HOME/.claude"
PLUGIN_DIR="$CLAUDE_DIR/plugins/claude-sync"
COMMANDS_DIR="$CLAUDE_DIR/commands"

echo "========================================"
echo "  Claude Sync Extended - Installer"
echo "========================================"

# Check dependencies
echo "Checking dependencies..."
command -v python3 >/dev/null 2>&1 || { echo "❌ Python 3 is required"; exit 1; }
command -v git >/dev/null 2>&1 || { echo "❌ Git is required"; exit 1; }
echo "✓ Dependencies OK"

# Create directories
echo "Creating directories..."
mkdir -p "$PLUGIN_DIR"
mkdir -p "$COMMANDS_DIR"
mkdir -p "$CLAUDE_DIR/skills"

# Download the sync script
echo "Installing claude-sync-extended.py..."
if [ -f "claude-sync-extended.py" ]; then
    cp claude-sync-extended.py "$PLUGIN_DIR/"
else
    curl -sSL "https://raw.githubusercontent.com/YOUR_USERNAME/claude-sync-extended/main/claude-sync-extended.py" -o "$PLUGIN_DIR/claude-sync-extended.py"
fi
chmod +x "$PLUGIN_DIR/claude-sync-extended.py"
echo "✓ Sync script installed"

# Install slash commands
echo "Installing slash commands..."

cat > "$COMMANDS_DIR/sync-full.md" << 'EOF'
# Claude Sync Full

Perform bidirectional sync of all Claude Code data with the GitHub repository.

Run the following command:
```bash
PYTHONIOENCODING=utf-8 python3 ~/.claude/plugins/claude-sync/claude-sync-extended.py sync --level full
```
EOF

cat > "$COMMANDS_DIR/sync-push-full.md" << 'EOF'
# Claude Sync Push Full

Push all Claude Code data to the GitHub repository.

Run the following command:
```bash
PYTHONIOENCODING=utf-8 python3 ~/.claude/plugins/claude-sync/claude-sync-extended.py push --level full
```
EOF

cat > "$COMMANDS_DIR/sync-pull-full.md" << 'EOF'
# Claude Sync Pull Full

Pull all Claude Code data from the GitHub repository.

Run the following command:
```bash
PYTHONIOENCODING=utf-8 python3 ~/.claude/plugins/claude-sync/claude-sync-extended.py pull --level full
```
EOF

cat > "$COMMANDS_DIR/sync-status.md" << 'EOF'
# Claude Sync Status

Show current sync configuration and status.

Run the following command:
```bash
PYTHONIOENCODING=utf-8 python3 ~/.claude/plugins/claude-sync/claude-sync-extended.py status
```
EOF

echo "✓ Slash commands installed"

# Configure sync repository if provided
if [ -n "$REPO_URL" ]; then
    echo "Configuring sync repository..."
    python3 "$PLUGIN_DIR/claude-sync-extended.py" setup --git-repo "$REPO_URL" --level full
    echo "✓ Repository configured"
fi

echo ""
echo "========================================"
echo "  Installation Complete!"
echo "========================================"
echo ""
echo "What's synced (essential):"
echo "  • ~/.claude/settings.json"
echo "  • ~/.claude/commands/"
echo "  • ~/.claude/skills/"
echo "  • ~/.claude/projects/"
echo "  • ~/.claude/todos/"
echo ""
echo "What's synced (full - with --level full):"
echo "  • All essential items above"
echo "  • ~/.claude/plugins/"
echo ""
echo "Next steps:"
if [ -z "$REPO_URL" ]; then
    echo "  1. Create a private GitHub repo for syncing"
    echo "  2. Run: python3 ~/.claude/plugins/claude-sync/claude-sync-extended.py setup --git-repo YOUR_REPO_URL --level full"
    echo "  3. Restart Claude Code"
    echo "  4. Use /sync-full to sync"
else
    echo "  1. Restart Claude Code"
    echo "  2. Use /sync-full to sync"
fi
echo ""
