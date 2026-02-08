---
name: meta
version: 3.1.0
description: "Strategic decision analysis using CLEAR META framework. Use for architecture decisions, technology selection, strategic trade-offs."
allowed-tools: [Read, Glob, Grep, Bash, WebSearch, WebFetch, Task, TaskCreate, TaskUpdate, TaskList]
lifecycle:
  status: active
  created_at: "2026-01-21T00:00:00Z"
history:
  - version: "3.1.0"
    date: "2026-02-08"
    changes: "Added --dual flag: self-ensemble analysis (context-rich + fresh-eyes + merge). Science: MPSC +23% comprehensiveness."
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
/meta --dual <question>        # Self-ensemble: two perspectives + merge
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
| `--dual` | Self-ensemble: run with full context AND fresh eyes, then merge |
| `--plan` | Convert exit criteria to task plan |
| `--persist` | Create Beads issues (with --plan) |

---

## CLEAR Check (Required Exit)

Every invocation ends with:

```
📋 CLEAR: C✓ L✓ E✓ A✓ R○ | Next: [action]
```

**R○ pending** is normal — R✓ requires `/retro` invocation.

When `--dual` is used:
```
📋 CLEAR: C✓ L✓ E✓ A✓ R○ | DUAL: P1✓ P2✓ M✓ | Next: [action]
```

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

## Self-Ensemble: `--dual` Mode

When `--dual` flag is present, run a 3-pass analysis to reduce blind spots:

### Pass 1: Context-Rich Analysis (default CLEAR)

Run the standard CLEAR phases (C-L-E-A) using all available project context, conversation history, and codebase knowledge. This is the normal `/meta` flow.

Save: `pass1_recommendation`, `pass1_options`, `pass1_claims`.

### Pass 2: Fresh-Eyes Analysis

Launch a sub-agent with **zero project context** to analyze the same question from first principles:

```
Task(
  subagent_type = "general-purpose",
  model = "sonnet",
  description = "Fresh-eyes CLEAR analysis",
  prompt = """You are a strategic analyst doing a CLEAR META decision analysis.
  You have NO prior context about the system or project.
  Analyze from first principles only. Use WebSearch if needed.

  Question: {question}

  Produce:
  1. Context summary (C)
  2. Key claims with confidence labels: fact/model/hypothesis/heuristic/belief (L)
  3. Exit criteria (E)
  4. 2-4 options with MetaScore (0-100) for each (A)
     MetaScore = (feasibility*0.3 + value*0.3 + (1-risk)*0.2 + (1-complexity)*0.2) * 100
  5. Your recommendation with rationale

  Format as structured markdown with ## headers."""
)
```

### Pass 3: Merge

Compare both analyses and produce a synthesis:

```markdown
## Dual-Perspective Synthesis

**Agreements** (high confidence - both perspectives converge):
- [points where both analyses agree]

**Disagreements** (investigate - different biases surface):
- Pass 1 (context-rich): [claim/recommendation]
- Pass 2 (fresh eyes): [different claim/recommendation]
- Resolution: [which is more likely correct and why]

**Unique Insights**:
- Only Pass 1 found: [leveraging deep system knowledge]
- Only Pass 2 found: [fresh perspective, no anchoring]

**Enriched Recommendation**: [final recommendation incorporating both]
**Confidence**: [higher/lower than single-pass, with reason]
```

### Why This Works

The context-rich pass leverages deep project knowledge but is prone to **anchoring bias** - it over-indexes on what it already knows. The fresh-eyes pass starts from scratch and catches things the first pass assumed away. Merging the two produces more comprehensive analysis than either alone.

Based on Multi-Perspective Self-Consistency (MPSC) research: ensemble diversity from different reasoning contexts improves comprehensiveness by ~23%.

---

## References

- Methodology: `references/methodology.md`
- Agent architecture: `references/agents.md` (for --depth=deep)
