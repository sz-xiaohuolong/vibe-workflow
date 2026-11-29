---
name: vibe-workflow
description: Use when 软件项目任务跨越多个步骤、会话或 Release，或需要接管存量仓库、协调项目状态、决策关卡与验证证据；继续已采用本工作流的项目时，简单任务走轻量路径。
---

# Vibe Workflow

通用、轻量的软件工程工作流 Skill，负责任务分流、范围与风险关卡、事实源维护及完成证据。**流程强度由本次任务的风险与复杂度决定，不由项目规模决定。**

## 核心不变量

1. **人定范围，Agent 定实现**：产品范围、验收标准与高风险决策由人类确认；内部实现由 Agent 自主决定。已有明确授权直接沿用，不重复请示。
2. **先澄清再动工，按边界收口**：新产品或未确认需求先澄清，**首轮需求澄清不创建规则文件、工程文档、脚手架或业务代码**。用户本次请求决定交付边界与停止点，需求确认不自动授权设计与编码。
3. **仓库存事实，聊天传意图**：只读取当前任务所需的最小上下文；沿用项目既有的 `AGENT.md`/`AGENTS.md`、`SPEC.md` 及文档路径，不强制迁移。
4. **完成声明必须有真实证据**：只有对应当前代码、依赖与环境的真实检查结果才能支持 `DONE`/`VERIFIED`；被测输入和环境未变时直接复用证据，不机械重跑。
5. **验证状态与发布授权分离**：`Verification Status` 只由实际证据决定。人类显式知情并承担风险时可放行发布，但必须如实保留 `UNVERIFIED`/`PARTIAL` 与缺口记录，不得改写为 `VERIFIED`。
6. **单一编排边界**：本工作流维护任务范围、事实源与交付状态；外部技能仅作为按需协助能力，不能自行扩大范围、新建第二套权威文档或抢占下一阶段。

## 先选执行路径

收到任务后，先检查适用项目规则（按 [init.md#规则入口定位](references/init.md#规则入口定位)）及是否存在权限、Schema、安全、外部付费/数据边界或不可逆风险，再选择路径：

| 路径 | 适用条件 | 最小闭环 |
|---|---|---|
| **普通 Git** | 仅要求 Commit / Push / PR | 按 [Lightweight Git Workflow](references/execution.md#lightweight-git-workflow) 核对分支、diff 与已有证据后执行 |
| **Tiny** | 精确、单点、低风险、无共享状态与未决 Gate | 读相关文件与项目构建/测试命令 → 修改 → 最小检查 → 报告；有进度文件时仅更新相关一行 |
| **Bounded** | 有限业务闭环，范围与验收已知 | 沿用现有任务记录或简短计划 → 实现 → 相关测试与聚焦自查 |
| **Complex / Release** | 新项目、长期架构/公共契约、跨模块高风险或正式发布边界 | 按下述生命周期推进，按需读取对应参考文档 |

**Tiny 保护**：Tiny 以用户精确请求作为局部已确认意图，不建 Release 文档、不写规则文件、不启动需求访谈、子代理、worktree、全量 Review/QA 或独立视觉设计编排；纯文档/文案/静态配置不补写行为测试。

## 启动、接管与恢复

- **Tiny 与普通 Git**：只读适用规则、相关文件与必要状态，不遍历项目文档。
- **接管已有仓库（`$vibe-workflow init`）**：按 [init.md](references/init.md) 审计现状、定位规则入口、最小合并通用约定并沉淀已核验的技术栈摘要与命令；明确只读时只报告差异。
- **空仓库新项目**：首轮需求澄清不写任何工程文件；范围与验收确认且获准进入规划后，按 [init.md#新项目最小接入](references/init.md#新项目最小接入) 建立最小规则入口与技术栈摘要。
- **跨会话恢复**：先定位真实 `AGENT.md`/`AGENTS.md`，再从 `PROGRESS.md` 或既有任务记录出发，用 Git、代码与测试核验现状；发现文档与代码或聊天冲突时先指出，不静默覆盖。

## 生命周期（仅 Complex / Release 使用）

这是复杂项目与正式发布的状态参考，不是每次编辑都必须串联的流程：

```text
1. Thinking → 2. Planning → 3. Building → 4. Review → 5. Testing → 6. Shipping → 7. Reflecting
```

| 阶段 | 核心职责 | 出口条件 |
|---|---|---|
| **1. Thinking** | 澄清未决产品范围与可测验收 | 范围与验收确认，无阻塞产品问题 |
| **2. Planning** | 形成规格、必要技术方案与实施步骤 | 关键架构/风险决策获批，任务与验证路径清晰 |
| **3. Building** | 按垂直切片实现、行为回归验证、失败熔断 | 改动在边界内，局部检查通过；连续 3 次同类失败熔断 |
| **4. Review** | 在高成本系统测试前审查规格一致性与风险 | 无阻断缺陷或未批准的范围变化 |
| **5. Testing** | 验证受影响系统路径，复用有效证据 | 适用 AC 具备对应当前代码与环境的真实证据 |
| **6. Shipping** | 按明确目标授权执行发布并核实回执 | 目标产物/版本/服务结果核实无误 |
| **7. Reflecting** | 封存已发布记录，按需沉淀重复性项目经验 | 仅更新受影响的活文档，不为仪式新建空复盘 |

正式 Release 状态（存量项目沿用既有状态名如 `REQUIREMENTS_FROZEN`/`SPECIFIED`/`DESIGNED`/`PLANNED` 时保持兼容）：

```text
Workflow State: THINKING | PLANNING | BUILDING | REVIEWING | VERIFYING | READY_TO_SHIP | RELEASED
Operational Status: ACTIVE | WAITING_HUMAN | BLOCKED | REPLAN_REQUIRED
Verification Status: VERIFIED | PARTIAL | UNVERIFIED | FAILED
Shipping Authorization: NOT_REQUESTED | PENDING | APPROVED | DENIED
```

## 按需查阅参考文档

只在当前任务需要时加载对应文件，不一次性全量读取：

| 主题 | 参考文档 |
|---|---|
| 路径分类、风险覆盖、跨模块触发、上下文与回退 | [references/routing.md](references/routing.md) |
| 需求变更、分级 Schema、架构、安全、外部服务与发布关卡 | [references/gates.md](references/gates.md) |
| 仓库接管（`init`）、规则入口定位、规则合并与技术栈基线 | [references/init.md](references/init.md) |
| 轻量 Git、垂直切片、任务委派、Bug 排查与 3 次失败熔断 | [references/execution.md](references/execution.md) |
| 质量档位、证据复用、完成声明、Review / Testing / Shipping | [references/verification-and-release.md](references/verification-and-release.md) |
| 事实所有权、9 份标准模板、写作原则、证据保留与历史封存 | [references/artifacts.md](references/artifacts.md) |
| 可选：通用外部技能边界、UI 设计触发与第三方技能防冲突表 | [references/ecosystem-adapters.md](references/ecosystem-adapters.md) |
