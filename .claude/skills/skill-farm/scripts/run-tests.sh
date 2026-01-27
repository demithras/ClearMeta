#!/usr/bin/env bash
#
# run-tests.sh - Run integration tests for a Claude Code skill
#
# Usage: run-tests.sh <skill-path> [--verbose] [--json]
#
# Exit codes:
#   0 - All tests passed
#   1 - One or more tests failed
#   2 - Test file not found or invalid
#   3 - Skill directory not found

set -uo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Options
VERBOSE=false
JSON_OUTPUT=false

# Counters
TOTAL=0
PASSED=0
FAILED=0
SKIPPED=0

# Test results for JSON output
declare -a TEST_RESULTS=()

# Print functions
log() {
    if [[ "$JSON_OUTPUT" != "true" ]]; then
        echo -e "$1"
    fi
}

pass() {
    log "  ${GREEN}✓${NC} $1"
}

fail() {
    log "  ${RED}✗${NC} $1"
}

skip() {
    log "  ${YELLOW}⊘${NC} $1 (SKIPPED)"
}

verbose() {
    if [[ "$VERBOSE" == "true" ]]; then
        log "    $1"
    fi
}

# Parse command line arguments
parse_args() {
    while [[ $# -gt 0 ]]; do
        case "$1" in
            --verbose|-v)
                VERBOSE=true
                shift
                ;;
            --json)
                JSON_OUTPUT=true
                shift
                ;;
            -*)
                echo "Unknown option: $1" >&2
                exit 2
                ;;
            *)
                SKILL_PATH="$1"
                shift
                ;;
        esac
    done
}

# Check if a file exists relative to skill path
file_exists() {
    local target="$1"
    [[ -f "$SKILL_PATH/$target" ]]
}

# Check if a directory exists relative to skill path
dir_exists() {
    local target="$1"
    [[ -d "$SKILL_PATH/$target" ]]
}

# Extract frontmatter from SKILL.md
get_frontmatter() {
    sed -n '/^---$/,/^---$/p' "$SKILL_PATH/SKILL.md" | sed '1d;$d'
}

# Get the full content of SKILL.md (without frontmatter)
get_content() {
    # Find line number of second --- and get everything after
    local second_delim
    second_delim=$(grep -n "^---$" "$SKILL_PATH/SKILL.md" | head -2 | tail -1 | cut -d: -f1)
    if [[ -n "$second_delim" ]]; then
        tail -n +"$((second_delim + 1))" "$SKILL_PATH/SKILL.md"
    else
        cat "$SKILL_PATH/SKILL.md"
    fi
}

# Simple YAML field getter (handles basic cases)
get_yaml_field() {
    local yaml="$1"
    local field="$2"

    # Handle dot notation (e.g., lifecycle.status)
    if [[ "$field" == *"."* ]]; then
        local parent="${field%%.*}"
        local child="${field#*.}"
        local section
        # macOS compatible: use sed instead of head -n -1
        section=$(echo "$yaml" | sed -n "/^${parent}:/,/^[a-zA-Z]/p" | sed '$d')
        echo "$section" | grep -E "^[[:space:]]+${child}:" | head -1 | sed "s/.*${child}:[[:space:]]*//" | sed 's/^["'"'"']//' | sed 's/["'"'"']$//'
    # Handle array index (e.g., history[0].version)
    elif [[ "$field" =~ \[([0-9]+)\] ]]; then
        local array_name="${field%%\[*}"
        local rest="${field#*]}"
        rest="${rest#.}"
        # This is a simplified implementation - full support would need proper YAML parsing
        echo "$yaml" | grep -A100 "^${array_name}:" | grep -E "^[[:space:]]+-" | head -1 | sed 's/.*-[[:space:]]*//'
    else
        echo "$yaml" | grep -E "^${field}:" | head -1 | sed "s/^${field}:[[:space:]]*//" | sed 's/^["'"'"']//' | sed 's/["'"'"']$//'
    fi
}

