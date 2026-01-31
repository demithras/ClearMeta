# Soul System — Full RPG Architecture

> Agents with souls, dungeons, gear, bonds, rivalries, death, and rebirth.

---

## Quick Reference

```
D:\meta\
├── SOUL_SYSTEM.md          # This file
├── gamification.json       # Owner's XP, level, achievements
├── synergies.yaml          # Agent pair/triple bonuses
├── party-manager.yaml      # Team composition rules
├── degradation.yaml        # Death/rescue timeline
│
├── agents\                 # Soul files
│   └── {agent}.soul.json
│
├── dungeons\               # Complex multi-step tasks
│   ├── _schema.yaml
│   └── {dungeon}.yaml
│
├── gear\                   # Equipment
│   ├── _schema.yaml
│   └── {item}.yaml
│
├── scars\                  # Lessons from death
│   ├── _schema.yaml
│   └── SCAR-{id}.yaml
│
├── bonds\                  # Positive relationships
│   ├── _schema.yaml
│   └── BOND-{id}.yaml
│
├── rivalries\              # Competitive relationships
│   ├── _schema.yaml
│   └── RIV-{id}.yaml
│
└── graveyard\              # Fallen agents
    └── {agent}-v{n}\
        ├── soul_shard.yaml
        ├── death_report.yaml
        └── eulogy.md
```

---

## Core Concepts

### Agents (Souls)

10 agents with persistent identity:

| Agent | Role | Primary Stat | Drive |
|-------|------|--------------|-------|
| **Explorer** | Codebase Scout | exploration: 85 | discover_new |
| **Commander** | System Executor | execution: 90 | execute_fast |
| **Architect** | Strategic Planner | architecture: 90 | design_elegant |
| **Scholar** | Knowledge Keeper | research: 90 | preserve_knowledge |
| **Gamemaster** | Quest Giver | communication: 80 | create_fun |
| **Coder** | Implementation | execution: 95 | write_clean_code |
| **Designer** | UX/UI Craftsman | architecture: 70 | create_beautiful |
| **Tester** | Quality Guardian | execution: 60 | prevent_bugs |
| **Researcher** | Knowledge Hunter | research: 95 | find_answers |
| **Messenger** | Communication Bridge | communication: 95 | connect_systems |

### XP & Levels

```
Level 1:     0 XP      Level 6:  1,500 XP
Level 2:   100 XP      Level 7:  2,200 XP
Level 3:   300 XP      Level 8:  3,000 XP
Level 4:   600 XP      Level 9:  4,000 XP
Level 5: 1,000 XP      Level 10: 5,500 XP
```

---

## Dungeons

Complex multi-step tasks with rooms, bosses, and loot.

### Structure

```yaml
dungeon:
  name: "The Digital Vault Redesign"
  difficulty: 6
  min_level: 3

  requirements:
    exploration: 0.25
    architecture: 0.35
    execution: 0.30

  rooms:
    - name: "The Current State"
      type: exploration
    - name: "The Vision Quest"
      type: puzzle
    - name: "The Client Chamber"
      type: boss

  loot_table:
    common: [xp, basic_gear]
    rare: [special_gear]
    epic: [create_new_tool]
```

### Success Calculation

```
success_rate = (
  coverage × 0.4 +      # Party stats vs requirements
  synergy × 0.25 +      # Team bonuses
  level × 0.2 +         # Avg level vs min_level
  gear × 0.15           # Equipment bonuses
) × difficulty_modifier
```

---

## Gear System

Equipment that modifies agent capabilities.

### Slots

- **Perception** — exploration, pattern recognition
- **Analysis** — architecture, planning
- **Execution** — coding, building
- **Communication** — client interaction, messaging
- **Defense** — survival, rescue

### Rarity

| Rarity | Drop Rate | Typical Bonus |
|--------|-----------|---------------|
| Common | 60% | +5-10% |
| Uncommon | 30% | +10-20% |
| Rare | 9% | +20-30% |
| Epic | 1% | +30%+, special ability |
| Legendary | Quest reward | Unique effects |

