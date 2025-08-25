#!/bin/bash

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${GREEN}Installing Liggi's Claude Code Tools${NC}"
echo ""

CLAUDE_CONFIG=""
if [ -d "$HOME/.claude" ]; then
    CLAUDE_CONFIG="$HOME/.claude"
elif [ -d "$HOME/.config/claude-code" ]; then
    CLAUDE_CONFIG="$HOME/.config/claude-code"
else
    echo -e "${RED}Error: Could not find Claude Code configuration directory${NC}"
    echo "Expected to find either ~/.claude or ~/.config/claude-code"
    exit 1
fi

echo -e "${GREEN}Found Claude Code config at: ${CLAUDE_CONFIG}${NC}"

HOOKS_DIR="${CLAUDE_CONFIG}/hooks"
mkdir -p "$HOOKS_DIR"

echo "Installing comment analyzer hook..."
cp hooks/comment_analyzer.py "$HOOKS_DIR/"
chmod +x "$HOOKS_DIR/comment_analyzer.py"

echo ""
echo -e "${GREEN}✓ Installation complete!${NC}"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo "1. Add the following configuration to your Claude Code settings.json:"
echo "   (${CLAUDE_CONFIG}/settings.json)"
echo ""
cat config/comment-analyzer-config.json
echo ""
echo -e "${YELLOW}Note:${NC} The comment analyzer requires 'gpt5-mini' command to be available."
echo "Make sure you have this configured in your environment."