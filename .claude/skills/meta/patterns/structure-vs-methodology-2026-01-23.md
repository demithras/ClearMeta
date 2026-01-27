# Pattern: Structure vs Methodology Validation

**Date**: 2026-01-23
**Domain**: Skill Design / Quality Assurance
**Discovered during**: `/meta` analysis of whether skill-check should validate CLEAR META

---

## Problem

When building skill quality tools, there's a temptation to validate **methodology** (how a skill thinks) alongside **structure** (how a skill is organized).

This conflates two different concerns:
- **Structural quality**: Does the skill have required files, fields, tests, docs?
- **Methodological alignment**: Does the skill follow our decision frameworks?

## Example

```
# Structural check (appropriate for skill-check)
- [ ] Has SKILL.md with valid frontmatter
- [ ] Has tests.json
- [ ] No TODO markers

# Methodological check (NOT appropriate for skill-check)
- [ ] Implements CLEAR phases (C-L-E-A-R)
- [ ] Output follows CLEAR META format
- [ ] Uses L-labels on claims
```

A utility skill like `/commit` should pass structural checks but doesn't need CLEAR phases — it's not a decision framework.

## Solution

**Separation of concerns**:

| Concern | Responsibility | Enforcement |
|---------|----------------|-------------|
| Structure | skill-check | Automated checks |
| Methodology | Skill itself | Self-declared in SKILL.md |

Skills that implement CLEAR META document their conformance in a `CLEAR META Mapping` section within their own SKILL.md. This is:
- Self-describing (skill owns its methodology docs)
- Optional (not all skills need decision frameworks)
- Verifiable via `--manual` validation if needed

## Recommendation

**Don't add methodology checks to structural validators.**

- skill-check → validates *form* (files, fields, tests)
- CLEAR META → self-declared in each skill's SKILL.md
- Manual validation → catches behavioral/methodological issues

## Key Insight

A skill can be **high-quality** (passes all structural checks) without being **CLEAR-conformant**, and vice versa. These are orthogonal properties.

## Status

**Validated** — derived from `/meta` analysis, confirmed via separation of concerns principle.