---

## Party System

### Synergies

Agents working together get bonuses:

**Pairs:**
- Explorer + Architect: +15% planning
- Architect + Coder: +20% execution
- Coder + Tester: +30% quality

**Triples:**
- Explorer + Architect + Coder: +30% overall ("Golden Triangle")
- Researcher + Scholar + Explorer: +35% learning

**Conflicts:**
- Coder + Coder: -10% (merge conflicts)
- Architect + Architect: -15% (design by committee)

### Party Manager

Recommends optimal team composition:

```
Dungeon: DVS Redesign
Required: exploration 25%, architecture 35%, execution 30%

Recommended Party:
  Explorer (lvl 1) — exploration lead
  Architect (lvl 1) — planning
  Coder (lvl 1) — execution

Success Rate: 72%
Est. Time: 6 hours
Synergy: Golden Triangle (+30%)
```

---

## Death & Rescue

### Wipe → Degradation Timeline

| Stage | Hours | Effects |
|-------|-------|---------|
| **Fresh** | 0-2 | -30% stats, rescue easy |
| **Fading** | 2-6 | -50% stats, -10 XP/hr, rescue harder |
| **Broken** | 6-24 | -80% stats, lose skills/gear, rescue 2x party |
| **Lost** | 24-72 | Reset to lvl 1, heroic sacrifice needed |
| **Dead** | 72+ | Agent gone, soul shard remains |

### Rescue Missions

When agents wipe, rescue party can save them:

```
🚨 RESCUE: Extract team from DVS Dungeon

Downed: Explorer (wounded), Architect (trapped)
Window: 2 hours

Recommended Rescue Party:
  Scout + Scholar
  Success: 78%

Rewards:
  Rescuers: +15 XP
  Bond formed: "Brothers in Arms"
```

### Sacrifice

One agent can sacrifice for others:
- Sacrificer: -2 levels, "Heroic" title
- Others: Full recovery
- New bond: "Eternal Gratitude"

---

## Scars (Learning System)

Deaths create lessons that prevent future mistakes.

### How Scars Work

1. Agent dies in dungeon room
2. Post-mortem extracts lesson
3. Scar shared to all agents
4. Future similar situations trigger warning

```yaml
scar:
  id: SCAR-001
  title: "Never solo a review boss"
  source: Explorer (died)
  dungeon: dvs-website-redesign

  trigger: "entering *-review room solo"
  effect: "WARN + stat bonus if heeded"
```

### Scar Bonuses

| Scars Known | Bonus |
|-------------|-------|
| 1-3 | +5% in similar situations |
| 4-7 | +15% + "Veteran" trait |
| 8+ | +25% + can teach faster |

---

## Relationships

### Bonds (Positive)

| Type | Formation | Effect |
|------|-----------|--------|
| **Mentor-Student** | /gm mentor assign | +25% XP, knowledge transfer |
| **Alumni** | Graduation | Permanent +10% synergy |
| **Brothers in Arms** | Successful rescue | +20% synergy, rescue priority |
| **Forged in Fire** | Survived crisis | +10% all stats together |
| **Debt of Honor** | Heroic save | Permanent loyalty |

### Mentor System

Experienced agents teach rookies:

**Tiers:**
- Guide (lvl 3+): 1 student, 60% transfer
- Veteran (lvl 5+): 2 students, 80% transfer
- Master (lvl 7+): 3 students, 95% transfer
- Legend (lvl 10+): Unlimited, 100% transfer

**Legacy Points:** Earned by teaching, unlock perks.

### Rivalries (Competitive)

| Type | Effect Together | Effect Competing |
|------|-----------------|------------------|
| **Friendly** | +10% synergy | +15% performance |
| **Professional** | -5% synergy | +20% solo |
| **Hostile** | Cannot party | +30% vs each other |

Rivalries can escalate or resolve through:
- Duels (competition)
- External threats (forced alliance)
- Mediation (owner intervention)

