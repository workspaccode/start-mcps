#!/bin/bash
# ============================================================
#  Fetch MCPs from mcpmarket.com and auto-configure
#  Advanced version with live scraping
# ============================================================

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

echo ""
echo -e "${BLUE}╔══════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║     MCP Market Live Fetcher 🌐          ║${NC}"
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
echo ""

# Create temp directory
TMP_DIR="/tmp/mcp-market"
mkdir -p "$TMP_DIR"

echo -e "${YELLOW}━━━  🌐  FETCHING MCP LIST FROM MARKETPLACE  ━━━━━━━━${NC}"

# Fetch the main page
curl -s "https://mcpmarket.com/server/" > "$TMP_DIR/page1.html"

# Extract server links
grep -oE '/server/[^"]+' "$TMP_DIR/page1.html" | sort -u > "$TMP_DIR/server_paths.txt"

echo -e "${GREEN}✓ Found $(wc -l < $TMP_DIR/server_paths.txt) servers${NC}"
echo ""

# Function to fetch server details
fetch_server_details() {
    local path="$1"
    local url="https://mcpmarket.com${path}"
    local tmp_file="$TMP_DIR/$(echo "$path" | md5).html"

    curl -s "$url" > "$tmp_file"

    # Try to find npm package
    local npm_pkg=$(grep -oE 'npmjs\.com/package/[^"<]+' "$tmp_file" | head -1 | cut -d'/' -f3)
    if [ -n "$npm_pkg" ]; then
        echo "$npm_pkg"
        return
    fi

    # Try npx pattern
    local npx_cmd=$(grep -oE 'npx [-@][^ "<]+' "$tmp_file" | head -1 | awk '{print $2}')
    if [ -n "$npx_cmd" ]; then
        echo "$npx_cmd"
        return
    fi

    echo ""
}

echo -e "${YELLOW}━━━  📦  EXTRACTING NPM PACKAGES  ━━━━━━━━━━━━━━━━━${NC}"

# Process servers (limit to first 30 to avoid long waits)
count=0
> "$TMP_DIR/mcp_mapping.txt"

while IFS= read -r path; do
    [ $count -ge 30 ] && break
    [ -z "$path" ] && continue

    count=$((count+1))
    name=$(basename "$path")
    echo -e "${BLUE}  [$count] Processing: $name${NC}"

    pkg=$(fetch_server_details "$path")
    if [ -n "$pkg" ]; then
        echo "$name|$pkg" >> "$TMP_DIR/mcp_mapping.txt"
        echo -e "${GREEN}    ✓ Found: $pkg${NC}"
    else
        echo -e "${YELLOW}    ⚠ No npm package found${NC}"
    fi

    sleep 0.5  # Be nice to the server
done < "$TMP_DIR/server_paths.txt"

echo ""
echo -e "${GREEN}✓ Processed $count servers${NC}"
echo ""

# Generate configs
echo -e "${YELLOW}━━━  🔧  GENERATING CONFIGS  ━━━━━━━━━━━━━━━━━━━━━${NC}"

# Create directories
mkdir -p "$HOME/.config/opencode"
mkdir -p "$HOME/Library/Application Support/Claude"
mkdir -p "$HOME/.cursor"
mkdir -p "$HOME/.gemini"

# OpenCode config
echo '{' > "$HOME/.config/opencode/opencode.json"
echo '  "$schema": "https://opencode.ai/config.json",' >> "$HOME/.config/opencode/opencode.json"
echo '  "mcp": {' >> "$HOME/.config/opencode/opencode.json"

first=true
while IFS='|' read -r name pkg; do
    [ -z "$name" ] && continue
    if [ "$first" = true ]; then
        first=false
    else
        echo ',' >> "$HOME/.config/opencode/opencode.json"
    fi
    cat >> "$HOME/.config/opencode/opencode.json" << EOF
    "$name": {
      "type": "local",
      "command": ["$PKG_RUNNER", "-y", "$pkg"],
      "enabled": false
    }EOF
done < "$TMP_DIR/mcp_mapping.txt"

