# Skill Test Framework

This document specifies the integration test framework for Claude Code skills.

## Overview

The test framework provides **simulated execution** testing:
- No live Claude API calls
- No token costs
- Fast execution (< 1 second typically)
- Validates structure, configuration, and patterns

---

## Test File Location

Tests are defined in `tests.json` at the root of a skill directory:

```
my-skill/
├── SKILL.md
├── tests.json      ← Test definitions
└── ...
```

---

## Test File Schema

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "type": "object",
  "required": ["name", "skill", "cases"],
  "properties": {
    "name": {
      "type": "string",
      "description": "Human-readable test suite name"
    },
    "skill": {
      "type": "string",
      "description": "Skill name being tested"
    },
    "setup": {
      "type": "object",
      "description": "Global setup (runs before all tests)",
      "properties": {
        "files": { "type": "array", "items": { "type": "string" } },
        "commands": { "type": "array", "items": { "type": "string" } }
      }
    },
    "teardown": {
      "type": "object",
      "description": "Global teardown (runs after all tests)",
      "properties": {
        "files": { "type": "array", "items": { "type": "string" } },
        "commands": { "type": "array", "items": { "type": "string" } }
      }
    },
    "cases": {
      "type": "array",
      "items": { "$ref": "#/$defs/testCase" }
    }
  },
  "$defs": {
    "testCase": {
      "type": "object",
      "required": ["id", "name", "assertions"],
      "properties": {
        "id": { "type": "string", "pattern": "^[a-z0-9-]+$" },
        "name": { "type": "string" },
        "description": { "type": "string" },
        "skip": { "type": "boolean", "default": false },
        "setup": {
          "type": "object",
          "properties": {
            "files": { "type": "array" },
            "commands": { "type": "array" }
          }
        },
        "input": {
          "type": "object",
          "properties": {
            "trigger": { "type": "string" }
          }
        },
        "assertions": {
          "type": "array",
          "items": { "$ref": "#/$defs/assertion" }
        },
        "cleanup": {
          "type": "object",
          "properties": {
            "files": { "type": "array" },
            "commands": { "type": "array" }
          }
        }
      }
    },
    "assertion": {
      "type": "object",
      "required": ["type"],
      "properties": {
        "type": { "type": "string" },
        "target": { "type": "string" },
        "field": { "type": "string" },
        "value": {},
        "pattern": { "type": "string" },
        "text": { "type": "string" },
        "message": { "type": "string" }
      }
    }
  }
}
```

---

## Assertion Types Reference

### File System Assertions

#### `file_exists`
Check that a file exists in the skill directory.

```json
{ "type": "file_exists", "target": "SKILL.md" }
{ "type": "file_exists", "target": "references/guide.md" }
```

#### `dir_exists`
Check that a directory exists.

```json
{ "type": "dir_exists", "target": "references" }
{ "type": "dir_exists", "target": "templates/basic" }
```

#### `file_not_exists`
Check that a file does NOT exist.

```json
{ "type": "file_not_exists", "target": "deprecated.md" }
```

---

### Frontmatter Assertions

#### `frontmatter_valid`
Check that SKILL.md has valid YAML frontmatter.

```json
{ "type": "frontmatter_valid" }
```

#### `has_field`
Check that a field exists in frontmatter (supports dot notation).

```json
{ "type": "has_field", "field": "name" }
{ "type": "has_field", "field": "lifecycle.status" }
{ "type": "has_field", "field": "history[0].version" }
```

#### `field_equals`
Check that a field has a specific value.

```json
{ "type": "field_equals", "field": "name", "value": "my-skill" }
{ "type": "field_equals", "field": "lifecycle.status", "value": "active" }
```

#### `field_matches`
Check that a field matches a regex pattern.

```json
{ "type": "field_matches", "field": "version", "pattern": "^\\d+\\.\\d+\\.\\d+$" }
{ "type": "field_matches", "field": "description", "pattern": "(?i)automation" }
```

#### `field_type`
Check that a field is of expected type.

```json
{ "type": "field_type", "field": "allowed-tools", "value": "array" }
{ "type": "field_type", "field": "version", "value": "string" }
```

---

### Tool Assertions

#### `has_tool`
Check that a tool is in the `allowed-tools` list.

```json
{ "type": "has_tool", "value": "Read" }
{ "type": "has_tool", "value": "Bash" }
```

#### `excludes_tool`
Check that a tool is NOT in the `allowed-tools` list.

```json
{ "type": "excludes_tool", "value": "Write" }
{ "type": "excludes_tool", "value": "Edit" }
```

#### `tool_count`
Check the number of allowed tools.

```json
{ "type": "tool_count", "value": 5 }
{ "type": "tool_count", "value": { "min": 3, "max": 10 } }
```

---

### Trigger Assertions

#### `trigger_matches`
Check that a trigger phrase would match the skill.

```json
{
  "input": { "trigger": "/my-skill create foo" },
  "assertions": [
    { "type": "trigger_matches", "pattern": "^/my-skill\\s+create" }
  ]
}
```

#### `trigger_not_matches`
Check that a trigger phrase would NOT match.

```json
{
  "input": { "trigger": "/other-skill do thing" },
  "assertions": [
    { "type": "trigger_not_matches", "pattern": "^/my-skill" }
  ]
}
```

---

### Content Assertions

#### `content_contains`
Check that SKILL.md contains specific text.

```json
{ "type": "content_contains", "text": "## Usage" }
{ "type": "content_contains", "text": "allowed-tools:" }
```

#### `content_matches`
Check that SKILL.md content matches a regex.

```json
{ "type": "content_matches", "pattern": "##\\s+[A-Z]" }
```

#### `content_not_contains`
Check that SKILL.md does NOT contain text.

```json
{ "type": "content_not_contains", "text": "TODO" }
{ "type": "content_not_contains", "text": "FIXME" }
```

---

### Version Assertions

#### `version_semver`
Check that version is valid semver format.

```json
{ "type": "version_semver" }
```

#### `version_gte`
Check that version is >= specified value.

```json
{ "type": "version_gte", "value": "1.0.0" }
```

#### `version_lt`
Check that version is < specified value.

```json
{ "type": "version_lt", "value": "2.0.0" }
```

---

### Lifecycle Assertions

#### `status_is`
Check lifecycle status.

```json
{ "type": "status_is", "value": "active" }
{ "type": "status_is", "value": "deprecated" }
```

#### `not_deprecated`
Check that skill is not deprecated.

```json
{ "type": "not_deprecated" }
```

#### `has_superseded_by`
Check that deprecated skill has replacement specified.

```json
{ "type": "has_superseded_by" }
```

---

### Dependency Assertions

#### `has_dependency`
Check that skill declares a dependency.

```json
{ "type": "has_dependency", "value": "meta" }
```

#### `dependency_optional`
Check if a dependency is optional.

```json
{ "type": "dependency_optional", "value": "meta", "optional": true }
```

---

## Test Execution

### Running Tests

```bash
# Via skill command
/meta:skill test ~/.claude/skills/my-skill

