# Changelog

All notable changes to ClearMeta are documented in this file.

Format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).
Versioning follows [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [1.0.0] — 2026-01-26

### Summary

**ClearMeta v1.0.0** — First production release with 7 active skills, CLEAR workflow methodology, and full Obsidian integration.

All P0 (must-have) requirements met. MVP validated.

### Added

#### Skills (7 production-ready)
- `/meta` v3.0.0 — Strategic decision analysis using CLEAR framework
- `/next` v3.5.0 — Show available work with scoring and numbered selection
- `/retro` v2.3.0 — Session retrospective with auto-collection and entity extraction
- `/skill-farm` v5.6.0 — Skill lifecycle management (create, improve, assess, branch)
- `/skill-check` v1.9.0 — Quality analysis with tiered pass/fail checklists
- `/list-skills` v2.0.0 — Skill discovery across project and global scopes
- `/canvas-gen` v1.0.0 — Generate Obsidian Canvas from beads issues

#### Framework
- **CLEAR workflow** — Structured methodology (Context, L-labels, Exit, Action, Review)
- **L-labels** — Epistemic tagging system (fact, model, hypothesis, heuristic, belief)
- **AX Design Principles** — Agent Experience optimization (deterministic, explicit state, structured output)

#### Integration
- **Beads CLI** (`bd`) integration for persistent issue tracking
- **Obsidian vault** with architecture docs, research notes, and decision logs
- **Dataview queries** for entity and decision timelines
- **Canvas templates** for task graphs and skill hierarchy

#### Documentation
- Architecture overview and visual interface guide
- MVP requirements and roadmap
- 7 comprehensive research notes
- ADR-001: Framework necessity decision

### Development Phases

| Phase | Focus | Key Achievements |
|-------|-------|------------------|
| **Phase 0** | Framework Simplification | CLAUDE.md reduced 58% (207→87 lines) |
| **Phase 1** | Core Autonomy | 100% task completion rate (10/10 tests), /meta reduced 71% |
| **Phase 2** | Visual Interface | Obsidian Canvas integration, skill hierarchy visualization |
| **Phase 3** | Logging & Extraction | Decision logging templates, entity extraction to vault |
| **Phase 4** | Integration | Sync strategy, Dataview queries, documentation complete |

### Metrics

| Metric | Result |
|--------|--------|
| Task completion rate | 100% (10/10 Sonnet agent tests) |
| Question precision | 100% (0 unnecessary questions) |
| CLAUDE.md reduction | 58% (207→87 lines) |
| /meta skill reduction | 71% (445→129 lines) |
| P0 requirements | 5/5 complete |

### Experimental

- `/threads` v0.3.0 (alpha) — Thread orchestration with complexity analysis

---

## [Unreleased]

### Planned for v1.1
- Skill pack format (tar.gz with package.json manifest)
- More canvas templates
- Enhanced entity extraction

---

## Notes

### Breaking Changes
None — this is the initial release.

### Upgrade Path
Copy `.claude/skills/` to your project directory.

### Contributors
- Development: Claude Code (Opus 4.5, Sonnet agents)
- Framework design: CLEAR methodology

---

*For detailed methodology, see [docs/methodology.md](docs/methodology.md)*
