# Antigravity 与 Gemini 安装

先查看当前客户端实际读取的技能目录。在本仓库根目录选择一个与配置匹配的命令：

- `./install.sh gemini`：复制到 `~/.gemini/config/skills/vibe-workflow`。
- `./install.sh agents`：复制到 `~/.agents/skills/vibe-workflow`。

使用项目内的共享目录时，在目标项目根目录执行 `/path/to/vibe-workflow/install.sh project`，将示例路径替换成仓库的实际路径。目标与源码不同时先备份并移走旧副本。安装后在新会话确认技能可见。