# Check if field exists in YAML
has_yaml_field() {
    local yaml="$1"
    local field="$2"
    local value
    value=$(get_yaml_field "$yaml" "$field")
    [[ -n "$value" ]]
}

# Validate semver
is_semver() {
    local version="$1"
    [[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+(-[a-zA-Z0-9.]+)?(\+[a-zA-Z0-9.]+)?$ ]]
}

# Compare semver (returns 0 if v1 >= v2)
semver_gte() {
    local v1="$1"
    local v2="$2"
    # Simple comparison - extract major.minor.patch and compare
    local v1_major v1_minor v1_patch v2_major v2_minor v2_patch
    IFS='.' read -r v1_major v1_minor v1_patch <<< "${v1%%-*}"
    IFS='.' read -r v2_major v2_minor v2_patch <<< "${v2%%-*}"

    [[ $v1_major -gt $v2_major ]] && return 0
    [[ $v1_major -lt $v2_major ]] && return 1
    [[ $v1_minor -gt $v2_minor ]] && return 0
    [[ $v1_minor -lt $v2_minor ]] && return 1
    [[ $v1_patch -ge $v2_patch ]] && return 0
    return 1
}

# Get allowed-tools as array
get_tools() {
    local yaml="$1"
    local tools_line
    tools_line=$(echo "$yaml" | grep "^allowed-tools:" | sed 's/^allowed-tools:[[:space:]]*//')
    # Remove brackets and split
    echo "$tools_line" | tr -d '[]' | tr ',' '\n' | sed 's/^[[:space:]]*//' | sed 's/[[:space:]]*$//'
}

# Check if tool is in allowed-tools
has_tool() {
    local yaml="$1"
    local tool="$2"
    get_tools "$yaml" | grep -qx "$tool"
}

