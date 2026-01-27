# Skill Analysis Methodology

This document details the META-based methodology for analyzing Claude Code skill quality.

---

## Philosophy

> **"A skill is not just code — it's a contract with the user."**

Skill analysis evaluates how well a skill fulfills its contract across five dimensions:
1. Does it have everything it needs? (Completeness)
2. Can users understand it? (Clarity)
3. Does it do one thing well? (Scope)
4. Can it evolve over time? (Maintainability)
5. Does it play well with others? (Integration)

---

## The Five Metrics

### 1. Completeness (25%)

**What it measures**: Does the skill have all required components?

| Check | Points | Description |
|-------|:------:|-------------|
| SKILL.md exists | 10 | Core requirement |
| Valid frontmatter | 10 | Parseable YAML with required fields |
| name field | 5 | Skill identifier |
| version field | 5 | Semantic version |
| description field | 5 | One-line purpose |
| allowed-tools | 5 | Tool whitelist |
| lifecycle section | 10 | Status tracking |
| history section | 10 | Version changelog |
| references/ dir | 10 | Supporting docs |
| examples/ dir | 15 | Usage examples |
| tests.json | 15 | Validation tests |

**Scoring**:
- 90-100: All components present and well-structured
- 75-89: Core components present, some optional missing
- 60-74: Missing some recommended components
- <60: Missing critical components

---

### 2. Clarity (20%)

**What it measures**: How easily can users understand and use the skill?

| Check | Points | Description |
|-------|:------:|-------------|
| Clear trigger phrase | 15 | Matches skill name, unambiguous |
| Purpose in first paragraph | 15 | Immediately explains what it does |
| Command syntax documented | 15 | All sub-commands with syntax |
| Parameters explained | 15 | Clear parameter descriptions |
| Output format shown | 10 | What users will see |
| Error handling documented | 10 | How errors are reported |
| Examples provided | 20 | Real usage examples |

**Scoring**:
- 90-100: Could use with zero learning curve
- 75-89: Minor clarifications needed
- 60-74: Requires re-reading to understand
- <60: Confusing or incomplete documentation

**Clarity Red Flags**:
- Trigger phrase doesn't match skill name
- No examples section
- Parameters listed without descriptions
- Jargon without explanation

---

### 3. Scope (20%)

**What it measures**: Is the skill well-focused?

| Signal | Assessment |
|--------|------------|
| 1-3 sub-commands | Possibly too narrow (unless simple tool) |
| 4-8 sub-commands | Good scope |
| 9-15 sub-commands | May be too broad |
| >15 sub-commands | Likely should split |
| Multiple unrelated domains | Should definitely split |
| Single clear domain | Well-focused |

**Scope Analysis Questions**:
1. Can you describe the skill in one sentence?
2. Are all sub-commands related to one domain?
3. Could any sub-command be its own skill?
4. Does the name accurately reflect all functionality?

**Scoring**:
- 90-100: Perfect focus, does one thing excellently
- 75-89: Good focus, minor scope creep
- 60-74: Some unrelated functionality
- <60: Kitchen sink — should split

**Scope Patterns**:

| Pattern | Example | Assessment |
|---------|---------|------------|
| **Laser** | `/json-format` — only formats JSON | Excellent |
| **Family** | `/git-helper` — multiple git operations | Good |
| **Suite** | `/doc-tools` — PDF, Word, images | Consider splitting |
| **Kitchen Sink** | `/utils` — everything | Split immediately |

---

### 4. Maintainability (20%)

**What it measures**: Can the skill be updated and improved over time?

| Check | Points | Description |
|-------|:------:|-------------|
| Semantic versioning | 20 | Uses X.Y.Z format |
| Version > 0.x | 10 | Not pre-release |
| History section | 15 | Tracks changes |
| Meaningful changelog | 10 | Describes what changed |
| tests.json exists | 20 | Can validate changes |
| Tests pass | 10 | Currently working |
| Modular structure | 15 | refs/, examples/ separate |

**Scoring**:
- 90-100: Easy to update with confidence
- 75-89: Maintainable with some effort
- 60-74: Updates are risky
- <60: Changes likely to break things

**Maintainability Signals**:

| Good | Bad |
|------|-----|
| `version: "2.1.0"` | `version: "1"` |
| History with dates | No history |
| Tests cover core features | No tests |
| Modular references/ | Everything in SKILL.md |

