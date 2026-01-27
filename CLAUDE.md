# CLAUDE.md

Core principles for Claude Code using ClearMeta skills.

---

## About ClearMeta

ClearMeta is an **agentic meta framework** — skills, workflows, and patterns designed with Agent Experience (AX) in mind.

**Included Skills**:
- `/meta` — Strategic decision analysis using CLEAR framework
- `/next` — Show available work, pick by number
- `/retro` — Session retrospective with entity extraction
- `/skill-farm` — Skill lifecycle management
- `/skill-check` — Quality analysis with tiered checklists
- `/list-skills` — Discover all available skills
- `/canvas-gen` — Generate Obsidian Canvas from beads

---

## CLEAR Workflow

All skills follow the **CLEAR** methodology:

| Phase | Purpose |
|-------|---------|
| **C** — Context | Gather information and understand the task |
| **L** — L-labels | Tag claims with epistemic status |
| **E** — Exit | Define clear completion criteria |
| **A** — Action | Execute the task |
| **R** — Review | Retrospective and learning capture |

---

## L-labels (Epistemic Tags)

Tag claims with their epistemic status:

| Label | Meaning | Example |
|-------|---------|---------|
| **fact** | Verified, measurable | "Build takes 3 minutes" |
| **model** | Structured explanation | "Users churn due to friction" |
| **hypothesis** | Testable prediction | "Caching reduces latency 50%" |
| **heuristic** | Rule of thumb | "Prefer composition over inheritance" |
| **belief** | Assumed, not verified | "Users prefer dark mode" |

**Usage**: Add inline — `*(hypothesis)*` or `*(fact — measured 2024-01)*`

---

## Session Safety (CLEAR Check)

Every session ends with a safety check:

| Stage | Check |
|-------|-------|
| **C** | Context gathered? |
| **L** | L-labels on key claims? |
| **E** | Exit criteria defined? |
| **A** | Action completed? |
| **R** | Review/retro if significant? |

**Before ending session**: Verify git status → commit → push.

**Output format**:
```
✅ CLEAR — All work persisted. Safe to end session.
```

---

## Model Tier Selection

Default to smaller models for routine tasks:

| Model | Use For |
|-------|---------|
| **Opus** | Complex reasoning, architecture, ambiguous decisions |
| **Sonnet** | Most implementation, research, code changes |
| **Haiku** | Quick, straightforward tasks |

**Rule**: If a task can be described in a clear prompt, use a subagent.

---

## Workflow Chaining

Skills suggest next steps after completion:

| After... | Suggest... |
|----------|------------|
| `/meta` | Implementation or `/retro` |
| `/skill-farm create` | `/skill-check` |
| `/skill-farm improve` | `/retro` |
| Any significant work | `/retro` |

---

## Customization

This CLAUDE.md is a template. Extend it with:

- Project-specific conventions
- Team preferences
- Additional skills from `/skill-farm create`

---

*For detailed methodology, see [docs/methodology.md](docs/methodology.md)*
