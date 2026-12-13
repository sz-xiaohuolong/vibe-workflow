# Vibe Workflow

你决定这次做到哪里，AI 在范围内持续开发，用真实结果证明做到了什么。遇到仍需你决定的重大取舍，只暂停受影响的部分。

## 直接试用

在支持技能的客户端安装仓库发布版：

```bash
npx skills add sz-xiaohuolong/vibe-workflow
```

要使用当前源码，在目标项目根目录执行 `/path/to/vibe-workflow/install.sh project`，把路径换成仓库的实际位置。也可按客户端选择：[Codex](docs/installation/codex.md) · [Claude Code](docs/installation/claude-code.md) · [Gemini 与 Antigravity](docs/installation/antigravity-gemini.md) · [编辑器规则](docs/installation/cursor-windsurf.md)。

打开新会话，用一句话说明目标和边界，例如：

```text
$vibe-workflow 修复导出 CSV 后中文乱码的问题，用出错样本核对结果，不推送。
```

不必先初始化。只想了解现状时，用 `$vibe-workflow init 只读接管，列出当前进度和验证缺口，不修改文件。`

## 它会做多少

- **小改动**：先看现有实现，直接修改并核对结果，不建一套项目文档。
- **新产品**：先查成熟产品和可复用代码，把真正影响选择的方案、代价和推荐交给你。只要求讨论就不建工程。
- **长期开发**：每次做出一个能独立验证的结果，按反馈继续，原地更新受影响的说明。可选专业技能缺席时也能工作。

在允许提交的 Git 仓库，默认只将本次通过必要验证的成果提交到本地。可明确说“不提交”。**推送需要明确授权，自动部署也要在授权范围内，正式发布由你决定。**

[使用指南](docs/USER_GUIDE.zh-CN.md) · [常见任务](README.zh-CN.md) · [技能入口](skills/vibe-workflow/SKILL.md) · [设计原则](docs/CONSTITUTION.md) · [版本记录](docs/SKILL_UPDATES.zh-CN.md) · [参与改进](CONTRIBUTING.md) · [MIT 许可](LICENSE)
