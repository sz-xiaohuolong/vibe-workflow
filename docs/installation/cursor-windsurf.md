# Cursor、Windsurf 与 Cline 项目规则

这些规则只指向技能，不包含另一套工作流。在目标项目根目录执行以下命令，把示例路径换成本仓库的实际路径。已有可读取的全局技能时可以跳过第一行。

```bash
/path/to/vibe-workflow/install.sh project
/path/to/vibe-workflow/install.sh cursor
```

第二行按编辑器三选一：`cursor` 写入 `.cursor/rules/vibe-workflow.mdc`，`windsurf` 写入 `.windsurfrules`，`cline` 写入 `.clinerules`。已有不同规则时脚本拒绝覆盖，请对照[适配文件](../../adapters/)手动合并，保留原项目约束。

新会话中明确要求使用 Vibe Workflow，检查能否读取项目内的 `.agents/skills/vibe-workflow/SKILL.md` 或已安装的同名技能。复制了规则文件不等于编辑器已启用规则。
