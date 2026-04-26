#!/bin/bash

# Verification script for ECC configuration
# Checks if setup completed successfully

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
echo -e "${BLUE}║     Everything Claude Code (ECC) - Verification Script         ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Determine the Copilot config directory
if [[ "$OSTYPE" == "darwin"* ]]; then
    COPILOT_CONFIG_DIR="$HOME/Library/Application Support/GitHub CLI"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    COPILOT_CONFIG_DIR="$HOME/.config/gh"
elif [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "cygwin" ]]; then
    COPILOT_CONFIG_DIR="$APPDATA/GitHub CLI"
else
    COPILOT_CONFIG_DIR="$HOME/.config/gh"
fi

TESTS_PASSED=0
TESTS_FAILED=0

# Test 1: Check if GitHub CLI is installed
echo -e "${BLUE}Test 1: Checking GitHub CLI...${NC}"
if command -v gh &> /dev/null; then
    echo -e "${GREEN}✓ GitHub CLI installed${NC}"
    ((TESTS_PASSED++))
else
    echo -e "${RED}✗ GitHub CLI not found${NC}"
    ((TESTS_FAILED++))
fi
echo ""

# Test 2: Check if custom instructions file exists
echo -e "${BLUE}Test 2: Checking custom instructions...${NC}"
if [ -f "$COPILOT_CONFIG_DIR/copilot/custom-instructions.md" ]; then
    echo -e "${GREEN}✓ Custom instructions installed${NC}"
    ((TESTS_PASSED++))
else
    echo -e "${RED}✗ Custom instructions not found${NC}"
    echo "  Expected: $COPILOT_CONFIG_DIR/copilot/custom-instructions.md"
    ((TESTS_FAILED++))
fi
echo ""

# Test 3: Check if agents configuration exists
echo -e "${BLUE}Test 3: Checking agents configuration...${NC}"
if [ -f "$COPILOT_CONFIG_DIR/copilot/agents-config.json" ]; then
    echo -e "${GREEN}✓ Agents configuration installed${NC}"
    ((TESTS_PASSED++))
else
    echo -e "${RED}✗ Agents configuration not found${NC}"
    ((TESTS_FAILED++))
fi
echo ""

# Test 4: Check if skills configuration exists
echo -e "${BLUE}Test 4: Checking skills configuration...${NC}"
if [ -f "$COPILOT_CONFIG_DIR/copilot/skills-config.json" ]; then
    echo -e "${GREEN}✓ Skills configuration installed${NC}"
    ((TESTS_PASSED++))
else
    echo -e "${RED}✗ Skills configuration not found${NC}"
    ((TESTS_FAILED++))
fi
echo ""

# Test 5: Try running a basic Copilot command
echo -e "${BLUE}Test 5: Testing Copilot CLI...${NC}"
if gh copilot --version &> /dev/null 2>&1; then
    echo -e "${GREEN}✓ Copilot CLI is functional${NC}"
    ((TESTS_PASSED++))
else
    echo -e "${YELLOW}⚠ Copilot CLI not responding (may not be installed)${NC}"
    echo "  Install with: gh extension install github/gh-copilot"
    ((TESTS_FAILED++))
fi
echo ""

# Print summary
echo -e "${BLUE}╔════════════════════════════════════════════════════════════════╗${NC}"
if [ $TESTS_FAILED -eq 0 ]; then
    echo -e "${GREEN}║          ✓ All Tests Passed!                                 ║${NC}"
    echo -e "${BLUE}╚════════════════════════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "${GREEN}Your ECC configuration is ready to use!${NC}"
    echo ""
    echo -e "${BLUE}Quick Start:${NC}"
    echo "  • Explain a command: gh copilot explain 'command'"
    echo "  • Suggest commands: gh copilot suggest 'what you want to do'"
    echo ""
    exit 0
else
    echo -e "${RED}║          ✗ Some Tests Failed                                  ║${NC}"
    echo -e "${BLUE}╚════════════════════════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "${YELLOW}Please run the setup script again:${NC}"
    echo "  bash $SCRIPT_DIR/setup.sh"
    echo ""
    exit 1
fi
