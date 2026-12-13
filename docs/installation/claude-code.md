# Claude Code 安装

在本仓库根目录执行 `./install.sh claude`，将当前技能复制到 `~/.claude/skills/vibe-workflow`。如已有不同内容，脚本会停止；先备份并移走旧目录，再重新安装。

只想在一个项目中使用时，可将本仓库 `skills/vibe-workflow` 整个目录复制到目标项目的 `.claude/skills/` 下，避免覆盖同名目录。打开新会话，确认可以选择 `vibe-workflow`，先用只读接管检查加载结果。