# Run a single assertion
run_assertion() {
    local yaml="$1"
    local content="$2"
    local assertion="$3"

    local type target field value pattern text message
    type=$(echo "$assertion" | jq -r '.type // empty')
    target=$(echo "$assertion" | jq -r '.target // empty')
    field=$(echo "$assertion" | jq -r '.field // empty')
    value=$(echo "$assertion" | jq -r '.value // empty')
    pattern=$(echo "$assertion" | jq -r '.pattern // empty')
    text=$(echo "$assertion" | jq -r '.text // empty')
    message=$(echo "$assertion" | jq -r '.message // empty')

    case "$type" in
        file_exists)
            if file_exists "$target"; then
                verbose "${GREEN}✓${NC} file_exists: $target"
                return 0
            else
                verbose "${RED}✗${NC} file_exists: $target - not found"
                return 1
            fi
            ;;

        dir_exists)
            if dir_exists "$target"; then
                verbose "${GREEN}✓${NC} dir_exists: $target"
                return 0
            else
                verbose "${RED}✗${NC} dir_exists: $target - not found"
                return 1
            fi
            ;;

        file_not_exists)
            if ! file_exists "$target"; then
                verbose "${GREEN}✓${NC} file_not_exists: $target"
                return 0
            else
                verbose "${RED}✗${NC} file_not_exists: $target - exists"
                return 1
            fi
            ;;

        frontmatter_valid)
            if [[ -n "$yaml" ]]; then
                verbose "${GREEN}✓${NC} frontmatter_valid"
                return 0
            else
                verbose "${RED}✗${NC} frontmatter_valid - could not parse"
                return 1
            fi
            ;;

        has_field)
            if has_yaml_field "$yaml" "$field"; then
                verbose "${GREEN}✓${NC} has_field: $field"
                return 0
            else
                verbose "${RED}✗${NC} has_field: $field - not found"
                return 1
            fi
            ;;

        field_equals)
            local actual
            actual=$(get_yaml_field "$yaml" "$field")
            if [[ "$actual" == "$value" ]]; then
                verbose "${GREEN}✓${NC} field_equals: $field = $value"
                return 0
            else
                verbose "${RED}✗${NC} field_equals: $field - expected '$value', got '$actual'"
                return 1
            fi
            ;;

        field_matches)
            local actual
            actual=$(get_yaml_field "$yaml" "$field")
            if [[ "$actual" =~ $pattern ]]; then
                verbose "${GREEN}✓${NC} field_matches: $field matches $pattern"
                return 0
            else
                verbose "${RED}✗${NC} field_matches: $field - '$actual' does not match '$pattern'"
                return 1
            fi
            ;;

        has_tool)
            if has_tool "$yaml" "$value"; then
                verbose "${GREEN}✓${NC} has_tool: $value"
                return 0
            else
                verbose "${RED}✗${NC} has_tool: $value - not in allowed-tools"
                return 1
            fi
            ;;

        excludes_tool)
            if ! has_tool "$yaml" "$value"; then
                verbose "${GREEN}✓${NC} excludes_tool: $value"
                return 0
            else
                verbose "${RED}✗${NC} excludes_tool: $value - found in allowed-tools"
                return 1
            fi
            ;;

        version_semver)
            local version
            version=$(get_yaml_field "$yaml" "version")
            if is_semver "$version"; then
                verbose "${GREEN}✓${NC} version_semver: $version"
                return 0
            else
                verbose "${RED}✗${NC} version_semver: '$version' is not valid semver"
                return 1
            fi
            ;;

        version_gte)
            local version
            version=$(get_yaml_field "$yaml" "version")
            if semver_gte "$version" "$value"; then
                verbose "${GREEN}✓${NC} version_gte: $version >= $value"
                return 0
            else
                verbose "${RED}✗${NC} version_gte: $version < $value"
                return 1
            fi
            ;;

        status_is)
            local status
            status=$(get_yaml_field "$yaml" "lifecycle.status")
            if [[ "$status" == "$value" ]]; then
                verbose "${GREEN}✓${NC} status_is: $value"
                return 0
            else
                verbose "${RED}✗${NC} status_is: expected '$value', got '$status'"
                return 1
            fi
            ;;

        not_deprecated)
            local status
            status=$(get_yaml_field "$yaml" "lifecycle.status")
            if [[ "$status" != "deprecated" ]]; then
                verbose "${GREEN}✓${NC} not_deprecated"
                return 0
            else
                verbose "${RED}✗${NC} not_deprecated - skill is deprecated"
                return 1
            fi
            ;;

        content_contains)
            if echo "$content" | grep -qF -- "$text"; then
                verbose "${GREEN}✓${NC} content_contains: '$text'"
                return 0
            else
                verbose "${RED}✗${NC} content_contains: '$text' - not found"
                return 1
            fi
            ;;

        content_not_contains)
            if ! echo "$content" | grep -qF -- "$text"; then
                verbose "${GREEN}✓${NC} content_not_contains: '$text'"
                return 0
            else
                verbose "${RED}✗${NC} content_not_contains: '$text' - found"
                return 1
            fi
            ;;

        content_matches)
            if echo "$content" | grep -qE -- "$pattern"; then
                verbose "${GREEN}✓${NC} content_matches: '$pattern'"
                return 0
            else
                verbose "${RED}✗${NC} content_matches: '$pattern' - no match"
                return 1
            fi
            ;;

        *)
            verbose "${YELLOW}?${NC} Unknown assertion type: $type"
            return 1
            ;;
    esac
}

