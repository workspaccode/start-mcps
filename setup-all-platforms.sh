#!/bin/bash
# ============================================================
#  Universal MCP Setup for ALL AI Coding Tools
#  Supports: OpenCode, Claude, Cursor, Windsurf, Cline, 
#           Roo Code, Gemini, VS Code, Antigravity
# ============================================================

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

echo ""
echo -e "${BLUE}╔════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║     Universal MCP Setup - All Platforms 🚀    ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════╝${NC}"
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

# Create all necessary directories
echo ""
echo -e "${YELLOW}━━━  📁  CREATING CONFIG DIRECTORIES  ━━━━━━━━━━━${NC}"

mkdir -p "$HOME/.config/opencode"
mkdir -p "$HOME/Library/Application Support/Claude"
mkdir -p "$HOME/.cursor"
mkdir -p "$HOME/.codeium/windsurf"
mkdir -p "$HOME/Library/Application Support/Code/User/globalStorage/saoudrizwan.claude-dev/settings"
mkdir -p "$HOME/Library/Application Support/Code/User/globalStorage/rooveterinaryinc.roo-cline/settings"
mkdir -p "$HOME/.cline/data/settings"
mkdir -p "$HOME/.gemini"
mkdir -p "$HOME/.config/windsurf"
mkdir -p "$(pwd)/.vscode"
mkdir -p "$(pwd)/.roo"

echo -e "${GREEN}✓ Directories created${NC}"

# Define MCP servers
echo ""
echo -e "${YELLOW}━━━  🔧  CONFIGURING ALL PLATFORMS  ━━━━━━━━━━━━━${NC}"

# Base MCP configuration JSON
generate_mcp_json() {
    local format="$1"
    local enabled="$2"
    
    if [ "$format" = "opencode" ]; then
        cat << EOF
{
  "\$schema": "https://opencode.ai/config.json",
  "mcp": {
    "github": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "@modelcontextprotocol/server-github"],
      "enabled": $enabled
    },
    "filesystem": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "@modelcontextprotocol/server-filesystem"],
      "enabled": $enabled
    },
    "brave-search": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "@brave/brave-search-mcp-server"],
      "enabled": $enabled
    },
    "figma": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "figma-developer-mcp"],
      "enabled": $enabled
    },
    "google-maps": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "@modelcontextprotocol/server-google-maps"],
      "enabled": $enabled
    },
    "postgres": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "@modelcontextprotocol/server-postgres"],
      "enabled": $enabled
    },
    "slack": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "@modelcontextprotocol/server-slack"],
      "enabled": $enabled
    },
    "git": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "@modelcontextprotocol/server-git"],
      "enabled": $enabled
    },
    "sqlite": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "@modelcontextprotocol/server-sqlite"],
      "enabled": $enabled
    },
    "puppeteer": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "@modelcontextprotocol/server-puppeteer"],
      "enabled": $enabled
    },
    "fetch": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "@modelcontextprotocol/server-fetch"],
      "enabled": $enabled
    }
  }
}
EOF
    elif [ "$format" = "mcpServers" ]; then
        cat << EOF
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
    elif [ "$format" = "servers" ]; then
        cat << EOF
{
  "servers": {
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
    fi
}

# OpenCode
echo -e "${BLUE}  → OpenCode${NC}"
generate_mcp_json "opencode" "true" > "$HOME/.config/opencode/opencode.json"
echo -e "${GREEN}    ✓ ~/.config/opencode/opencode.json${NC}"

# Claude Desktop
echo -e "${BLUE}  → Claude Desktop${NC}"
generate_mcp_json "mcpServers" > "$HOME/Library/Application Support/Claude/claude_desktop_config.json"
echo -e "${GREEN}    ✓ ~/Library/Application Support/Claude/claude_desktop_config.json${NC}"

# Cursor
echo -e "${BLUE}  → Cursor${NC}"
generate_mcp_json "mcpServers" > "$HOME/.cursor/mcp.json"
echo -e "${GREEN}    ✓ ~/.cursor/mcp.json${NC}"

# Windsurf
echo -e "${BLUE}  → Windsurf${NC}"
generate_mcp_json "mcpServers" > "$HOME/.codeium/windsurf/mcp_config.json"
echo -e "${GREEN}    ✓ ~/.codeium/windsurf/mcp_config.json${NC}"

# Cline (VS Code extension)
echo -e "${BLUE}  → Cline (VS Code)${NC}"
generate_mcp_json "mcpServers" > "$HOME/Library/Application Support/Code/User/globalStorage/saoudrizwan.claude-dev/settings/cline_mcp_settings.json"
echo -e "${GREEN}    ✓ ~/Library/Application Support/Code/User/globalStorage/saoudrizwan.claude-dev/settings/cline_mcp_settings.json${NC}"

# Roo Code (formerly Roo-Cline)
echo -e "${BLUE}  → Roo Code${NC}"
generate_mcp_json "mcpServers" > "$HOME/Library/Application Support/Code/User/globalStorage/rooveterinaryinc.roo-cline/settings/mcp_settings.json"
# Also create project-level config
generate_mcp_json "mcpServers" > "$(pwd)/.roo/mcp.json"
echo -e "${GREEN}    ✓ ~/Library/Application Support/Code/User/globalStorage/rooveterinaryinc.roo-cline/settings/mcp_settings.json${NC}"
echo -e "${GREEN}    ✓ $(pwd)/.roo/mcp.json${NC}"

# Cline CLI
echo -e "${BLUE}  → Cline CLI${NC}"
generate_mcp_json "mcpServers" > "$HOME/.cline/data/settings/cline_mcp_settings.json"
echo -e "${GREEN}    ✓ ~/.cline/data/settings/cline_mcp_settings.json${NC}"

# Gemini CLI / Antigravity
echo -e "${BLUE}  → Gemini CLI / Antigravity${NC}"
generate_mcp_json "mcpServers" > "$HOME/.gemini/settings.json"
echo -e "${GREEN}    ✓ ~/.gemini/settings.json${NC}"

# VS Code (workspace)
echo -e "${BLUE}  → VS Code (workspace)${NC}"
generate_mcp_json "servers" > "$(pwd)/.vscode/mcp.json"
echo -e "${GREEN}    ✓ $(pwd)/.vscode/mcp.json${NC}"

echo ""
echo -e "${GREEN}╔════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║  ✅  All Platforms Configured!              ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${BLUE}Configured 11 MCP servers for:${NC}"
echo -e "  • ${GREEN}OpenCode${NC} - ~/.config/opencode/opencode.json"
echo -e "  • ${GREEN}Claude Desktop${NC} - ~/Library/Application Support/Claude/"
echo -e "  • ${GREEN}Cursor${NC} - ~/.cursor/mcp.json"
echo -e "  • ${GREEN}Windsurf${NC} - ~/.codeium/windsurf/mcp_config.json"
echo -e "  • ${GREEN}Cline${NC} - VS Code extension"
echo -e "  • ${GREEN}Roo Code${NC} - VS Code extension (project: .roo/mcp.json)"
echo -e "  • ${GREEN}Cline CLI${NC} - ~/.cline/data/settings/"
echo -e "  • ${GREEN}Gemini CLI${NC} / Antigravity - ~/.gemini/settings.json"
echo -e "  • ${GREEN}VS Code${NC} - .vscode/mcp.json (workspace)"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo "  1. Restart all your AI tools to load the new configs"
echo "  2. Add API keys if needed (edit config files)"
echo "  3. Servers will auto-start when needed via npx"
echo ""
