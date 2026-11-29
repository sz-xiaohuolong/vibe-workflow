<p align="center">
  <img src="assets/vibe-workflow-hero.svg" alt="Vibe Workflow Banner" width="100%">
</p>

<p align="center">
  <strong>通用、轻量的 AI 软件工程工作流 Skill</strong><br>
  <em>让流程强度与任务风险相称——日常单点改动零仪式感，跨会话复杂项目稳健可验证。</em>
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License: MIT"></a>
  <a href="docs/CONSTITUTION.md"><img src="https://img.shields.io/badge/Spec-agentskills.io-purple.svg" alt="Specification: agentskills.io"></a>
  <a href="#-多-agent-兼容性矩阵"><img src="https://img.shields.io/badge/Agents-Codex%20%7C%20Claude%20%7C%20Gemini%20%7C%20Cursor-blueviolet.svg" alt="Supported Agents"></a>
</p>

<p align="center">
  <a href="#-快速开始">快速开始</a> •
  <a href="#-核心范式转变">为什么需要它</a> •
  <a href="#-多-agent-兼容性矩阵">兼容性矩阵</a> •
  <a href="docs/USER_GUIDE.zh-CN.md">使用教程</a> •
  <a href="README.md">English</a>
</p>

---

## 💡 什么是 Vibe Workflow？

AI Coding Agent 可以在几秒内写出大量代码，但在**跨任务、跨会话、跨 Release 的真实软件工程**中，常见问题也很集中：

- **需求漂移**：随口一句话导致 Agent 擅自改表结构、扩范围或删校验；
- **会话失忆**：新开会话后仅靠聊天记忆产生幻觉，推翻既有架构；
- **盲改死循环**：同一个报错连续盲试多次，修 A 坏 B；
- **虚假完成声明**：未运行有效检查或沿用过期结果就宣称“全部搞定”。

**`vibe-workflow` 是一个技能无关、轻量分流的工程工作流 Skill。** 它不绑定任何第三方技能生态：**普通 Git 和 Tiny 修改直奔主题、零多余文档**；中大型功能、高风险迁移与正式发布则由清晰的人类决策关卡、事实源和真实证据护航。

---

## 🎭 核心范式转变

| 典型翻车场景 | 没有 Vibe Workflow | 装备 Vibe Workflow |
| :--- | :--- | :--- |
| **模糊新需求** | 自行猜测边界，直接生成脚手架和代码 | **先澄清再动工**：首轮需求澄清不创建任何规则、文档或代码 |
| **中途随口加功能** | 顺手改代码，破坏既有架构和验收 | **需求变更关卡**：暂停受影响部分，先给简明影响提案待确认 |
| **同类 Bug 连续失败** | 盲目换参数试错直到代码失控 | **3 次失败熔断**：立即停手、保留稳定现场并切换干净上下文重规划 |
| **完成交付汇报** | 没有匹配当前 diff 的证据就说“已完成” | **真实证据原则**：完成声明须基于当前输入与环境的真实结果，未变则直接复用 |
| **简单修改走重流程** | 改一行文案也要写 PRD 或跑全量 QA | **按路径分流 + Tiny 保护**：单点低风险改动原地完成，最小检查后即汇报 |

---

## ⚡ 五大核心工程支柱

