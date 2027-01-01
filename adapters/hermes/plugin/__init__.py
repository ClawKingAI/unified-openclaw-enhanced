"""Optional Hermes plugin. Installed by scripts/agent-ready/install.sh."""
import json
from pathlib import Path

SKILLS = json.loads('{"memory": {"path": "skills/memory/SKILL.md", "description": "Persist and retrieve context across sessions and agents. Use when: task spans sessions, need context from previous work, building on past decisions, user shares preferences."}, "parallel": {"path": "skills/parallel/SKILL.md", "description": "Execute multiple independent tasks simultaneously using sub-agents. Use when: tasks don\'t depend on each other, time-sensitive work, need to check multiple sources at once."}, "planning": {"path": "skills/planning/SKILL.md", "description": "Decompose complex tasks into manageable phases with clear dependencies. Use when: task has multiple phases, unclear where to start, dependencies between steps, risk of missing steps."}, "reflection": {"path": "skills/reflection/SKILL.md", "description": "Self-critique and improve outputs through iteration. Use when: quality is critical, first attempt is uncertain, user explicitly requests review, production-facing work."}, "routing": {"path": "skills/routing/SKILL.md", "description": "Route tasks to the appropriate specialist agent based on task type. Use when: multiple valid paths exist, need to choose between specialists, task could be handled by different agent types."}}')

def register(ctx):
    here = Path(__file__).resolve().parent
    installed = here / "skills"
    candidates = [installed] if installed.is_dir() else []
    for name, info in SKILLS.items():
        path = installed / name / "SKILL.md" if candidates else here.parents[2] / info["path"]
        if not path.is_file():
            raise FileNotFoundError(f"Hermes skill missing: {path}")
        ctx.register_skill(name, path, description=info["description"])
