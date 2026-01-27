# CLEAR META Methodology Reference

> This file contains the detailed methodology extracted from skill.md for progressive disclosure.
> For a quick overview, see the main skill.md file.

---

## Table of Contents

1. [CLEAR META Tactics by Phase](#clear-meta-tactics-by-phase)
2. [Depth Selection Details](#depth-selection-details)
3. [Output Format Templates](#output-format-templates)
4. [Authorization Checkpoint](#authorization-checkpoint)

---

## CLEAR META Tactics by Phase

Each CLEAR phase has multiple valid tactics. Select the most effective for your situation.

### C-META: Clarity Tactics

| Tactic | When to Use | Description |
|--------|-------------|-------------|
| **Full Context Map** | Complex/novel situations | Deep 5-dimension analysis (Context, Structure, Constraints, Stakeholders, Systemic) |
| **Constraint-First** | Time-boxed or resource-limited | Start with hard limits, derive scope from there |
| **Stakeholder-First** | Multi-party decisions | Map who cares and why before analyzing options |
| **Delta Analysis** | Familiar territory with changes | Compare to known baseline, focus on what's different |
| **Single-Point Focus** | Clear bottleneck | Zoom directly to the constraint that matters most |

**Default**: Full Context Map for Deep META, Constraint-First for Quick META.

#### Clarity Dimensions (for Full Context Map)

| Dimension | Key Questions |
|-----------|---------------|
| **Context** | What triggered this? Timeline? History? |
| **Structure** | What objects, processes, roles exist? What level? |
| **Constraints** | Time, budget, skills, dependencies, tech debt? |
| **Stakeholders** | Who's affected? What do they need? Conflicts? |
| **Systemic Factors** | Ripple effects? Precedents? Long-term implications? |

---

### L-META: Legitimacy Tactics

| Tactic | When to Use | Description |
|--------|-------------|-------------|
| **Full Label Audit** | High-stakes, contested claims | Label every claim, assess confidence for each |
| **Critical Claims Only** | Time-limited, clear domain | Focus on 3-5 claims that drive the decision |
| **Source Verification** | Unfamiliar domain, second-hand info | Trace each claim to primary source |
| **Data-Driven Validation** | Measurable outcomes available | Require numbers/evidence, reject anecdotes |
| **Assumption Surfacing** | Familiar domain (risk of blindspots) | List what you're assuming without evidence |

**Default**: Critical Claims Only for Quick META, Full Label Audit for Deep META.

#### L-Labels (Epistemic Categories)

| Label | Meaning | Confidence | Example |
|-------|---------|------------|---------|
| **fact** | Verified, measurable | High | "Server latency is 200ms" |
| **model** | Structured explanation | Medium-High | "Users churn due to onboarding friction" |
| **hypothesis** | Testable prediction | Medium | "Simplifying signup will reduce churn" |
| **heuristic** | Rule of thumb | Medium-Low | "Start with the simplest solution" |
| **belief** | Assumed, not verified | Low | "Users prefer dark mode" |

---

### E-META: Exit Tactics

| Tactic | When to Use | Description |
|--------|-------------|-------------|
| **Binary Checklist** | Clear, discrete criteria | Checkboxes that must all be true |
| **Metric Threshold** | Measurable outcomes | Numeric pass/fail boundaries |
| **Time-Box** | Uncertain scope, analysis paralysis risk | Hard deadline, best decision at that moment |
| **SMART Goal** | Formal planning context | Specific, Measurable, Achievable, Relevant, Time-bound |
| **Abort Conditions** | High-risk decisions | Define what would cause abandonment |

**Default**: Binary Checklist + Time-Box.

---

### A-META: Act Phase Details

#### Step 1: Generate Candidate Tactics

Brainstorm 3-5 distinct approaches. Checklist:
- [ ] Each tactic is actionable and concrete
- [ ] Tactics represent meaningfully different approaches
- [ ] At least one "conventional" and one "unconventional" option
- [ ] Each is feasible given constraints

#### Step 2: Create Dynamic Metrics

Generate 5 metrics specific to THIS task based on:
1. Constraints from C-META
2. Stakeholder needs
3. Risk factors
4. Success indicators
5. Strategic alignment

**Example Metrics by Domain:**

| Domain | Metrics |
|--------|---------|
| **Architecture** | Scalability headroom, Team familiarity, Migration complexity, Operational burden, Future flexibility |
| **Project Planning** | Time-to-value, Resource availability, Dependency risk, Stakeholder alignment, Reversibility |
| **Technology Choice** | Learning curve, Ecosystem maturity, Performance ceiling, Maintenance burden, Community support |
| **Process Design** | Adoption friction, Feedback loop speed, Error recovery, Transparency, Iteration cost |

#### Step 3: Assign Weights

Weights must sum to 100%. Patterns:

| Pattern | When to Use |
|---------|-------------|
| **Balanced** (15-25% each) | Roughly equal importance |
| **Focused** (one at 35%+) | Clear top priority |
| **Binary** (two at 35% each) | Two dominant factors |

#### Step 4: Score Tactics (0-100)

| Score | Meaning |
|-------|---------|
| 90-100 | Exceptional |
| 75-89 | Strong |
| 60-74 | Adequate |
| 40-59 | Marginal |
| 0-39 | Poor |

#### Step 5: Calculate MetaScore (Dual UX/AX)

```
MetaScore = Σ (metric_score × weight)
```

**Dual Score Format**: `MetaScore: 78% (UX: 82% | AX: 74%)`

| Dimension | Factors | Weight |
|-----------|---------|--------|
| **UX Score** | Clarity, actionability, visual hierarchy, human scannability | 50% |
| **AX Score** | Parseability, state recovery, determinism, explicit logic | 50% |

**UX Scoring Criteria** (0-100):
- Clarity of recommendation (is it obvious what to do?)
- Visual hierarchy (headers, tables, emphasis)
- Actionability (clear next steps)
- Appropriate detail level (not too sparse, not overwhelming)

**AX Scoring Criteria** (0-100):
- Structured output (tables > prose)
- Machine-parseable state blocks present
- Deterministic logic paths
- Explicit definitions (no implicit knowledge assumed)
- Recovery paths for errors

**Tie-Breaking** (within 3%): Prefer lower risk, higher reversibility, existing momentum.

---

### R-META: Review Tactics

| Tactic | When to Use | Description |
|--------|-------------|-------------|
| **L-Claim Validation** | Claims drove the decision | Compare predicted vs actual for each L-labeled claim |
| **Exit Condition Check** | Clear success criteria existed | Binary: did we meet the exit condition? |
| **Surprise Log** | Novel territory | Focus on what NO claim predicted |
| **Keep/Change/Add** | Improving the process | What worked? What to do differently? Missing? |
| **Metric Retrospective** | Quantitative decisions | Did weighted metrics predict success? |

**Default**: Keep/Change/Add for Quick META, L-Claim Validation + Keep/Change/Add for Deep META.

---

## Depth Selection Details

### Auto-Depth Selection

| Situation | Depth | Rationale |
|-----------|-------|-----------|
| Known path, no alternatives | **Skip** | Just execute |
| Simple choice, reversible | **Quick** | Fast analysis sufficient |
| Options pre-defined, need scoring | **Comparative** | Skip tactic generation |
| High-stakes, irreversible, multi-stakeholder | **Deep** | Full analysis warranted |

### Auto-Upgrade Triggers (Quick → Deep)

- User says "important", "critical", "high-stakes"
- Decision is irreversible (infrastructure, contracts, hiring)
- Multiple conflicting stakeholders detected

### Quick-Exit Triggers (Skip entirely)

- One obvious answer
- User already decided
- Pure information request
- "just do X", "quick question"

**Expected distribution**: ~70% Quick, ~20% Skip, ~10% Deep

---

## Output Format Templates

### Quick META Format (~25 lines)

```markdown
## CLEAR META Quick: [Decision Title]

**C** — [One-sentence context]
**E** — [Exit: what makes this done]

**Key Claims**:
- [Claim 1] *(fact/model/hypothesis)*
- [Claim 2] *(fact/model/hypothesis)*
- [Claim 3] *(belief/heuristic)*

**→ Recommendation: [Winning Tactic]** (MetaScore: XX% — UX: XX% | AX: XX%)
- Runner-up: [Tactic B] (XX%) — [why not]

⚡ **DO THIS NOW**: [Immediate action]

---

📋 CLEAR: C✓ L✓ E✓ A✓ R○ | Next: [action or /retro]

<!-- meta:state
depth: quick
recommendation: "[Winning Tactic]"
scores: {meta: XX, ux: XX, ax: XX}
clear: {C: done, L: done, E: done, A: done, R: pending}
suggested_issues: []
next: "[Immediate action]"
/meta:state -->
```

### Deep META Format (~100 lines)

```markdown
## C-META — Clarity: Structure Map
*Tactic: [name]*

### Object Under Analysis
[Primary task/decision]

### Context Map
| Dimension | Analysis |
|-----------|----------|
| **Context** | [Situation and environment] |
| **Structure** | [Objects, processes, roles, levels] |
| **Constraints** | [Time, resources, dependencies] |
| **Stakeholders** | [Who is affected, what they need] |
| **Systemic Factors** | [Broader patterns, ripple effects] |

---

## L-META — Legitimacy: Knowledge Labels
*Tactic: [name]*

| Claim | Label | Confidence |
|-------|-------|------------|
| [Key claim 1] | fact/model/hypothesis/heuristic/belief | High/Med/Low |
| [Key claim 2] | ... | ... |

### Key Insights
- [Insight 1]
- [Insight 2]

---

## E-META — Exit Condition
*Tactic: [name]*

- [ ] [Criterion 1]
- [ ] [Criterion 2]
- [ ] [Time/scope boundary]

---

## A-META — Act: Most Effective Tactics Available

### Candidate Tactics
1. **[Tactic A]** — [Description]
2. **[Tactic B]** — [Description]
3. **[Tactic C]** — [Description]

### Metrics & Weights
| Metric | Weight | Rationale |
|--------|--------|-----------|
| [M1] | XX% | [Why] |
| [M2] | XX% | [Why] |
| [M3] | XX% | [Why] |
| [M4] | XX% | [Why] |
| [M5] | XX% | [Why] |

### Scoring Matrix
| Tactic | M1 | M2 | M3 | M4 | M5 | **MetaScore** |
|--------|:--:|:--:|:--:|:--:|:--:|:-------------:|
| A | -- | -- | -- | -- | -- | --.-% |
| B | -- | -- | -- | -- | -- | --.-% |
| C | -- | -- | -- | -- | -- | **--.-% ✓** |

### → Recommendation: [Tactic Name]
**MetaScore: XX% (UX: XX% | AX: XX%)**

**Rationale**: [2-3 sentences]

### Why Not Others
| Tactic | Weakness |
|--------|----------|
| [Runner-up] | [Gap] |

### Implementation Plan
⚡ **DO THIS NOW**: [Immediate action]

Then:
1. [Step 2]
2. [Step 3]

---

## R-META — Review (After Implementation)

- Exit met? [ ] fully [ ] partial [ ] no
- L-claims accurate? [Claim] → [✓/✗/~]
- Surprise: [unexpected]
- Keep: ___ / Change: ___ / Add: ___

---

📋 CLEAR: C✓ L✓ E✓ A✓ R○ | Next: implement step 1, then /retro

<!-- meta:state
depth: deep
recommendation: "[Tactic Name]"
scores: {meta: XX, ux: XX, ax: XX}
clear: {C: done, L: done, E: done, A: done, R: pending}
suggested_issues: []
next: "[Immediate action]"
/meta:state -->
```

---

## Authorization Checkpoint

Before proceeding from E to A, verify:

```
[✓] C: Structure mapped
[✓] L: Claims labeled
[✓] E: Exit condition set
→ PROCEED TO ACTION
```

This prevents:
- Premature action (all reflection must complete)
- Infinite analysis (once E is set, must proceed)

---

## References

- **Deep methodology**: `meta-framework.md`
- **Agent architecture**: `agents.md`
- **Extensions**: `extensions.md`
- **Templates**: `templates.md`
