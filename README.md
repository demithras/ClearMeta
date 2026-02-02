# ClearMeta — Gamified AI Agent System

> Strategic decision framework + adaptive quest system with agents, dungeons, raids, and real progression.

## What is ClearMeta?

ClearMeta provides two interconnected systems for AI agents:

1. **`/meta` Skill** — CLEAR decision framework for strategic analysis
2. **`/gm` Skill** — Gamemaster for adaptive quest management

Together they create a gamified experience where AI agents:
- Have persistent souls (identity, skills, history)
- Earn XP through real work
- Level up and gain mastery
- Learn from failures (scars)
- Work in synergistic parties

## Quick Start

```bash
# 1. Clone the repository
git clone https://github.com/demithras/ClearMeta.git

# 2. Copy to your Claude Code skills directory
cp -r ClearMeta/skill ~/.claude/skills/

# 3. Copy meta configuration to your project
cp -r ClearMeta/meta your-project/

# 4. Start using skills
/gm                    # Party status
/gm quest fix the bug  # Create a quest
/meta --depth=deep     # Strategic analysis
```

## Directory Structure

```
ClearMeta/
├── skill/
│   └── SKILL.md           # /gm skill (Gamemaster v5.8)
│
├── meta/
│   ├── SOUL_SYSTEM.md     # Complete documentation
│   ├── synergies.yaml     # Agent pair/triple bonuses
│   ├── party-manager.yaml # Team composition rules
│   │
│   ├── agents/            # Agent soul files (*.soul.yaml)
│   ├── dungeons/          # Multi-room challenges
│   ├── scars/             # Lessons from failures
│   └── knowledge/         # Domain expertise docs
│
└── README.md
```

## Core Concepts

### Agents (Souls)
AI agents with persistent identity, XP, levels, skills, and scars.

```yaml
identity:
  name: "Coder"
  role: "executor"
  personality: "Pragmatic, code-first"

progress:
  quests: 12
  failures: 0

skills:
  - name: "feature-dev"
    mastery: "expert"
    uses: 15
```

### Task Types

| Type | Scale | Team Size |
|------|-------|-----------|
| **Quest** | Single task | 1 agent |
| **Dungeon** | Multi-room | 2-3 agents |
| **Raid** | Long campaign | Full party |

### Pre-Execution Protocol

Before ANY task, GM must:
1. **Knowledge Search** — Find relevant docs
2. **Agent Selection** — Match keywords to agents
3. **Scar Check** — Apply lessons learned
4. **Exit Criteria** — Define "done" before starting

### Level & Mastery

**Levels** (quest count):
- L1: 0-4 quests
- L2: 5-14 quests
- L3: 15-29 quests
- L4: 30+ quests (Buddha path)

**Mastery** (skill uses):
- learning: 0 uses (needs review)
- capable: 3+ uses (direct execution)
- expert: 10+ uses (first choice)

### Synergies

Agents working together get bonuses:

| Combo | Bonus | Name |
|-------|-------|------|
| Explorer + Architect | +15% | Scout & Strategist |
| Architect + Coder | +20% | Blueprint Masters |
| Explorer + Architect + Coder | +30% | Golden Triangle |
| Coder + Tester | +30% | Quality Duo |

### Scars

Lessons from failures that prevent future mistakes:

```yaml
scar:
  trigger: "deployment without tests"
  action: "WARN: Run test suite first. Last time this broke production."
```

## Philosophy

- **Real work = real XP** — No fake progress
- **Honest documentation** — Only document what actually works
- **Exit criteria upfront** — Know "done" before starting
- **Learn from failure** — Scars teach everyone

## License

MIT

---

*Built with [Claude Code](https://claude.ai/code)*
