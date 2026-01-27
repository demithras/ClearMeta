# Skill Lifecycle States

This document defines the state machine for skill lifecycle management.

## State Definitions

### CREATED

**Entry conditions**: Skill directory created via `/skill-farm create`

**Characteristics**:
- Skill exists but has not been deployed
- May be in development/testing
- Not available for invocation by users

**Valid transitions**:
- → ACTIVE (via `deploy`)
- → (deleted) (via manual removal)

---

### ACTIVE

**Entry conditions**:
- Deployed via `/skill-farm deploy`
- Restored from ARCHIVED state

**Characteristics**:
- Fully functional and invocable
- Listed in skill discovery
- Receives updates and bug fixes

**Valid transitions**:
- → DEPRECATED (via `deprecate`)
- → ACTIVE (via `upgrade` - creates new version)

---

### DEPRECATED

**Entry conditions**:
- Explicitly deprecated via `/skill-farm deprecate`
- Auto-deprecated when superseded by new version

**Characteristics**:
- Still functional (backward compatibility)
- Shows warning on invocation
- Listed with deprecation notice
- 30-day grace period before archive eligibility

**Frontmatter changes**:
```yaml
lifecycle:
  status: deprecated
  deprecated_at: "2026-01-21T10:00:00Z"
  superseded_by: "new-skill@2.0.0"  # or null
  deprecation_reason: "Replaced by improved version"
```

**Valid transitions**:
- → ARCHIVED (via `archive`, after grace period)
- → ACTIVE (via restore/reactivate)

---

### ARCHIVED

**Entry conditions**:
- Archived via `/skill-farm archive` (after deprecation grace period)
- Force-archived via `--force` flag

**Characteristics**:
- Not invocable
- Not listed in standard skill discovery
- Preserved for reference and recovery
- Moved to `.archive/` directory (optional)

**Frontmatter changes**:
```yaml
lifecycle:
  status: archived
  archived_at: "2026-02-21T10:00:00Z"
```

**Valid transitions**:
- → ACTIVE (via `restore`)

---

## State Transition Diagram

```
                         ┌─────────────────────────────────────────────┐
                         │                                             │
                         ▼                                             │
    ┌─────────┐     ┌─────────┐     ┌────────────┐     ┌──────────┐   │
    │ CREATED │────►│ ACTIVE  │────►│ DEPRECATED │────►│ ARCHIVED │───┘
    └─────────┘     └────┬────┘     └────────────┘     └──────────┘
         │               │                                    │
         │               │ upgrade                            │
         │               ▼                                    │
         │          (new ACTIVE                               │
         │           version)                                 │
         │                                                    │
         ▼                                                    │
      [deleted]                                          [restore]
```

---

## Transition Rules

### create → deploy (CREATED → ACTIVE)

**Requirements**:
1. Valid SKILL.md with required frontmatter
2. All tests pass (if tests.json exists)
3. No name conflicts in target scope

**Actions**:
1. Copy skill to target directory
2. Set `lifecycle.status = "active"`
3. Set `lifecycle.created_at` if not already set

---

### active → deprecate (ACTIVE → DEPRECATED)

**Requirements**:
1. Skill must be in ACTIVE state
2. Reason should be provided (warning if not)

**Actions**:
1. Update `lifecycle.status = "deprecated"`
2. Set `lifecycle.deprecated_at = now()`
3. Set `lifecycle.deprecation_reason`
4. Set `lifecycle.superseded_by` (if provided)
5. Add history entry

---

### deprecated → archive (DEPRECATED → ARCHIVED)

**Requirements**:
1. Skill must be in DEPRECATED state
2. At least 30 days since deprecation (or `--force`)

**Actions**:
1. Update `lifecycle.status = "archived"`
2. Set `lifecycle.archived_at = now()`
3. Optionally move to `.archive/` directory
4. Add history entry

---

### archived → restore (ARCHIVED → ACTIVE)

**Requirements**:
1. Skill must be in ARCHIVED state
2. No active skill with same name exists

**Actions**:
1. Update `lifecycle.status = "active"`
2. Clear archived_at timestamp
3. Move back from `.archive/` if applicable
4. Add history entry

---

### active → upgrade (ACTIVE → new ACTIVE)

**Requirements**:
1. New version must be higher (semver)
2. All tests pass

**Actions on OLD version**:
1. Auto-deprecate (set status = "deprecated")
2. Set `superseded_by` to new version

**Actions on NEW version**:
1. Deploy with new version number
2. Set status = "active"
3. Add history entry with changelog

---

## Grace Period Policy

### Why 30 Days?

The deprecation grace period serves multiple purposes:

1. **User notification**: Time for users to discover deprecation
2. **Migration**: Time to update dependent skills/workflows
3. **Rollback safety**: Option to revert if issues arise
4. **Documentation**: Time to update any external references

### Bypassing Grace Period

Use `--force` flag only when:
- Skill has security vulnerabilities
- Skill is fundamentally broken
- No users depend on the skill
- Immediate replacement is available

---

## Version Compatibility

### Semver Interpretation

| Bump | When to Use | Backward Compatible |
|------|-------------|---------------------|
| MAJOR | Breaking changes to interface | No |
| MINOR | New features, no breaks | Yes |
| PATCH | Bug fixes only | Yes |

### Upgrade Paths

```
1.0.0 → 1.0.1  (patch) - Safe, auto-upgrade
1.0.0 → 1.1.0  (minor) - Safe, auto-upgrade
1.0.0 → 2.0.0  (major) - Requires explicit action
```

---

## Lifecycle Queries

### Check if skill can be archived
```bash
# Pseudo-logic
if skill.status == "deprecated":
    days_since = now() - skill.deprecated_at
    if days_since >= 30 or force:
        allow_archive()
    else:
        reject(f"Must wait {30 - days_since} more days")
else:
    reject("Skill must be deprecated first")
```

### Check if upgrade is valid
```bash
# Pseudo-logic
current = parse_semver(skill.version)
new = parse_semver(new_version)

if new > current:
    allow_upgrade()
elif new == current:
    reject("Version already exists")
else:
    reject("Cannot downgrade version")
```

---

## State Storage

State is stored in SKILL.md frontmatter, ensuring:

1. **Portability**: State travels with the skill
2. **Transparency**: Users can inspect state
3. **Version control**: State changes are tracked in git
4. **Simplicity**: No external database needed
