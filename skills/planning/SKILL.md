---
name: planning
description: >
  Decompose complex tasks into manageable phases with clear dependencies.
  Use when: task has multiple phases, unclear where to start,
  dependencies between steps, risk of missing steps.
---

# Planning Skill

Complex task → Clear phases → Execute.

## When to Use

- Task has multiple phases
- Unclear where to start
- Dependencies between steps
- Risk of missing steps

## Workflow

1. **Define Goal** — One clear sentence
2. **Decompose** — Break into phases
3. **Identify Dependencies** — What must happen first
4. **Find Parallelism** — What can run together
5. **Execute** — Follow the plan
6. **Track** — Mark phases complete

## Output Format

```markdown
# Plan: [Task Name]

## Goal
[One sentence describing end state]

## Phase 1: [Name]
- **Goal**: [What this accomplishes]
- **Steps**:
  1. [Step 1] → tool: [tool name]
  2. [Step 2] → tool: [tool name]
- **Deliverable**: [What proves phase complete]
- **Dependencies**: [What must exist first]

## Phase 2: [Name]
...

## Parallel Opportunities
- Phase A and B can run together
- Phase C depends on both A and B

## Risks
- [Risk 1]: [Mitigation]
- [Risk 2]: [Mitigation]

## Complexity: low/medium/high
```

## Example

**Task**: "Launch email campaign to GA churches"

**Plan**:
```
## Goal
Send personalized outreach to 500 Georgia churches about Kingdom Claw.

## Phase 1: List Building
- Goal: Compile verified contact list
- Steps:
  1. Scrape Yellow Pages → tool: web_fetch
  2. Extract emails → tool: write (save to file)
  3. Verify emails → tool: exec (verification script)
- Deliverable: leads/ga-churches.csv with 500 valid emails
- Dependencies: None

## Phase 2: Template Creation
- Goal: Write compelling outreach email
- Steps:
  1. Draft email → tool: write
  2. Personalization logic → tool: write
- Deliverable: leads/email-template.md
- Dependencies: None (parallel with Phase 1)

## Phase 3: Configuration
- Goal: Set up sender infrastructure
- Steps:
  1. Configure AgentMail → tool: write (email-config.json)
  2. Test send → tool: exec (send test)
- Deliverable: Working sender with test email sent
- Dependencies: Phase 2

## Phase 4: Execution
- Goal: Send to full list
- Steps:
  1. Send batch 1 (100 emails) → tool: exec
  2. Monitor for bounces → tool: read (logs)
  3. Continue batches → tool: exec
- Deliverable: Campaign complete, all sent
- Dependencies: Phase 1, 3

## Parallelism: Phase 1 and 2 can run together

## Risks
- Rate limits: Use Gmail fallback
- Bounces: Remove immediately
```

## Anti-Patterns

- Don't plan without executing
- Don't make phases too granular
- Don't ignore dependencies
- Don't forget to track progress
- Don't over-plan simple tasks (just do them)
