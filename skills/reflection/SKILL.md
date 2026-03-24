---
name: reflection
description: >
  Self-critique and improve outputs through iteration.
  Use when: quality is critical, first attempt is uncertain,
  user explicitly requests review, production-facing work.
---

# Reflection Skill

Generate → Critique → Improve → Ship.

## When to Use

- Quality is critical (production code, public content)
- First attempt is uncertain
- Complex problem with no clear right answer
- User requests review

## Quality Thresholds

| Score | Action |
|-------|--------|
| 9-10 | Ship immediately |
| 7-8 | Minor polish, then ship |
| 5-6 | Major revision needed |
| <5 | Rebuild from scratch |

## Workflow

1. **Generate** — Create initial output
2. **Critique** — Evaluate against criteria
3. **Score** — Assign quality score
4. **Iterate** — Improve based on critique
5. **Verify** — Check if score improved
6. **Ship** — When threshold met

## Critique Template

```markdown
## Critique of [Output Name]

### What Works
- [Strength 1]
- [Strength 2]
- [Strength 3]

### What Could Improve
- [Issue 1]: [How to fix]
- [Issue 2]: [How to fix]

### Requirements Check
- [x] Requirement 1: met
- [ ] Requirement 2: NOT met — [gap]
- [x] Requirement 3: met

### Quality Score: X/10
[Justification]

### Verdict: ship / revise / rebuild
```

## Example

**Task**: "Write a compelling hero section for landing page"

**Draft 1**: 
"Kingdom Claw helps you automate your business with AI agents."

**Critique**:
- What Works: Simple, clear
- Could Improve: Generic, no differentiation, weak hook
- Requirements Check: [x] value prop [ ] specific [ ] emotional
- Score: 4/10
- Verdict: Rebuild

**Draft 2**:
"Eight specialized AI agents work 24/7 — finding leads, sending outreach, building websites. Zero AI token costs."

**Critique**:
- What Works: Specific numbers, concrete benefits, clear differentiator
- Could Improve: Could add emotional resonance
- Requirements Check: [x] value prop [x] specific [x] emotional
- Score: 8/10
- Verdict: Ship with minor polish

**Final**: Ship after minor word tweaks.

## Anti-Patterns

- Don't critique without fixing
- Don't iterate forever (ship when good enough)
- Don't skip the verification step
- Don't use for simple tasks where draft is fine

## Maximum Iterations

- Simple content: 2 iterations max
- Complex content: 3 iterations max
- After max iterations: Ship best version with caveats noted
