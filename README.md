# Claude Sync Extended

Sync your Claude Code data across multiple computers using GitHub. This extended version syncs **commands, skills, plugins, settings, and more**.

## What Gets Synced

### Essential (default)
- `~/.claude/settings.json` - Claude Code settings
- `~/.claude/commands/` - Slash commands
- `~/.claude/skills/` - Custom skills
- `~/.claude/projects/` - Project data
- `~/.claude/todos/` - Todo lists
- `CLAUDE.md` - Context files

### Full (with `--level full`)
- All essential items above
- `~/.claude/plugins/` - Custom plugins and MCP servers

## Installation

### Prerequisites
- Python 3
- Git
- A private GitHub repository for syncing

### Quick Install (Linux/macOS)

```bash
# Clone and install
git clone https://github.com/YOUR_USERNAME/claude-sync-extended.git
cd claude-sync-extended
chmod +x install.sh
./install.sh https://github.com/YOUR_USERNAME/your-sync-repo.git
```

### Quick Install (Windows)

```powershell
# Clone and install
git clone https://github.com/YOUR_USERNAME/claude-sync-extended.git
cd claude-sync-extended
.\install.ps1 -RepoUrl "https://github.com/YOUR_USERNAME/your-sync-repo.git"
```

### Manual Install

1. Copy `claude-sync-extended.py` to `~/.claude/plugins/claude-sync/`
2. Copy the command files from `commands/` to `~/.claude/commands/`
3. Configure your sync repo:
   ```bash
   python ~/.claude/plugins/claude-sync/claude-sync-extended.py setup --git-repo YOUR_REPO_URL --level full
   ```

## Usage

After installation, restart Claude Code and use these slash commands:

| Command | Description |
|---------|-------------|
| `/sync-full` | Bidirectional sync (push & pull) |
| `/sync-push-full` | Push your data to GitHub |
| `/sync-pull-full` | Pull data from GitHub |
| `/sync-status` | Check sync configuration |

## Setting Up a New Computer

1. Install Claude Code
2. Clone and run the installer with your sync repo URL
3. Restart Claude Code
4. Run `/sync-pull-full` to download your data

## Configuration

Config is stored at `~/.claude-sync/config.json`:

```json
{
  "sync_method": "git",
  "git_repo": "https://github.com/YOUR_USERNAME/your-sync-repo.git",
  "machine_id": "auto-generated",
  "sync_level": "full",
  "exclude_patterns": ["*.log", "*.tmp", "cache/*"]
}
```

## Differences from Original claude-sync

This extended version adds:
- `~/.claude/commands/` syncing
- `~/.claude/skills/` syncing
- `~/.claude/plugins/` syncing (with `--level full`)
- `~/.claude/settings.json` syncing

## License

MIT
