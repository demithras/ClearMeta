# Skill Hierarchy: Meta Plugin v1.0

> **This document is the canonical reference for how skills relate to each other.**
> Update this when adding skills or changing responsibilities.

---

## Core Principle

**CLEAR is the universal framework. Skills are specialized implementations.**

```
┌─────────────────────────────────────────────────────────────────┐
│                         META PLUGIN v1.0                         │
│              (5 skills, focused on unique value)                 │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │  /meta                                                    │   │
│  │  Framework definer — CLEAR, L-labels, decisions, --plan   │   │
│  └──────────────────────────────────────────────────────────┘   │
│                              │                                   │
│         ┌────────────────────┼────────────────────┐             │
│         ▼                    ▼                    ▼             │
│   ┌──────────┐        ┌──────────┐        ┌──────────┐         │
│   │/skill-   │        │/skill-   │        │/next     │         │
│   │farm      │        │check     │        │          │         │
│   │          │        │          │        │          │         │
│   │Lifecycle │        │Quality   │        │Work      │         │
│   │mgmt      │        │analysis  │        │tracking  │         │
│   └──────────┘        └──────────┘        └──────────┘         │
│         │                                                       │
│         ▼                                                       │
│   ┌──────────┐                                                  │
│   │/retro    │                                                  │
│   │          │                                                  │
│   │Learnings │                                                  │
│   │capture   │                                                  │
│   └──────────┘                                                  │
└─────────────────────────────────────────────────────────────────┘
```

---

## Skill Inventory

| Skill | Purpose | Key Capability |
|-------|---------|----------------|
| **`/meta`** | Strategic decisions + task planning | CLEAR framework, L-labels, `--plan` mode |
| **`/skill-farm`** | Skill lifecycle | CREATE, IMPROVE, ASSESS skills |
| **`/skill-check`** | Quality validation | Checklist-based analysis, smoke tests |
| **`/next`** | Work tracking | Beads integration, leaf task display |
| **`/retro`** | Learning capture | Session analysis, issue creation |

---

## Layer 0: Framework Definition

| Skill | Role | Owns |
|-------|------|------|
| **`/meta`** | **Framework definer** — CLEAR methodology, decisions, task planning | The "what" and "how" of CLEAR |

`/meta` is the **root skill**. It defines:
- CLEAR phases (C, L, E, A, R)
- META principle (Most Effective Tactics Available)
- L-labels (fact/model/hypothesis/heuristic/belief)
- Decision analysis with scoring
- Task planning (`--plan` flag)

**Key insight**: `/meta` handles both strategic analysis AND exit criteria → task conversion. The `--plan` flag absorbed former `/exit-plan` functionality.

---

## Layer 1: Utility Skills

| Skill | Function | Unique Value |
|-------|----------|--------------|
| **`/skill-check`** | Quality analysis | Checklist-based validation — honest pass/fail, no fake precision |
| **`/next`** | Work tracking | Beads integration — shows leaf tasks with feature paths |

These skills provide unique value that Claude doesn't do natively.

---

## Layer 2: Meta-Layer

| Skill | Role | Scope |
|-------|------|-------|
| **`/skill-farm`** | **Skill lifecycle manager** | CREATE, IMPROVE, ASSESS any skill |

`/skill-farm` is **meta-meta**: it manages the skill layer itself.

**Recursive relationship**: `/skill-farm` can improve `/meta`, using CLEAR methodology (from `/meta`) to do so.

---

## Layer 3: Review

| Skill | Role | Scope |
|-------|------|-------|
| **`/retro`** | **Learning capture** | Session analysis, skill/agent evaluation, issue creation |

`/retro` closes the CLEAR loop (R-phase) and feeds improvements back to `/skill-farm`.

---

## What Was Removed (v1.0 Release)

Skills removed because Claude does them natively:

| Removed | Reason | Native Capability |
|---------|--------|-------------------|
| `/clarify` | Claude asks clarifying questions naturally | Built-in conversational intelligence |
| `/legitimate` | Claude fact-checks claims automatically | WebSearch, Grep, Read tools |
| `/action` | Task tool already orchestrates agents | Task subagent spawning |

Skills deferred to v2:

| Deferred | Reason | Location |
|----------|--------|----------|
| `/threads` | Complex orchestration patterns, still alpha | `.claude/skills/_experimental/` |

Skills merged:

| Merged | Into | How |
|--------|------|-----|
| `/exit-plan` | `/meta --plan` | Flag-based invocation |

---

## Integration Points

| From | To | Integration |
|------|-----|-------------|
| `/meta` | `/retro` | Deep META ends with R-phase template |
| `/skill-farm` | `/retro` | IMPROVE requires `/retro` at end |
| `/next` | `/meta` | "Need strategic analysis" → suggest `/meta` |
| `/skill-check` | `/skill-farm` | Quality issues → IMPROVE suggestions |

---

## The Universal Exit: "Are we CLEAR?"

Every skill invocation ends with:

```
📋 CLEAR: C✓ L✓ E✓ A✓ R○ | Next: [action or /retro]
```

This pattern is defined in `/meta` and applies to ALL skills.

---

## Version History

| Version | Date | Changes |
|---------|------|---------|
| 2.0.0 | 2026-01-26 | v1.0 release structure: 5 skills, removed overkill, merged /exit-plan |
| 1.0.0 | 2026-01-23 | Initial hierarchy definition |
