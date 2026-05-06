# 🚀 MCP Auto-Installer for AI Tools

This toolkit automatically configures MCP (Model Context Protocol) servers from [MCP Market](https://mcpmarket.com) for all major AI coding assistants.

## ✅ What's Included

| Script | Description |
|--------|-------------|
| `setup-mcps.sh` | Quick setup with 11 popular MCP servers (recommended) |
| `fetch-mcps-from-market.sh` | Live scrape from mcpmarket.com (30+ servers) |
| `start-all-mcps.sh` | Master launcher for all MCPs |
| `start-flutter-mcps.sh` | Original Flutter-specific launcher |

## 🎯 Supported AI Tools

- **OpenCode** - `~/.config/opencode/opencode.json`
- **Claude Desktop** - `~/Library/Application Support/Claude/claude_desktop_config.json`
- **Cursor** - `~/.cursor/mcp.json`
- **Gemini CLI** - `~/.gemini/settings.json`

## 🚀 Quick Start

```bash
# Quick setup (recommended)
./setup-mcps.sh

# Or fetch live from marketplace
./fetch-mcps-from-market.sh

# Launch everything
./start-all-mcps.sh
```

## 📦 Pre-configured MCP Servers

| MCP Server | Description |
|------------|-------------|
| github | GitHub integration |
| filesystem | File system access |
| brave-search | Web search |
| figma | Figma design access |
| google-maps | Google Maps API |
| postgres | PostgreSQL database |
| slack | Slack integration |
| git | Git operations |
| sqlite | SQLite database |
| puppeteer | Browser automation |
| fetch | HTTP requests |

## ⚙️ Enable/Disable Servers

### OpenCode
Edit `~/.config/opencode/opencode.json`:
```json
{
  "mcp": {
    "github": {
      "type": "local",
      "command": ["npx", "-y", "@modelcontextprotocol/server-github"],
      "enabled": true  // Change to false to disable
    }
  }
}
```

### Claude/Cursor
Edit the respective config files and remove or comment out servers you don't need.

## 🔑 Adding API Keys

Some MCP servers require API keys. Add them to the config:

**OpenCode** (`environment` field):
```json
{
  "mcp": {
    "brave-search": {
      "type": "local",
      "command": ["npx", "-y", "@brave/brave-search-mcp-server"],
      "enabled": true,
      "environment": {
        "BRAVE_API_KEY": "your-api-key-here"
      }
    }
  }
}
```

**Claude/Cursor** (`env` field):
```json
{
  "mcpServers": {
    "brave-search": {
      "command": "npx",
      "args": ["-y", "@brave/brave-search-mcp-server"],
      "env": {
        "BRAVE_API_KEY": "your-api-key-here"
      }
    }
  }
}
```

## 📋 Requirements

- **Node.js** (for `npx`) or **Bun** (for `bunx`)
- **curl** (for fetching from mcpmarket.com)
- One or more supported AI tools installed

## 🛠️ Troubleshooting

1. **"npx not found"** - Install Node.js from [nodejs.org](https://nodejs.org)
2. **Config not loading** - Restart your AI tool after setup
3. **MCP server fails to start** - Check logs or try running the npx command manually
4. **JSON errors** - Validate your config files with a JSON linter

## 📖 Resources

- [MCP Market](https://mcpmarket.com) - Browse available MCP servers
- [OpenCode Docs](https://opencode.ai/docs/mcp-servers)
- [Claude Desktop Docs](https://docs.anthropic.com/en/docs/agents-and-tools/mcp)
- [Gemini CLI Docs](https://google-gemini.github.io/gemini-cli/docs/tools/mcp-server)

## 🎉 After Setup

1. Restart your AI tools (OpenCode, Claude Desktop, etc.)
2. The MCP servers will auto-start when needed
3. Start using enhanced AI capabilities!

---

**Note:** All MCP servers run on-demand via `npx -y`, so they don't stay running in the background.
