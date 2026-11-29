#!/usr/bin/env bash
# Vibe Workflow: Multi-Agent Installer Script
# Supports: Claude Code, OpenAI Codex, Antigravity / Gemini CLI, ~/.agents/skills, Project-local (.agents/skills), Cursor, Windsurf, Cline

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_SOURCE="${SCRIPT_DIR}/skills/vibe-workflow"

if [[ ! -d "${SKILL_SOURCE}" ]]; then
  echo "Error: Skill source directory not found at ${SKILL_SOURCE}" >&2
  exit 1
fi

print_usage() {
  cat <<EOF
Vibe Workflow Multi-Agent Installer

Usage:
  ./install.sh [agent]

Supported agents:
  claude      Install globally for Claude Code (~/.claude/skills/vibe-workflow)
  codex       Install globally for OpenAI Codex (~/.codex/skills/vibe-workflow)
  gemini      Install globally for Antigravity / Gemini (~/.gemini/config/skills/vibe-workflow)
  agents      Install globally to shared open standard directory (~/.agents/skills/vibe-workflow)
  project     Install to current project directory (.agents/skills/vibe-workflow)
  cursor      Copy thin Cursor rule adapter (.cursor/rules/vibe-workflow.mdc)
  windsurf    Copy thin Windsurf rule adapter (.windsurfrules)
  cline       Copy thin Cline / Roo Code rule adapter (.clinerules)
  all         Install to all global agent directories + project + IDE adapters
  auto        Auto-detect installed agent environments (default)

Options:
  --help, -h  Show this help message
EOF
}

install_to_dir() {
  local target_dir="$1"
  local agent_name="$2"

  echo "Installing Vibe Workflow for ${agent_name}..."
  if [[ -L "${target_dir}" ]]; then
    local link_target
    link_target="$(readlink "${target_dir}" || true)"
    if [[ "${link_target}" == "${SKILL_SOURCE}" ]]; then
      echo "✓ Already linked to source repository: ${target_dir}"
      return 0
    fi
    rm -f "${target_dir}"
  fi

  mkdir -p "${target_dir}"
  rm -rf "${target_dir:?}"/*
  cp -R "${SKILL_SOURCE}/"* "${target_dir}/"
  echo "✓ Successfully installed to: ${target_dir}"
}

install_adapter_file() {
  local src_file="$1"
  local dest_file="$2"
  local label="$3"

  if [[ ! -f "${src_file}" ]]; then
    echo "Error: Adapter source not found: ${src_file}" >&2
    exit 1
  fi
  mkdir -p "$(dirname "${dest_file}")"
  cp "${src_file}" "${dest_file}"
  echo "✓ Installed ${label} adapter to: ${dest_file}"
}

install_claude()   { install_to_dir "${HOME}/.claude/skills/vibe-workflow" "Claude Code"; }
install_codex()    { install_to_dir "${HOME}/.codex/skills/vibe-workflow" "OpenAI Codex"; }
install_gemini()   { install_to_dir "${HOME}/.gemini/config/skills/vibe-workflow" "Antigravity / Gemini CLI"; }
install_agents()   { install_to_dir "${HOME}/.agents/skills/vibe-workflow" "Shared Open Agents (~/.agents/skills)"; }
install_project()  { install_to_dir "./.agents/skills/vibe-workflow" "Project (.agents/skills)"; }
install_cursor()   { install_adapter_file "${SCRIPT_DIR}/adapters/cursor/vibe-workflow.mdc" "./.cursor/rules/vibe-workflow.mdc" "Cursor"; }
install_windsurf() { install_adapter_file "${SCRIPT_DIR}/adapters/windsurf/.windsurfrules" "./.windsurfrules" "Windsurf"; }
install_cline()    { install_adapter_file "${SCRIPT_DIR}/adapters/cline/.clinerules" "./.clinerules" "Cline / Roo Code"; }

install_all_detected() {
  local installed_any=false

  if [[ -d "${HOME}/.claude" ]] || command -v claude >/dev/null 2>&1; then
    install_claude
    installed_any=true
  fi
  if [[ -d "${HOME}/.codex" ]] || command -v codex >/dev/null 2>&1; then
    install_codex
    installed_any=true
  fi
  if [[ -d "${HOME}/.gemini" ]]; then
    install_gemini
    installed_any=true
  fi
  if [[ -d "${HOME}/.agents" ]]; then
    install_agents
    installed_any=true
  fi
  if git rev-parse --is-inside-work-tree >/dev/null 2>&1 && [[ "$(pwd -P)" != "$(cd "${SCRIPT_DIR}" && pwd -P)" ]]; then
    install_project
    installed_any=true
  fi

  if [[ "${installed_any}" == false ]]; then
    echo "No standard global agent directories found. Installing to local project (.agents/skills/)..."
    install_project
  fi
}

AGENT="${1:-auto}"
case "${AGENT}" in
  claude|--claude)       install_claude ;;
  codex|--codex)         install_codex ;;
  gemini|antigravity|--gemini) install_gemini ;;
  agents|--agents)       install_agents ;;
  project|local|--project) install_project ;;
  cursor|--cursor)       install_cursor ;;
  windsurf|--windsurf)   install_windsurf ;;
  cline|--cline)         install_cline ;;
  all|--all)
    install_claude
    install_codex
    install_gemini
    install_agents
    install_project
    install_cursor
    install_windsurf
    install_cline
    ;;
  auto)                  install_all_detected ;;
  -h|--help|help)        print_usage; exit 0 ;;
  *)
    echo "Unknown option: ${AGENT}" >&2
    print_usage
    exit 1
    ;;
esac

echo ""
echo "Vibe Workflow installation complete! Start using it in your next agent prompt."