echo '' >> "$HOME/.config/opencode/opencode.json"
echo '  }' >> "$HOME/.config/opencode/opencode.json"
echo '}' >> "$HOME/.config/opencode/opencode.json"

echo -e "${GREEN}✓ OpenCode config created${NC}"

# Claude Desktop config
echo '{' > "$HOME/Library/Application Support/Claude/claude_desktop_config.json"
echo '  "mcpServers": {' >> "$HOME/Library/Application Support/Claude/claude_desktop_config.json"

first=true
while IFS='|' read -r name pkg; do
    [ -z "$name" ] && continue
    if [ "$first" = true ]; then
        first=false
    else
        echo ',' >> "$HOME/Library/Application Support/Claude/claude_desktop_config.json"
    fi
    cat >> "$HOME/Library/Application Support/Claude/claude_desktop_config.json" << EOF
    "$name": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "$pkg"]
    }EOF
done < "$TMP_DIR/mcp_mapping.txt"

echo '' >> "$HOME/Library/Application Support/Claude/claude_desktop_config.json"
echo '  }' >> "$HOME/Library/Application Support/Claude/claude_desktop_config.json"
echo '}' >> "$HOME/Library/Application Support/Claude/claude_desktop_config.json"

echo -e "${GREEN}✓ Claude Desktop config created${NC}"

# Cursor config
echo '{' > "$HOME/.cursor/mcp.json"
echo '  "mcpServers": {' >> "$HOME/.cursor/mcp.json"

first=true
while IFS='|' read -r name pkg; do
    [ -z "$name" ] && continue
    if [ "$first" = true ]; then
        first=false
    else
        echo ',' >> "$HOME/.cursor/mcp.json"
    fi
    cat >> "$HOME/.cursor/mcp.json" << EOF
    "$name": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "$pkg"]
    }EOF
done < "$TMP_DIR/mcp_mapping.txt"

echo '' >> "$HOME/.cursor/mcp.json"
echo '  }' >> "$HOME/.cursor/mcp.json"
echo '}' >> "$HOME/.cursor/mcp.json"

echo -e "${GREEN}✓ Cursor config created${NC}"

# Gemini config
echo '{' > "$HOME/.gemini/settings.json"
echo '  "mcpServers": {' >> "$HOME/.gemini/settings.json"

first=true
while IFS='|' read -r name pkg; do
    [ -z "$name" ] && continue
    if [ "$first" = true ]; then
        first=false
    else
        echo ',' >> "$HOME/.gemini/settings.json"
    fi
    cat >> "$HOME/.gemini/settings.json" << EOF
    "$name": {
      "command": "$PKG_RUNNER",
      "args": ["-y", "$pkg"]
    }EOF
done < "$TMP_DIR/mcp_mapping.txt"

echo '' >> "$HOME/.gemini/settings.json"
echo '  }' >> "$HOME/.gemini/settings.json"
echo '}' >> "$HOME/.gemini/settings.json"

echo -e "${GREEN}✓ Gemini CLI config created${NC}"

echo ""
echo -e "${GREEN}╔══════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║  ✅  MCP Market Configs Generated!         ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════╝${NC}"
echo ""
echo -e "${BLUE}Stats:${NC}"
echo "  • Total servers processed: $(wc -l < $TMP_DIR/mcp_mapping.txt)"
echo "  • All servers disabled by default (set enabled:true to activate)"
echo ""
echo -e "${BLUE}Config locations:${NC}"
echo -e "  • OpenCode:  ${GREEN}~/.config/opencode/opencode.json${NC}"
echo -e "  • Claude:    ${GREEN}~/Library/Application Support/Claude/claude_desktop_config.json${NC}"
echo -e "  • Cursor:    ${GREEN}~/.cursor/mcp.json${NC}"
echo -e "  • Gemini:    ${GREEN}~/.gemini/settings.json${NC}"
echo ""
echo -e "${YELLOW}Note: Run 'setup-mcps.sh' for a quick setup with popular servers${NC}"
echo ""
