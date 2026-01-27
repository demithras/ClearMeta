# Extensions Reference

*Optional integrations for power users.*

---

## Pattern Library

Over time, build a library of decision patterns and outcomes. This improves both decision quality and learning.

### Pattern Structure

```yaml
pattern:
  id: "tech-choice-001"
  domain: "Technology Selection"
  question: "React vs Vue for dashboard project"
  date: "2024-01-15"
  depth: "deep"

decision:
  chosen: "React"
  metascore: 82.5%
  runner_up: "Vue (79.2%)"
  key_metrics: ["Team familiarity", "Ecosystem maturity", "Hiring pool"]

outcome:
  status: "implemented"
  actual_result: "Successful, shipped on time"
  surprises: "Vue's composition API would have been cleaner for our use case"
  would_change: "Weight 'code elegance' higher next time"

learning:
  insight: "Team familiarity trumps theoretical elegance for deadline-driven projects"
  reusable: true
```

### Using the Pattern Library

1. **Before analysis**: Search for similar past decisions
2. **During metrics**: Reference which metrics mattered in similar cases
3. **After implementation**: Record actual outcomes
4. **Periodic review**: Update weights based on what actually predicted success

### Pattern Matching Prompt (for Researcher agent)

```
Search Pattern Library for decisions similar to: [CURRENT_QUESTION]
Match on: domain, stakeholder types, constraint profile, risk level
Return: Top 3 similar patterns with outcomes
```

### Building Your Library

Store patterns in: `~/.claude/skills/meta/patterns/`
- One YAML file per decision
- Naming: `{domain}-{date}-{short-desc}.yaml`
- Review quarterly to prune outdated patterns

---

## Beads Integration

Track strategic decisions using Beads issue tracking for persistence across sessions.

### When Issues Are Created

| Depth | Auto-Create | Manual Flag |
|-------|:-----------:|:-----------:|
| **Deep META** | ✓ Automatic | N/A |
| **Quick META** | — | `--beads` flag |
| **Comparative** | — | `--beads` flag |
| **Skip** | — | — |

**Rationale**: Deep META indicates high-stakes decisions worth tracking. Quick/Comparative are lower-stakes and opt-in.

### Issue Structure

When a decision is tracked, create a beads issue with:

```bash
bd create \
  --title="META Decision: [Short description]" \
  --type=task \
  --priority=2 \
  --assignee=claude
```

**Issue body contains:**
- **Decision**: Chosen tactic name
- **MetaScore**: Final score (e.g., 82.0%)
- **Runner-up**: Second-best option with score
- **Key Metrics**: Top 3 weighted metrics that drove the decision
- **Implementation Plan**: Numbered steps from META output

### Example Issue Content

```markdown
## META Decision: Infrastructure vs Microservices

**Chosen**: Infrastructure First (MetaScore: 82.0%)
**Runner-up**: Modular Monolith (74.5%)

**Key Metrics**:
1. Risk of Failure (30%) — scored 90
2. Time-to-Value (25%) — scored 85
3. Team Capacity Fit (20%) — scored 95

**Implementation Plan**:
1. Week 1-2: Audit CI/CD pipeline, implement parallel tests
2. Week 3-4: Database query optimization
3. Month 3-6: Measure and re-evaluate
```

### Outcome Tracking

When the decision outcome is known, close the issue with an outcome comment:

```bash
bd close <issue-id> --reason="Outcome: [actual result]. Prediction accuracy: [match/partial/miss]. Learning: [key insight]"
```

**Example**:
```bash
bd close beads-042 --reason="Outcome: CI/CD improvements reduced deploy time 4wks→1wk. Prediction: MATCH. Learning: 80% of slowness was test parallelization, not architecture."
```

### Workflow Integration

```
┌─────────────────────────────────────────────────────────────────────┐
│                      /meta BEADS WORKFLOW                           │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  1. Run /meta (Deep)                                                │
│         │                                                           │
│         ▼                                                           │
│  2. Decision made ──► Auto-create beads issue                       │
│         │                    │                                      │
│         ▼                    ▼                                      │
│  3. Implement ◄──────── Track in issue                              │
│         │                                                           │
│         ▼                                                           │
│  4. Outcome known                                                   │
│         │                                                           │
│         ▼                                                           │
│  5. bd close --reason="Outcome: ..."                                │
│         │                                                           │
│         ▼                                                           │
│  6. (Optional) Create pattern in patterns/                          │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

### Labels

Apply these labels to META decision issues:
- `meta-decision` — All tracked decisions
- `depth:deep` or `depth:quick` — Analysis depth
- `domain:{value}` — Domain area (e.g., `domain:architecture`, `domain:technology`)
