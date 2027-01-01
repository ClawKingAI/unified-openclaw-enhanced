<p align="center">
  <img src="docs/showcase/banner.png" width="100%" alt="unified-openclaw-enhanced · Choose a practical setup for your OpenClaw agents.">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Repository-Public-455564?style=flat-square" alt="Repository · Public">
  <img src="https://img.shields.io/badge/Files-Bash-0969da?style=flat-square" alt="Files · Bash">
</p>

<p align="center">
  <a href="https://github.com/ClawKingAI/unified-openclaw-enhanced">⭐ Star this repo</a>
  &nbsp; · &nbsp; Repository showcase · <a href="https://davidmorgan.pro/">Built by David Morgan</a>
  &nbsp; · &nbsp; <a href="https://davidmorgan.pro/blog">Blog</a>
</p>

<p align="center">
  <img src="docs/showcase/preview.png" width="800" alt="OpenClaw distribution guide">
  <br><sub>OpenClaw distribution guide</sub>
</p>

<p align="center">
  <img src="https://skillicons.dev/icons?i=bash,md,git" height="38" alt="Bash, Markdown, Git">
</p>

## Table of contents

[How it works](#how-it-works) · [Commercial Services](#commercial-services) · [Getting Started](#getting-started) · [Harness compatibility](#harness-compatibility) · [Project guide](#project-guide) · [More from David Morgan](#more-from-david-morgan)

## How it works

The distribution combines agent definitions, skills and configuration profiles. Compare the personal and secure configurations to decide which fits the intended environment.

## Commercial Services

[Contact David Morgan](https://davidmorgan.pro/card) about OpenClaw configuration and agent workflows.

## Getting Started

Read [Design](DESIGN.md) and [Credits](CREDITS.md), then inspect the installation steps and scripts before changing your current setup.

## Harness compatibility

The installation guide targets OpenClaw. Read the configuration profiles before applying them.

For Claude Code, Codex, Cursor, Gemini/Antigravity, Hermes or OpenClaw, start with the relevant instructions below or supply this README as context. Only use tools and files approved for that environment. A guide alone does not establish a tested integration.

## Project guide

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


## More from David Morgan

<p align="center">
  <a href="https://davidmorgan.pro/">Website</a> &nbsp; · &nbsp;
  <a href="https://davidmorgan.pro/blog">Blog</a> &nbsp; · &nbsp;
  <a href="https://davidmorgan.pro/card">Digital card</a>
</p>

<p align="center">
  <a href="https://x.com/davidmorgan_pro"><img src="https://cdn.simpleicons.org/x/828a95" width="25" height="25" alt="X"></a> &nbsp;
  <a href="https://www.instagram.com/david_morgan_pro"><img src="https://cdn.simpleicons.org/instagram/E4405F" width="25" height="25" alt="Instagram"></a> &nbsp;
  <a href="https://www.linkedin.com/in/david-morgan-05a66b206/"><img src="https://skillicons.dev/icons?i=linkedin" width="25" height="25" alt="LinkedIn"></a> &nbsp;
  <a href="https://www.tiktok.com/@david.morgan.pro"><img src="https://cdn.simpleicons.org/tiktok/828a95" width="25" height="25" alt="TikTok"></a> &nbsp;
  <a href="https://www.youtube.com/@davidmorgan2821"><img src="https://cdn.simpleicons.org/youtube/FF0033" width="25" height="25" alt="YouTube"></a> &nbsp;
  <a href="https://www.facebook.com/david.mo.554585"><img src="https://cdn.simpleicons.org/facebook/1877F2" width="25" height="25" alt="Facebook"></a> &nbsp;
  <a href="https://github.com/ClawKingAI"><img src="https://cdn.simpleicons.org/github/828a95" width="25" height="25" alt="GitHub"></a>
</p>

<p align="center">
  <a href="https://github.com/ClawKingAI/unified-openclaw-enhanced">⭐ Star this repo</a>
</p>