# Run a single test case
run_test_case() {
    local yaml="$1"
    local content="$2"
    local test_case="$3"

    local id name skip assertions
    id=$(echo "$test_case" | jq -r '.id')
    name=$(echo "$test_case" | jq -r '.name')
    skip=$(echo "$test_case" | jq -r '.skip // false')

    ((TOTAL++))

    if [[ "$skip" == "true" ]]; then
        skip "$id: $name"
        ((SKIPPED++))
        return 0
    fi

    if [[ "$VERBOSE" == "true" ]]; then
        log ""
        log "${CYAN}Test: $id${NC}"
        log "  Name: $name"
    fi

    local assertion_count=0
    local passed_count=0

    while IFS= read -r assertion; do
        ((assertion_count++))
        if run_assertion "$yaml" "$content" "$assertion"; then
            ((passed_count++))
        fi
    done < <(echo "$test_case" | jq -c '.assertions[]')

    if [[ $passed_count -eq $assertion_count ]]; then
        ((PASSED++))
        if [[ "$VERBOSE" == "true" ]]; then
            log "  ${GREEN}Result: PASSED ($passed_count/$assertion_count assertions)${NC}"
        else
            log "${GREEN}✓${NC} $id: $name ($assertion_count assertions)"
        fi
        return 0
    else
        ((FAILED++))
        if [[ "$VERBOSE" == "true" ]]; then
            log "  ${RED}Result: FAILED ($passed_count/$assertion_count assertions)${NC}"
        else
            log "${RED}✗${NC} $id: $name ($passed_count/$assertion_count assertions)"
        fi
        return 1
    fi
}

# Main test runner
run_tests() {
    local skill_path="$1"
    local tests_file="$skill_path/tests.json"

    # Check skill exists
    if [[ ! -d "$skill_path" ]]; then
        log "${RED}Error: Skill directory not found: $skill_path${NC}"
        exit 3
    fi

    # Check SKILL.md exists
    if [[ ! -f "$skill_path/SKILL.md" ]]; then
        log "${RED}Error: SKILL.md not found in $skill_path${NC}"
        exit 3
    fi

    # Check tests.json exists
    if [[ ! -f "$tests_file" ]]; then
        log "${RED}Error: tests.json not found in $skill_path${NC}"
        exit 2
    fi

    # Validate JSON
    if ! jq empty "$tests_file" 2>/dev/null; then
        log "${RED}Error: tests.json is not valid JSON${NC}"
        exit 2
    fi

    local skill_name suite_name
    skill_name=$(jq -r '.skill' "$tests_file")
    suite_name=$(jq -r '.name' "$tests_file")

    log "Running tests for: ${CYAN}$skill_name${NC}"
    log "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    # Get frontmatter and content
    local yaml content
    yaml=$(get_frontmatter)
    content=$(get_content)

    # Run each test case
    while IFS= read -r test_case; do
        run_test_case "$yaml" "$content" "$test_case"
    done < <(jq -c '.cases[]' "$tests_file")

    # Summary
    log ""
    log "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    log "Results: ${GREEN}$PASSED passed${NC}, ${RED}$FAILED failed${NC}, ${YELLOW}$SKIPPED skipped${NC}"
    log "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    if [[ $FAILED -gt 0 ]]; then
        return 1
    fi
    return 0
}

# Output JSON results
output_json() {
    cat <<EOF
{
  "skill": "$SKILL_NAME",
  "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "summary": {
    "total": $TOTAL,
    "passed": $PASSED,
    "failed": $FAILED,
    "skipped": $SKIPPED
  }
}
EOF
}

# Main
main() {
    if [[ $# -lt 1 ]]; then
        echo "Usage: $0 <skill-path> [--verbose] [--json]"
        echo ""
        echo "Runs integration tests defined in tests.json for a Claude Code skill."
        echo ""
        echo "Options:"
        echo "  --verbose, -v  Show detailed assertion results"
        echo "  --json         Output results as JSON"
        echo ""
        echo "Example:"
        echo "  $0 ~/.claude/skills/my-skill"
        echo "  $0 ~/.claude/skills/my-skill --verbose"
        exit 2
    fi

    parse_args "$@"

    # Expand ~ if present
    SKILL_PATH="${SKILL_PATH/#\~/$HOME}"
    SKILL_NAME=$(basename "$SKILL_PATH")

    run_tests "$SKILL_PATH"
    local result=$?

    if [[ "$JSON_OUTPUT" == "true" ]]; then
        output_json
    fi

    exit $result
}

main "$@"