---

### 5. Integration (15%)

**What it measures**: Does the skill work well with the broader ecosystem?

| Check | Points | Description |
|-------|:------:|-------------|
| No tool conflicts | 20 | Doesn't break other skills |
| Beads integration | 20 | Supports `--beads` flag |
| Dependencies documented | 15 | Lists required skills |
| No overlapping triggers | 20 | Unique trigger phrases |
| Standard tool usage | 15 | Uses Claude Code tools properly |
| Namespace appropriate | 10 | Under correct parent |

**Integration Analysis**:

```
┌─────────────────────────────────────────────────────────┐
│                   INTEGRATION CHECK                      │
├─────────────────────────────────────────────────────────┤
│  Skill A: /pdf-tools                                    │
│  Skill B: /document-processor                           │
│                                                         │
│  Conflict: Both handle PDF files                        │
│  Resolution: Merge or differentiate scope               │
└─────────────────────────────────────────────────────────┘
```

**Scoring**:
- 90-100: Seamless ecosystem citizen
- 75-89: Minor integration gaps
- 60-74: Some conflicts or missing integrations
- <60: Problematic in multi-skill environment

---

## MetaScore Calculation

```
MetaScore = (Completeness × 0.25) +
            (Clarity × 0.20) +
            (Scope × 0.20) +
            (Maintainability × 0.20) +
            (Integration × 0.15)
```

### Example Calculation

| Metric | Score | Weight | Weighted |
|--------|:-----:|:------:|:--------:|
| Completeness | 85 | 0.25 | 21.25 |
| Clarity | 92 | 0.20 | 18.40 |
| Scope | 78 | 0.20 | 15.60 |
| Maintainability | 88 | 0.20 | 17.60 |
| Integration | 65 | 0.15 | 9.75 |
| **MetaScore** | | | **82.6** |

---

## Recommendation Generation

Based on scores, generate prioritized recommendations:

### Priority Matrix

| Score Gap | Priority | Action Timeline |
|:---------:|:--------:|-----------------|
| >20 below average | P1 | Address immediately |
| 10-20 below average | P2 | Address in next version |
| 5-10 below average | P3 | Address when convenient |
| <5 below average | Low | Optional improvement |

### Common Recommendations

| Low Score Area | Typical Recommendation |
|----------------|------------------------|
| Completeness | Add examples/, tests.json |
| Clarity | Add usage examples, clarify triggers |
| Scope | Split into focused sub-skills |
| Maintainability | Add tests, improve versioning |
| Integration | Add beads support, document dependencies |

---

## Comparison Analysis

When comparing two skills:

1. **Calculate MetaScores** for both
2. **Identify winner** per metric
3. **Find learnings** — what can each learn from the other?
4. **Check conflicts** — do they overlap in scope?
5. **Recommend** — which to use for what purpose

### Comparison Output

```
Skill A (MetaScore: 82.6)  vs  Skill B (MetaScore: 78.2)

Strengths to Adopt:
- A → B: Better test coverage approach
- B → A: Superior examples/ structure

Conflicts Found:
- Both trigger on `/doc *` — namespace collision

Recommendation:
Use Skill A for [use case], Skill B for [other use case]
Consider merging into unified skill with clear sub-commands
```

---

## Automated Checks

The analysis script can automatically check:

- [ ] SKILL.md exists
- [ ] Frontmatter parses as valid YAML
- [ ] Required fields present
- [ ] Version is valid semver
- [ ] Directories exist (references/, examples/)
- [ ] tests.json exists and valid JSON
- [ ] No TODO/FIXME markers outside code blocks
- [ ] No template placeholders outside code blocks

Manual assessment required for:
- Clarity of documentation
- Scope appropriateness
- Integration quality
- Recommendation generation

---

## Evolution Tracking

Track skill quality over versions:

```yaml
analysis_history:
  - version: "1.0.0"
    date: "2026-01-15"
    metascore: 72.5
    notes: "Initial release"
  - version: "1.1.0"
    date: "2026-01-20"
    metascore: 82.6
    notes: "Added tests, examples"
    improvements:
      - completeness: +15
      - maintainability: +10
```

This enables:
- Tracking improvement over time
- Identifying regression
- Setting quality gates for deployment
