# 🚀 MCP Auto-Installer - ALL Platforms

Automatically configure MCP (Model Context Protocol) servers from [MCP Market](https://mcpmarket.com) for **ALL** major AI coding tools.

## ✅ Supported Platforms

| AI Tool | Config Location |
|---------|-----------------|
| **OpenCode** | `~/.config/opencode/opencode.json` |
| **Claude Desktop** | `~/Library/Application Support/Claude/claude_desktop_config.json` |
| **Cursor** | `~/.cursor/mcp.json` |
| **Windsurf** | `~/.codeium/windsurf/mcp_config.json` |
| **Cline (VS Code)** | `~/Library/Application Support/Code/User/globalStorage/saoudrizwan.claude-dev/settings/cline_mcp_settings.json` |
| **Roo Code (Roo-Cline)** | `~/Library/Application Support/Code/User/globalStorage/rooveterinaryinc.roo-cline/settings/mcp_settings.json` |
| **Cline CLI** | `~/.cline/data/settings/cline_mcp_settings.json` |
| **Gemini CLI / Antigravity** | `~/.gemini/settings.json` |
| **VS Code (workspace)** | `.vscode/mcp.json` |
| **Roo Code (project)** | `.roo/mcp.json` |

## 🚀 Quick Start

```bash
cd /Volumes/XBRYMO/me/start-mcps

# Option 1: Setup all platforms (recommended)
./setup-all-platforms.sh

# Option 2: Quick setup (11 popular MCPs)
./setup-mcps.sh

# Option 3: Live fetch from mcpmarket.com
./fetch-mcps-from-market.sh

# Master starter (verify & show status)
./start-mcps-all.sh
```

## 📦 Pre-configured MCP Servers

| MCP Server | Description | Requires API Key |
|-------------|-------------|-------------------|
| **github** | GitHub integration | Yes (GitHub token) |
| **filesystem** | File system access | No |
| **brave-search** | Web search | Yes (Brave API) |
| **figma** | Figma design access | Yes (Figma token) |
| **google-maps** | Google Maps API | Yes (Google API) |
| **postgres** | PostgreSQL database | Yes (DB credentials) |
| **slack** | Slack integration | Yes (Slack token) |
| **git** | Git operations | No |
| **sqlite** | SQLite database | No |
| **puppeteer** | Browser automation | No |
| **fetch** | HTTP requests | No |

## 🎯 What Each Script Does

### `setup-all-platforms.sh` (Recommended)
- ✅ Configures **ALL** platforms at once
- ✅ Uses 11 popular MCP servers
- ✅ Sets up OpenCode, Claude, Cursor, Windsurf, Cline, Roo Code, Gemini, VS Code
- ✅ Creates all necessary directories
- ✅ Enables MCPs by default

### `setup-mcps.sh`
- Quick setup for OpenCode, Claude, Cursor, Gemini
- 11 popular MCP servers
- Simpler version

### `fetch-mcps-from-market.sh`
- Live scrapes mcpmarket.com
- Gets 30+ MCP servers
- Disabled by default (enable as needed)

### `start-mcps-all.sh`
- Master launcher/checker
- Shows status of all MCPs
- Lists config locations
- Verifies installations

### `start-flutter-mcps.sh`
- Original Flutter-specific launcher
- Kept for backwards compatibility

## 🔧 Adding API Keys

### OpenCode (`~/.config/opencode/opencode.json`)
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

### Claude/Cursor/Windsurf (mcpServers format)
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

### Cline/Roo Code (with alwaysAllow)
```json
{
  "mcpServers": {
    "brave-search": {
      "command": "npx",
      "args": ["-y", "@brave/brave-search-mcp-server"],
      "env": {
        "BRAVE_API_KEY": "your-api-key-here"
      },
      "alwaysAllow": [],
      "disabled": false
    }
  }
}
```

## ⚡ Enable/Disable Servers

### OpenCode
Edit `~/.config/opencode/opencode.json`:
- Set `"enabled": true` to enable
- Set `"enabled": false` to disable

### All Others (Claude, Cursor, Windsurf, Cline, Roo)
Edit respective config files:
- Remove server entry to disable
- Or add `"disabled": true` (Cline/Roo format)

## 📋 After Setup

1. **Restart your AI tools** - They need to reload configs
2. **Test MCPs** - Try using a tool in chat
3. **Add API keys** - Edit config files as shown above
4. **Enable more servers** - Edit configs to add more MCPs

## 🛠️ Troubleshooting

| Issue | Solution |
|-------|----------|
| "npx not found" | Install Node.js from [nodejs.org](https://nodejs.org) |
| Config not loading | Restart the AI tool completely |
| MCP server fails | Check logs or run npx command manually |
| JSON errors | Validate config with a JSON linter |
| Tool not appearing | Check if `"disabled": true` is set |

## 📚 Resources

- [MCP Market](https://mcpmarket.com) - Browse MCP servers
- [OpenCode Docs](https://opencode.ai/docs/mcp-servers)
- [Claude Desktop Docs](https://docs.anthropic.com/en/docs/agents-and-tools/mcp)
- [Windsurf Docs](https://docs.windsurf.com/mcp)
- [Cline Docs](https://docs.cline.bot/mcp)
- [Roo Code Docs](https://docs.roocode.com/features/mcp)
- [Gemini CLI Docs](https://google-gemini.github.io/gemini-cli/docs/tools/mcp-server)

## 🎉 You're All Set!

All your AI coding tools now have access to 11 powerful MCP servers. Restart your tools and start coding with superpowers!

---

**Note:** MCP servers run on-demand via `npx -y`, so they don't stay running in the background. They start automatically when needed.
