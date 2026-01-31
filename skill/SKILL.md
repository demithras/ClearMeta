---
name: meta
version: 3.1.0
description: "Strategic decision analysis using CLEAR META framework. Use for architecture decisions, technology selection, strategic trade-offs."
allowed-tools: [Read, Glob, Grep, Bash, WebSearch, WebFetch, Task, TaskCreate, TaskUpdate, TaskList, Write]
lifecycle:
  status: active
  created_at: "2026-01-21T00:00:00Z"
  updated_at: "2026-01-31"
history:
  - version: "3.1.0"
    date: "2026-01-31"
    changes: "Added Agent Execution Guide (AX compliance), MetaScore formula, gamification integration with /gm"
  - version: "3.0.0"
    date: "2026-01-26"
    changes: "Major simplification: 445 → ~100 lines. Removed multi-agent orchestration (Claude handles natively). Kept CLEAR phases, L-labels, state blocks."
---

# /meta — CLEAR META Decision Framework

> **TL;DR**: Strategic decision analysis. Get structured recommendation with scored options.

---

## Quick Start

```
/meta <question>               # Auto-selects depth
/meta --depth=quick <question> # Force quick (~30s)
/meta --depth=deep <question>  # Force deep analysis
/meta --plan "<criteria>"      # Exit criteria → task plan
```

---

## When to Use

| Use for | Skip for |
|---------|----------|
| Architecture decisions | Trivial choices |
| Technology selection | Information lookup |
| Strategic trade-offs | Already-decided directions |

---

## CLEAR Phases

| Phase | Purpose | Output |
|-------|---------|--------|
| **C** | Gather context | Situation map |
| **L** | Tag claims with confidence | L-labeled claims *(fact/model/hypothesis/heuristic/belief)* |
| **E** | Define "done when" | Exit criteria |
| **A** | Generate tactics, score | Recommendation with MetaScore |
| **R** | Capture learnings | /retro when significant |

**Formula**: C-L-E (reflection) → A (action) → R (review)

---

## Output Format

```markdown
## CLEAR: [Title]

**C** — [Context summary]
**E** — [Exit criterion]

**Key Claims** (L-labeled):
- [claim] *(fact)*
- [claim] *(hypothesis)*

**Options**:
| Option | Score | Pros | Cons |
|--------|-------|------|------|
| A | 78% | ... | ... |
| B | 65% | ... | ... |

**→ Recommendation: [Option A]** (MetaScore: 78%)

⚡ DO THIS NOW: [immediate action]

📋 CLEAR: C✓ L✓ E✓ A✓ R○ | Next: [action]
```

---

## Depth Selection

| Signals | Depth |
|---------|-------|
| Simple, reversible | **Quick** |
| "compare", "vs", options defined | **Comparative** |
| "critical", "important", irreversible | **Deep** |
| Obvious answer | **Skip** |

---

## Flags

| Flag | Description |
|------|-------------|
| `--depth=quick\|deep\|comparative` | Force depth |
| `--plan` | Convert exit criteria to task plan |
| `--persist` | Create Beads issues (with --plan) |

---

## CLEAR Check (Required Exit)

Every invocation ends with:

```
📋 CLEAR: C✓ L✓ E✓ A✓ R○ | Next: [action]
```

**R○ pending** is normal — R✓ requires `/retro` invocation.

**State block** (for agent continuity):
```
<!-- meta:state
depth: quick
recommendation: "Option A"
clear: {C: done, L: done, E: done, A: done, R: pending}
next: "implement recommendation"
/meta:state -->
```

---

## MetaScore Formula

MetaScore = weighted assessment of option viability:

```
MetaScore = (
    feasibility × 0.3 +      # Can we actually do this?
    value × 0.3 +            # Does it solve the problem?
    risk_inverse × 0.2 +     # (1 - risk_level)
    complexity_inverse × 0.2 # (1 - complexity)
) × 100

Where each factor is 0-1:
- feasibility: resources available, skills present, time ok
- value: solves core problem, meets exit criteria
- risk: what could go wrong, reversibility
- complexity: how many moving parts, dependencies
```

