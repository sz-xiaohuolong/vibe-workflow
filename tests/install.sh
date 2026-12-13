#!/usr/bin/env bash
# 只在临时用户目录和临时项目中测试，绝不修改实际安装。
set -euo pipefail
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
source_dir="$repo/skills/vibe-workflow"
scratch="$(mktemp -d "${TMPDIR:-/tmp}/vibe-install.XXXXXXXX")"
scratch="$(cd "$scratch" && pwd -P)"
trap 'rm -rf -- "$scratch"' EXIT
export HOME="$scratch/home"
mkdir -p "$HOME/.agents/skills" "$HOME/.codex/skills" "$scratch/目标 项目"
cd "$scratch/目标 项目"
install_for() { bash "$repo/install.sh" "$1" >/dev/null; }
expect_conflict() {
  if install_for "$1" 2>/dev/null; then
    echo "未拒绝覆盖已有内容：$1" >&2
    exit 1
  fi
}

ln -s "$source_dir" "$HOME/.agents/skills/vibe-workflow"
ln -s ../../.agents/skills/vibe-workflow "$HOME/.codex/skills/vibe-workflow"
install_for codex
[[ -L "$HOME/.codex/skills/vibe-workflow" && "$HOME/.codex/skills/vibe-workflow" -ef "$source_dir" ]] || { echo '多级链接被替换' >&2; exit 1; }

install_for project
install_for project
diff -qr "$source_dir" .agents/skills/vibe-workflow
printf '个人内容\n' > .agents/skills/vibe-workflow/notes
expect_conflict project
[[ $(cat .agents/skills/vibe-workflow/notes) == 个人内容 ]]

install_for cursor
install_for cursor
cmp "$repo/adapters/cursor/vibe-workflow.mdc" .cursor/rules/vibe-workflow.mdc
printf '个人规则\n' > .clinerules
ln -s .clinerules .windsurfrules
expect_conflict cline
expect_conflict windsurf
[[ -L .windsurfrules && $(cat .clinerules) == 个人规则 ]]
echo '隔离安装、重复安装、软链接与冲突保护：通过'
