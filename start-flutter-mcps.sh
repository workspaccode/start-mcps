#!/bin/bash
# ============================================================
#  Flutter Developer MCP Launcher
#  Starts all MCP servers for Flutter development
# ============================================================

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

echo ""
echo -e "${BLUE}╔══════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║     Flutter MCP Launcher  🚀             ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════════╝${NC}"
echo ""

if command -v npx &> /dev/null; then
    PKG_RUNNER="npx"
elif command -v bunx &> /dev/null; then
    PKG_RUNNER="bunx"
else
    echo -e "${RED}✗ Neither npx nor bunx found. Install Node.js first.${NC}"
    exit 1
fi
echo -e "${GREEN}✓ Using: $PKG_RUNNER${NC}"

start_mcp() {
    local NAME="$1"
    local CMD="$2"
    local LOG="$HOME/.mcp-logs/${NAME}.log"
    mkdir -p "$HOME/.mcp-logs"
    if pgrep -f "$NAME" > /dev/null 2>&1; then
        echo -e "${YELLOW}⚠  $NAME already running${NC}"
        return
    fi
    echo -e "${BLUE}▶  Starting $NAME ...${NC}"
    eval "$CMD" >> "$LOG" 2>&1 &
    local PID=$!
    sleep 1
    if kill -0 "$PID" 2>/dev/null; then
        echo -e "${GREEN}✓  $NAME started (PID $PID)${NC}"
    else
        echo -e "${RED}✗  $NAME failed — check $LOG${NC}"
    fi
}

echo ""
echo -e "${YELLOW}━━━  🧑‍💻  PHASE 1: CODE QUALITY  ━━━━━━━━━━━━${NC}"
start_mcp "dart-flutter-mcp"      "dart pub global run flutter_mcp"
start_mcp "flutter-tools-mcp"     "$PKG_RUNNER @modelcontextprotocol/flutter-tools"
start_mcp "flutter-pubdev-mcp"    "$PKG_RUNNER flutter-mcp"

echo ""
echo -e "${YELLOW}━━━  🎨  PHASE 2: DESIGN  ━━━━━━━━━━━━━━━━━━━${NC}"
start_mcp "figma-mcp"             "$PKG_RUNNER figma-mcp"

echo ""
echo -e "${YELLOW}━━━  🔧  PHASE 3: DEBUG & MAINTENANCE  ━━━━━━${NC}"
start_mcp "flutter-inspector-mcp" "$PKG_RUNNER @modelcontextprotocol/flutter-inspector"
start_mcp "firebase-mcp"          "$PKG_RUNNER @modelcontextprotocol/firebase"
start_mcp "sentry-mcp"            "$PKG_RUNNER @sentry/mcp-server"

echo ""
echo -e "${YELLOW}━━━  🚀  PHASE 4: SAAS / SCALE  ━━━━━━━━━━━━━${NC}"
start_mcp "revenuecat-mcp"        "$PKG_RUNNER @revenuecat/mcp"

echo ""
echo -e "${GREEN}╔══════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║  ✅  All MCP servers launched!           ║${NC}"
echo -e "${GREEN}║  📁 Logs: ~/.mcp-logs/                   ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════╝${NC}"
echo ""
echo -e "${BLUE}To stop all servers:${NC}"
echo "  pkill -f 'flutter_mcp|flutter-tools|flutter-mcp|figma-mcp|flutter-inspector|firebase-mcp|sentry|revenuecat'"
echo ""
