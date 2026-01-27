#!/bin/bash
# Smoke Test Script for skill-check
# Verifies a skill can be loaded and passes basic checks
# macOS compatible

set -e

SKILL_PATH="${1:-.}"
SKILL_NAME=$(basename "$SKILL_PATH")

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Smoke Test: $SKILL_NAME"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

PASS=0
FAIL=0

# Check 1: SKILL.md exists
if [ -f "$SKILL_PATH/SKILL.md" ]; then
    echo "  ✓ SKILL.md exists"
    ((PASS++))
else
    echo "  ✗ SKILL.md not found"
    ((FAIL++))
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "Result: $PASS/$((PASS + FAIL)) passed"
    echo "Status: FAIL"
    exit 1
fi

# Check 2: Frontmatter has name field
if grep -q "^name:" "$SKILL_PATH/SKILL.md"; then
    echo "  ✓ Has name field"
    ((PASS++))
else
    echo "  ✗ Missing name field"
    ((FAIL++))
fi

# Check 3: No standalone TODO markers (lines starting with TODO)
if grep -q "^TODO" "$SKILL_PATH/SKILL.md" 2>/dev/null; then
    echo "  ✗ Found TODO markers"
    ((FAIL++))
else
    echo "  ✓ No TODO markers"
    ((PASS++))
fi

# Check 4: No wildcard MCP permissions
if grep -q "mcp__.*__\*" "$SKILL_PATH/SKILL.md" 2>/dev/null; then
    echo "  ✗ Wildcard MCP permissions detected"
    ((FAIL++))
else
    echo "  ✓ No wildcard permissions"
    ((PASS++))
fi

# Check 5: Has description
if grep -q "^description:" "$SKILL_PATH/SKILL.md"; then
    echo "  ✓ Has description"
    ((PASS++))
else
    echo "  ✗ Missing description"
    ((FAIL++))
fi

# Check 6: Version is semver format
VERSION=$(grep "^version:" "$SKILL_PATH/SKILL.md" | head -1 | sed 's/version: *//' | tr -d '"')
if [[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "  ✓ Valid semver: $VERSION"
    ((PASS++))
else
    echo "  ✗ Invalid version format: $VERSION"
    ((FAIL++))
fi

# Check 7: Has allowed-tools
if grep -q "^allowed-tools:" "$SKILL_PATH/SKILL.md"; then
    echo "  ✓ Has allowed-tools"
    ((PASS++))
else
    echo "  ✗ Missing allowed-tools"
    ((FAIL++))
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
TOTAL=$((PASS + FAIL))
echo "Result: $PASS/$TOTAL passed"

if [ "$FAIL" -eq 0 ]; then
    echo "Status: PASS"
    exit 0
else
    echo "Status: FAIL"
    exit 1
fi
