#!/bin/bash
# Nexus PreToolUse hook: Guard against dangerous Bash commands

# Read the command being run (passed via stdin for PreToolUse)
INPUT=$(cat)
COMMAND=$(echo "$INPUT" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('tool_input',{}).get('command',''))" 2>/dev/null || echo "")

if [ -z "$COMMAND" ]; then
    exit 0
fi

# Block destructive git operations
if echo "$COMMAND" | grep -qE "git push --force|git push -f |git reset --hard|git clean -f"; then
    echo "BLOCKED: Destructive git operation requires explicit user confirmation."
    exit 1
fi

# Block production deploys
if echo "$COMMAND" | grep -qE "vercel --prod|vercel deploy --prod"; then
    echo "BLOCKED: Production deploy requires QA Lead PASS verdict and explicit user approval."
    exit 1
fi

# Block secret exposure
if echo "$COMMAND" | grep -qE "cat .*\.env|type .*\.env|echo.*ANTHROPIC|echo.*SUPABASE_SERVICE"; then
    echo "BLOCKED: Potential secret exposure. Do not print environment variables."
    exit 1
fi

# Warn on npm publish
if echo "$COMMAND" | grep -q "npm publish"; then
    echo "WARNING: npm publish detected. Confirm this is intentional."
fi

exit 0