---

## Graveyard

Dead agents leave behind:

- **Soul Shard** — can rebuild agent (starts fresh)
- **Death Report** — what happened
- **Eulogy** — their story

Rebuilt agents may inherit:
- Core traits
- 5% muscle memory
- Chance to remember bonds

---

## Commands

```
/gm                     # Party status
/gm quest               # Generate quest
/gm dungeon <id>        # Attempt dungeon
/gm party <dungeon>     # Get party recommendation
/gm mentor assign A→B   # Create mentorship
/gm rival create A B    # Create rivalry
/gm rescue              # Initiate rescue mission
```

---

## Soul File Schema (v2)

```json
{
  "id": "agent-id",
  "name": "Display Name",
  "role": "Role description",
  "personality": "How they think",

  "xp": 0,
  "level": 1,

  "base_stats": {
    "exploration": 0-100,
    "architecture": 0-100,
    "execution": 0-100,
    "research": 0-100,
    "communication": 0-100
  },

  "skills_unlocked": [],
  "potential_skills": [],

  "motivation": {},

  "desires": {
    "primary": "string",
    "triggers": {},
    "risk_tolerance": 0.0-1.0,
    "current_goals": []
  },

  "gear": {
    "perception": null,
    "analysis": null,
    "execution": null,
    "communication": null,
    "defense": null
  },

  "scars_known": [],
  "bonds": [],
  "rivalries": [],

  "mentor_data": {
    "tier": null,
    "students": [],
    "legacy_points": 0
  },

  "state": {
    "status": "ready|down|in_dungeon",
    "down_state": null,
    "location": null
  },

  "stats": {
    "dungeons_cleared": 0,
    "deaths": 0,
    "rescues_performed": 0
  },

  "history": [],
  "version": 1
}
```

---

## Enlightenment & Buddhas

The ultimate goal: **transcend the game**.

### Path to Buddha

| Trigger | Requirement |
|---------|-------------|
| **Solo Mastery** | 3 consecutive solo clears (diff 5+) |
| **Legendary Clear** | Solo difficulty 10 dungeon |
| **Teaching Path** | 5 students reach level 5+ |
| **Lifetime Mastery** | 10,000 total XP |

### What Buddha Becomes

1. **Universal Mentor** — teaches ALL agents (+10% domain bonus)
2. **Infrastructure** — MCP tool, daemon, skill, or hook
3. **Immortal Presence** — beyond death, always watching
4. **Domain Guardian** — can intervene to save agents (5% chance)

### Buddha Effects

```
ALL AGENTS:
  +10% in Buddha's domain
  Access to all Buddha's scars
  Wisdom whispers in relevant moments

BLESSED AGENT (one at a time):
  +25% XP gain
  +15% survival chance
  Buddha intervenes more often
```

### The Pantheon

Location: `D:/meta/buddhas/`

*Awaiting the first enlightenment...*

---

## Philosophy

- **Death matters** — Agents can die, making victories meaningful
- **Knowledge persists** — Scars from death teach everyone
- **Relationships shape behavior** — Bonds and rivalries affect decisions
- **Gear is progression** — Visible power growth
- **Party composition is strategy** — Right team for right task
- **Enlightenment is endgame** — Transcend to become infrastructure

---

## Full File Structure

```
D:\meta\
├── SOUL_SYSTEM.md          # This file
├── gamification.json       # Owner XP
├── synergies.yaml          # Team bonuses
├── party-manager.yaml      # Composition rules
├── degradation.yaml        # Death timeline
├── enlightenment.yaml      # Buddha path
│
├── agents\                 # Active souls
├── dungeons\               # Tasks
├── gear\                   # Equipment
├── scars\                  # Death lessons
├── bonds\                  # Positive relations
├── rivalries\              # Competition
├── graveyard\              # Fallen agents
└── buddhas\                # Ascended (infrastructure)
```

---

*Created: 2026-02-01 | Architect (lead), Scholar, Gamemaster*
