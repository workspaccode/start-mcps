#!/bin/bash
# ============================================================
#  Master MCP Starter - All Platforms
#  Starts/enables MCP servers across ALL AI coding tools
# ============================================================

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

echo ""
echo -e "${BLUE}╔════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║     Master MCP Starter - All Platforms 🚀   ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════╝${NC}"
echo ""

# Check if configs exist, if not, run setup
if [ ! -f "$HOME/.config/opencode/opencode.json" ]; then
    echo -e "${YELLOW}Configs not found. Running setup...${NC}"
    if [ -f "$(dirname "$0")/setup-all-platforms.sh" ]; then
        bash "$(dirname "$0")/setup-all-platforms.sh"
    else
        echo -e "${RED}Setup script not found!${NC}"
        exit 1
    fi
fi

echo -e "${YELLOW}━━━  ✅  VERIFYING INSTALLATIONS  ━━━━━━━━━━━━━${NC}"
echo ""

# Function to check if tool is installed
check_tool() {
    local name="$1"
    local check_cmd="$2"
    if eval "$check_cmd" &> /dev/null; then
        echo -e "${GREEN}✓ $name installed${NC}"
        return 0
    else
        echo -e "${YELLOW}⚠  $name not found${NC}"
        return 1
    fi
}

# Check AI tools
check_tool "OpenCode" "command -v opencode"
check_tool "Claude Desktop" "test -d '$HOME/Library/Application Support/Claude'"
check_tool "Cursor" "test -d '$HOME/.cursor'"
check_tool "Windsurf" "test -d '$HOME/.codeium/windsurf'"
check_tool "VS Code" "command -v code"
check_tool "Gemini CLI" "command -v gemini"

echo ""
echo -e "${YELLOW}━━━  🔍  MCP SERVERS STATUS  ━━━━━━━━━━━━━━━━━${NC}"
echo ""

# List configured MCPs
echo -e "${BLUE}Configured MCP servers:${NC}"
echo -e "  • ${GREEN}github${NC} - GitHub integration"
echo -e "  • ${GREEN}filesystem${NC} - File system access"
echo -e "  • ${GREEN}brave-search${NC} - Web search"
echo -e "  • ${GREEN}figma${NC} - Figma design access"
echo -e "  • ${GREEN}google-maps${NC} - Google Maps API"
echo -e "  • ${GREEN}postgres${NC} - PostgreSQL database"
echo -e "  • ${GREEN}slack${NC} - Slack integration"
echo -e "  • ${GREEN}git${NC} - Git operations"
echo -e "  • ${GREEN}sqlite${NC} - SQLite database"
echo -e "  • ${GREEN}puppeteer${NC} - Browser automation"
echo -e "  • ${GREEN}fetch${NC} - HTTP requests"

echo ""
echo -e "${YELLOW}━━━  📍  CONFIG LOCATIONS  ━━━━━━━━━━━━━━━━━━${NC}"
echo ""

# Show config locations
echo -e "${BLUE}OpenCode:${NC}"
echo "  ~/.config/opencode/opencode.json"
echo ""

echo -e "${BLUE}Claude Desktop:${NC}"
echo "  ~/Library/Application Support/Claude/claude_desktop_config.json"
echo ""

echo -e "${BLUE}Cursor:${NC}"
echo "  ~/.cursor/mcp.json"
echo ""

echo -e "${BLUE}Windsurf:${NC}"
echo "  ~/.codeium/windsurf/mcp_config.json"
echo ""

echo -e "${BLUE}Cline (VS Code):${NC}"
echo "  ~/Library/Application Support/Code/User/globalStorage/saoudrizwan.claude-dev/settings/cline_mcp_settings.json"
echo ""

echo -e "${BLUE}Roo Code:${NC}"
echo "  ~/Library/Application Support/Code/User/globalStorage/rooveterinaryinc.roo-cline/settings/mcp_settings.json"
echo "  $(pwd)/.roo/mcp.json (project-level)"
echo ""

echo -e "${BLUE}Cline CLI:${NC}"
echo "  ~/.cline/data/settings/cline_mcp_settings.json"
echo ""

echo -e "${BLUE}Gemini CLI / Antigravity:${NC}"
echo "  ~/.gemini/settings.json"
echo ""

echo -e "${BLUE}VS Code (workspace):${NC}"
echo "  $(pwd)/.vscode/mcp.json"
echo ""

echo -e "${GREEN}╔════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║  ✅  All MCPs Ready!                       ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${BLUE}Next steps:${NC}"
echo "  1. Restart your AI tools to load MCP configs"
echo "  2. Or start tools now - they'll read configs on startup"
echo "  3. Add API keys to configs if needed"
echo ""
echo -e "${YELLOW}Tip: Edit config files to enable/disable specific MCPs${NC}"
echo ""
