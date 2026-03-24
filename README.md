# Unified OpenClaw Enhanced

A distribution layer for OpenClaw that composes the best practices from Agency Agents, Agentic Design Patterns, and NemoClaw into a coherent, installable package.

## What This Is

- **Not a fork** of OpenClaw — uses extension mechanisms
- **Skills + Plugins + Agents** — curated and integrated
- **Pattern-backed workflows** — design patterns as executable skills
- **Security-first profiles** — sandbox and NemoClaw configurations

## What This Provides

| Layer | Source | What You Get |
|-------|--------|--------------|
| Specialist Agents | Agency Agents | Curated workspaces with SOUL.md/AGENTS.md/IDENTITY.md |
| Pattern Skills | Agentic Design Patterns | Routing, parallelization, reflection, memory, planning |
| Security Profile | NemoClaw | Deny-by-default network, policy presets, approval flows |
| Demos | All sources | Working examples you can run and audit |

## Installation

### Track A: Native OpenClaw (Recommended for Dev)

```bash
# 1. Install OpenClaw (Node 24 recommended)
npm install -g openclaw

# 2. Run onboarding
openclaw onboard --install-daemon

# 3. Install this enhancement
openclaw plugins install unified-openclaw-enhanced

# 4. Install curated agents
./scripts/install-agents.sh
```

### Track B: NemoClaw Secure Profile (For Always-On)

```bash
# 1. Install NemoClaw
curl -fsSL https://www.nvidia.com/nemoclaw.sh | bash

# 2. Connect to sandbox
nemoclaw my-assistant connect

# 3. Install OpenClaw and enhancement inside sandbox
openclaw plugins install unified-openclaw-enhanced
```

## Repository Structure

```
unified-openclaw-enhanced/
├── packages/
│   └── openclaw-enhanced-plugin/   # OpenClaw plugin (tools, commands)
├── skills/
│   ├── routing/                    # Task routing skill
│   ├── parallel/                   # Parallelization skill
│   ├── reflection/                 # Self-critique skill
│   ├── memory/                     # State persistence skill
│   ├── planning/                   # Task decomposition skill
│   └── guardrails/                 # Safety boundaries skill
├── agents/
│   ├── backend-architect/          # System design specialist
│   ├── ai-engineer/                # ML + ethics specialist
│   ├── devops-automator/           # CI/CD specialist
│   ├── ux-researcher/              # User research specialist
│   └── sales-engineer/             # Technical sales specialist
├── configs/
│   ├── personal.json5              # Local dev config
│   ├── team.json5                  # Multi-agent config
│   └── secure.json5                # Hardened config
├── nemoclaw/
│   └── policies/
│       └── minimal-allow.yaml      # Deny-by-default policy
├── demos/
│   └── notebooks/                  # Pattern demonstrations
└── scripts/
    ├── install-agents.sh           # Agent workspace installer
    └── verify-setup.sh             # Health check
```

## Quick Start

After installation, the enhancement provides:

1. **Router Agent** — Classifies tasks and dispatches to specialists
2. **Pattern Skills** — Invoke via skill name in your workflow
3. **Security Profiles** — Apply via config templates
4. **Demo Notebooks** — Run to see patterns in action

## Security Model

This distribution follows OpenClaw's security guidance:

- Inbound content is **untrusted**
- Hard controls: tool policy, exec approvals, sandboxing, allowlists
- DM policy: pairing by default
- Sandbox: per-agent isolation for non-main sessions

When using NemoClaw:
- Deny-by-default network
- Explicit endpoint allowlisting
- Operator approval for unknown destinations

## Credits

- **OpenClaw** — Runtime and extension mechanisms
- **Agency Agents** — Specialist persona spec and workspace format
- **Agentic Design Patterns** — Pattern taxonomy and implementations (MIT code)
- **NemoClaw** — Security policies and sandbox orchestration

See CREDITS.md for details.
