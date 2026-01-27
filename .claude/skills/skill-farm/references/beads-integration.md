# Beads Integration for Skill Development

This document describes how `/skill-farm` integrates with Beads issue tracking for skill development workflows.

---

## Overview

When the `--beads` flag is used with skill commands, the tool automatically creates and manages Beads issues to track skill development work.

---

## Activation

Beads integration is activated by:

1. **Explicit flag**: `--beads` on any command
2. **Project detection**: If `.beads/` directory exists in current project
3. **Config setting**: `beads.auto_create: true` in skill config

---

## Issue Types and Labels

### Labels

| Label | Applied To | Purpose |
|-------|------------|---------|
| `skill-dev` | Development tasks | Core implementation work |
| `skill-test` | Test-related issues | Test creation and failures |
| `skill-deploy` | Deployment issues | Deployment and versioning |
| `skill-bug` | Bug reports | Bugs discovered in skills |
| `skill-docs` | Documentation | Documentation tasks |

### Issue Types

| Type | When Used |
|------|-----------|
| `feature` | New skill creation (epic) |
| `task` | Implementation subtasks |
| `bug` | Test failures, reported issues |

---

## Command Integration

### `/skill-farm create --beads`

Creates an epic with subtasks for new skill development.

**Issues Created**:

```
Epic: [Skill] my-new-skill development
├── Task: Implement core functionality for my-new-skill
├── Task: Write tests for my-new-skill
└── Task: Document my-new-skill skill
```

**Beads Commands**:

```bash
# Create epic
bd create --title="[Skill] my-new-skill development" \
          --type=feature \
          --priority=2 \
          --assignee=claude

# Create implementation task
bd create --title="Implement core functionality for my-new-skill" \
          --type=task \
          --priority=2 \
          --assignee=claude

# Create test task
bd create --title="Write tests for my-new-skill" \
          --type=task \
          --priority=2 \
          --assignee=claude

# Create docs task
bd create --title="Document my-new-skill skill" \
          --type=task \
          --priority=3 \
          --assignee=claude

# Set dependencies
bd dep add <test-task-id> <impl-task-id>
bd dep add <docs-task-id> <impl-task-id>
```

---

### `/skill-farm test` (on failure)

Creates bug issues for each test failure.

**Example**:

```bash
# Test output shows failure
✗ tools-restricted: Tool restrictions respected
  └─ FAILED: excludes_tool "Write"

# Beads issue created
bd create --title="[Bug] Test failure in my-skill: tools-restricted" \
          --type=bug \
          --priority=2 \
          --assignee=claude
```

**Issue Content**:

```
Title: [Bug] Test failure in my-skill: tools-restricted

Description:
Test case `tools-restricted` failed in skill `my-skill`.

Assertion: excludes_tool "Write"
Expected: Write not in allowed-tools
Actual: allowed-tools contains Write

To reproduce:
  /skill-farm test ~/.claude/skills/my-skill
```

---

### `/skill-farm deploy --beads`

Creates deployment tracking issue.

```bash
bd create --title="[Deploy] my-skill v1.2.0 to global" \
          --type=task \
          --priority=1 \
          --assignee=claude
```

On successful deployment:
```bash
bd close <deploy-issue-id> --reason="Deployed successfully"
```

---

### `/skill-farm deprecate --beads`

Creates tracking issue for deprecation.

```bash
bd create --title="[Deprecate] old-skill - 30 day grace period" \
          --type=task \
          --priority=3 \
          --assignee=claude
```

---

## Workflow Patterns

### Pattern 1: New Skill Development

```bash
# 1. Create skill with beads tracking
/skill-farm create my-new-skill --template=standard --beads

# 2. Work on implementation (beads tracks via existing tasks)
bd update beads-xxx --status=in_progress
# ... implement skill ...
bd close beads-xxx

# 3. Write tests
bd update beads-yyy --status=in_progress
# ... write tests.json ...
bd close beads-yyy

# 4. Run tests
/skill-farm test my-new-skill
# If failures: bug issues auto-created

# 5. Deploy
/skill-farm deploy my-new-skill --to=global --beads

# 6. Document
bd update beads-zzz --status=in_progress
# ... write docs ...
bd close beads-zzz
```

