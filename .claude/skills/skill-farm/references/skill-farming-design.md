# Skill Farming Architecture Design

> **Design Document for Meta Plugin v1.0 Release**
>
> Version: 0.1.0 (Draft)
> Date: 2026-01-23
> Status: Design Phase

---

## Executive Summary

`/skill-farm` is a cultivation-based skill management system that treats skills as living entities requiring ongoing care. Unlike forge metaphors (which imply finite creation), farming emphasizes:

- **Planting**: Seeds become skills over time
- **Growing**: Skills improve through use and feedback
- **Harvesting**: Skills are used when ripe, not before
- **Composting**: Deprecated skills return nutrients to the ecosystem

This design document specifies the architecture for the v1.0 release, enabling safe `/clear` operations and comprehensive skill lifecycle management.

---

## Core Philosophy

### The Farm Metaphor *(model)*

| Farm Concept | Skill Equivalent | Why It Matters |
|--------------|------------------|----------------|
| **Seed** | Skill idea/stub | Not every idea becomes a skill |
| **Seedling** | Draft skill | Fragile, needs protection |
| **Growing plant** | Active skill | Requires regular attention |
| **Ripe crop** | Production skill | Ready for harvest (heavy use) |
| **Fallow field** | Deprecated skill | Resting, may be revived |
| **Compost** | Archived skill | Nutrients return to ecosystem (learnings preserved) |

### Key Principles

1. **Growth over perfection** *(model)*: Skills improve through iteration, not upfront design
2. **Seasonal thinking** *(heuristic)*: Some skills are dormant, some are thriving, both are okay
3. **Ecosystem health** *(model)*: Individual skill health matters less than overall farm health
4. **Sustainable cultivation** *(heuristic)*: Don't over-plant (create too many skills) or neglect weeding (cleanup)

---

## Architecture Overview

```
┌─────────────────────────────────────────────────────────────────────────┐
│                        SKILL FARM ARCHITECTURE                          │
├─────────────────────────────────────────────────────────────────────────┤
│                                                                         │
│  ┌─────────────┐    ┌─────────────┐    ┌─────────────┐                 │
│  │   NURSERY   │───►│   FIELDS    │───►│   HARVEST   │                 │
│  │   (draft)   │    │  (active)   │    │ (production)│                 │
│  └─────────────┘    └─────────────┘    └─────────────┘                 │
│        │                  │                   │                         │
│        │ plant            │ tend              │ harvest                 │
│        ▼                  ▼                   ▼                         │
│  ┌──────────────────────────────────────────────────────────────┐      │
│  │                    INVENTORY REGISTRY                         │      │
│  │  ┌─────────┬─────────┬─────────┬─────────┬─────────────────┐ │      │
│  │  │ Skill   │ Status  │ Health  │ Usage   │ Dependencies    │ │      │
│  │  ├─────────┼─────────┼─────────┼─────────┼─────────────────┤ │      │
│  │  │ meta    │ active  │ 92%     │ 47/wk   │ none            │ │      │
│  │  │ clearing│ active  │ 78%     │ 23/wk   │ beads           │ │      │
│  │  │ old-tool│ fallow  │ 45%     │ 0/wk    │ deprecated-lib  │ │      │
│  │  └─────────┴─────────┴─────────┴─────────┴─────────────────┘ │      │
│  └──────────────────────────────────────────────────────────────┘      │
│        │                  │                   │                         │
│        │                  │ suggest           │                         │
│        │                  ▼                   │                         │
│        │         ┌─────────────┐              │                         │
│        │         │  SUGGESTION │              │                         │
│        │         │    ENGINE   │              │                         │
│        │         └─────────────┘              │                         │
│        │                                      │                         │
│        └──────────────────────────────────────┘                         │
│                          │                                              │
│                          ▼ compost                                      │
│                   ┌─────────────┐                                       │
│                   │   ARCHIVE   │                                       │
│                   │  (compost)  │                                       │
│                   └─────────────┘                                       │
│                                                                         │
└─────────────────────────────────────────────────────────────────────────┘
```

---

## 1. Skill Inventory Management

### 1.1 Scope Hierarchy

Skills exist at three scopes, searched in order:

