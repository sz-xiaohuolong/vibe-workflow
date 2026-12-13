# Vibe Workflow

**你定范围，AI 在授权内持续开发，交付你能核对的结果。**

Vibe Workflow 是给 AI 编程助手的轻量开发技能（Agent Skill）。从讨论一个想法到接手旧项目，都可以直接用。你不必为每一步点头，也不用先装一套其他技能。

[观看介绍视频 · 46 秒](assets/vibe-workflow.mp4) · [快速安装](#快速安装) · [9 个场景示例](README.zh-CN.md) · [完整使用指南](docs/USER_GUIDE.zh-CN.md)

[![观看 Vibe Workflow 演示：导出成功，中文却乱码](assets/vibe-workflow-hero.png)](https://raw.githubusercontent.com/sz-xiaohuolong/vibe-workflow/main/assets/vibe-workflow.mp4)

## “导出成功”，中文却乱码

短片里的茶单有三行。修复前后，导出命令都提示成功，但用示例读取器打开，修复前没有一行和原文一致，修复后「桂花乌龙」「西湖龙井」「茉莉花茶」三行全部对上了。短片用动画还原这次本地实验。

在编程助手的对话里说：

```text
$vibe-workflow 修复 CSV 导出后中文乱码的问题。
用现有出错样本核对，修好后从同一入口重新导出检查，不推送。
```

界面显示“导出成功”，只能说明程序报告了成功。你要的是**打开文件，看到的中文和原文一致**。这条要求决定了 AI 接下来怎么做：

1. **复现。** 保留出错文件，用原来的方式导出并打开。对照原文、文件编码和读取方式，先分清是写错了，还是读错了。
2. **修复并复验。** 用同一份输入重新导出，读回新文件，逐项对照中文内容。若只能验证文件内容，没法在你用的表格软件里打开，就明确说出这一点。
3. **停在本地。** 必要检查通过后，只提交这次修复和对应测试。你改到一半的其他内容保持原样，不能安全拆分就先不提交。

## 快速安装

在终端里用 `skills` 命令行工具安装：

```bash
npx skills add sz-xiaohuolong/vibe-workflow
```

安装后打开新会话。在 Codex 里可以先试下面这条只读指令。`$vibe-workflow init` 是发给 AI 的消息，不是终端命令；日常开发也不必先运行它。

```text
$vibe-workflow init 只读检查这个仓库。告诉我怎么启动、哪些功能有验证记录、
还有哪些结果没法确认。不要修改文件。
```

<details>
<summary>已下载源码？用安装脚本指定客户端</summary>

在本仓库根目录任选一条命令：

```bash
./install.sh           # 自动检测本机已有的客户端
./install.sh claude    # ~/.claude/skills/vibe-workflow
./install.sh codex     # ~/.codex/skills/vibe-workflow
./install.sh gemini    # ~/.gemini/config/skills/vibe-workflow
./install.sh agents    # ~/.agents/skills/vibe-workflow
```

只给一个项目安装时，在**目标项目根目录**运行下面的命令，把路径换成本仓库的实际位置：

```bash
/path/to/vibe-workflow/install.sh project
```

脚本会保留指向本仓库源码的链接。遇到内容不同的旧副本或已有规则时会停止，不直接覆盖。升级前先备份并移走旧副本。

</details>

安装说明：[Codex](docs/installation/codex.md) · [Claude Code](docs/installation/claude-code.md) · [Antigravity / Gemini](docs/installation/antigravity-gemini.md) · [Cursor / Windsurf / Cline](docs/installation/cursor-windsurf.md)

## 哪些事 AI 继续做，哪些事要问你？

- **还在选方向。** 比如做一个音频不能外传的会议工具，先查同类产品和能复用的开源代码，再比较可行方案、成本和限制。你说“只讨论”，就不建工程。
- **已经确认第一版。** 先做出能保存、重启后能回放的录音，再处理异常输入。每做完一项就核对结果、继续下一项。云同步要额外付费？只暂停云同步，已经授权的本地导出照常做。
- **只改一处。** 改按钮文案，核对实际显示并完成项目必跑检查即可。删除历史数据哪怕只改一行，也要查清影响、备份和恢复办法。
- **换个会话接着做。** 先用当前分支、代码和运行结果核对上次进度。每次收尾更新过时的说明，给后续维护留好入口；一次性脚本不用配一整套设计文档。

## 和已有技能一起用

Vibe 可以独立工作。需要专门的方法时，可以用 `grilling` 讨论架构取舍，用 `tdd` 先写出能复现缺陷的测试，再改实现。日常验收优先用项目已有的验证命令或 `verify-项目名`。已有结果仍适用时，只补缺少的检查，不重复测试或提交。详见[可选能力与使用条件](skills/vibe-workflow/references/integrations.md)。

## 提交、推送、部署、发布是四件事

| 动作 | 什么时候执行 |
| --- | --- |
| 本地提交 | 仓库允许且必要验证通过后默认自动提交本次改动。说“不提交”即可关闭。 |
| 推送远端 | 你明确授权目标仓库和分支后才推送。强推、改写历史需要单独授权。 |
| 自动部署 | 如果推送会触发部署，而你的授权没包括部署，AI 会在推送前停下。 |
| 正式发布 | 由你决定发布什么、发布到哪里。发布后核对实际结果。 |

## 继续阅读

[场景用法手册](README.zh-CN.md) · [完整使用指南](docs/USER_GUIDE.zh-CN.md) · [技能入口](skills/vibe-workflow/SKILL.md) · [设计原则](docs/CONSTITUTION.md) · [更新记录](docs/SKILL_UPDATES.zh-CN.md) · [参与改进](CONTRIBUTING.md) · [MIT 许可](LICENSE)
