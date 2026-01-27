# Pattern: Test Assertion Coupling

**Date**: 2026-01-23
**Domain**: Testing / Skill Development
**Discovered during**: `/skill-check` naming fix after verb-based RFC

---

## Problem

When using `content_contains` assertions in `tests.json` to verify documentation content, you create a **hidden coupling** between:
- Test assertions (exact strings to match)
- Documentation content (SKILL.md prose)

This coupling breaks silently when you rename things.

## Example

```json
// tests.json - checks for OLD name
{ "type": "content_contains", "text": "/skill-farming improve" }

// SKILL.md - already updated to NEW name
"→ /skill-farm improve my-skill"
```

Test passes grep check but assertions fail because strings don't match.

## Solution Options

| Approach | Trade-off |
|----------|-----------|
| **Accept coupling** | Simple, but remember to update tests when renaming |
| **Schema validation** | Check structure not strings — less fragile but less thorough |
| **Live invocation** | Test behavior not docs — best coverage but slower |
| **Rename checklist** | Manual process: SKILL.md, tests.json, scripts/, cross-refs |

## Recommendation

For skill development: **Accept the coupling + use rename checklist**.

Checklist for skill renames:
1. [ ] SKILL.md frontmatter `name` field
2. [ ] SKILL.md content (command examples, triggers)
3. [ ] tests.json (triggers, assertions)
4. [ ] scripts/*.sh (comments, greps, paths)
5. [ ] Cross-references in other skills

## Status

**Validated** — discovered during `/skill-check` v1.7.1 fix.