| Scope | Location | Purpose | Override Behavior |
|-------|----------|---------|-------------------|
| **Session** | In-memory / temp | Experimental, ephemeral | Shadows project/global |
| **Project** | `.claude/skills/` | Project-specific tooling | Shadows global |
| **Global** | `~/.claude/skills/` | Shared across all projects | Base layer |

**Resolution algorithm** *(fact)*:
```
find_skill(name):
  1. Check session skills (in-memory)
  2. Check project skills (.claude/skills/<name>/)
  3. Check global skills (~/.claude/skills/<name>/)
  4. Return first match, or null
```

### 1.2 Inventory Schema

The inventory is stored as YAML for human readability and git tracking.

**Location**: `~/.claude/skills/.farm/inventory.yaml` (global) and `.claude/skills/.farm/inventory.yaml` (project)

```yaml
# .farm/inventory.yaml
version: "1.0"
last_updated: "2026-01-23T10:30:00Z"
farm_name: "meta-project"  # or "global" for ~/.claude

skills:
  meta:
    path: "meta/SKILL.md"
    scope: project
    status: active           # seed | seedling | growing | ripe | fallow | composted
    health_score: 92         # 0-100, computed from checks
    version: "2.6.0"
    created_at: "2026-01-15T00:00:00Z"
    last_improved: "2026-01-22T14:30:00Z"
    last_invoked: "2026-01-23T09:15:00Z"

    # Usage tracking
    usage:
      invocations_7d: 47
      invocations_30d: 182
      last_7d_trend: "stable"  # growing | stable | declining | dormant

    # Health signals
    health:
      completeness: 95       # from /skill-check
      smoke_pass: true
      manual_validated: "2026-01-22"
      open_issues: 0
      friction_points: []

    # Dependencies
    dependencies:
      requires: []            # skills this skill needs
      required_by: ["clearing"]  # skills that need this skill
      tools: ["Read", "Glob", "Grep", "Bash", "Task", "AskUserQuestion"]

    # Improvement queue
    pending_improvements:
      - id: "imp-001"
        description: "Add template library for common domains"
        source: "retrospection"
        priority: "P3"
        created: "2026-01-20"

  clearing:
    path: "clearing/SKILL.md"
    scope: project
    status: growing
    health_score: 78
    # ... similar structure

  old-experimental:
    path: ".archive/old-experimental/SKILL.md"
    scope: project
    status: composted
    health_score: null  # not applicable for archived
    archived_at: "2026-01-10"
    archived_reason: "Superseded by /clearing"
    learnings_preserved: true  # compost nutrients extracted

# Aggregate farm metrics
farm_health:
  total_skills: 6
  active: 4
  dormant: 1
  composted: 1
  avg_health: 83
  needs_attention: ["clearing"]  # skills below threshold
```

### 1.3 Inventory Commands

| Command | Purpose |
|---------|---------|
| `bd farm inventory` | Show all skills with status |
| `bd farm inventory --scope=project` | Filter by scope |
| `bd farm inventory --status=growing` | Filter by lifecycle status |
| `bd farm inventory --needs-attention` | Show skills needing work |