**Quick heuristics:**
- 90%+ = Low risk, high value, simple — just do it
- 75-89% = Good option with minor concerns
- 60-74% = Viable but has trade-offs
- <60% = Significant concerns, consider alternatives

---

## Agent Execution Guide

```
1. PARSE input:
   IF --depth flag → forced_depth = flag_value
   IF --plan flag → plan_mode = true
   question = remaining input

2. SELECT depth (if not forced):
   IF question contains "critical|important|irreversible" → depth = deep
   IF question contains "compare|vs|options" → depth = comparative
   IF question is simple/reversible → depth = quick
   DEFAULT → depth = quick

3. EXECUTE CLEAR phases:

   ═══════════════════════════════════════════════════════════════
   C — CONTEXT:
   ═══════════════════════════════════════════════════════════════

   3.1 GATHER relevant information:
       IF depth == deep:
           Use Read, Glob, Grep to explore codebase
           Use WebSearch if external info needed
       ELSE:
           Use conversation context + stated facts

   3.2 OUTPUT: "**C** — [1-2 sentence context summary]"

   ═══════════════════════════════════════════════════════════════
   L — LEGITIMACY (Label claims):
   ═══════════════════════════════════════════════════════════════

   3.3 IDENTIFY key claims in the analysis
   3.4 LABEL each claim:
       - *(fact)* — verifiable, objective
       - *(model)* — established mental model
       - *(hypothesis)* — testable assumption
       - *(heuristic)* — rule of thumb
       - *(belief)* — subjective opinion

   3.5 OUTPUT: "**Key Claims** (L-labeled):" + bulleted claims

   ═══════════════════════════════════════════════════════════════
   E — EXIT CRITERIA:
   ═══════════════════════════════════════════════════════════════

   3.6 DEFINE "done when":
       - What specific outcome marks completion?
       - Must be verifiable

   3.7 OUTPUT: "**E** — [exit criterion]"

   ═══════════════════════════════════════════════════════════════
   A — ACTION (Generate options):
   ═══════════════════════════════════════════════════════════════

   3.8 GENERATE 2-4 distinct options
   3.9 FOR EACH option:
       CALCULATE MetaScore using formula above
       IDENTIFY pros and cons

   3.10 OUTPUT options table + recommendation
   3.11 OUTPUT "⚡ DO THIS NOW: [immediate action]"

   ═══════════════════════════════════════════════════════════════
   R — REVIEW (placeholder):
   ═══════════════════════════════════════════════════════════════

   3.12 R phase = /retro (separate invocation)
   3.13 Mark R○ (pending) in CLEAR check

4. OUTPUT CLEAR check:
   "📋 CLEAR: C✓ L✓ E✓ A✓ R○ | Next: [action]"

5. OUTPUT state block:
   <!-- meta:state
   depth: {depth}
   recommendation: "{chosen option}"
   metascore: {score}
   clear: {C: done, L: done, E: done, A: done, R: pending}
   next: "{next action}"
   /meta:state -->

6. IF --plan flag:
   CONVERT exit criteria into task breakdown
   OUTPUT numbered steps
```

---

## Gamification Integration

After completing /meta analysis, XP flows to soul system:

| Action | XP | Recipient |
|--------|-----|-----------|
| Decision made | +5 | Architect soul |
| Deep analysis | +10 | Architect soul |
| Pattern discovered | +20 | Explorer + Scholar souls |

**Hook:** At end of significant /meta usage, update `D:/meta/agents/architect.soul.json`:
- Increment `stats.decisions_made`
- Add to `history[]`

---

## References

- Methodology: `references/methodology.md`
- Agent architecture: `references/agents.md` (for --depth=deep)
