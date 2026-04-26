#!/bin/bash

# Setup script for Everything Claude Code (ECC) Configuration
# This script installs ECC custom instructions and configuration on your machine

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
CONFIG_DIR="$( cd "$SCRIPT_DIR/.." && pwd )"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}╔════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║     Everything Claude Code (ECC) - Setup Script                ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Check if GitHub Copilot CLI is installed
if ! command -v gh &> /dev/null; then
    echo -e "${RED}✗ GitHub CLI (gh) not found. Please install it first:${NC}"
    echo "  https://cli.github.com/"
    exit 1
fi

if ! gh copilot --version &> /dev/null 2>&1; then
    echo -e "${YELLOW}⚠ GitHub Copilot CLI extension might not be installed${NC}"
    echo "  Run: gh extension install github/gh-copilot"
fi

echo -e "${GREEN}✓ GitHub CLI found${NC}"
echo ""

# Determine the Copilot config directory
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    COPILOT_CONFIG_DIR="$HOME/Library/Application Support/GitHub CLI"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    # Linux
    COPILOT_CONFIG_DIR="$HOME/.config/gh"
elif [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "cygwin" ]]; then
    # Windows
    COPILOT_CONFIG_DIR="$APPDATA/GitHub CLI"
else
    COPILOT_CONFIG_DIR="$HOME/.config/gh"
fi

echo -e "${BLUE}Configuration will be installed to:${NC}"
echo "  $COPILOT_CONFIG_DIR"
echo ""

# Create backup of existing configuration
if [ -d "$COPILOT_CONFIG_DIR" ]; then
    BACKUP_DIR="$COPILOT_CONFIG_DIR.backup.$(date +%s)"
    echo -e "${YELLOW}Creating backup of existing configuration...${NC}"
    cp -r "$COPILOT_CONFIG_DIR" "$BACKUP_DIR"
    echo -e "${GREEN}✓ Backup created: $BACKUP_DIR${NC}"
    echo ""
fi

# Create Copilot config directory if it doesn't exist
mkdir -p "$COPILOT_CONFIG_DIR"

# Copy configuration files
echo -e "${BLUE}Installing configuration files...${NC}"

# Copy custom instructions
echo "  Installing custom instructions..."
mkdir -p "$COPILOT_CONFIG_DIR/copilot"
cp "$CONFIG_DIR/copilot-config/custom-instructions.md" \
   "$COPILOT_CONFIG_DIR/copilot/custom-instructions.md"
echo -e "${GREEN}  ✓ Custom instructions${NC}"

# Copy agent configuration
echo "  Installing agent configuration..."
cp "$CONFIG_DIR/copilot-config/agents-config.json" \
   "$COPILOT_CONFIG_DIR/copilot/agents-config.json"
echo -e "${GREEN}  ✓ Agent configuration${NC}"

# Copy skills configuration
echo "  Installing skills configuration..."
cp "$CONFIG_DIR/copilot-config/skills-config.json" \
   "$COPILOT_CONFIG_DIR/copilot/skills-config.json"
echo -e "${GREEN}  ✓ Skills configuration${NC}"

echo ""
echo -e "${GREEN}╔════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║          ✓ Installation Complete!                              ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════════════════════════╝${NC}"
echo ""

echo -e "${BLUE}Next steps:${NC}"
echo "  1. Run: bash $SCRIPT_DIR/verify-setup.sh"
echo "  2. Start using: gh copilot explain 'your command'"
echo ""

echo -e "${BLUE}Documentation:${NC}"
echo "  • Usage Guide: $(cd "$CONFIG_DIR" && pwd)/docs/USAGE.md"
echo "  • Agent Reference: $(cd "$CONFIG_DIR" && pwd)/docs/AGENTS.md"
echo "  • Troubleshooting: $(cd "$CONFIG_DIR" && pwd)/docs/TROUBLESHOOTING.md"
echo ""

echo -e "${YELLOW}Configuration Installed Successfully! 🎉${NC}"
