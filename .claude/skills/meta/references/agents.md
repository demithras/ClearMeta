# Agent Architecture Reference

> **This is operational documentation, not aspirational design.** When executing `/meta`, the orchestrating agent reads this file and spawns subagents via the Task tool with the specified `model` parameters. The multi-agent architecture described here is actively used — see your terminal output showing Selector (Haiku) → Explorer + Researcher (parallel) → Analyst (Opus) → etc.

---

## Dynamic Multi-Agent Architecture

This skill dynamically spawns the right number and type of agents based on task complexity. The orchestrating agent (you, when executing /meta) uses the Task tool to spawn specialist subagents, each configured with an appropriate model tier.

### Core Principle: Adaptive Agent Spawning

```
┌─────────────────────────────────────────────────────────────────────┐
│                        ORCHESTRATOR (You)                          │
│    1. Analyze task  2. Select agents  3. Spawn  4. Assemble        │
└─────────────────────────────────────────────────────────────────────┘
                                  │
                    ┌─────────────┴─────────────┐
                    ▼                           ▼
            ┌─────────────┐             ┌─────────────────┐
            │ 🐇 SELECTOR │             │  AGENT POOL     │
            │   (Haiku)   │────────────▶│  (spawn 1-N)    │
            │ "Who needed?"│             │                 │
            └─────────────┘             └─────────────────┘
                                                │
                    ┌───────────┬───────────┬───┴───┬───────────┐
                    ▼           ▼           ▼       ▼           ▼
               ┌────────┐ ┌────────┐ ┌────────┐ ┌────────┐ ┌────────┐
               │Explorer│ │Research│ │Analyst │ │ Coder  │ │  ...   │
               └────────┘ └────────┘ └────────┘ └────────┘ └────────┘
                    │           │           │       │           │
                    └───────────┴─────┬─────┴───────┴───────────┘
                                      ▼
                              ┌─────────────┐
                              │  SYNTHESIZER│
                              │   (Opus)    │
                              │ "Integrate" │
                              └─────────────┘
```

---

## Agent Pool (Available Specialists)

| Agent | Model | Specialization | When to Spawn |
|-------|-------|----------------|---------------|
| 🐇 **Selector** | `haiku` | Triage + agent selection | Always first |
| 🔍 **Explorer** | `haiku` | Codebase search, file patterns | Code-related decisions |
| 🌐 **Researcher** | `sonnet` | Web search, documentation | External knowledge needed |
| 📊 **Analyst** | `opus` | Deep context analysis (Phase 1) | Complex/high-stakes decisions |
| 🎯 **Tactician** | `sonnet` | Generate tactics, score (Phase 2) | All non-skip decisions |
| 💻 **Coder** | `sonnet` | Code analysis, implementation review | Technical implementation |
| 📖 **Reader** | `haiku` | Read specific files/docs | Known sources to examine |
| 🧪 **Validator** | `sonnet` | Test assumptions, verify claims | High-stakes, uncertainty |
| 😈 **Critic** | `sonnet` | Devil's advocate, challenge recommendation | Deep META, close scores |
| 🔗 **Synthesizer** | `opus` | Merge parallel outputs, final integration | When 3+ agents ran in parallel |

---

## Model Selection Rationale

> **Note**: This allocation is a *(hypothesis — pending validation)*. It follows sound heuristics but lacks empirical measurement of actual failure rates in our workflows.

### Why This Allocation

| Tier | Agents | Reasoning | Cost |
|------|--------|-----------|------|
| **Haiku** | Selector, Explorer, Reader | High-volume, pattern-matching tasks. 2.8x cost efficiency acceptable given task simplicity. These agents do routing, file searching, and extraction — not deep reasoning. | $1/$5 per MTok |
| **Sonnet** | Researcher, Tactician, Coder, Validator, Critic | Requires reasoning depth and judgment. 77.2% SWE-bench accuracy justifies 3x cost. These agents generate strategies, validate claims, and challenge recommendations. | $3/$15 per MTok |
| **Opus** | Analyst, Synthesizer | Integration and judgment tasks where quality trumps speed. These agents produce the final synthesis that users see. Worth the 5x cost for correctness. | $5/$25 per MTok |

### Performance Facts *(fact — Anthropic benchmarks)*

| Model | Throughput | Time to First Token | SWE-bench |
|-------|------------|---------------------|-----------|
| Haiku 4.5 | 52.5 tok/sec | 0.36s | 73.3% |
| Sonnet 4.5 | 50.9 tok/sec | 0.64s | 77.2% |
| Opus 4.5 | 25.9 tok/sec | 2.09s | Highest |

### When to Escalate Model Tier

**Haiku → Sonnet** when:
- Task requires multi-step reasoning beyond pattern matching
- Agent has failed the same task type twice
- Output complexity exceeds simple extraction/routing

**Sonnet → Opus** when:
- Output will be user-facing or high-stakes
- Task requires integrating 3+ information sources
- Decision is irreversible or has systemic implications

### When NOT to Escalate