**Output format**:
```
SKILL FARM: meta-project
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Farm Health: 83/100 (4 active, 1 dormant, 1 composted)

GROWING (Active)                          Health    Usage/7d
──────────────────────────────────────────────────────────────
  meta                    v2.6.0          92%       47 ▬▬▬▬▬
  clarification           v1.2.0          85%       31 ▬▬▬▬
  skill-farming           v3.4.0          88%       28 ▬▬▬
  retrospection           v1.0.0          75%       12 ▬▬

NEEDS ATTENTION
──────────────────────────────────────────────────────────────
  clearing                v1.1.0          78%       23 ▬▬▬
  └─ [!] Manual validation expired (>7 days)
  └─ [!] 2 pending improvements queued

FALLOW (Dormant)
──────────────────────────────────────────────────────────────
  skill-checking          v1.7.0          dormant   0
  └─ Last invoked: 14 days ago

COMPOSTED (Archived)
──────────────────────────────────────────────────────────────
  old-experimental        v0.3.0          archived  —
  └─ Learnings: ~/.claude/skills/.archive/old-experimental/LEARNINGS.md
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## 2. Skill Suggestion System

### 2.1 When to Suggest *(model)*

The suggestion engine recommends skills when context signals alignment. This enables "right tool, right time" behavior.

**Trigger Detection Algorithm**:

```
suggest_skill(user_input, context):
  candidates = []

  # 1. Keyword matching (low confidence)
  for skill in active_skills:
    if any(keyword in user_input for keyword in skill.triggers):
      candidates.append((skill, "keyword", 0.3))

  # 2. Intent classification (medium confidence)
  intent = classify_intent(user_input)  # decision | exploration | task | reflection
  intent_skills = {
    "decision": ["meta"],
    "exploration": ["clarification"],
    "task": ["clearing"],
    "reflection": ["retrospection"]
  }
  for skill in intent_skills.get(intent, []):
    candidates.append((skill, "intent", 0.6))

  # 3. Context signals (high confidence)
  if context.just_completed_task and not context.did_retro:
    candidates.append(("retrospection", "context", 0.8))
  if context.ambiguity_detected:
    candidates.append(("clarification", "context", 0.85))
  if context.multi_task_mentioned:
    candidates.append(("clearing", "context", 0.75))

  # 4. Return best candidate above threshold
  candidates.sort(key=lambda x: x[2], reverse=True)
  if candidates and candidates[0][2] >= 0.5:
    return candidates[0]
  return None
```

### 2.2 Trigger Patterns by Skill

| Skill | Keyword Triggers | Intent Signals | Context Signals |
|-------|------------------|----------------|-----------------|
| **meta** | "should I", "which is better", "trade-off", "decide" | Decision-making language | Multiple options mentioned |
| **clarification** | "not sure", "what do you mean", "confused", "unclear" | Question-heavy, vague scope | Ambiguous requirements |
| **clearing** | "tasks", "need to do", "then I'll", "multiple things" | List-like input | > 2 items mentioned |
| **retrospection** | "done", "finished", "completed", "learned" | Past tense, completion | Task just closed |
| **skill-farming** | "skill", "improve", "create skill", "skill broken" | Meta-skill language | Skill file mentioned |
| **skill-checking** | "check skill", "analyze skill", "skill quality" | Quality assessment | Before deployment |

### 2.3 Suggestion Format

When a skill is suggested, output:

```
💡 This looks like a decision between approaches.
   → Try: /meta "Should I use Redis or Memcached?"

   [Skip suggestion: just say "no" or continue with your request]
```

**Suggestion rules** *(heuristic)*:
- Maximum 1 suggestion per turn
- Don't suggest if user already invoked a skill this turn
- Don't suggest same skill twice in 5 turns
- Always allow skip without friction

### 2.4 Suggestion Command

**Syntax**: `/skill-farm suggest`

Explicitly ask for a skill recommendation based on current context:

```
User: I need to set up the database, configure auth, deploy to staging, and then test.

/skill-farm suggest

→ Output:
  Analyzing context...

  Detected: Multiple sequential tasks with dependencies

  Recommended: /clearing
  Rationale: You mentioned 4 tasks with implicit ordering.
             /clearing can create beads issues with auto-detected dependencies.

  Would you like to run: /clearing "set up database, configure auth, deploy to staging, test"
  [y/n]
```

---

## 3. Improvement Tracking

### 3.1 Friction Point Detection

Friction points are signals that a skill needs improvement. They're detected through:

| Source | Detection Method | Auto-capture? |
|--------|------------------|---------------|
| **Error output** | Skill produces error message | Yes |
| **User correction** | User says "no, I meant..." after skill output | Yes |
| **Abandon rate** | User doesn't use skill output | Yes (heuristic) |
| **Explicit feedback** | User says "this skill should..." | Yes |
| **Retrospection** | `/retro` captures improvement idea | Yes |
| **Manual report** | User runs `/skill-farm report <skill>` | No |

### 3.2 Friction Point Schema

```yaml
friction_points:
  - id: "fp-001"
    skill: "clearing"
    timestamp: "2026-01-22T14:30:00Z"
    type: "user_correction"  # error | correction | abandon | feedback | retro | manual
    severity: "medium"       # low | medium | high | critical

    context:
      invocation: "/clearing fix bug, add tests, deploy"
      output_snippet: "Created 3 issues..."
      user_response: "No, deploy should be blocked by tests"

    analysis:
      root_cause: "Dependency detection missed test→deploy relationship"
      affected_feature: "Dependency Detection"
      suggested_fix: "Add 'deploy' to input signals that require tested code"

    status: "queued"         # detected | queued | in_progress | resolved | wont_fix
    improvement_id: null     # linked when work begins
