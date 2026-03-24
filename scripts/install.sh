#!/bin/bash
# Install Unified OpenClaw Enhanced
# Usage: ./scripts/install.sh [--nemo]

set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OPENCLAW_DIR="${HOME}/.openclaw"
WORKSPACE_DIR="${OPENCLAW_DIR}/workspace"

echo "=== Unified OpenClaw Enhanced Installer ==="
echo ""

# Check OpenClaw is installed
if ! command -v openclaw &> /dev/null; then
    echo "ERROR: OpenClaw not found. Install with: npm install -g openclaw"
    exit 1
fi

echo "OpenClaw found: $(which openclaw)"

# Create directories
echo "Creating directories..."
mkdir -p "${WORKSPACE_DIR}/skills"
mkdir -p "${OPENCLAW_DIR}/unified-enhanced"

# Install skills
echo "Installing pattern skills..."
SKILLS=("routing" "parallel" "reflection" "memory" "planning")
for skill in "${SKILLS[@]}"; do
    if [ -d "${REPO_DIR}/skills/${skill}" ]; then
        cp -r "${REPO_DIR}/skills/${skill}" "${WORKSPACE_DIR}/skills/"
        echo "  ✓ Installed skill: ${skill}"
    fi
done

# Install agents
echo "Installing specialist agents..."
AGENTS=("backend-architect")
for agent in "${AGENTS[@]}"; do
    if [ -d "${REPO_DIR}/agents/${agent}" ]; then
        cp -r "${REPO_DIR}/agents/${agent}" "${OPENCLAW_DIR}/unified-enhanced/"
        echo "  ✓ Installed agent: ${agent}"
    fi
done

# Install configs
echo "Installing configuration templates..."
mkdir -p "${OPENCLAW_DIR}/config-templates"
cp "${REPO_DIR}/configs/"*.json5 "${OPENCLAW_DIR}/config-templates/"
echo "  ✓ Config templates installed to ${OPENCLAW_DIR}/config-templates/"

# Install NemoClaw policies (if requested)
if [ "$1" == "--nemo" ]; then
    echo "Installing NemoClaw policy presets..."
    mkdir -p "${OPENCLAW_DIR}/nemoclaw-policies"
    cp -r "${REPO_DIR}/nemoclaw/policies/"* "${OPENCLAW_DIR}/nemoclaw-policies/"
    echo "  ✓ NemoClaw policies installed"
fi

echo ""
echo "=== Installation Complete ==="
echo ""
echo "Next steps:"
echo "1. Restart gateway: openclaw gateway restart"
echo "2. (Optional) Apply a config: cp ${OPENCLAW_DIR}/config-templates/personal.json5 ${OPENCLAW_DIR}/openclaw.json"
echo "3. Use skills: Reference @unified-openclaw-enhanced/skills/[skill-name]/SKILL.md in your tasks"
echo ""
echo "Installed skills: ${SKILLS[*]}"
echo "Installed agents: ${AGENTS[*]}"
