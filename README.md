# Vibe Workflow

Vibe Workflow 是给 AI 编程助手用的轻量开发技能（Agent Skill），可以单独安装使用。

我写 Vibe 是想少交代几遍同样的事。比如让 AI 修一个 bug，我希望它改完代码，能拿最初出错的那份文件再试一次，不用等我追问。

[观看介绍视频 · 46 秒](assets/vibe-workflow.mp4) · [快速安装](#快速安装) · [9 个场景示例](README.zh-CN.md) · [完整使用指南](docs/USER_GUIDE.zh-CN.md)

[![观看 Vibe Workflow 演示：导出成功，中文却乱码](assets/vibe-workflow-hero.png)](https://raw.githubusercontent.com/sz-xiaohuolong/vibe-workflow/main/assets/vibe-workflow.mp4)

## 「导出成功」，中文却乱码

短片里的茶单只有三行。导出命令提示成功，打开 CSV 一看，第一行的「桂花乌龙」成了「妗傝姳涔岄緳」，另外两行也全是乱码。

遇到这种问题，可以直接把出错的文件交给编程助手：

```text
$vibe-workflow 修复 CSV 导出后中文乱码的问题。
用现有出错样本核对，修好后从同一入口重新导出检查，不推送。
```

AI 会保留出错的文件，按你原来的操作重现问题，再对照原文和文件编码，查清楚是写错了，还是读错了。

这次是读错了。短片用动画还原了本地实验：文件按 UTF-8 写入，示例读取器没找到编码标记，就按 GBK 打开了。让导出程序在文件开头写入 UTF-8 标记，再导一次，命令提示的还是「导出成功」。这回用同一个读取器打开，桂花乌龙、西湖龙井、茉莉花茶，三行都和原文对上了。

这次只测了示例读取器。如果你遇到的是某款表格软件里的乱码，最好把软件名和打开方式也告诉 AI。它没法在那款软件里复验时，会说明实际测到了哪一步。

## 快速安装

在终端里用 `skills` 命令行工具安装：

```bash
npx skills add sz-xiaohuolong/vibe-workflow
```

装好后，在 Codex 里开个新会话，直接说你想改什么。刚接手一个旧项目，可以先发下面这条只读消息。`$vibe-workflow init` 只在对话里用，不是终端命令。

```text
$vibe-workflow init 只读检查这个仓库。告诉我怎么启动、哪些功能有验证记录、
还有哪些结果没法确认。不要修改文件。
```

<details>
<summary>从源码安装，指定客户端或项目</summary>

在本仓库根目录任选一条命令：

```bash
./install.sh           # 自动检测本机已有的客户端
./install.sh claude    # ~/.claude/skills/vibe-workflow
./install.sh codex     # ~/.codex/skills/vibe-workflow
./install.sh gemini    # ~/.gemini/config/skills/vibe-workflow
./install.sh agents    # ~/.agents/skills/vibe-workflow
```

只想装到某个项目里，就到那个项目的根目录运行下面的命令。记得把路径换成 Vibe Workflow 所在的目录：

```bash
/path/to/vibe-workflow/install.sh project
```

已有链接指向本仓库源码时，脚本会保留链接。遇到内容不同的旧副本或规则文件，脚本会停下来，不会覆盖。升级前请先备份并移走旧副本。

</details>

安装说明：[Codex](docs/installation/codex.md) · [Claude Code](docs/installation/claude-code.md) · [Antigravity / Gemini](docs/installation/antigravity-gemini.md) · [Cursor / Windsurf / Cline](docs/installation/cursor-windsurf.md)

## 从讨论方案到动手开发

假设你想做个会议录音工具，录音不能外传。还没想好怎么做，就说「先看看别人怎么做的，只讨论方案」。AI 会查同类产品和能复用的开源代码，比较几种做法的成本和限制，先不建工程。

等你定好第一版的范围，AI 就可以接着做，不必每做完一步都等你回复。比如先把录音保存下来，重启应用，确认还能找到并回放这段录音，再处理异常输入。

如果中途发现把会议标题同步到云端要额外付费，AI 会先搁下同步功能，问你要不要花这笔钱。已经定下来的本地导出照常做。

改个按钮文案，看看页面上显示得对不对，跑完项目要求的检查就够了。换成删除历史记录，哪怕只改一行代码，也得先弄清会删掉哪些数据、有没有备份、怎么恢复。

每次收尾，AI 会把项目说明里过时的部分改掉。下次换个会话接着做，它会对照当前分支的代码和运行结果，核实上次做到了哪儿。一次性脚本就不用专门写一套设计文档了。

## 和已有技能一起用

如果你已经在用 `grilling`，可以让它帮你把架构上还没定的细节问清楚。修上面那个乱码问题时，也可以用 `tdd` 先写一个会失败的测试，再改导出代码。

验收优先用项目现成的命令或 `verify-项目名`。之前的结果还能用，就只补没测到的地方。换个技能接着做，也不用把同样的测试和提交再做一遍。详见[可选能力与使用条件](skills/vibe-workflow/references/integrations.md)。

## Git 提交与发布

修 CSV 时说了「不推送」，所以修复和对应的测试只会提交到本地。你手头没做完的其他改动会原样保留。两边的改动混在一起，没法安全拆开时，AI 会暂缓提交并说明原因。

| 动作 | 什么时候执行 |
| --- | --- |
| 本地提交 | 仓库允许提交、必要检查也通过后，AI 默认自动提交本次改动。想自己提交，直接说「不提交」。 |
| 推送远端 | 你明确指定并授权目标仓库和分支后才推送。强推、改写历史要另行授权。 |
| 自动部署 | 如果推送会触发你还没批准的部署，AI 会先征得同意再推送。 |
| 正式发布 | 由你决定发布什么、发布到哪里。发布后，AI 会核对实际结果。 |

## 继续阅读

[场景用法手册](README.zh-CN.md) · [完整使用指南](docs/USER_GUIDE.zh-CN.md) · [技能入口](skills/vibe-workflow/SKILL.md) · [设计原则](docs/CONSTITUTION.md) · [更新记录](docs/SKILL_UPDATES.zh-CN.md) · [参与改进](CONTRIBUTING.md) · [MIT 许可](LICENSE)
