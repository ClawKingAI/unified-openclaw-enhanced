# Credits

This repository is an original synthesis that draws from multiple sources. This file acknowledges those sources while clarifying what is original versus adapted.

## OpenClaw

- **Repository**: https://github.com/openclaw/openclaw
- **What it provides**: Runtime, gateway, multi-channel messaging, tools, skills, plugins, configuration system
- **How we use it**: As the base runtime — we do NOT fork or modify OpenClaw core
- **License**: MIT

## Agency Agents

- **Repository**: https://github.com/ClawKingAI/agency-agents
- **What it provides**: Specialist persona format, deliverable templates, workspace structure (SOUL.md/AGENTS.md/IDENTITY.md), OpenClaw integration guide
- **How we use it**: 
  - Adopted the workspace format for agent definitions
  - Curated a subset of specialists (Backend Architect, AI Engineer, DevOps Automator, UX Researcher, Sales Engineer)
  - Preserved the "deliverable templates + success metrics" pattern
- **What is original**: Our agent prompts are original adaptations, not copies
- **License**: MIT

## Agentic Design Patterns

- **Repository**: https://github.com/evoiz/Agentic-Design-Patterns
- **Author**: Antonio Gulli
- **What it provides**: Pattern taxonomy, notebook implementations, architectural concepts
- **How we use it**:
  - Extracted pattern concepts (routing, parallelization, reflection, memory, planning)
  - Implemented original OpenClaw skill versions of these patterns
  - MAY include MIT-licensed code examples with attribution
- **What we do NOT include**: Copyrighted book prose (all rights reserved)
- **License**: MIT for code examples; book content © Antonio Gulli

## NemoClaw

- **Repository**: https://github.com/nvidia/nemoclaw (or appropriate URL)
- **What it provides**: Security policies, deny-by-default network, OpenShell sandbox, inference routing
- **How we use it**:
  - Policy presets for locked-down execution
  - Security profile documentation
  - Configuration examples for always-on operation
- **License**: As specified by NVIDIA

## Original Creation

The following are original to Unified OpenClaw Enhanced:

- All skill implementations in `/skills/`
- All agent prompts in `/agents/`
- All configuration templates in `/configs/`
- All scripts in `/scripts/`
- All documentation
- The integration architecture and composition model
- Demo notebooks that demonstrate the unified workflows

## Attribution

If you use this distribution, please:

1. Acknowledge OpenClaw as the runtime
2. Credit Agency Agents for the workspace format
3. Credit Agentic Design Patterns for pattern concepts
4. Follow each source's license terms
