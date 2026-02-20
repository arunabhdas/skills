#!/bin/bash
# Technical Co-Founder Skill — Uninstaller
# Usage: bash uninstall.sh [--global] [--keep-status]

set -e

GLOBAL=false
KEEP_STATUS=false

for arg in "$@"; do
    case $arg in
        --global) GLOBAL=true ;;
        --keep-status) KEEP_STATUS=true ;;
    esac
done

if [ "$GLOBAL" = true ]; then
    SKILL_DIR="$HOME/.claude/skills/technical-cofounder"
    CMD_DIR="$HOME/.claude/commands"
    echo "Uninstalling globally from ~/.claude/"
else
    SKILL_DIR=".claude/skills/technical-cofounder"
    CMD_DIR=".claude/commands"
    echo "Uninstalling from project: $(pwd)"
fi

# Remove skill
if [ -d "$SKILL_DIR" ]; then
    rm -rf "$SKILL_DIR"
    echo "✓ Skill removed → $SKILL_DIR"
else
    echo "– Skill not found at $SKILL_DIR (skipping)"
fi

# Remove commands (only the ones installed by this skill)
COMMANDS=("sprint.md" "ship.md" "revenue.md" "focus.md" "retro.md" "architecture.md" "devil.md")
for cmd in "${COMMANDS[@]}"; do
    if [ -f "$CMD_DIR/$cmd" ]; then
        rm "$CMD_DIR/$cmd"
        echo "✓ Command removed → $CMD_DIR/$cmd"
    else
        echo "– Command not found: $CMD_DIR/$cmd (skipping)"
    fi
done

# Clean up empty directories
if [ -d "$CMD_DIR" ] && [ -z "$(ls -A "$CMD_DIR")" ]; then
    rmdir "$CMD_DIR"
    echo "✓ Removed empty commands directory"
fi

if [ "$GLOBAL" = true ]; then
    SKILLS_PARENT="$HOME/.claude/skills"
else
    SKILLS_PARENT=".claude/skills"
fi

if [ -d "$SKILLS_PARENT" ] && [ -z "$(ls -A "$SKILLS_PARENT")" ]; then
    rmdir "$SKILLS_PARENT"
    echo "✓ Removed empty skills directory"
fi

# Remove STATUS.md (project-level only, unless --keep-status)
if [ "$GLOBAL" = false ] && [ "$KEEP_STATUS" = false ] && [ -f "STATUS.md" ]; then
    rm "STATUS.md"
    echo "✓ STATUS.md removed"
elif [ "$GLOBAL" = false ] && [ "$KEEP_STATUS" = true ] && [ -f "STATUS.md" ]; then
    echo "– STATUS.md kept (--keep-status flag)"
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  Technical Co-Founder skill uninstalled."
echo ""
echo "  Note: Your CLAUDE.md was not modified."
echo "  Remove the co-founder sections manually"
echo "  if you no longer want them."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
