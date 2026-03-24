---
name: routing
description: >
  Route tasks to the appropriate specialist agent based on task type.
  Use when: multiple valid paths exist, need to choose between specialists,
  task could be handled by different agent types.
---

# Routing Skill

Classify tasks and dispatch to the right specialist.

## When to Use

- Multiple specialists could handle the task
- Need to choose between parallel vs sequential execution
- Task type is ambiguous
- Want consistent dispatch logic

## Classification Matrix

| Task Type | Route To | Reason |
|-----------|----------|--------|
| System design, schemas, APIs | backend-architect | Domain expertise |
| ML integration, ethics, safety | ai-engineer | Specialized knowledge |
| CI/CD, infrastructure, monitoring | devops-automator | Operational focus |
| User research, UX validation | ux-researcher | Human-centered design |
| Technical demos, POCs, positioning | sales-engineer | Customer-facing expertise |
| Code implementation | builder | Execution speed |
| Information gathering | researcher | Search + synthesis |
| Quality verification | evaluator | Fresh eyes |

## Workflow

1. **Classify** — Analyze the task request
2. **Select** — Choose the appropriate specialist
3. **Dispatch** — Spawn sub-agent or handle directly
4. **Monitor** — Wait for completion
5. **Integrate** — Merge results into main context

## Decision Logic

```
IF task is "design X" or "architect Y":
  route to backend-architect
ELSE IF task is "train model" or "ML pipeline":
  route to ai-engineer
ELSE IF task is "deploy" or "CI/CD" or "infrastructure":
  route to devops-automator
ELSE IF task is "user research" or "UX":
  route to ux-researcher
ELSE IF task is "demo" or "POC" or "competitive":
  route to sales-engineer
ELSE IF task is simple execution:
  handle directly
ELSE:
  ask user for clarification
```

## Example

**Input**: "Design the database schema for a multi-tenant SaaS platform"

**Classification**: System design → backend-architect

**Action**: 
```
Spawn backend-architect agent with:
  task: "Design database schema for multi-tenant SaaS"
  context: [requirements from conversation]
  expected: [ERD, migration scripts, indexing strategy]
```

## Anti-Patterns

- Don't route without analyzing
- Don't spawn agents for trivial tasks
- Don't forget to collect results
- Don't route to unavailable specialists
