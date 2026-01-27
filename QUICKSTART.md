# Quick Start Guide

Get ClearMeta running in 5 minutes.

---

## Prerequisites

| Requirement | Purpose | Required? |
|-------------|---------|-----------|
| [Claude Code](https://claude.ai/code) | AI agent runtime | Yes |
| [Beads CLI](https://github.com/steveyegge/beads) | Issue tracking (for /next) | Optional |
| [Obsidian](https://obsidian.md) | Visual graphs (for /canvas-gen) | Optional |
| Git | Version control | Recommended |

---

## Installation

### Option 1: Copy to Existing Project (Recommended)

```bash
# Clone ClearMeta
git clone https://github.com/demithras/ClearMeta.git

# Copy .claude folder to your project
cp -r ClearMeta/.claude your-project/

# Optionally copy CLAUDE.md template
cp ClearMeta/CLAUDE.md your-project/
```

### Option 2: Use ClearMeta as Base

```bash
# Clone and use directly
git clone https://github.com/demithras/ClearMeta.git my-project
cd my-project
```

---

## First Commands

### 1. List Available Skills

```bash
/list-skills
```

Expected output:
```
📁 /canvas-gen   v1.0.0  Generate Obsidian Canvas from beads
📁 /list-skills  v2.0.0  Discover all available skills
📁 /meta         v3.0.0  Strategic decision analysis
📁 /next         v3.5.0  Show available work, pick by number
📁 /retro        v2.3.0  Session retrospective
📁 /skill-check  v1.9.0  Quality analysis
📁 /skill-farm   v5.6.0  Skill lifecycle management
```

### 2. Make a Decision

```bash
/meta "Which database should we use for this project?"
```

Get a structured CLEAR analysis with scored options.

### 3. Create a New Skill

```bash
/skill-farm create my-custom-skill
```

Bootstraps a new skill with proper structure.

---

## Verify Installation

```bash
# Check skills are loaded
/list-skills

# Run a quick skill check
/skill-check smoke /meta
```

---

## Core Workflows

### Strategic Decisions

```bash
# Quick decision
/meta --depth=quick "React or Vue?"

# Deep analysis
/meta --depth=deep "How should we architect the auth system?"
```

### Skill Development

```bash
# Create new skill
/skill-farm create my-skill

# Check quality
/skill-check my-skill

# Improve existing skill
/skill-farm improve /my-skill
```

### Session Review

```bash
# After significant work
/retro
```

---

## Optional Integrations

### Beads (Issue Tracking)

Install [Beads CLI](https://github.com/steveyegge/beads) to use `/next` for work selection:

```bash
# Initialize beads in your project
bd init

# Show available work
/next
```

### Obsidian (Visualization)

Install [Obsidian](https://obsidian.md) to use `/canvas-gen`:

```bash
# Generate task canvas
/canvas-gen
```

---

## Customizing CLAUDE.md

The included `CLAUDE.md` is a template. Customize it:

1. Add project-specific conventions
2. Add team preferences
3. Add custom skills you create

---

## Troubleshooting

### Skills not showing up

```bash
# Verify skill files exist
ls .claude/skills/

# Check for SKILL.md in each folder
ls .claude/skills/*/SKILL.md
```

### /meta not working

Ensure the skill folder exists:
```bash
ls .claude/skills/meta/SKILL.md
```

---

## Next Steps

1. **Try `/meta`** on a real decision
2. **Create a skill** with `/skill-farm create`
3. **Run `/retro`** after your first session
4. **Read [SKILLS.md](SKILLS.md)** for detailed skill documentation

---

## Getting Help

- **Skill docs**: Read `.claude/skills/<skill-name>/SKILL.md`
- **Methodology**: Read [docs/methodology.md](docs/methodology.md)
- **Issues**: [GitHub Issues](https://github.com/demithras/ClearMeta/issues)

---

*Ready to start? Run `/list-skills` now!*