```

### 3.3 Improvement Queue

The improvement queue prioritizes work across all skills.

**Location**: `~/.claude/skills/.farm/improvements.yaml`

```yaml
# .farm/improvements.yaml
version: "1.0"
last_updated: "2026-01-23T10:30:00Z"

queue:
  - id: "imp-001"
    skill: "clearing"
    title: "Improve dependency detection for deploy tasks"
    description: "Deploy tasks should auto-detect dependency on test tasks"

    source: "friction_point"
    source_id: "fp-001"

    priority: "P2"           # P1 (blocking) | P2 (important) | P3 (nice-to-have)
    effort: "small"          # small (<1hr) | medium (1-4hr) | large (>4hr)

    created: "2026-01-22"
    assignee: "claude"       # claude | human | unassigned

    tags: ["dependency-detection", "clearing"]

    # Links
    beads_issue: "meta-xyz"  # if tracked in beads
    friction_points: ["fp-001", "fp-003"]  # related friction

  - id: "imp-002"
    skill: "meta"
    title: "Add template library for common decision types"
    description: "Pre-built templates for tech choices, architecture decisions, etc."
    source: "retrospection"
    source_id: "retro-2026-01-20"
    priority: "P3"
    effort: "medium"
    created: "2026-01-20"
    assignee: "unassigned"
    tags: ["templates", "meta"]
```

### 3.4 Queue Commands

| Command | Purpose |
|---------|---------|
| `/skill-farm queue` | Show all pending improvements |
| `/skill-farm queue --skill=clearing` | Filter by skill |
| `/skill-farm queue --priority=P1` | Filter by priority |
| `/skill-farm queue --next` | Show single highest-priority item |

**Output format**:
```
IMPROVEMENT QUEUE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Total: 5 improvements (2 P1, 2 P2, 1 P3)

P1 — BLOCKING
──────────────────────────────────────────────────────────────
  [imp-007] skill-checking
  "Smoke test failing on new skills"
  └─ Source: error (3 occurrences)
  └─ Effort: small | Assignee: claude

P2 — IMPORTANT
──────────────────────────────────────────────────────────────
  [imp-001] clearing
  "Improve dependency detection for deploy tasks"
  └─ Source: friction (user correction)
  └─ Effort: small | Assignee: claude

  [imp-004] clarification
  "Question sets sometimes too long"
  └─ Source: retrospection
  └─ Effort: medium | Assignee: unassigned

P3 — NICE TO HAVE
──────────────────────────────────────────────────────────────
  [imp-002] meta
  "Add template library for common decision types"
  └─ Source: retrospection
  └─ Effort: medium | Assignee: unassigned

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Next action: /skill-farm improve skill-checking  (P1)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## 4. Integration with /clearing

### 4.1 The "Ready to /clear" Problem

`/clear` (session clear) should only happen when work state is clean. Skill-farming contributes to this by ensuring:

1. **No critical friction** — No P1 improvements blocking work
2. **Improvements documented** — Queued items won't be lost
3. **Health baseline met** — Active skills above threshold

### 4.2 Pre-Clear Health Check

**Command**: `/skill-farm health` (run automatically before `/clear` if configured)

```
PRE-CLEAR HEALTH CHECK
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Skill Health Summary
──────────────────────────────────────────────────────────────
  Active skills: 5
  Average health: 84%
  Skills below threshold: 1 (clearing @ 78%)

Improvement Queue Status
──────────────────────────────────────────────────────────────
  P1 (blocking): 0  ✓
  P2 (important): 2  — documented, can defer
  P3 (nice-to-have): 1  — documented, can defer

Session Friction Points
──────────────────────────────────────────────────────────────
  Detected this session: 2
  Captured to queue: 2  ✓
  Uncaptured: 0  ✓

VERDICT: ✓ SAFE TO CLEAR
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

All friction points documented. Queue will persist across sessions.
```