---

### Pattern 2: Bug Fix Workflow

```bash
# 1. Test reveals bug
/skill-farm test my-skill
# Output: ✗ validation-test: FAILED
# Auto-creates: beads-abc "[Bug] Test failure..."

# 2. Work on fix
bd update beads-abc --status=in_progress
# ... fix the bug ...

# 3. Verify fix
/skill-farm test my-skill
# Output: ✓ validation-test: PASSED

# 4. Close bug
bd close beads-abc --reason="Fixed validation logic"

# 5. Deploy patch
/skill-farm upgrade my-skill --patch
/skill-farm deploy my-skill --to=global
```

---

### Pattern 3: Skill Upgrade

```bash
# 1. Create upgrade tracking
bd create --title="[Upgrade] my-skill 1.x → 2.0" \
          --type=feature \
          --priority=2

# 2. Create subtasks
bd create --title="Implement breaking changes for v2" --type=task
bd create --title="Update tests for v2 API" --type=task
bd create --title="Write migration guide" --type=task

# 3. Execute upgrade
/skill-farm upgrade my-skill --major
# ... implement changes ...

# 4. Test and deploy
/skill-farm test my-skill
/skill-farm deploy my-skill --to=global

# 5. Close tracking issues
bd close beads-xxx beads-yyy beads-zzz
```

---

## Auto-Close Rules

The following events trigger automatic issue closing:

| Event | Closes | Condition |
|-------|--------|-----------|
| All tests pass | Bug issues for that skill | Bug was test failure |
| Deploy succeeds | Deploy tracking issue | Issue type is deploy |
| Archive completes | Deprecation tracking | Status was deprecated |

---

## Issue Linking

### Link to Skill

Issues reference the skill path in their description:

```
Skill: ~/.claude/skills/my-skill/
Command: /skill-farm test my-skill
```

### Link to Tests

Test failure bugs include test case ID:

```
Test Case: tools-restricted
File: ~/.claude/skills/my-skill/tests.json
```

---

## Configuration

### Skill-Level Config

In skill's frontmatter:

```yaml
beads:
  auto_create: true
  labels: ["skill-dev", "my-project"]
  default_assignee: claude
```

### Global Config

In `~/.claude/skills/meta/skill/config.yaml`:

```yaml
beads:
  enabled: true
  auto_close_on_success: true
  create_bugs_on_test_failure: true
  default_labels: ["skill-dev"]
```

---

## Best Practices

### 1. Use Epics for New Skills

Always create an epic for new skill development:
- Provides high-level tracking
- Groups related subtasks
- Shows overall progress

### 2. Granular Subtasks

Break work into small, closeable tasks:
- "Implement X function"
- "Add Y assertion type"
- "Write tests for Z"

### 3. Close Promptly

Close issues as soon as work completes:
- Keeps project board accurate
- Enables dependency tracking
- Shows real progress

### 4. Link Commits

Reference beads IDs in commits:
```bash
git commit -m "Implement skill validation

Closes beads-abc"
```

### 5. Review Before Archive

Before archiving a skill:
```bash
bd list --status=open | grep skill-name
```
Ensure all related issues are closed.

---

## Troubleshooting

### Issues Not Creating

1. Check `.beads/` directory exists
2. Verify `bd` command is available
3. Check beads sync status: `bd sync --status`

### Duplicate Issues

1. Search before creating: `bd list | grep "skill-name"`
2. Use consistent naming: `[Type] skill-name: description`

### Missing Labels

Labels are created on first use. If missing:
```bash
# Labels are just text in beads, no pre-creation needed
bd create --title="..." --labels="skill-dev,skill-test"
```
