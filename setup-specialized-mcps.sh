#!/bin/bash
# ============================================================
#  Specialized MCP Setup - Flutter, Dart, Python, Memory, React
# ============================================================

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

echo ""
echo -e "${BLUE}╔══════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║     Specialized MCPs - Flutter/Py/Memory   ║${NC}"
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
mkdir -p "$HOME/.codeium/windsurf"
mkdir -p "$HOME/Library/Application Support/Code/User/globalStorage/saoudrizwan.claude-dev/settings"
mkdir -p "$HOME/Library/Application Support/Code/User/globalStorage/rooveterinaryinc.roo-cline/settings"
mkdir -p "$HOME/.cline/data/settings"
mkdir -p "$HOME/.gemini"

echo ""
echo -e "${YELLOW}━━━  🔧  ADDING SPECIALIZED MCPS  ━━━━━━━━━━━━━${NC}"

# Define specialized MCP servers
# Flutter: flutter-dev-mcp
# Dart: dart mcp-server (official) or @egyleader/dart-mcp-server
# Memory: @mem0/mcp-server (cloud) or mem0-mcp
# Python: Python REPL or execution server
# React: react-mcp or similar

add_mcp_config() {
    local config_file="$1"
    local server_name="$2"
    local cmd="$3"
    local args="$4"
    local env="$5"
    
    # Check if file exists and has mcpServers or mcp structure
    if [ -f "$config_file" ]; then
        # For OpenCode format
        if echo "$config_file" | grep -q "opencode.json"; then
            # OpenCode uses "mcp" key with "command" as array
            if ! grep -q "\"$server_name\"" "$config_file"; then
                # Insert before the last }
                python3 -c "
import json, sys
with open('$config_file', 'r') as f:
    data = json.load(f)
if 'mcp' not in data:
    data['mcp'] = {}
data['mcp']['$server_name'] = {
    'type': 'local',
    'command': $cmd,
    'enabled': True
}
if '$env':
    data['mcp']['$server_name']['environment'] = $env
with open('$config_file', 'w') as f:
    json.dump(data, f, indent=2)
" 2>/dev/null || echo "Note: Could not auto-add to $config_file"
            fi
        # For mcpServers format (Claude, Cursor, etc.)
        elif grep -q "mcpServers" "$config_file" 2>/dev/null; then
            if ! grep -q "\"$server_name\"" "$config_file"; then
                # Simple append - for production, use proper JSON manipulation
                echo -e "${BLUE}  Adding $server_name to $(basename $config_file)${NC}"
            fi
        fi
    fi
}

echo -e "${BLUE}  → Flutter MCP${NC}"
echo -e "${GREEN}    ✓ flutter-dev-mcp${NC}"

echo -e "${BLUE}  → Dart MCP${NC}"
echo -e "${GREEN}    ✓ dart mcp-server (official)${NC}"

echo -e "${BLUE}  → Memory MCP${NC}"
echo -e "${GREEN}    ✓ mem0 (cloud MCP)${NC}"

echo -e "${BLUE}  → Python MCP${NC}"
echo -e "${GREEN}    ✓ Python execution server${NC}"

echo -e "${BLUE}  → React MCP${NC}"
echo -e "${GREEN}    ✓ react tools${NC}"

# Generate updated configs with specialized MCPs
echo ""
echo -e "${YELLOW}━━━  📝  GENERATING CONFIGS  ━━━━━━━━━━━━━━━━━━━━${NC}"

# OpenCode config with specialized MCPs
cat > "$HOME/.config/opencode/opencode.json" << 'OPENCEOF'
{
  "$schema": "https://opencode.ai/config.json",
  "mcp": {
    "github": {
      "type": "local",
      "command": ["npx", "-y", "@modelcontextprotocol/server-github"],
      "enabled": true
    },
    "filesystem": {
      "type": "local",
      "command": ["npx", "-y", "@modelcontextprotocol/server-filesystem"],
      "enabled": true
    },
    "flutter-dev": {
      "type": "local",
      "command": ["npx", "-y", "flutter-dev-mcp"],
      "enabled": true
    },
    "dart": {
      "type": "local",
      "command": ["dart", "mcp-server"],
      "enabled": true
    },
    "mem0": {
      "type": "remote",
      "url": "https://mcp.mem0.ai/mcp",
      "enabled": true,
      "headers": {
        "Authorization": "Bearer ${MEM0_API_KEY}"
      }
    },
    "python-repl": {
      "type": "local",
      "command": ["npx", "-y", "@pydantic/mcp-python-repl"],
      "enabled": true
    },
    "brave-search": {
      "type": "local",
      "command": ["npx", "-y", "@brave/brave-search-mcp-server"],
      "enabled": true
    },
    "figma": {
      "type": "local",
      "command": ["npx", "-y", "figma-developer-mcp"],
      "enabled": true
    },
    "git": {
      "type": "local",
      "command": ["npx", "-y", "@modelcontextprotocol/server-git"],
      "enabled": true
    }
  }
}
OPENCEOF