### 4.3 Clear Blockers

`/clear` should be BLOCKED (or warn) if:

| Condition | Severity | Resolution |
|-----------|----------|------------|
| P1 improvement exists | Block | Fix or downgrade to P2 |
| Uncaptured friction points | Warn | Run `/skill-farm capture` |
| Skill below 50% health | Warn | Run `/skill-check <skill>` |
| Improvement queue not synced | Block | Run `bd sync` |

### 4.4 Exit Criteria for Safe Clear *(fact — verifiable)*

- [ ] No P1 improvements in queue
- [ ] All friction points captured (detected = queued count)
- [ ] Inventory last_updated within session
- [ ] Improvements queue synced to disk

---

## 5. Commands Summary

### 5.1 Inventory Commands

| Command | Description |
|---------|-------------|
| `/skill-farm inventory` | Show all skills with status and health |
| `/skill-farm inventory --scope=<scope>` | Filter by session/project/global |
| `/skill-farm inventory --status=<status>` | Filter by lifecycle status |
| `/skill-farm inventory --needs-attention` | Show skills needing work |

### 5.2 Suggestion Commands

| Command | Description |
|---------|-------------|
| `/skill-farm suggest` | Get skill recommendation for current context |
| `/skill-farm suggest --for="<task>"` | Get recommendation for specific task |

### 5.3 Health Commands

| Command | Description |
|---------|-------------|
| `/skill-farm health` | Pre-clear health check |
| `/skill-farm health <skill>` | Detailed health for one skill |
| `/skill-farm health --fix` | Auto-fix safe issues |

### 5.4 Queue Commands

| Command | Description |
|---------|-------------|
| `/skill-farm queue` | Show improvement queue |
| `/skill-farm queue --next` | Show highest-priority item |
| `/skill-farm queue add <skill> "<description>"` | Manually add improvement |
| `/skill-farm queue resolve <id>` | Mark improvement complete |

### 5.5 Existing Commands (Enhanced)

| Command | Enhancement |
|---------|-------------|
| `/skill-farm create <name>` | Now registers in inventory |
| `/skill-farm improve <skill>` | Links to queue, captures learnings |

---

## 6. Data Storage

### 6.1 File Locations

```
~/.claude/skills/
├── .farm/
│   ├── inventory.yaml      # Global skill registry
│   ├── improvements.yaml   # Global improvement queue
│   ├── friction.yaml       # Friction point log
│   └── config.yaml         # Farm configuration
├── meta/
│   └── SKILL.md
├── clarification/
│   └── SKILL.md
└── ...

.claude/skills/               # Project-level
├── .farm/
│   ├── inventory.yaml      # Project skill registry (overrides global)
│   └── improvements.yaml   # Project improvement queue
├── clearing/
│   └── SKILL.md
└── ...
```

### 6.2 Sync Strategy

**Inventory sync** *(model)*:
1. On skill invocation: Update `last_invoked`, increment usage
2. On skill modification: Update `last_improved`, bump version
3. On health check: Refresh `health_score`
4. Periodic (hourly): Full inventory scan

**Improvement sync**:
1. On friction detection: Add to friction.yaml
2. On queue command: Sync to improvements.yaml
3. On `bd sync`: Include farm files in git commit

---

## 7. Integration Points

### 7.1 With /clearing

| Integration | Description |
|-------------|-------------|
| Pre-clear hook | `/clearing --complete` checks farm health |
| Task routing | Clearing can route skill-improvement tasks to queue |
| Dependency tracking | Skill improvements tracked as beads issues |

### 7.2 With /retro

| Integration | Description |
|-------------|-------------|
| Improvement capture | Retro "patterns worth saving" → improvement queue |
| Friction review | Retro prompts review of session friction |
| Learning preservation | Archived skills preserve retro insights |

### 7.3 With /skill-check

| Integration | Description |
|-------------|-------------|
| Health score source | Checking results feed health_score |
| Improvement recommendations | Checking suggestions → queue |
| Validation tracking | Manual validation updates inventory |

