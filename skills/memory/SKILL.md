---
name: memory
description: >
  Persist and retrieve context across sessions and agents.
  Use when: task spans sessions, need context from previous work,
  building on past decisions, user shares preferences.
---

# Memory Skill

Store what matters. Retrieve when needed.

## Memory Layers

| Layer | Scope | Location | What's Stored |
|-------|-------|----------|---------------|
| Working | Current task | Implicit | Active decisions, progress |
| Task | Current workflow | `agent-memory/tasks/` | Status, blockers, next steps |
| Project | Current project | `MEMORY.md`, `agent-memory/context/` | Decisions, structure, conventions |
| Long-term | All history | `memory/YYYY-MM-DD.md` | Session summaries, learnings |

## Retrieval Protocol

Before starting any non-trivial task:

```
1. memory_search(query: [task topic])
2. Read MEMORY.md
3. Read memory/YYYY-MM-DD.md (today + yesterday)
4. Read agent-memory/tasks/pending.json
5. Read agent-memory/context/[relevant-role].json
```

## Storage Protocol

After completing significant work:

```
1. Update agent-memory/tasks/pending.json (or completed.json)
2. Write to memory/YYYY-MM-DD.md:
   - What was done
   - Key decisions
   - Blockers encountered
   - Next steps
3. If durable fact: update MEMORY.md
4. If role-specific learning: update agent-memory/context/[role].json
```

## What to Store

### Always Store
- User preferences explicitly stated
- API keys and credentials (reference, not inline)
- Project structure decisions
- Failure patterns to avoid
- Success patterns to repeat

### Sometimes Store
- Interesting solutions discovered
- Useful code snippets
- Reference information

### Never Store
- Transient information
- Already-documented facts
- Soon-to-be-obsolete data
- Sensitive data in plain text

## File Structure

```
/data/.openclaw/workspace/
├── MEMORY.md                    # Durable facts
├── memory/
│   └── YYYY-MM-DD.md           # Daily logs
└── agent-memory/
    ├── tasks/
    │   ├── pending.json        # Active work
    │   └── completed.json      # Done work
    └── context/
        ├── researcher.json     # Research knowledge
        ├── builder.json        # Build conventions
        ├── designer.json       # Design tokens
        └── outreach.json       # Outreach context
```

## Anti-Patterns

- Don't store everything (memory bloat)
- Don't skip the retrieval step
- Don't duplicate existing memory
- Don't store sensitive data unencrypted
- Don't forget to prune old entries (>30 days)
