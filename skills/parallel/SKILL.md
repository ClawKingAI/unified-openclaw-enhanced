---
name: parallel
description: >
  Execute multiple independent tasks simultaneously using sub-agents.
  Use when: tasks don't depend on each other, time-sensitive work,
  need to check multiple sources at once.
---

# Parallelization Skill

Run independent tasks simultaneously for speed.

## When to Use

- Multiple sources to check (research 5 competitors)
- Independent components to build
- Time-sensitive work that benefits from parallelism
- No dependencies between subtasks

## Prerequisites

Before parallelizing, verify:

1. **Independence** — No task depends on another's output
2. **Isolation** — Each task can run without shared state
3. **Collectable** — Results can be merged afterward

## Workflow

1. **Decompose** — Split task into independent pieces
2. **Verify** — Confirm no dependencies
3. **Spawn** — Launch sub-agents simultaneously
4. **Wait** — Collect all results
5. **Merge** — Synthesize into unified output

## Implementation

```
# Step 1: Identify parallelizable work
Task: "Research 5 competitor websites"

# Step 2: Confirm independence
- Competitor A research does not need B, C, D, E
- Each can run isolated

# Step 3: Spawn simultaneously
FOR each competitor IN [A, B, C, D, E]:
  sessions_spawn(
    runtime: "subagent",
    task: "Research [competitor] website. Write findings to /tmp/[competitor].json"
  )

# Step 4: Wait for completion
# Subagents auto-announce completion

# Step 5: Merge results
Read all /tmp/*.json files
Synthesize findings
Present unified report
```

## Example

**Input**: "Check pricing pages of 3 competitors and summarize"

**Execution**:
```
Spawn 3 researcher agents in parallel:
  Agent 1 → competitor-a.com/pricing → /tmp/competitor-a.json
  Agent 2 → competitor-b.com/pricing → /tmp/competitor-b.json
  Agent 3 → competitor-c.com/pricing → /tmp/competitor-c.json

After all complete:
  Read all 3 JSON files
  Extract: pricing tiers, features, positioning
  Output: Comparison table + recommendations
```

## Anti-Patterns

- Don't parallelize dependent tasks (they'll fail or race)
- Don't spawn more agents than needed (overhead)
- Don't forget to merge results
- Don't spawn for tasks that take <30s (do directly)

## Fallback

If parallel execution fails:
1. Fall back to sequential execution
2. Check for resource constraints
3. Reduce concurrency if hitting limits
