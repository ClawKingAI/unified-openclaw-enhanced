# Unified OpenClaw Enhanced Repository - Design

## OpenClaw Core Principles (MUST PRESERVE)

### What OpenClaw Is
- **Personal AI assistant** — runs on your own devices
- **Local-first Gateway** — control plane for sessions, channels, tools, events
- **Multi-channel** — WhatsApp, Telegram, Slack, Discord, Signal, iMessage, and 15+ more
- **Voice + Canvas** — speak/listen + live UI on macOS/iOS/Android

### What OpenClaw Does NOT Need
- Forking the core repo
- Runtime modifications
- Duplicating gateway functionality

### Extension Mechanisms (USE THESE)
1. **Skills** — Prompt-injected markdown bundles (SKILL.md)
2. **Plugins** — Packages that register tools, skills, channels, providers, hooks, commands
3. **Config** — `~/.openclaw/openclaw.json` with hot reload
4. **Workspaces** — Per-agent isolated contexts

### Security Model (RESPECT THIS)
- Inbound content is **untrusted** — prompt injection is real
- Hard controls: tool policy, exec approvals, sandboxing, allowlists
- DM policy: pairing (default), allowlist, open (opt-in), disabled
- Sandbox options: per-agent, per-session, shared
- Workspace exposure: disabled, read-only, or read-write

## Source Projects Analysis

| Project | What It Provides | What to Take |
|---------|------------------|--------------|
| **OpenClaw** | Runtime, gateway, multi-channel, tools/skills/plugins, config system | Base runtime — use extension mechanisms, don't fork |
| **Agency Agents** | Specialist personas, workflows, deliverables, install structure | Curated agents + installer that registers workspaces |
| **Agentic Design Patterns** | Pattern taxonomy, implementations, notebooks | Patterns as skills + demo notebooks |
| **NemoClaw** | Policy sandboxing, deny-by-default, approvals, managed inference | Security profile + CI test harness |

## What NOT to Do

- Don't fork OpenClaw (use skills/plugins/configs instead)
- Don't copy Agency Agents verbatim (curate and adapt)
- Don't copy book prose (extract patterns, implement originally)
- Don't duplicate what OpenClaw already does well

## What TO Build

### 1. Curated Agent Set (from Agency Agents inspiration)
- Specialist personas adapted for OpenClaw
- Workspace configurations per agent
- Deliverable-focused prompts

### 2. Pattern Skills (from Agentic Design Patterns)
- Routing skill
- Parallelization skill
- Reflection skill
- Memory skill
- Planning skill
- Each as reusable skill modules

### 3. Secure Runtime Profile (from NemoClaw)
- Deny-by-default network policy
- Operator approval gates
- Managed inference routing
- CI test harness

### 4. Demo Workspaces
- Example agent configurations
- Pattern notebooks
- Integration examples

## Repository Structure

```
unified-openclaw-enhanced/
├── README.md
├── agents/
│   ├── core/           # Essential specialists
│   └── extended/       # Optional specialists
├── skills/
│   ├── patterns/       # Design pattern implementations
│   └── utilities/      # Helper skills
├── profiles/
│   └── secure/         # NemoClaw-inspired security profile
├── demos/
│   ├── notebooks/      # Pattern demonstrations
│   └── workspaces/     # Example setups
├── scripts/
│   └── install.sh      # Workspace registration
└── config/
    └── examples/       # Sample configurations
```

## Integration Points

### OpenClaw Extension Mechanisms
- Skills go in `~/.openclaw/skills/`
- Plugins go in `~/.openclaw/plugins/`
- Agent configs go in `openclaw.json` under `agents.list`
- Workspaces configured per agent

### What This Repo Ships
1. **Agent definitions** — Prompts + configs for specialists
2. **Pattern skills** — Reusable implementations
3. **Security profile** — Hardening configuration
4. **Install script** — Registers everything with OpenClaw
5. **Demos** — Working examples

### What This Repo Does NOT Ship
- Forked OpenClaw code
- Duplicated gateway functionality
- Verbatim copies from source repos
