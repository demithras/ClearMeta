#!/bin/bash
# Integration Test: Verify skill-check can analyze skill-farm
# This tests that the two skills work together correctly

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_CHECK_PATH="$(dirname "$SCRIPT_DIR")"
SKILL_FORGE_PATH="$HOME/.claude/skills/skill-farm"

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Integration Test: skill-check ↔ skill-farm"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

PASS=0
FAIL=0

# Test 1: skill-check can smoke-test skill-farm
echo "Test 1: skill-check smoke tests skill-farm"
if "$SKILL_CHECK_PATH/scripts/smoke-test.sh" "$SKILL_FORGE_PATH" > /dev/null 2>&1; then
    echo "  ✓ skill-farm passes smoke test"
    ((PASS++))
else
    echo "  ✗ skill-farm fails smoke test"
    ((FAIL++))
fi

# Test 2: skill-check can smoke-test itself
echo "Test 2: skill-check smoke tests itself"
if "$SKILL_CHECK_PATH/scripts/smoke-test.sh" "$SKILL_CHECK_PATH" > /dev/null 2>&1; then
    echo "  ✓ skill-check passes smoke test"
    ((PASS++))
else
    echo "  ✗ skill-check fails smoke test"
    ((FAIL++))
fi

# Test 3: No trigger conflicts
echo "Test 3: No trigger conflicts between skills"
CHECK_TRIGGER=$(grep -o "/skill-check" "$SKILL_CHECK_PATH/SKILL.md" | head -1)
FORGE_TRIGGER=$(grep -o "/skill-farm" "$SKILL_FORGE_PATH/SKILL.md" | head -1)
if [ "$CHECK_TRIGGER" != "$FORGE_TRIGGER" ]; then
    echo "  ✓ Unique triggers: $CHECK_TRIGGER vs $FORGE_TRIGGER"
    ((PASS++))
else
    echo "  ✗ Trigger conflict detected"
    ((FAIL++))
fi

# Test 4: Both have valid versions (check first occurrence only)
echo "Test 4: Both skills have valid semver"
CHECK_VER=$(grep "^version:" "$SKILL_CHECK_PATH/SKILL.md" | head -1 | sed 's/version: *//' | tr -d '"' | tr -d ' ')
FORGE_VER=$(grep "^version:" "$SKILL_FORGE_PATH/SKILL.md" | head -1 | sed 's/version: *//' | tr -d '"' | tr -d ' ')
if [[ "$CHECK_VER" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] && [[ "$FORGE_VER" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "  ✓ Valid versions: skill-check=$CHECK_VER, skill-farm=$FORGE_VER"
    ((PASS++))
else
    echo "  ✗ Invalid version format: check='$CHECK_VER' forge='$FORGE_VER'"
    ((FAIL++))
fi

# Test 5: Neither has wildcard permissions (check allowed-tools line only)
echo "Test 5: Neither skill has wildcard MCP permissions"
if grep "^allowed-tools:" "$SKILL_CHECK_PATH/SKILL.md" | grep -q "mcp__.*__\*"; then
    CHECK_HAS_WILDCARDS=1
else
    CHECK_HAS_WILDCARDS=0
fi
if grep "^allowed-tools:" "$SKILL_FORGE_PATH/SKILL.md" | grep -q "mcp__.*__\*"; then
    FORGE_HAS_WILDCARDS=1
else
    FORGE_HAS_WILDCARDS=0
fi
if [ "$CHECK_HAS_WILDCARDS" = "0" ] && [ "$FORGE_HAS_WILDCARDS" = "0" ]; then
    echo "  ✓ No wildcard permissions in either skill"
    ((PASS++))
else
    echo "  ✗ Wildcard permissions found"
    ((FAIL++))
fi

# Test 6: Cross-reference check
echo "Test 6: skill-farm references skill-check"
if grep -q "skill-check" "$SKILL_FORGE_PATH/SKILL.md"; then
    echo "  ✓ skill-farm mentions skill-check"
    ((PASS++))
else
    echo "  ✗ skill-farm doesn't reference skill-check"
    ((FAIL++))
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
TOTAL=$((PASS + FAIL))
echo "Result: $PASS/$TOTAL passed"

if [ "$FAIL" -eq 0 ]; then
    echo "Status: PASS - Skills integrate correctly"
    exit 0
else
    echo "Status: FAIL - Integration issues found"
    exit 1
fi
