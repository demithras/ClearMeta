# CLEAR Framework: Detailed Reference

This document provides comprehensive guidance for the /meta skill using the CLEAR framework (Clarity-Legitimacy-Exit-Act-Review), including advanced heuristics, edge cases, and domain-specific applications.

---

## Table of Contents

0. [Philosophical Foundation: The CLEAR Cycle](#philosophical-foundation-the-clear-cycle)
1. [C-L-E Reflection Deep Dive](#c-l-e-reflection-deep-dive)
2. [Metric Generation Heuristics](#metric-generation-heuristics)
3. [Weight Assignment Strategies](#weight-assignment-strategies)
4. [Scoring Rubric Examples](#scoring-rubric-examples)
5. [Edge Cases and Special Situations](#edge-cases-and-special-situations)
6. [Domain-Specific Applications](#domain-specific-applications)
7. [Anti-Patterns to Avoid](#anti-patterns-to-avoid)

---

## Philosophical Foundation: The CLEAR Cycle

### The Core Insight

The /meta skill is built on the **CLEAR framework** — a complete decision-action-learning cycle:

> **"Think CLEAR. Act CLEAR. Stay CLEAR."**

```
C → L → E → A → R → (next cycle)
```

| Phase | Mode | Question | Output |
|-------|------|----------|--------|
| **C**larity | Reflection | What is what? | Structure map |
| **L**egitimacy | Reflection | How do I know? | Labeled claims |
| **E**xit Condition | Reflection | When is enough? | Stopping criteria |
| **A**ct | Execution | What works best? | Decision + plan |
| **R**eview | Learning | What happened? | Learnings for next cycle |

### The Two Modes Within CLEAR

CLEAR contains two distinct cognitive modes:

**Reflection Mode (C, L, E)**: The ontological/epistemic mode where we examine, map, and validate understanding.

**Execution Mode (A)**: The operational/practical mode where we select and implement action.

**Learning Mode (R)**: The retrospective mode where we capture what actually happened.

### Why This Structure Works

| Problem | CLEAR Solution |
|---------|----------------|
| Analysis paralysis | E (Exit) forces bounded reflection |
| Blind action | C, L required before A |
| Repeated mistakes | R mandatory after every A |
| Infinite recursion | Authorization checkpoint between E and A |

### The Authorization Checkpoint

The key innovation is the **explicit checkpoint** between reflection and action:

```
┌─────────────────────────────────┐
│    EXECUTION AUTHORIZED?        │
├─────────────────────────────────┤
│ [✓] C: Structure mapped         │
│ [✓] L: Claims labeled           │
│ [✓] E: Exit condition set       │
├─────────────────────────────────┤
│ → PROCEED TO ACTION             │
└─────────────────────────────────┘
```

This checkpoint:
- Prevents premature action (all C, L, E must complete)
- Stops infinite analysis (once E is set, must proceed)
- Creates accountability (explicit authorization)

### The Learning Loop

R (Review) closes the cycle by feeding learnings back to C:

```
... → A → R → C (next cycle) → L → E → A → R → ...
```

This ensures:
- Mistakes become improvements
- Models get updated based on outcomes
- The organization learns, not just decides

---

## C-L-E Reflection Deep Dive

### C — Clarity: The Five Dimensions

#### 1. Context
**Purpose**: Understand the situation surrounding the decision

**Questions to ask:**
- What triggered this decision? Why now?
- What's the timeline pressure?
- What's happened before that's relevant?
- What's the organizational/project state?
- What external factors are at play?

**Red flags to watch for:**
- Decisions being rushed without clear urgency
- Historical context being ignored
- External pressures not being acknowledged

#### 2. Assumptions
**Purpose**: Surface hidden beliefs that may be wrong

**Techniques:**
- **Assumption reversal**: What if the opposite were true?
- **Naive questioning**: Why do we believe X?
- **Constraint testing**: Is this limit real or assumed?

**Common hidden assumptions:**
- "We need to build this ourselves"
- "Users want more features"
- "The current approach is fundamentally sound"
- "We have enough information to decide"

#### 3. Constraints
**Purpose**: Map the real boundaries of the decision space

**Types of constraints:**
| Type | Examples |
|------|----------|
| **Hard** | Budget ceiling, legal requirements, physical laws |
| **Soft** | Team preferences, organizational culture, conventions |
| **Self-imposed** | "We always do it this way", unnecessary standards |
| **Hidden** | Unspoken expectations, political considerations |

**Constraint validation questions:**
- Who set this constraint? Can they change it?
- What happens if we violate it?
- Is this constraint permanent or temporary?

#### 4. Stakeholders
**Purpose**: Understand who cares and what they need

**Stakeholder mapping:**
```
           High Influence
                 │
    Keep         │        Key Players
    Satisfied    │        (primary focus)
                 │
    ─────────────┼─────────────
                 │
    Monitor      │        Keep
    (minimal)    │        Informed
                 │
           Low Influence

    Low Interest ←───────→ High Interest
```

**For each stakeholder:**
- What do they want from this decision?
- What are they afraid of?
- What would success look like to them?
- What's their definition of failure?

#### 5. Systemic Factors
**Purpose**: See second and third-order effects

**Systems thinking questions:**
- What precedent does this set?
- How does this interact with other initiatives?
- What feedback loops might this create?
- Who else will this affect downstream?
- What will this look like in 6 months? 2 years?

**Common systemic blind spots:**
- Technical debt accumulation
- Team morale effects
- Precedent-setting for future decisions
- Cross-team dependencies
- Customer expectation setting

---

## Metric Generation Heuristics

### Core Principle
Every metric should emerge from Phase 1 analysis. Never use generic metrics that could apply to any decision.

### Metric Generation Process

1. **Review Phase 1 outputs**
   - What constraints were identified?
   - What do stakeholders care about?
   - What systemic factors matter?

2. **Draft candidate metrics (aim for 7-10)**
   - One metric per key constraint
   - One metric per stakeholder need
   - One metric per major risk

3. **Consolidate and prioritize**
   - Merge overlapping metrics
   - Remove metrics that don't differentiate tactics
   - Select final 5 that capture the core trade-offs

### Metric Quality Checklist

- [ ] **Specific**: Would someone else interpret this the same way?
- [ ] **Measurable**: Can we actually score tactics on this?
- [ ] **Differentiating**: Will tactics score differently on this?
- [ ] **Relevant**: Does this connect to Phase 1 insights?
- [ ] **Independent**: Not redundant with other metrics?

### Domain-Specific Metric Libraries

#### Software Architecture Decisions
- Migration complexity (effort to transition)
- Operational burden (ongoing maintenance)
- Scalability ceiling (maximum capacity)
- Team ramp-up time (learning curve)
- Vendor lock-in risk (portability)
- Integration surface area (touching points)
- Failure isolation (blast radius)
- Observability support (debugging ease)

#### Project Planning Decisions
- Time-to-first-value (early wins)
- Resource contention risk (bottlenecks)
- Dependency stability (external risks)
- Scope clarity (requirement precision)
- Stakeholder consensus (alignment)
- Reversibility cost (pivot ability)
- Momentum preservation (team flow)

#### Technology Selection
- Ecosystem maturity (libraries, tools)
- Talent availability (hiring pool)
- Performance characteristics (speed, memory)
- Security posture (vulnerability history)
- Documentation quality (learning resources)
- Community activity (support, updates)
- Enterprise readiness (compliance, support)

#### Process/Workflow Decisions
- Adoption friction (change resistance)
- Feedback latency (learning speed)
- Error recovery cost (mistake handling)
- Process visibility (transparency)
- Iteration velocity (change speed)
- Cognitive load (mental overhead)
- Exception handling (edge cases)

---

## Weight Assignment Strategies

### Strategy 1: Constraint-Driven
Start with hard constraints, assign highest weights to metrics that measure constraint compliance.

```
Hard constraint metrics: 25-35% each
Soft constraint metrics: 15-25% each
Nice-to-have metrics: 10-15% each
```

### Strategy 2: Stakeholder-Driven
Weight by stakeholder power × interest.

```
Key player needs: 30-40% combined
Keep satisfied needs: 20-30% combined
Keep informed needs: 15-25% combined
Monitor needs: 10-15% combined
```

### Strategy 3: Risk-Driven
Weight by consequence of getting it wrong.

```
Catastrophic failure metrics: 25-35%
Major setback metrics: 20-25%
Minor issue metrics: 15-20%
Optimization metrics: 10-15%
```

### Strategy 4: Time-Horizon Driven
Weight by when the impact matters most.

```
Immediate impact (days): 20-30%
Short-term impact (weeks): 25-35%
Medium-term impact (months): 20-30%
Long-term impact (years): 15-25%
```

### Weight Validation Questions

1. If we could only optimize for ONE metric, which would it be? (Should have highest weight)
2. If this metric scored low, would we still consider the tactic? (Low weight if yes)
3. Do stakeholders agree on priority order? (Adjust if not aligned)
4. Do weights sum to exactly 100%?

---

## Scoring Rubric Examples

### Generic Rubric
| Score | Meaning | Characteristics |
|-------|---------|-----------------|
| 95-100 | Exceptional | Best possible outcome, rare |
| 85-94 | Excellent | Notably above average |
| 75-84 | Good | Solid, meets expectations well |
| 65-74 | Adequate | Acceptable, some room for improvement |
| 55-64 | Marginal | Just barely acceptable |
| 45-54 | Poor | Below acceptable, notable concerns |
| 35-44 | Bad | Significant problems |
| 0-34 | Unacceptable | Deal-breaker territory |

### Specific Rubric: "Migration Complexity"
| Score | Meaning |
|-------|---------|
| 90+ | Trivial migration, mostly configuration |
| 75-89 | Straightforward, well-documented path |
| 60-74 | Moderate effort, some manual work |
| 45-59 | Significant effort, data transformation needed |
| 30-44 | Major undertaking, expect surprises |
| <30 | Effectively a rewrite |

### Specific Rubric: "Team Familiarity"
| Score | Meaning |
|-------|---------|
| 90+ | Team has production experience, experts available |
| 75-89 | Team has used it, comfortable |
| 60-74 | Some team members familiar, others need training |
| 45-59 | Team has adjacent experience, new but learnable |
| 30-44 | Completely new to team, significant ramp-up |
| <30 | Exotic technology, hard to find resources |

### Scoring Calibration Tips

1. **Anchor first**: Score the best and worst tactics first on each metric
2. **Use relative scoring**: Compare tactics to each other, not abstract ideals
3. **Document uncertainty**: Note when scores are estimates vs. measured
4. **Avoid clustering**: If all scores are 65-75, you're not differentiating

---

## Edge Cases and Special Situations

### When Tactics Tie (Within 3%)
1. **Prefer reversibility**: Choose the option easier to undo
2. **Prefer simplicity**: Choose the option with fewer moving parts
3. **Prefer momentum**: Choose the option that builds on existing work
4. **Break ties with meta-metric**: Add a 6th tiebreaker metric

### When One Tactic Dominates
If one tactic wins every metric, either:
- Other tactics are strawmen (regenerate real alternatives)
- Analysis is biased (get external perspective)
- There really is a clear winner (proceed with confidence)

### When Best Score is Low (<60%)
All options are poor. Consider:
- Are we solving the right problem?
- Are constraints too tight? (Revisit Phase 1)
- Do we need more creative tactics?
- Is "do nothing" an option?

### When Stakeholders Disagree on Weights
1. Run analysis with different weight sets
2. Identify which weight assumptions change the outcome
3. Focus stakeholder discussion on those specific priorities
4. Document the disagreement and chosen resolution

### Incomplete Information
- Note explicitly which scores are uncertain
- Consider sensitivity analysis (what if this score is wrong?)
- Favor tactics that are robust to uncertainty
- Flag information gathering as potential first step

---

## Domain-Specific Applications

### Architecture Decision Records (ADRs)
META output can directly populate ADR structure:
- Context Map → ADR Context section
- Candidate Tactics → ADR Options section
- Scoring Matrix → ADR Decision Matrix
- Recommended → ADR Decision
- Implementation Plan → ADR Consequences

### Build vs Buy Decisions
**Suggested Metrics:**
1. Total cost of ownership (5-year view)
2. Time-to-production capability
3. Customization requirements fit
4. Vendor stability/lock-in risk
5. Strategic differentiation value

### Technical Debt Prioritization
**Suggested Metrics:**
1. Developer friction reduction
2. Incident risk reduction
3. Feature velocity improvement
4. Blast radius of change
5. Knowledge distribution (bus factor)

### Hiring Decisions
**Suggested Metrics:**
1. Technical skill match
2. Culture/team fit
3. Growth trajectory
4. Role flexibility
5. Hiring timeline impact

---

## Anti-Patterns to Avoid

### 1. Generic Metrics Syndrome
**Bad**: Using the same 5 metrics for every decision
**Good**: Deriving metrics fresh from Phase 1 each time

### 2. Confirmation Bias
**Bad**: Scoring to make preferred option win
**Good**: Scoring before knowing which tactic you prefer

### 3. False Precision
**Bad**: "Tactic A scores 73.7% vs 73.4% for B"
**Good**: "Within margin of error, essentially tied"

### 4. Metric Overload
**Bad**: 10+ metrics diluting what matters
**Good**: 5 carefully chosen metrics covering key trade-offs

### 5. Weight Gaming
**Bad**: Adjusting weights until preferred option wins
**Good**: Locking weights before scoring

### 6. Skipping C-L-E
**Bad**: Jumping straight to tactics and metrics
**Good**: Completing Clarity, Legitimacy, Exit before Act

### 7. Analysis Paralysis
**Bad**: Endless refinement of C and L
**Good**: E (Exit) forces bounded reflection — then Act

### 8. Skipping R (Review)
**Bad**: Moving to next decision without capturing learnings
**Good**: Always complete R before starting next CLEAR cycle

### 9. Unlabeled Claims
**Bad**: Treating hypotheses as facts, beliefs as models
**Good**: Every claim gets L-label (fact/model/hypothesis/heuristic/belief)

---

## Quick Reference: CLEAR Checklist

### C — Clarity Checklist
- [ ] Identified the core decision/object
- [ ] Mapped context (why now, timeline, history)
- [ ] Mapped structure (objects, processes, roles, levels)
- [ ] Listed constraints (hard, soft, self-imposed)
- [ ] Identified stakeholders (mapped by influence × interest)
- [ ] Considered systemic factors (second-order effects)

### L — Legitimacy Checklist
- [ ] Every key claim labeled (fact/model/hypothesis/heuristic/belief)
- [ ] Surfaced assumptions (tested "obvious" beliefs)
- [ ] Confidence levels assigned
- [ ] Synthesized key insights (3-5 bullets)

### E — Exit Condition Checklist
- [ ] Defined what constitutes "decision made"
- [ ] Set time/scope boundary
- [ ] Identified success criteria
- [ ] Specified when to abandon approach

### A — Act Checklist
- [ ] Authorization checkpoint passed (C, L, E complete)
- [ ] Generated 3-5 distinct tactics
- [ ] Created 5 task-specific metrics from C-L-E
- [ ] Assigned weights totaling 100%
- [ ] Documented weight rationale
- [ ] Scored each tactic on each metric (0-100)
- [ ] Calculated MetaScores correctly
- [ ] Identified clear winner or handled tie
- [ ] Provided concrete implementation steps

### R — Review Checklist (After Implementation)
- [ ] Captured actual outcome vs exit condition
- [ ] Documented surprises (unexpected results)
- [ ] Noted delta between L-claims and reality
- [ ] Extracted learnings for next cycle
- [ ] Fed insights back to C of next cycle

### Output Quality Checklist
- [ ] All CLEAR phases present
- [ ] L-labels on all key claims
- [ ] E-condition is binary/bounded
- [ ] Metrics connect to C-L-E insights
- [ ] Weights reflect actual priorities
- [ ] Scores use full range appropriately
- [ ] Recommendation justified by labeled claims
- [ ] Implementation steps are actionable
