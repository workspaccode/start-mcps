#!/bin/bash
# ============================================================
#  Universal MCP Setup Script
#  Auto-configures MCP servers for OpenCode, Claude, Cursor, Gemini
# ============================================================

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

echo ""
echo -e "${BLUE}╔══════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║     Universal MCP Setup Script 🚀        ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════════╝${NC}"
echo ""

# Determine package runner
if command -v npx &> /dev/null; then
    PKG_RUNNER="npx"
elif command -v bunx &> /dev/null; then
    PKG_RUNNER="bunx"
else
    echo -e "${RED}✗ Neither npx nor bunx found. Install Node.js first.${NC}"
    exit 1
fi
echo -e "${GREEN}✓ Using: $PKG_RUNNER${NC}"

# Create directories
mkdir -p "$HOME/.config/opencode"
mkdir -p "$HOME/Library/Application Support/Claude"
mkdir -p "$HOME/.cursor"
mkdir -p "$HOME/.config/windsurf"
mkdir -p "$HOME/.gemini"

echo ""
echo -e "${YELLOW}━━━  🔧  CONFIGURING OPENCODE  ━━━━━━━━━━━━━━━━━━━━━━━${NC}"

# Generate OpenCode config
cat > "$HOME/.config/opencode/opencode.json" << EOF
{
  "\$schema": "https://opencode.ai/config.json",
  "mcp": {
    "github": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "@modelcontextprotocol/server-github"],
      "enabled": true
    },
    "filesystem": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "@modelcontextprotocol/server-filesystem"],
      "enabled": true
    },
    "brave-search": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "@brave/brave-search-mcp-server"],
      "enabled": true
    },
    "figma": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "figma-developer-mcp"],
      "enabled": true
    },
    "google-maps": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "@modelcontextprotocol/server-google-maps"],
      "enabled": true
    },
    "postgres": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "@modelcontextprotocol/server-postgres"],
      "enabled": true
    },
    "slack": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "@modelcontextprotocol/server-slack"],
      "enabled": true
    },
    "git": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "@modelcontextprotocol/server-git"],
      "enabled": true
    },
    "sqlite": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "@modelcontextprotocol/server-sqlite"],
      "enabled": true
    },
    "puppeteer": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "@modelcontextprotocol/server-puppeteer"],
      "enabled": true
    },
    "fetch": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "@modelcontextprotocol/server-fetch"],
      "enabled": true
    }
  }
}
EOF

echo -e "${GREEN}✓ OpenCode config created${NC}"

echo ""
echo -e "${YELLOW}━━━  🔧  CONFIGURING CLAUDE DESKTOP  ━━━━━━━━━━━━━━━━${NC}"

# Generate Claude Desktop config
cat > "$HOME/Library/Application Support/Claude/claude_desktop_config.json" << EOF
{
  "mcpServers": {
    "github": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-github"]
    },
    "filesystem": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-filesystem"]
    },
    "brave-search": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@brave/brave-search-mcp-server"]
    },
    "figma": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "figma-developer-mcp"]
    },
    "google-maps": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-google-maps"]
    },
    "postgres": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-postgres"]
    },
    "slack": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-slack"]
    },
    "git": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-git"]
    },
    "sqlite": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-sqlite"]
    },
    "puppeteer": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-puppeteer"]
    },
    "fetch": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-fetch"]
    }
  }
}
EOF

echo -e "${GREEN}✓ Claude Desktop config created${NC}"

echo ""
echo -e "${YELLOW}━━━  🔧  CONFIGURING CURSOR  ━━━━━━━━━━━━━━━━━━━━━━━${NC}"

# Generate Cursor config
cat > "$HOME/.cursor/mcp.json" << EOF
{
  "mcpServers": {
    "github": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-github"]
    },
    "filesystem": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-filesystem"]
    },
    "brave-search": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@brave/brave-search-mcp-server"]
    },
    "figma": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "figma-developer-mcp"]
    },
    "google-maps": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-google-maps"]
    },
    "postgres": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-postgres"]
    },
    "slack": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-slack"]
    },
    "git": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-git"]
    },
    "sqlite": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-sqlite"]
    },
    "puppeteer": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-puppeteer"]
    },
    "fetch": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-fetch"]
    }
  }
}
EOF

echo -e "${GREEN}✓ Cursor config created${NC}"

echo ""
echo -e "${YELLOW}━━━  🔧  CONFIGURING GEMINI CLI  ━━━━━━━━━━━━━━━━━━━${NC}"

# Generate Gemini CLI config
GEMINI_SETTINGS="$HOME/.gemini/settings.json"

# Check if settings file exists and has content
if [ -f "$GEMINI_SETTINGS" ] && [ -s "$GEMINI_SETTINGS" ] && [ "$(cat "$GEMINI_SETTINGS")" != "{}" ]; then
    # Backup existing
    cp "$GEMINI_SETTINGS" "$GEMINI_SETTINGS.backup"
    echo -e "${YELLOW}⚠ Backed up existing Gemini settings${NC}"
fi

cat > "$GEMINI_SETTINGS" << EOF
{
  "mcpServers": {
    "github": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-github"]
    },
    "filesystem": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-filesystem"]
    },
    "brave-search": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@brave/brave-search-mcp-server"]
    },
    "figma": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "figma-developer-mcp"]
    },
    "google-maps": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-google-maps"]
    },
    "postgres": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-postgres"]
    },
    "slack": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-slack"]
    },
    "git": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-git"]
    },
    "sqlite": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-sqlite"]
    },
    "puppeteer": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-puppeteer"]
    },
    "fetch": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "@modelcontextprotocol/server-fetch"]
    }
  }
}
EOF

echo -e "${GREEN}✓ Gemini CLI config created${NC}"

echo ""
echo -e "${GREEN}╔══════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║  ✅  MCP Setup Complete!                    ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════╝${NC}"
echo ""
echo -e "${BLUE}Configured 11 MCP servers:${NC}"
echo -e "  • ${GREEN}github${NC} - GitHub integration"
echo -e "  • ${GREEN}filesystem${NC} - File system access"
echo -e "  • ${GREEN}brave-search${NC} - Web search"
echo -e "  • ${GREEN}figma${NC} - Figma design access"
echo -e "  • ${GREEN}google-maps${NC} - Google Maps integration"
echo -e "  • ${GREEN}postgres${NC} - PostgreSQL database"
echo -e "  • ${GREEN}slack${NC} - Slack integration"
echo -e "  • ${GREEN}git${NC} - Git operations"
echo -e "  • ${GREEN}sqlite${NC} - SQLite database"
echo -e "  • ${GREEN}puppeteer${NC} - Browser automation"
echo -e "  • ${GREEN}fetch${NC} - HTTP requests"
echo ""
echo -e "${BLUE}Config locations:${NC}"
echo -e "  • OpenCode:      ${GREEN}~/.config/opencode/opencode.json${NC}"
echo -e "  • Claude:        ${GREEN}~/Library/Application Support/Claude/claude_desktop_config.json${NC}"
echo -e "  • Cursor:        ${GREEN}~/.cursor/mcp.json${NC}"
echo -e "  • Gemini:        ${GREEN}~/.gemini/settings.json${NC}"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo "  1. Restart your AI tools to load the new configs"
echo "  2. Some servers may require API keys (edit configs to add env vars)"
echo "  3. Disable servers you don't need by removing them from configs"
echo ""
