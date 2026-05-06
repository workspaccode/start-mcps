# MCP Auto-Setup Scripts

Automatically configure MCP (Model Context Protocol) servers from [MCP Market](https://mcpmarket.com) for various AI coding tools.

## Quick Start

### Option 1: Quick Setup (Recommended)
Run the quick setup script to configure 11 popular MCP servers:

```bash
./setup-mcps.sh
```

This configures:
- GitHub, Filesystem, Brave Search, Figma, Google Maps
- PostgreSQL, Slack, Git, SQLite, Puppeteer, Fetch

### Option 2: Live Fetch from MCP Market
Scrapes mcpmarket.com for MCP servers and configures them:

```bash
./fetch-mcps-from-market.sh
```

Note: Servers are disabled by default. Edit configs to enable specific ones.

## Configured Tools

| Tool | Config Location |
|------|----------------|
| OpenCode | `~/.config/opencode/opencode.json` |
| Claude Desktop | `~/Library/Application Support/Claude/claude_desktop_config.json` |
| Cursor | `~/.cursor/mcp.json` |
| Gemini CLI | `~/.gemini/settings.json` |

## After Setup

1. **Restart your AI tools** to load the new configurations
2. **Add API keys** if needed (edit the config files to add `environment` or `env` variables)
3. **Enable/disable servers** by editing the config files

## Example: Enable a Server

**OpenCode** (`~/.config/opencode/opencode.json`):
```json
{
  "mcp": {
    "github": {
      "type": "local",
      "command": ["npx", "-y", "@modelcontextprotocol/server-github"],
      "enabled": true  // Change to true
    }
  }
}
```

**Claude/Cursor** (add env vars):
```json
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_TOKEN": "your-token-here"
      }
    }
  }
}
```

## Scripts

- `setup-mcps.sh` - Quick setup with popular MCPs
- `fetch-mcps-from-market.sh` - Live scrape from mcpmarket.com
- `start-flutter-mcps.sh` - Original Flutter-specific MCP launcher

## Requirements

- Node.js (for npx) or Bun (for bunx)
- curl (for fetching from mcpmarket.com)
- One or more supported AI tools installed

## Notes

- All configs use `npx -y` to run MCP servers on-demand
- Servers in `setup-mcps.sh` are enabled by default
- Servers in `fetch-mcps-from-market.sh` are disabled by default
- Edit config files to customize per your needs
