# Skills Inventory

Complete inventory of ClearMeta skills for v1.0.0.

---

## Overview

| Skill | Version | Status | Purpose |
|-------|---------|--------|---------|
| `/meta` | 3.0.0 | Active | Strategic decision analysis using CLEAR framework |
| `/next` | 3.5.0 | Active | Show available work, pick by number |
| `/retro` | 2.3.0 | Active | Session retrospective with entity extraction |
| `/skill-farm` | 5.6.0 | Active | Skill lifecycle management |
| `/skill-check` | 1.9.0 | Active | Quality analysis with tiered checklists |
| `/list-skills` | 2.0.0 | Active | Discover all available skills |
| `/canvas-gen` | 1.0.0 | Active | Generate Obsidian Canvas from beads |

---

## Skill Details

### /meta — CLEAR Decision Framework

**Version**: 3.0.0 | **Status**: Active

Strategic decision analysis for architecture choices, technology selection, and trade-offs.

```bash
# Auto-select depth
/meta "Should we use REST or GraphQL?"

# Force quick analysis (~30s)
/meta --depth=quick "Which testing framework?"

# Force deep analysis
/meta --depth=deep "How should we architect the auth system?"

# Convert exit criteria to task plan
/meta --plan "Define API contract"
```

**Output**: Scored options with pros/cons, L-labeled claims, immediate action recommendation.

---

### /next — Work Selection

**Version**: 3.5.0 | **Status**: Active

Display all leaf-level tasks (unblocked, lowest-level) with feature paths. User picks by number.

```bash
# Show all available tasks
/next

# Filter to my assignments
/next --mine

# Filter to unassigned only
/next --unassigned
```

**Output**: Numbered list with scoring (Priority 40%, Assignment 30%, Type 20%, Recency 10%).

---

### /retro — Session Retrospective

**Version**: 2.3.0 | **Status**: Active

Auto-collect session data, analyze tooling effectiveness, extract entities, create improvement issues.

```bash
# Full retrospective
/retro

# Focus on specific work
/retro beads-abc

# Quick mode (minimal prompts)
/retro --quick

# Include all collected data
/retro --verbose
```

**Output**: Skill gaps, friction points, agent evaluation, entity extraction, improvement issues.

---

### /skill-farm — Skill Lifecycle

**Version**: 5.6.0 | **Status**: Active

Plant (create), grow (improve), harvest (commit), clear field (session close).

```bash
# Create new skill
/skill-farm create my-skill

# Improve existing skill
/skill-farm improve /meta

# Assess skill quality (AX scorecard)
/skill-farm assess /retro

# Branch global skill for project
/skill-farm branch /some-global-skill
```

**Output**: SKILL.md with YAML frontmatter, tests.json, AX validation.

---

### /skill-check — Quality Analysis

**Version**: 1.9.0 | **Status**: Active

Honest quality assessment using tiered pass/fail checklists. No fake precision.

```bash
# Full analysis
/skill-check /meta

# Compare two skills
/skill-check /meta --compare=/retro

# Smoke test only
/skill-check smoke /next

# Manual validation
/skill-check /retro --manual

# Test recommendations
/skill-check /canvas-gen --recommend
```

**Output**: Structure/Documentation/Quality/Integration checklists, lifecycle-aware thresholds.

---

### /list-skills — Skill Discovery

**Version**: 2.0.0 | **Status**: Active

Show all available skills across project and global scopes.

```bash
# List all skills
/list-skills

# Project skills only
/list-skills --scope=project

# Global skills only
/list-skills --scope=global

# Include experimental
/list-skills --all
```

**Output**: Table with name, scope, description, version. Scope indicators: 📁 project, 🌐 global.

---

### /canvas-gen — Canvas Generation

**Version**: 1.0.0 | **Status**: Active

Auto-generate Obsidian Canvas files from beads issues for visual task tracking.

```bash
# Generate from in-progress issues
/canvas-gen

# Generate from specific epic
/canvas-gen beads-abc

# Use work session template
/canvas-gen --template=work

# Custom output filename
/canvas-gen --output=my-canvas
```

**Output**: Obsidian Canvas (.canvas) with nodes by status, edges for dependencies.

---

## CLEAR Workflow

All skills follow the CLEAR methodology:

```
┌─────────────────────────────────────────────────────────┐
│                    CLEAR Workflow                        │
├─────────────────────────────────────────────────────────┤
│  C — Context     │ Gather information, understand task  │
│  L — L-labels    │ Tag claims (fact/model/hypothesis)   │
│  E — Exit        │ Define completion criteria           │
│  A — Action      │ Execute the task                     │
│  R — Review      │ Retrospective, capture learnings     │
└─────────────────────────────────────────────────────────┘
```

### Workflow Chaining

| After Skill | Suggests | Condition |
|-------------|----------|-----------|
| `/meta` | `/exit-plan` | If claims simple/verified |
| `/meta` | `/legitimate` | If unverified claims exist |
| `/skill-farm create` | `/skill-check` | Quality validation |
| `/skill-farm improve` | `/retro` | R-phase enforcement |
| Any significant work | `/retro` | Closes learning loop |

---

## Dependency Graph

```
Layer 0 (Framework)
└── /meta ─────────────────────────────────────┐
                                               │
Layer 1 (Consumers)                            │
├── /skill-check (validates skills)            │
├── /next (work tracking)                      │
├── /retro (captures learnings) ◄──────────────┤
└── /canvas-gen (visualizes)                   │
                                               │
Layer 2 (Meta-skill)                           │
└── /skill-farm (manages all) ◄────────────────┘
    └── Can improve /meta (recursive)

/retro feeds issues → /skill-farm
/canvas-gen consumes → /next, /retro entities
```

---

## AX Design Principles

All skills implement these Agent Experience principles:

| Principle | Description |
|-----------|-------------|
| **Deterministic Logic** | Same input → same behavior |
| **Explicit State** | Machine-parseable output blocks |
| **No Implicit Knowledge** | All terms defined, acronyms spelled out |
| **Structured Output** | Tables > prose for key data |
| **Recovery Paths** | Clear error handling |
| **Layered Output** | Human-readable (UX) + agent-parseable (AX) |

---

## File Locations

Skills are stored in `.claude/skills/`:

```
.claude/skills/
├── canvas-gen/
│   └── SKILL.md
├── list-skills/
│   └── SKILL.md
├── meta/
│   ├── SKILL.md
│   └── references/
├── next/
│   └── SKILL.md
├── retro/
│   └── SKILL.md
├── skill-check/
│   └── SKILL.md
├── skill-farm/
│   ├── SKILL.md
│   └── references/
```

---

## Creating New Skills

Use `/skill-farm create` to bootstrap a new skill:

```bash
/skill-farm create my-new-skill
```

This creates:
1. `SKILL.md` with YAML frontmatter and CLEAR structure
2. `tests.json` for automated validation
3. Registers in skill discovery

---

*For detailed skill documentation, see individual SKILL.md files in `.claude/skills/`*
