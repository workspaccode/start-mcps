#!/bin/bash
# ============================================================
#  Master MCP Launcher
#  Runs all configured MCP servers for all tools
# ============================================================

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo ""
echo -e "${BLUE}╔══════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║     Master MCP Launcher 🚀                ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════════╝${NC}"
echo ""

# Source the Flutter MCP script if it exists
if [ -f "$(dirname "$0")/start-flutter-mcps.sh" ]; then
    echo -e "${YELLOW}━━━  📱  STARTING FLUTTER MCPs  ━━━━━━━━━━━━━━━${NC}"
    bash "$(dirname "$0")/start-flutter-mcps.sh"
fi

# Verify configs exist
echo ""
echo -e "${YELLOW}━━━  ✅  VERIFYING CONFIGS  ━━━━━━━━━━━━━━━━━━━${NC}"

configs=(
    "$HOME/.config/opencode/opencode.json:OpenCode"
    "$HOME/Library/Application Support/Claude/claude_desktop_config.json:Claude"
    "$HOME/.cursor/mcp.json:Cursor"
    "$HOME/.gemini/settings.json:Gemini"
)

for config in "${configs[@]}"; do
    path="${config%%:*}"
    name="${config##*:}"
    if [ -f "$path" ]; then
        echo -e "${GREEN}✓ $name config exists${NC}"
    else
        echo -e "${YELLOW}⚠ $name config not found${NC}"
    fi
done

echo ""
echo -e "${GREEN}╔══════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║  ✅  Setup Complete!                       ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════╝${NC}"
echo ""
echo -e "${BLUE}Next steps:${NC}"
echo "  1. Restart your AI tools (OpenCode, Claude, etc.)"
echo "  2. Or start them now - they'll read the configs on startup"
echo ""
echo -e "${BLUE}Useful commands:${NC}"
echo "  • View OpenCode config:  cat ~/.config/opencode/opencode.json"
echo "  • View Claude config:    cat ~/Library/Application\\ Support/Claude/claude_desktop_config.json"
echo "  • Edit configs:         code ~/.config/opencode/opencode.json"
echo ""