# Via script directly
~/.claude/skills/meta/skill/scripts/run-tests.sh ~/.claude/skills/my-skill

# With verbose output
/meta:skill test ~/.claude/skills/my-skill --verbose
```

### Execution Order

1. Global setup (if defined)
2. For each test case:
   a. Case setup (if defined)
   b. Run assertions
   c. Case cleanup (if defined)
3. Global teardown (if defined)

### Exit Codes

| Code | Meaning |
|------|---------|
| 0 | All tests passed |
| 1 | One or more tests failed |
| 2 | Test file not found or invalid |
| 3 | Skill directory not found |

---

## Output Formats

### Standard Output

```
Running tests for: my-skill
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✓ structure-valid: Skill structure is valid (3 assertions)
✓ frontmatter-complete: All required fields present (5 assertions)
✓ trigger-routing: Trigger patterns match (2 assertions)
✗ tools-restricted: Tool restrictions respected (2/3 assertions)
  └─ FAILED: excludes_tool "Write"
     Expected: Write not in allowed-tools
     Actual: allowed-tools contains Write
⊘ optional-docs: Documentation complete (SKIPPED)

Results: 3 passed, 1 failed, 1 skipped
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### Verbose Output (--verbose)

```
Running tests for: my-skill
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Test: structure-valid
  Description: Skill structure is valid
  ✓ file_exists: SKILL.md
  ✓ dir_exists: references
  ✓ file_exists: references/guide.md
  Result: PASSED (3/3 assertions)

Test: tools-restricted
  Description: Tool restrictions respected
  ✓ has_tool: Read
  ✓ has_tool: Bash
  ✗ excludes_tool: Write
    Expected: Write not in allowed-tools
    Actual: allowed-tools = ["Read", "Write", "Bash"]
  Result: FAILED (2/3 assertions)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Summary: 1 passed, 1 failed
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### JSON Output (--json)

```json
{
  "skill": "my-skill",
  "timestamp": "2026-01-21T10:00:00Z",
  "summary": {
    "total": 5,
    "passed": 3,
    "failed": 1,
    "skipped": 1
  },
  "cases": [
    {
      "id": "structure-valid",
      "name": "Skill structure is valid",
      "status": "passed",
      "assertions": [
        { "type": "file_exists", "target": "SKILL.md", "passed": true }
      ]
    }
  ]
}
```

---

## Example Test Suite

```json
{
  "name": "My Skill Test Suite",
  "skill": "my-skill",
  "cases": [
    {
      "id": "structure-valid",
      "name": "Skill structure is valid",
      "assertions": [
        { "type": "file_exists", "target": "SKILL.md" },
        { "type": "frontmatter_valid" },
        { "type": "dir_exists", "target": "references" }
      ]
    },
    {
      "id": "required-fields",
      "name": "Required frontmatter fields present",
      "assertions": [
        { "type": "has_field", "field": "name" },
        { "type": "has_field", "field": "version" },
        { "type": "has_field", "field": "description" },
        { "type": "has_field", "field": "lifecycle.status" }
      ]
    },
    {
      "id": "version-valid",
      "name": "Version is valid semver",
      "assertions": [
        { "type": "version_semver" },
        { "type": "version_gte", "value": "1.0.0" }
      ]
    },
    {
      "id": "status-active",
      "name": "Skill is active",
      "assertions": [
        { "type": "status_is", "value": "active" },
        { "type": "not_deprecated" }
      ]
    },
    {
      "id": "tools-appropriate",
      "name": "Tool restrictions are appropriate",
      "assertions": [
        { "type": "has_tool", "value": "Read" },
        { "type": "excludes_tool", "value": "Bash", "message": "Bash not needed for this skill" }
      ]
    },
    {
      "id": "no-todos",
      "name": "No TODO comments in SKILL.md",
      "assertions": [
        { "type": "content_not_contains", "text": "TODO" },
        { "type": "content_not_contains", "text": "FIXME" }
      ]
    }
  ]
}
```

---

## Best Practices

### 1. Test IDs
- Use kebab-case: `structure-valid`, `tools-restricted`
- Be descriptive: `required-fields` not `test-1`
- Group related tests: `trigger-basic`, `trigger-advanced`

### 2. Test Coverage
Minimum recommended tests:
- Structure validation (files exist)
- Frontmatter completeness
- Version format
- Lifecycle status
- Tool restrictions

### 3. Assertion Messages
Add custom messages for clarity:
```json
{
  "type": "excludes_tool",
  "value": "Write",
  "message": "Read-only skill should not have Write access"
}
```

### 4. Skip When Appropriate
Mark tests as skipped when:
- Feature is in development
- Test is environment-specific
- Test is optional (documentation, etc.)

```json
{ "id": "optional-feature", "skip": true, "name": "..." }
```
