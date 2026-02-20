#!/bin/bash
# Technical Co-Founder Skill — Quick Installer
# Usage: bash install.sh [--global]

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GLOBAL=false

if [ "$1" = "--global" ]; then
    GLOBAL=true
fi

if [ "$GLOBAL" = true ]; then
    SKILL_DIR="$HOME/.claude/skills/technical-cofounder"
    CMD_DIR="$HOME/.claude/commands"
    echo "Installing globally to ~/.claude/"
else
    SKILL_DIR=".claude/skills/technical-cofounder"
    CMD_DIR=".claude/commands"
    echo "Installing to project: $(pwd)"
fi

# Install skill
mkdir -p "$SKILL_DIR"
cp "$SCRIPT_DIR/SKILL.md" "$SKILL_DIR/SKILL.md"
echo "✓ Skill installed → $SKILL_DIR/SKILL.md"

# Install commands
mkdir -p "$CMD_DIR"
for cmd in "$SCRIPT_DIR"/commands/*.md; do
    if [ -f "$cmd" ]; then
        cp "$cmd" "$CMD_DIR/$(basename "$cmd")"
        echo "✓ Command installed → $CMD_DIR/$(basename "$cmd")"
    fi
done

# Create STATUS.md if it doesn't exist (project-level only)
if [ "$GLOBAL" = false ] && [ ! -f "STATUS.md" ]; then
    cat > STATUS.md << 'EOF'
# Project Status

## Company Metrics
- **MRR**: $0
- **Customers**: 0
- **Pipeline**: 0 deals, $0 value
- **Churn**: 0%
- **NRR**: N/A

## Current Sprint: Sprint 1 (UPDATE DATE RANGE)
### Goals (max 3)
1. [ ] Ship MVP to production
2. [ ] Book 5 demo calls
3. [ ] Close 1 design partner

### Shipped This Sprint
- (nothing yet — let's change that)

### Blockers
- 🔴 None identified yet

## Architecture Decisions Log
| Date | Decision | Rationale | Revisit When |
|------|----------|-----------|--------------|

## Technical Debt Register
| Item | Severity | Revenue Impact | Fix When |
|------|----------|---------------|----------|
EOF
    echo "✓ STATUS.md created in project root"
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  Technical Co-Founder skill installed."
echo ""
echo "  Next steps:"
echo "  1. Add co-founder context to your CLAUDE.md"
echo "     (see INSTALL.md for template)"
echo "  2. Update STATUS.md with your actual metrics"
echo "  3. Start Claude Code and type /sprint"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