1. **按风险与复杂度分流**：普通 Commit/Push/PR 走 [Lightweight Git Workflow](skills/vibe-workflow/references/execution.md#lightweight-git-workflow)；`Tiny` 原地修改、不建文档、不写规则文件、不触发重型门禁；`Bounded` 保留简短任务记录；仅 `Complex / Release` 启用完整生命周期。
2. **仓库保存事实，最小上下文加载**：代码、Git、测试与活文档承载可恢复状态；只读取当前任务所需最小事实，并软兼容存量项目的 `SPEC.md`、`AGENT.md`、`docs/vibe/` 路径，不强制迁移。
3. **分级人类决策关卡**：人定产品范围、公开契约、安全权限、外部付费与不可逆操作；Agent 自主决定内部实现。Schema Gate 按有无存量/生产数据分级，避免本地原型承受重型迁移仪式。
4. **验证状态与发布授权分离**：`Verification Status`（`VERIFIED | PARTIAL | UNVERIFIED | FAILED`）永远只由真实证据决定；若人类显式知情并承担风险要求带风险发布，如实记录状态、缺口与风险承担依据，绝不伪造 `VERIFIED`。
5. **失败熔断与技能无关边界**：连续 3 次同类失败或连锁回归触发 `REPLAN_REQUIRED`。核心流程零第三方技能依赖；若本机同时安装了其他专业技能，可按需查阅可选的 [生态适配参考](skills/vibe-workflow/references/ecosystem-adapters.md)。

---

## 🔄 七阶段生命周期（仅 Complex / Release 使用）

```mermaid
flowchart TD
    S1["1. Thinking<br/>需求澄清与范围确认"] --> S2["2. Planning<br/>PRD / 必要设计 / 实施计划"]
    S2 --> S3["3. Building<br/>垂直切片实现与回归验证"]
    S3 --> S4["4. Review<br/>规格与 Diff 审查（测试前）"]
    S4 --> S5["5. Testing<br/>真实运行路径与证据复用"]
    S5 --> S6["6. Shipping<br/>核对验证与目标授权后发布"]
    S6 --> S7["7. Reflecting<br/>封存历史与按需沉淀经验"]
    S7 -.->|下一迭代| S1

    S3 -.->|连续 3 次同类失败| CB["熔断 Circuit Breaker ➔ Replan"]
    CB -.-> S2
    S4 -.->|审查阻断| S3
    S5 -.->|测试失败| S3
    S4 -.->|产品偏差| S1
```

*日常单点改动与普通 Git 操作直接通过 [routing.md](skills/vibe-workflow/references/routing.md) 与 [Lightweight Git Workflow](skills/vibe-workflow/references/execution.md#lightweight-git-workflow) 快速闭环。*

---

## 🚀 快速开始

### 1. 安装

推荐使用开放标准 CLI 安装：

```bash
npx skills add sz-xiaohuolong/vibe-workflow
```

或克隆仓库并运行统一安装脚本（支持 `claude`、`codex`、`gemini`、`agents`、`project`、`cursor`、`windsurf`、`cline`、`all` 或自动检测）：

```bash
git clone https://github.com/sz-xiaohuolong/vibe-workflow.git
cd vibe-workflow
./install.sh
```

### 2. 常用工作流示例

- **接管已有仓库（`init`）**：
  ```text
  $vibe-workflow init 审计当前仓库，沿用已有文档与构建入口，合并通用约定并沉淀已核验技术栈命令。
  ```
  自动定位项目既有 `AGENT.md` 或 `AGENTS.md`，最小合并 [AGENT_RULES.md](skills/vibe-workflow/assets/templates/AGENT_RULES.md) 与技术栈摘要（保留人工内容、重复执行幂等；只读审计不写文件）。
- **空仓库启动新项目**：
  直接调用 `$vibe-workflow`——首轮需求澄清不建任何文件；范围与验收确认且获准进入 Planning 后自动完成最小规则接入。
- **跨会话恢复**：
  ```text
  $vibe-workflow 从仓库事实恢复当前状态，用 Git 与测试核验 PROGRESS.md 并继续下一个任务。
  ```
- **日常 Tiny 修改与普通 Git**：
  直接提出明确的单点修复、文案调整、Commit 或 Push，工作流会自动走轻量路径，不制造冗余文档。

---

## 🔌 多 Agent 兼容性矩阵

Vibe Workflow 遵循开放 `SKILL.md` 规范（[agentskills.io](https://agentskills.io/)）。

| Agent / 环境 | 支持级别 | 安装方式 / 目标路径 |
| :--- | :--- | :--- |
| **Claude Code** | 原生 Skill | `npx skills add sz-xiaohuolong/vibe-workflow` 或 `./install.sh claude` |
| **OpenAI Codex** | 原生 Skill | `./install.sh codex`（`~/.codex/skills/vibe-workflow`） |
| **Antigravity / Gemini CLI** | 原生 Skill | `./install.sh gemini` 或 `./install.sh agents` |
| **项目级开放目录** | 原生 Skill | `./install.sh project`（`.agents/skills/vibe-workflow`） |
| **Cursor** | 薄规则适配 | `./install.sh cursor`（`.cursor/rules/vibe-workflow.mdc`） |
| **Windsurf** | 薄规则适配 | `./install.sh windsurf`（`.windsurfrules`） |
| **Cline / Roo Code** | 薄规则适配 | `./install.sh cline`（`.clinerules`） |

*各平台手动配置说明见 [安装文档目录](docs/installation/)。*

---

## 🛡️ 本地校验

运行结构、全仓 `#anchor` 锚点链接与契约校验：

```bash
./tests/validate_skill.sh
```

历史对抗场景与回归记录保留在 `tests/results/` 与 `tests/scenarios-*.md`。

---

## 📚 延伸文档

- [用户使用教程](docs/USER_GUIDE.zh-CN.md) — 路径分流、`init` 接管、9 份精简模板与日常用法。
- [工程宪法](docs/CONSTITUTION.md) — 十条核心工程原则。
- [Skill 主入口](skills/vibe-workflow/SKILL.md) — 核心不变量、路径表与 7 份按需参考文档。
- [核心概念页](docs/concepts/)：[生命周期](docs/concepts/lifecycle.md) · [决策关卡](docs/concepts/decision-gates.md) · [失败熔断](docs/concepts/circuit-breaker.md) · [上下文治理](docs/concepts/context-governor.md) · [产物模型](docs/concepts/artifacts.md)。
- [更新记录](docs/SKILL_UPDATES.zh-CN.md)。

---

## 🤝 贡献与许可

参与贡献请参阅 [CONTRIBUTING.md](CONTRIBUTING.md)。本项目基于 [MIT License](LICENSE) 开源。
