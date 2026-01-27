# Pattern: UX ≠ AX — Dual-Audience Skill Design

**Date**: 2026-01-23
**Domain**: Skill Design / Agent Experience
**Discovered during**: /meta self-analysis of output effectiveness

---

## Problem

Skills are often written for **human understanding** (UX) but consumed by **AI agents** (AX). These audiences have different needs:

| Audience | Needs | Failure Mode |
|----------|-------|--------------|
| **Humans (UX)** | Scannable, contextual, progressive disclosure | Too dense, overwhelming |
| **Agents (AX)** | Deterministic, explicit branching, parseable | Ambiguous prose, implicit logic |

A skill optimized for one audience may fail the other.

## Example

```markdown
# Human-readable (good UX, poor AX)
"If the decision is high-stakes, use Deep analysis. Otherwise, Quick is usually fine."

# Agent-parseable (good AX, acceptable UX)
IF input contains "critical"|"important"|"irreversible" → DEEP
ELSE → QUICK
```

Humans infer from context; agents need explicit decision trees.

## Solution

**Include both UX and AX sections in skills that agents will execute:**

1. **Prose sections** for human understanding (motivation, when to use, examples)
2. **Pseudocode/decision tree** for agent execution (explicit IF/THEN, numbered steps)

Place the "Agent Execution Guide" after conceptual sections but before meta-information (hierarchy, references).

## Validation

**Open question** *(hypothesis)*: Does adding an Agent Execution Guide actually improve agent execution reliability?

**Validation approach**: Track agent Task tool invocations of /meta over next 10 uses. Measure:
- Did agent follow depth selection correctly?
- Did agent complete C-L-E before A?
- Did agent terminate with CLEAR Check?

## Key Insight

A skill can be **readable** (high UX) yet **unreliable** (low AX) if agents must interpret prose. The fix is additive, not a trade-off — add pseudocode without removing prose.

## Status

**Hypothesis → Strengthened** — Pattern applied in /meta v2.10.0.

### Validation Log

| Date | Test | Result |
|------|------|--------|
| 2026-01-23 | Task agent: "SQLite vs PostgreSQL" | **PASS 6/6** — Agent followed depth selection, C-L-E-A-R order, L-labels, CLEAR Check |

**Next**: Accumulate 5+ more agent executions to move from "strengthened" to "validated".