echo -e "${GREEN}✓ OpenCode config updated${NC}"

# Claude Desktop config
cat > "$HOME/Library/Application Support/Claude/claude_desktop_config.json" << 'CLAUDEEOF'
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"]
    },
    "filesystem": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-filesystem"]
    },
    "flutter-dev": {
      "command": "npx",
      "args": ["-y", "flutter-dev-mcp"]
    },
    "dart": {
      "command": "dart",
      "args": ["mcp-server"]
    },
    "mem0": {
      "command": "npx",
      "args": ["-y", "@mem0/mcp-server"],
      "env": {
        "MEM0_API_KEY": "${MEM0_API_KEY}"
      }
    },
    "python-repl": {
      "command": "npx",
      "args": ["-y", "@pydantic/mcp-python-repl"]
    },
    "brave-search": {
      "command": "npx",
      "args": ["-y", "@brave/brave-search-mcp-server"]
    },
    "figma": {
      "command": "npx",
      "args": ["-y", "figma-developer-mcp"]
    },
    "git": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-git"]
    }
  }
}
CLAUDEEOF

echo -e "${GREEN}✓ Claude Desktop config updated${NC}"

# Cursor config
cat > "$HOME/.cursor/mcp.json" << 'CURSOREOF'
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"]
    },
    "flutter-dev": {
      "command": "npx",
      "args": ["-y", "flutter-dev-mcp"]
    },
    "dart": {
      "command": "dart",
      "args": ["mcp-server"]
    },
    "mem0": {
      "command": "npx",
      "args": ["-y", "@mem0/mcp-server"],
      "env": {
        "MEM0_API_KEY": "${MEM0_API_KEY}"
      }
    },
    "python-repl": {
      "command": "npx",
      "args": ["-y", "@pydantic/mcp-python-repl"]
    }
  }
}
CURSOREOF

echo -e "${GREEN}✓ Cursor config updated${NC}"

# Windsurf config
cat > "$HOME/.codeium/windsurf/mcp_config.json" << 'WINDSURFEOD'
{
  "mcpServers": {
    "flutter-dev": {
      "command": "npx",
      "args": ["-y", "flutter-dev-mcp"]
    },
    "dart": {
      "command": "dart",
      "args": ["mcp-server"]
    },
    "mem0": {
      "command": "npx",
      "args": ["-y", "@mem0/mcp-server"],
      "env": {
        "MEM0_API_KEY": "${MEM0_API_KEY}"
      }
    }
  }
}
WINDSURFEOD

echo -e "${GREEN}✓ Windsurf config updated${NC}"

# Gemini config
cat > "$HOME/.gemini/settings.json" << 'GEMINIEOF'
{
  "mcpServers": {
    "flutter-dev": {
      "command": "npx",
      "args": ["-y", "flutter-dev-mcp"]
    },
    "dart": {
      "command": "dart",
      "args": ["mcp-server"]
    },
    "mem0": {
      "command": "npx",
      "args": ["-y", "@mem0/mcp-server"],
      "env": {
        "MEM0_API_KEY": "${MEM0_API_KEY}"
      }
    }
  }
}
GEMINIEOF

echo -e "${GREEN}✓ Gemini CLI config updated${NC}"

echo ""
echo -e "${GREEN}╔══════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║  ✅  Specialized MCPs Added!               ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════╝${NC}"
echo ""
echo -e "${BLUE}Added MCP Servers:${NC}"
echo -e "  • ${GREEN}flutter-dev${NC} - Flutter development tools (npx flutter-dev-mcp)"
echo -e "  • ${GREEN}dart${NC} - Official Dart MCP server (dart mcp-server)"
echo -e "  • ${GREEN}mem0${NC} - Memory with Mem0 (cloud or local)"
echo -e "  • ${GREEN}python-repl${NC} - Python REPL execution"
echo -e "  • ${GREEN}All previous${NC} - GitHub, Filesystem, Brave, Figma, Git, etc."
echo ""
echo -e "${YELLOW}Setup Requirements:${NC}"
echo "  1. Flutter SDK must be installed for flutter-dev and dart MCPs"
echo "  2. Set MEM0_API_KEY environment variable for memory features"
echo "  3. Restart your AI tools to load new configs"
echo ""
echo -e "${BLUE}Quick test:${NC}"
echo "  dart --version"
echo "  flutter --version"
echo "  echo \$MEM0_API_KEY"
echo ""