### 7.4 With /clarify

| Integration | Description |
|-------------|-------------|
| Ambiguity detection | Clarification can trigger suggestion |
| Skill scope clarity | Clarification for skill requirements |

### 7.5 With /meta

| Integration | Description |
|-------------|-------------|
| Skill decisions | "Which skill to use?" → meta analysis |
| Improvement prioritization | Queue priority disputes → meta |

---

## 8. Implementation Phases

### Phase 1: Foundation (MVP)

**Goal**: Basic inventory and queue functionality

- [ ] Implement inventory.yaml schema
- [ ] `/skill-farm inventory` command
- [ ] `/skill-farm queue` command (read-only)
- [ ] Register skills on create/improve

### Phase 2: Intelligence

**Goal**: Suggestion engine and friction detection

- [ ] Implement suggestion algorithm
- [ ] `/skill-farm suggest` command
- [ ] Basic friction detection (errors, corrections)
- [ ] Auto-add to queue from friction

### Phase 3: Integration

**Goal**: Connect with clearing and health checks

- [ ] `/skill-farm health` command
- [ ] Pre-clear health check integration
- [ ] Beads issue linking for improvements
- [ ] Queue sync with `bd sync`

### Phase 4: Polish

**Goal**: Refinement and ecosystem completion

- [ ] Usage tracking and trends
- [ ] Archive with learning preservation
- [ ] Cross-skill dependency visualization
- [ ] Farm health dashboard

---

## 9. Open Questions

| Question | Options | Recommendation |
|----------|---------|----------------|
| **Where to store inventory?** | YAML vs SQLite vs JSONL | YAML — human readable, git-friendly |
| **Friction capture granularity?** | Every error vs significant only | Significant only — avoid noise |
| **Suggestion threshold?** | 0.3 vs 0.5 vs 0.7 | 0.5 — balance helpfulness vs interruption |
| **Health score algorithm?** | Weighted average vs minimum | Weighted — one bad metric shouldn't dominate |
| **Sync frequency?** | On-demand vs periodic vs event-driven | Event-driven — efficient, accurate |

---

## 10. Success Metrics

### Quantitative *(fact — measurable)*

| Metric | Target | How Measured |
|--------|--------|--------------|
| Skill discovery rate | < 3 turns to find right skill | Log skill invocations vs attempts |
| Improvement capture rate | > 90% friction → queue | Compare detected vs queued |
| Queue turnover | > 50% P2 resolved in 7d | Track resolution dates |
| Pre-clear pass rate | > 95% health checks pass | Log check results |

### Qualitative *(hypothesis — to be validated)*

- Users feel confident running `/clear` without losing context
- Skill suggestions feel helpful, not interruptive
- Improvement queue prevents "known issues" from recurring
- Farm metaphor aids mental model of skill ecosystem

---

## Appendix A: Farm Terminology Mapping

| Traditional Term | Farm Term | Usage |
|------------------|-----------|-------|
| Create | Plant | `/skill-farm plant <name>` (alias for create) |
| Improve | Tend | `/skill-farm tend <skill>` (alias for improve) |
| Use/Invoke | Harvest | "Harvesting skill output" |
| Deprecate | Fallow | "Letting skill lie fallow" |
| Archive | Compost | "Composting learnings for future use" |
| Health check | Inspection | "Farm inspection before clear" |
| Suggestion | Almanac | "Skill almanac recommends..." |

---

## Appendix B: Related Documents

- `/Users/d_surchis/meta/.claude/skills/skill-farm/references/lifecycle-states.md` — State machine details
- `/Users/d_surchis/meta/.claude/skills/skill-farm/references/beads-integration.md` — Issue tracking integration
- `/Users/d_surchis/meta/.claude/skills/skill-farm/references/skill-analysis.md` — Quality metrics methodology
- `/Users/d_surchis/meta/.claude/skills/clearing/SKILL.md` — Task orchestrator integration
- `/Users/d_surchis/meta/.claude/skills/retro/SKILL.md` — Learning capture integration

---

*This document defines the architecture for skill-farming v1.0. Implementation work tracked via `/clearing` and beads issues.*
