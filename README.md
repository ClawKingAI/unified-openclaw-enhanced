# Unified OpenClaw Enhanced

A distribution layer for OpenClaw that composes the best practices from Agency Agents, Agentic Design Patterns, and NemoClaw into a coherent, installable package.

## Table of Contents

- [What It Is](#what-it-is)
- [How It Works](#how-it-works)
- [What's Included](#whats-included)
- [Getting Started](#getting-started)
- [Compatibility](#compatibility)
- [Commercial Services and Pro Version](#commercial-services-and-pro-version)
- [Six-Skill Orchestration](#six-skill-orchestration)
- [Safety and Fact Rules](#safety-and-fact-rules)
- [License](#license)

## What It Is

Unified OpenClaw Enhanced is a distribution layer for OpenClaw. It is not a fork of OpenClaw; it uses OpenClaw extension mechanisms. It packages skills, plugins, and agents; pattern-backed workflows as executable skills; and security-first profiles, including sandbox and NemoClaw configurations.

Use it if you run OpenClaw and want curated specialist workspaces, design-pattern skills, and hardened configuration without modifying OpenClaw core.

The original README is preserved in [docs/original-README.md](docs/original-README.md). Design notes are in [DESIGN.md](DESIGN.md). Source credits are in [CREDITS.md](CREDITS.md).

## How It Works

1. Install OpenClaw, or install the NemoClaw secure profile for always-on use, as documented in Getting Started.
2. Install this enhancement so OpenClaw can load its skills, agents, configs, and optional NemoClaw policies.
3. After installation, the original README says the enhancement provides a router agent that classifies tasks and dispatches to specialists, pattern skills invoked by skill name, security profiles applied from config templates, and demo notebooks that show the patterns in action.

Every agent starts with [AGENTS.md](AGENTS.md). Harness-specific instructions lead back to that file.

## What's Included

### Skills

| Skill | Purpose |
| --- | --- |
| [Routing](skills/routing/SKILL.md) | Route tasks to the appropriate specialist agent based on task type. |
| [Parallel](skills/parallel/SKILL.md) | Execute multiple independent tasks simultaneously using sub-agents. |
| [Reflection](skills/reflection/SKILL.md) | Self-critique and improve outputs through iteration. |
| [Memory](skills/memory/SKILL.md) | Persist and retrieve context across sessions and agents. |
| [Planning](skills/planning/SKILL.md) | Decompose complex tasks into manageable phases with clear dependencies. |

The original README also lists a `guardrails` skill. That skill folder is not present in this checkout.

### Agents, configs, and security profile

| Layer | Source named in this repository | What you get |
| --- | --- | --- |
| Specialist Agents | Agency Agents | Curated workspaces with SOUL.md, AGENTS.md, and IDENTITY.md |
| Pattern Skills | Agentic Design Patterns | Routing, parallelization, reflection, memory, planning |
| Security Profile | NemoClaw | Deny-by-default network, policy presets, approval flows |
| Demos | All sources | Working examples you can run and audit, as described in the original README |

Present in this checkout:

- [agents/backend-architect/](agents/backend-architect/) — Backend Architect workspace (`AGENTS.md`, `IDENTITY.md`, `SOUL.md`)
- [configs/personal.json5](configs/personal.json5) — local development config
- [configs/secure.json5](configs/secure.json5) — hardened config
- [nemoclaw/policies/minimal-allow.yaml](nemoclaw/policies/minimal-allow.yaml) — deny-by-default policy

The original README also lists specialist agents `ai-engineer`, `devops-automator`, `ux-researcher`, and `sales-engineer`; `configs/team.json5`; `packages/openclaw-enhanced-plugin/`; `demos/notebooks/`; `scripts/install-agents.sh`; and `scripts/verify-setup.sh`. Those paths are not present in this checkout.

### Scripts

| Script | Purpose |
| --- | --- |
| [Convert](scripts/agent-ready/convert.sh) | Generates harness files and [adapters](adapters/) from one source |
| [Install](scripts/agent-ready/install.sh) | Auto-detects installed tools and installs skills |
| [Check](scripts/agent-ready/check_standard.py) | Checks this repository against the agent-ready standard |
| [OpenClaw installer](scripts/install.sh) | Installs this repository's pattern skills, the Backend Architect agent, and config templates into `~/.openclaw`. Pass `--nemo` to also copy NemoClaw policy presets. |

### Plugins

| Harness | File |
| --- | --- |
| Claude Code | [.claude-plugin/plugin.json](.claude-plugin/plugin.json) |
| Codex CLI and Codex app | [plugin.json](plugin.json), [.codex-plugin/plugin.json](.codex-plugin/plugin.json) |
| Cursor | [.cursor-plugin/plugin.json](.cursor-plugin/plugin.json) |
| Gemini CLI | [gemini-extension.json](gemini-extension.json) |
| Antigravity | [.antigravity-plugin/plugin.json](.antigravity-plugin/plugin.json) |
| Hermes | [adapters/hermes/plugin/plugin.yaml](adapters/hermes/plugin/plugin.yaml) |

## Getting Started

Prerequisites: OpenClaw. The original README recommends Node 24 and documents `npm install -g openclaw` plus `openclaw onboard --install-daemon`. The NemoClaw secure profile also requires NemoClaw. The conversion and installation scripts require Python 3.10 or later.

Clone the repository. Private repositories require the user's existing GitHub access.

    git clone https://github.com/ClawKingAI/unified-openclaw-enhanced.git
    cd unified-openclaw-enhanced

Opening the cloned repository in an agent needs no extra installation: the active harness files are already included. To use its skills elsewhere, preview and run the installer:

    bash scripts/agent-ready/install.sh --list
    bash scripts/agent-ready/install.sh --dry-run
    bash scripts/agent-ready/install.sh

The installer auto-detects tools. Select one tool with --tool followed by its name, or install into another project with --project /path/to/project. It stops instead of overwriting different existing files.

Regenerate all harness files after changing [agent-ready.json](agent-ready.json), [AGENTS.md](AGENTS.md), or a skill:

    bash scripts/agent-ready/convert.sh
    bash scripts/agent-ready/convert.sh --check

### Claude Code

Open this folder and start Claude Code; it reads [CLAUDE.md](CLAUDE.md). To install the skills for your user:

    bash scripts/agent-ready/install.sh --tool claude-code

To install as a plugin:

    claude plugin marketplace add ClawKingAI/unified-openclaw-enhanced
    claude plugin install unified-openclaw-enhanced@unified-openclaw-enhanced-marketplace

### Codex CLI

Open this folder and start Codex; it reads [AGENTS.md](AGENTS.md) and discovers skills in [.agents/skills](.agents/skills/). To install the skills for your user:

    bash scripts/agent-ready/install.sh --tool codex

To register this repository as a plugin marketplace:

    codex plugin marketplace add ClawKingAI/unified-openclaw-enhanced

### Codex app

Codex app and the ChatGPT desktop app use the same project instructions and skills. Open this repository, or run:

    bash scripts/agent-ready/install.sh --tool codex-app

Alternatively, restart the desktop app after opening a repository that contains [.agents/plugins/marketplace.json](.agents/plugins/marketplace.json), then choose the plugin from the Plugins Directory.

### Cursor

Open this folder in Cursor; it reads [AGENTS.md](AGENTS.md) and [.cursor/rules/agent-ready.mdc](.cursor/rules/agent-ready.mdc). To install the skills for your user:

    bash scripts/agent-ready/install.sh --tool cursor

### Gemini CLI

Open this folder; Gemini CLI reads [GEMINI.md](GEMINI.md). From the repository root, install the extension or the skills:

    gemini extensions install .
    bash scripts/agent-ready/install.sh --tool gemini-cli

Choose one of these installation methods.

### Antigravity

Open this folder in Antigravity; it reads [AGENTS.md](AGENTS.md) and discovers [.agents/skills](.agents/skills/). To install the whole repository as a plugin, or install only its skills:

    agy plugin install .
    bash scripts/agent-ready/install.sh --tool antigravity

Choose one of these installation methods.

### Hermes

Launch Hermes inside this repository and trust its project skills when prompted:

    hermes skills trust

To install the skills for your user:

    bash scripts/agent-ready/install.sh --tool hermes

### OpenClaw

Use this repository as an OpenClaw workspace to load its [AGENTS.md](AGENTS.md) and [skills](skills/), or copy the skills into your existing OpenClaw workspace:

    bash scripts/agent-ready/install.sh --tool openclaw

For a custom workspace, add --project /path/to/workspace. The installer does not replace an existing OpenClaw identity or personality.

The original OpenClaw installer in this repository is:

    ./scripts/install.sh
    ./scripts/install.sh --nemo

### OpenCode

Open this folder in OpenCode; it reads [AGENTS.md](AGENTS.md) and [opencode.json](opencode.json). To install the skills for your user:

    bash scripts/agent-ready/install.sh --tool opencode

### Any agent

Tell the agent: "Read AGENTS.md at the root of this repository and follow its loading order." An agent that supports Agent Skills but was not detected can use:

    bash scripts/agent-ready/install.sh --tool any

### Other agents

GitHub Copilot, Windsurf, Cline, Continue, Roo Code, Aider and Zed also have instruction files. Install into another project by naming the tool:

    bash scripts/agent-ready/install.sh --tool copilot --project /path/to/project

Aider loads its instructions with aider --read CONVENTIONS.md.

### Use this repository

Track A, native OpenClaw, as documented in the original README:

    npm install -g openclaw
    openclaw onboard --install-daemon
    openclaw plugins install unified-openclaw-enhanced
    ./scripts/install-agents.sh

`./scripts/install-agents.sh` is named in the original README and is not present in this checkout. The installer that is present is `./scripts/install.sh`.

Track B, NemoClaw secure profile, as documented in the original README:

    curl -fsSL https://www.nvidia.com/nemoclaw.sh | bash
    nemoclaw my-assistant connect
    openclaw plugins install unified-openclaw-enhanced

After installation, the original README says to restart the gateway:

    openclaw gateway restart

Optional config copy documented by `scripts/install.sh`:

    cp ~/.openclaw/config-templates/personal.json5 ~/.openclaw/openclaw.json

## Compatibility

Compatibility below means the repository ships the file format documented by that harness. Runtime testing of these harnesses has not been performed in this repository.

| Agent harness | Instructions | Skills or packaging |
| --- | --- | --- |
| Claude Code | [CLAUDE.md](CLAUDE.md) | [.claude/skills](.claude/skills/), [.claude-plugin/plugin.json](.claude-plugin/plugin.json) |
| Codex CLI | [AGENTS.md](AGENTS.md) | [.agents/skills](.agents/skills/), [.codex-plugin/plugin.json](.codex-plugin/plugin.json) |
| Codex app | [AGENTS.md](AGENTS.md) | [.agents/skills](.agents/skills/), [.agents/plugins/marketplace.json](.agents/plugins/marketplace.json) |
| Cursor | [.cursor/rules/agent-ready.mdc](.cursor/rules/agent-ready.mdc) | [.cursor-plugin/plugin.json](.cursor-plugin/plugin.json) |
| Gemini CLI | [GEMINI.md](GEMINI.md) | [gemini-extension.json](gemini-extension.json) |
| Antigravity | [AGENTS.md](AGENTS.md) | [.antigravity-plugin/plugin.json](.antigravity-plugin/plugin.json) |
| Hermes Agent | [AGENTS.md](AGENTS.md) | [.agents/skills](.agents/skills/), [Hermes plugin](adapters/hermes/plugin/plugin.yaml) |
| OpenClaw | [AGENTS.md](AGENTS.md) | [skills](skills/) |
| OpenCode | [AGENTS.md](AGENTS.md) | [opencode.json](opencode.json) |
| Any agent | [AGENTS.md](AGENTS.md) | [plugin.json](plugin.json) |
| GitHub Copilot | [.github/copilot-instructions.md](.github/copilot-instructions.md) | [Project installer](scripts/agent-ready/install.sh) |
| Windsurf | [.windsurf/rules/agent-ready.md](.windsurf/rules/agent-ready.md) | [Project installer](scripts/agent-ready/install.sh) |
| Cline | [.clinerules/agent-ready.md](.clinerules/agent-ready.md) | [Project installer](scripts/agent-ready/install.sh) |
| Continue | [.continue/rules/agent-ready.md](.continue/rules/agent-ready.md) | [Project installer](scripts/agent-ready/install.sh) |
| Roo Code | [.roo/rules/agent-ready.md](.roo/rules/agent-ready.md) | [Project installer](scripts/agent-ready/install.sh) |
| Aider | [CONVENTIONS.md](CONVENTIONS.md) | [Project installer](scripts/agent-ready/install.sh) |
| Zed | [AGENTS.md](AGENTS.md) | [Adapter documentation](adapters/README.md) |

## Commercial Services and Pro Version

- Commercial services: [BLANK: ask David: are there commercial services for Unified OpenClaw Enhanced?]
- Pro version: [BLANK: ask David: is there a Pro version of Unified OpenClaw Enhanced, and what does it include?]
- Pricing: [BLANK: ask David: approved prices for Unified OpenClaw Enhanced, if any]
- Contact: [BLANK: ask David: approved contact for Unified OpenClaw Enhanced]

## Six-Skill Orchestration

This repository can be used within the single-business workflow described in [ORCHESTRATION.md](ORCHESTRATION.md). That workflow keeps one shared business profile and connects Voice ID DNA, Audience ID DNA, Messaging DNA, RightLead, SourceCut and Vision Skillz Studio.

[BLANK: ask David: which input this repository takes from the six-skill workflow and which output it provides]

## Safety and Fact Rules

Use only facts, prices, reviews, and numbers the owner gives you. If something is missing, leave it clearly marked blank and ask the owner for it. Don't make anything up. Never invent customer quotes, testimonials, ratings, user counts, awards, or logos. Fabricated reviews are illegal.

Nothing is sent, posted, published or purchased without the owner's explicit approval. Do not include secrets or personal information. Check finished deliverables on a phone-sized screen.

This distribution follows OpenClaw's security guidance:

- Inbound content is untrusted
- Hard controls: tool policy, exec approvals, sandboxing, allowlists
- DM policy: pairing by default
- Sandbox: per-agent isolation for non-main sessions

When using NemoClaw:

- Deny-by-default network
- Explicit endpoint allowlisting
- Operator approval for unknown destinations

## License

This repository is licensed under the MIT License. See [LICENSE](LICENSE). Copyright (c) 2026 Kingdom Claw.

Credits: OpenClaw for the runtime and extension mechanisms; Agency Agents for the specialist persona spec and workspace format; Agentic Design Patterns for pattern taxonomy and implementations (MIT code); NemoClaw for security policies and sandbox orchestration. See [CREDITS.md](CREDITS.md).
