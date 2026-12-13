#!/usr/bin/env bash
# 安装技能副本或项目规则，不清空已有目录。

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_SOURCE="${SCRIPT_DIR}/skills/vibe-workflow"

if [[ ! -d "${SKILL_SOURCE}" ]]; then
  echo "找不到技能源码目录： ${SKILL_SOURCE}" >&2
  exit 1
fi

print_usage() {
  cat <<EOF
Vibe Workflow 安装脚本

用法：./install.sh [目标]
  claude      ~/.claude/skills/vibe-workflow
  codex       ~/.codex/skills/vibe-workflow
  gemini      ~/.gemini/config/skills/vibe-workflow
  agents      ~/.agents/skills/vibe-workflow
  project     当前目录的 .agents/skills/vibe-workflow
  cursor      当前目录的 .cursor/rules/vibe-workflow.mdc
  windsurf    当前目录的 .windsurfrules
  cline       当前目录的 .clinerules
  all         全部全局目录、当前项目和编辑器规则
  auto        自动检测安装目标（默认）
  --help, -h  显示帮助

发现内容冲突时停止，保留此前已安装的目标。升级前请先备份并移走旧副本。
EOF
}

refuse_overwrite() {
  echo "已有内容或其他链接，未覆盖 $1。请先备份并移走旧副本，或手动合并。" >&2
  exit 1
}

install_to_dir() {
  local target_dir="$1"
  # 比较实际目录，兼容通过共享技能目录建立的多级链接。
  if [[ "$target_dir" -ef "$SKILL_SOURCE" ]]; then
    echo "已指向本仓库：$target_dir"
    return 0
  fi
  if [[ -L "$target_dir" || ( -e "$target_dir" && ! -d "$target_dir" ) ]]; then
    refuse_overwrite "$target_dir"
  fi
  mkdir -p "$target_dir"
  local contents
  contents="$(ls -Aq "$target_dir")" || refuse_overwrite "$target_dir"
  if [[ -n "$contents" ]]; then
    if diff -qr "$SKILL_SOURCE" "$target_dir" >/dev/null; then
      echo "内容已一致：$target_dir"
      return 0
    fi
    refuse_overwrite "$target_dir"
  fi
  cp -R "$SKILL_SOURCE/." "$target_dir/"
  echo "已安装 $2：$target_dir"
}

install_adapter_file() {
  local src_file="$1"
  local dest_file="$2"
  local label="$3"

  if [[ ! -f "${src_file}" ]]; then
    echo "找不到规则文件： ${src_file}" >&2
    exit 1
  fi
  if [[ -L "$dest_file" || -e "$dest_file" ]]; then
    if [[ ! -L "$dest_file" && -f "$dest_file" ]] && cmp -s "$src_file" "$dest_file"; then
      echo "规则已一致：$dest_file"
      return 0
    fi
    refuse_overwrite "$dest_file"
  fi
  mkdir -p "$(dirname "${dest_file}")"
  cp "${src_file}" "${dest_file}"
  echo "已安装 ${label} 规则： ${dest_file}"
}

install_claude()   { install_to_dir "${HOME}/.claude/skills/vibe-workflow" "Claude Code"; }
install_codex()    { install_to_dir "${HOME}/.codex/skills/vibe-workflow" "OpenAI Codex"; }
install_gemini()   { install_to_dir "${HOME}/.gemini/config/skills/vibe-workflow" "Antigravity / Gemini CLI"; }
install_agents()   { install_to_dir "${HOME}/.agents/skills/vibe-workflow" "共享技能"; }
install_project()  { install_to_dir "./.agents/skills/vibe-workflow" "项目技能"; }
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
    echo "未发现全局目录，安装到当前项目。"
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
    echo "未知选项： ${AGENT}" >&2
    print_usage
    exit 1
    ;;
esac

echo ""
echo "安装完成。请在新会话中确认技能是否可用。"