- Simple file reads, grep operations → Keep Haiku
- Standard code analysis, tactical generation → Keep Sonnet
- Only escalate when there's evidence of quality issues, not preemptively

---

## Selector Protocol

**Step 1: Always spawn Selector first**

```
Task tool call:
  model: "haiku"
  prompt: |
    Analyze this task for /meta skill: [USER_QUESTION]

    Determine:
    1. depth: skip | quick | deep | comparative
    2. agents_needed: List from pool based on task requirements
    3. parallel_groups: Which agents can run simultaneously

    Agent selection criteria:
    - Explorer: if task involves codebase or file decisions
    - Researcher: if external knowledge, docs, or web info needed
    - Analyst: if depth = deep (always for Phase 1)
    - Tactician: if depth != skip (always for Phase 2)
    - Coder: if implementation details matter
    - Reader: if specific known files need examination
    - Validator: if high uncertainty or claims to verify
    - Critic: if depth = deep AND decision is high-stakes or scores are close (<5% gap)
    - Synthesizer: if 3+ parallel agents (to merge outputs)

    Return JSON:
    {
      "depth": "...",
      "agents": ["Selector", "Explorer", "Analyst", ...],
      "parallel_groups": [
        ["Explorer", "Researcher", "Reader"],  // Group 1: run in parallel
        ["Analyst"],                            // Group 2: after Group 1
        ["Tactician"],                          // Group 3: after Group 2
        ["Synthesizer"]                         // Group 4: final merge
      ],
      "reasoning": "..."
    }
```

---

## Parallel Execution Rules

**Can run in PARALLEL** (independent information gathering):
- Explorer + Researcher + Reader
- Multiple Readers (different files)
- Coder + Researcher (if examining different aspects)

**Must run SEQUENTIALLY** (dependency chain):
```
Selector → [Parallel Gathering] → Analyst → Tactician → Synthesizer
```

**Execution Flow Example (Deep META with research):**
```
Time ──────────────────────────────────────────────────────────►

     ┌──────────┐
     │ Selector │
     └────┬─────┘
          │
          ▼
     ┌────┴────┬─────────┬─────────┐
     ▼         ▼         ▼         │  ← PARALLEL
┌─────────┐┌─────────┐┌─────────┐  │
│Explorer ││Researcher││ Reader  │  │
└────┬────┘└────┬────┘└────┬────┘  │
     │         │         │         │
     └─────────┼─────────┘         │
               ▼                   │
          ┌─────────┐              │  ← SEQUENTIAL
          │ Analyst │              │
          │(Phase 1)│              │
          └────┬────┘              │
               ▼                   │
          ┌─────────┐              │
          │Tactician│              │
          │(Phase 2)│              │
          └────┬────┘              │
               ▼                   │
          ┌─────────┐              │
          │Synthesiz│              │
          └─────────┘              │
```

---

## Agent Count by Scenario

| Scenario | Typical Agent Count | Agents |
|----------|:------------------:|--------|
| **Skip** | 1 | Selector only |
| **Quick (simple)** | 2-3 | Selector → Tactician |
| **Quick (needs info)** | 3-4 | Selector → Explorer/Reader → Tactician |
| **Deep (standard)** | 4 | Selector → Analyst → Tactician → (Synthesizer) |
| **Deep (research)** | 5-6 | Selector → [Explorer ∥ Researcher] → Analyst → Tactician |
| **Deep (full)** | 6-8 | Selector → [Explorer ∥ Researcher ∥ Reader] → Analyst → [Tactician ∥ Validator] → Synthesizer |

---

## Orchestration Protocol (Dynamic)

**Step 1: Spawn Selector**
```python
selector_result = Task(
    model="haiku",
    prompt="[Selector Protocol above]"
)
# Returns: {depth, agents, parallel_groups, reasoning}
```

**Step 2: Spawn parallel groups in sequence**
```python
for group in selector_result.parallel_groups:
    if len(group) == 1:
        # Sequential: spawn and wait
        result = Task(model=agent_model[group[0]], prompt=...)
        context.add(result)
    else:
        # Parallel: spawn all at once
        results = parallel_spawn([
            Task(model=agent_model[agent], prompt=...)
            for agent in group
        ])
        context.add_all(results)
```

**Step 3: Assemble final output**
- If Synthesizer was used → output its result
- Otherwise → Orchestrator assembles from Tactician output

---

## Cost-Quality-Speed Matrix

```
Agents │ Cost │ Quality │ Speed  │ Use When
───────┼──────┼─────────┼────────┼──────────────────────────
  1    │  $   │   ★☆☆   │ ⚡⚡⚡  │ Skip (just routing)
  2-3  │  $$  │   ★★☆   │ ⚡⚡   │ Quick META
  4-5  │ $$$  │   ★★★   │ ⚡    │ Deep META (standard)
  6-8  │ $$$$ │   ★★★★  │ ⚡    │ Deep META (full research)
```

**Parallel execution reduces wall-clock time** — 4 agents in 2 parallel groups runs ~2x faster than 4 sequential agents.
