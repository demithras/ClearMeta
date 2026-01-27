#!/usr/bin/env bash
#
# validate-skill.sh - Validate skill structure and frontmatter
#
# Usage: validate-skill.sh <skill-path>
#
# Exit codes:
#   0 - All validations passed
#   1 - Validation failed
#   2 - Invalid arguments or skill not found

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Counters
PASSED=0
FAILED=0
WARNINGS=0

# Print functions
pass() {
    echo -e "  ${GREEN}✓${NC} $1"
    ((PASSED++)) || true
}

fail() {
    echo -e "  ${RED}✗${NC} $1"
    ((FAILED++)) || true
}

warn() {
    echo -e "  ${YELLOW}⚠${NC} $1"
    ((WARNINGS++)) || true
}

info() {
    echo -e "  $1"
}

# Check if a command exists
has_cmd() {
    command -v "$1" &> /dev/null
}

# Extract frontmatter from SKILL.md
extract_frontmatter() {
    local file="$1"
    # Find line number of second --- and extract between lines 2 and that line (exclusive)
    local second_delim
    second_delim=$(grep -n "^---$" "$file" | head -2 | tail -1 | cut -d: -f1)
    if [[ -n "$second_delim" && "$second_delim" -gt 1 ]]; then
        sed -n "2,$((second_delim - 1))p" "$file"
    fi
}

# Get a field from frontmatter (simple implementation)
get_field() {
    local frontmatter="$1"
    local field="$2"
    echo "$frontmatter" | grep -E "^${field}:" | sed "s/^${field}:[[:space:]]*//" | sed 's/^["'"'"']//' | sed 's/["'"'"']$//'
}

# Validate semver format
is_semver() {
    local version="$1"
    [[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+(-[a-zA-Z0-9.]+)?(\+[a-zA-Z0-9.]+)?$ ]]
}

# Main validation function
validate_skill() {
    local skill_path="$1"

    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "Validating skill: $skill_path"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    # Check skill directory exists
    if [[ ! -d "$skill_path" ]]; then
        fail "Skill directory not found: $skill_path"
        return 2
    fi

    local skill_md="$skill_path/SKILL.md"

    # Check SKILL.md exists
    echo ""
    echo "Structure:"
    if [[ -f "$skill_md" ]]; then
        pass "SKILL.md exists"
    else
        fail "SKILL.md not found"
        return 1
    fi

    # Check optional directories
    [[ -d "$skill_path/references" ]] && pass "references/ directory exists" || warn "references/ directory not found (optional)"
    [[ -d "$skill_path/examples" ]] && pass "examples/ directory exists" || warn "examples/ directory not found (optional)"
    [[ -f "$skill_path/tests.json" ]] && pass "tests.json exists" || warn "tests.json not found (optional)"

    # Extract and validate frontmatter
    echo ""
    echo "Frontmatter:"

    if ! head -1 "$skill_md" | grep -q "^---$"; then
        fail "SKILL.md does not start with frontmatter delimiter (---)"
        return 1
    fi

    local frontmatter
    frontmatter=$(extract_frontmatter "$skill_md")

    if [[ -z "$frontmatter" ]]; then
        fail "Could not extract frontmatter"
        return 1
    fi
    pass "Frontmatter extracted successfully"

    # Validate required fields
    echo ""
    echo "Required Fields:"

    local name version description
    name=$(get_field "$frontmatter" "name")
    version=$(get_field "$frontmatter" "version")
    description=$(get_field "$frontmatter" "description")

    [[ -n "$name" ]] && pass "name: $name" || fail "name field missing"
    [[ -n "$version" ]] && pass "version: $version" || fail "version field missing"
    [[ -n "$description" ]] && pass "description present" || fail "description field missing"

    # Validate version format
    echo ""
    echo "Version:"
    if [[ -n "$version" ]]; then
        if is_semver "$version"; then
            pass "Version '$version' is valid semver"
        else
            fail "Version '$version' is not valid semver (expected: X.Y.Z)"
        fi
    fi

    # Check allowed-tools
    echo ""
    echo "Tools:"
    if echo "$frontmatter" | grep -q "^allowed-tools:"; then
        pass "allowed-tools field present"

        # Extract tools (simple parsing)
        local tools_line
        tools_line=$(echo "$frontmatter" | grep "^allowed-tools:" | sed 's/^allowed-tools:[[:space:]]*//')
        if [[ "$tools_line" =~ ^\[.*\]$ ]]; then
            pass "allowed-tools is an array"
        else
            warn "allowed-tools format may be incorrect"
        fi
    else
        warn "allowed-tools field not specified (will use defaults)"
    fi

    # Check lifecycle
    echo ""
    echo "Lifecycle:"
    if echo "$frontmatter" | grep -q "lifecycle:"; then
        pass "lifecycle section present"

        local status
        status=$(echo "$frontmatter" | grep -A5 "^lifecycle:" | grep "status:" | sed 's/.*status:[[:space:]]*//')

        if [[ -n "$status" ]]; then
            case "$status" in
                active|deprecated|archived)
                    pass "lifecycle.status: $status (valid)"
                    ;;
                *)
                    fail "lifecycle.status: $status (invalid - must be active|deprecated|archived)"
                    ;;
            esac
        else
            warn "lifecycle.status not specified"
        fi
    else
        warn "lifecycle section not found (optional but recommended)"
    fi

    # Check for TODO markers (outside code blocks)
    echo ""
    echo "Content Quality:"
    # Remove code blocks before checking (handles both ^``` and indented ```)
    local content_no_code
    content_no_code=$(sed '/^[[:space:]]*```/,/^[[:space:]]*```/d' "$skill_md")

    # Use word boundaries to avoid false positives like "TodoWrite"
    if echo "$content_no_code" | grep -qiE '\b(TODO|FIXME|XXX)\b'; then
        warn "Found TODO/FIXME/XXX markers in SKILL.md (outside code blocks)"
    else
        pass "No TODO/FIXME/XXX markers found"
    fi

    # Check for placeholder text (outside code blocks)
    # Placeholders inside ``` code blocks are OK (documentation/examples)
    if echo "$content_no_code" | grep -q "{{"; then
        fail "Found template placeholders ({{...}}) in SKILL.md - replace with actual values"
        info "  (Note: placeholders inside code blocks are ignored)"
    else
        pass "No template placeholders found (or only in code blocks)"
    fi

    # Summary
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo -e "Results: ${GREEN}$PASSED passed${NC}, ${RED}$FAILED failed${NC}, ${YELLOW}$WARNINGS warnings${NC}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    if [[ $FAILED -gt 0 ]]; then
        return 1
    fi
    return 0
}

# Main
main() {
    if [[ $# -lt 1 ]]; then
        echo "Usage: $0 <skill-path>"
        echo ""
        echo "Validates the structure and frontmatter of a Claude Code skill."
        echo ""
        echo "Example:"
        echo "  $0 ~/.claude/skills/my-skill"
        exit 2
    fi

    local skill_path="$1"

    # Expand ~ if present
    skill_path="${skill_path/#\~/$HOME}"

    validate_skill "$skill_path"
    exit $?
}

main "$@"
