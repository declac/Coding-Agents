#!/bin/bash
# Nexus SessionStart hook: Load project context at session start

echo "=== Nexus Manufacturing OS — Session Context ==="

# Current branch
BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
if [ -n "$BRANCH" ]; then
    echo "Branch: $BRANCH"
    echo ""
    echo "Recent commits:"
    git log --oneline -5 2>/dev/null | while read -r line; do
        echo "  $line"
    done
fi

# Current sprint
LATEST_SPRINT=$(ls -t production/sprints/sprint-*.md 2>/dev/null | head -1)
if [ -n "$LATEST_SPRINT" ]; then
    echo ""
    echo "Active sprint: $(basename "$LATEST_SPRINT" .md)"
fi

# Open bugs
BUG_COUNT=0
if [ -d "production/bugs" ]; then
    BUG_COUNT=$(find production/bugs -name "BUG-*.md" 2>/dev/null | wc -l | tr -d ' ')
fi
if [ "$BUG_COUNT" -gt 0 ]; then
    echo "Open bugs: $BUG_COUNT (in production/bugs/)"
fi

# Security checklist reminder
echo ""
echo "Security: All 20 items in docs/security-checklist.md are requirements."
echo "Run /security-audit on every new API route before marking complete."

# Active session state recovery
STATE_FILE="production/session-state/active.md"
if [ -f "$STATE_FILE" ]; then
    echo ""
    echo "=== ACTIVE SESSION STATE DETECTED ==="
    echo "Previous session state at: $STATE_FILE"
    echo "Read this file to recover context."
    echo ""
    head -20 "$STATE_FILE" 2>/dev/null
    TOTAL_LINES=$(wc -l < "$STATE_FILE" 2>/dev/null | tr -d ' ')
    if [ "$TOTAL_LINES" -gt 20 ]; then
        echo "  ... ($TOTAL_LINES total lines — read the full file)"
    fi
    echo "=== END STATE PREVIEW ==="
fi

echo "==========================================="
exit 0
