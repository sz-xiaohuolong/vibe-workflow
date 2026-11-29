# Vibe Workflow 使用教程

本文面向使用 AI Coding Agent 维护软件项目的开发者。读完后，你可以清晰判断何时走轻量路径、何时接管仓库（`init`）、如何推进复杂 Release，以及 9 份精简模板各自维护什么事实。

## 1. Vibe Workflow 是什么

Vibe Workflow 是一个**通用、轻量、技能无关**的软件工程工作流 Skill。它不绑定任何第三方技能生态，只负责按任务风险分流、守护人类决策关卡、维持仓库权威事实源与真实完成证据。

核心分工：**人决定产品承诺与高风险边界；Agent 在已确认边界内自主决定内部实现，并用真实结果证明完成。** 流程强度由本次任务决定，不由项目规模决定。

## 2. 核心设计

### 2.1 四条执行路径（先分流，再动工）

| 路径 | 适用条件 | 最小闭环 |
|---|---|---|
| **普通 Git** | 仅要求 Commit / Push / PR | 核对分支、diff 与已有证据后直接执行，不触发发版或重跑测试 |
| **Tiny** | 精确、单点、低风险、无共享状态与未决 Gate | 读相关文件与项目命令 → 修改 → 最小检查 → 报告；**不建 Release 文档、不写规则文件、不触发访谈或独立 UI 设计编排** |
| **Bounded** | 有限业务闭环、范围与验收已知 | 简短任务记录 + 必要测试与聚焦自查 |
| **Complex / Release** | 新项目、长期架构/公共契约、跨模块高风险或正式发布 | 按七阶段推进，按需读取对应参考文档 |

### 2.2 精简七阶段生命周期（仅 Complex / Release 使用）

```mermaid
flowchart TD
    S1["1. Thinking<br/>需求澄清与范围确认"] --> S2["2. Planning<br/>PRD / 必要设计 / 实施计划"]
    S2 --> S3["3. Building<br/>垂直切片实现与回归验证"]
    S3 --> S4["4. Review<br/>规格与 Diff 审查（测试前）"]
    S4 --> S5["5. Testing<br/>真实运行路径与证据复用"]
    S5 --> S6["6. Shipping<br/>核对验证与目标授权后发布"]
    S6 --> S7["7. Reflecting<br/>封存历史与按需沉淀经验"]
    S7 -.->|下一迭代| S1

    S3 -.->|连续 3 次同类失败| CB["Circuit Breaker ➔ REPLAN_REQUIRED"]
    CB -.-> S2
    S4 -.->|审查阻断| S3
    S5 -.->|测试失败| S3
    S4 -.->|产品偏差| S1
```

正式 Release 使用精简状态（存量项目沿用 `REQUIREMENTS_FROZEN`/`SPECIFIED`/`DESIGNED`/`PLANNED` 时软兼容）：
- `Workflow State`：`THINKING | PLANNING | BUILDING | REVIEWING | VERIFYING | READY_TO_SHIP | RELEASED`
- `Operational Status`：`ACTIVE | WAITING_HUMAN | BLOCKED | REPLAN_REQUIRED`
- `Verification Status`：`VERIFIED | PARTIAL | UNVERIFIED | FAILED`
- `Shipping Authorization`：`NOT_REQUESTED | PENDING | APPROVED | DENIED`

### 2.3 四项关键工程护栏

1. **分级决策关卡**：需求范围、公开兼容性、权限安全、外部付费与不可逆操作需明确确认。Schema Gate 按数据风险分级——无存量数据的本地原型简述语义与影响即可；有存量/生产数据走完整 5 步可逆迁移验证。
2. **有效证据复用（Fresh Evidence）**：输入、依赖与环境未变时直接复用真实结果，不因换阶段、提交或切换工具机械重跑。
3. **验证与发布分离**：`Verification Status` 永远只由真实证据决定。常规发布须达 `READY_TO_SHIP` 并获目标授权；若人类明确知情并承担风险要求带风险发布，须如实记录 `UNVERIFIED`/`PARTIAL`、具体缺口与风险承担依据，绝不伪造 `VERIFIED`。
4. **3 次失败熔断（Circuit Breaker）**：同类失败连续 3 次、修 A 坏 B 或核心假设证伪时立即停止盲改，保留稳定现场、记录 Debug Snapshot，并在干净上下文重新排查；仅在获得新诊断证据、人类提供的新线索或确认新方案后解除。

## 3. 常见使用方式

### 3.1 安装与调用

```bash
# 跨 Agent 标准安装
npx skills add sz-xiaohuolong/vibe-workflow

# 或使用本仓库统一脚本（支持 claude / codex / gemini / agents / project / cursor / windsurf / cline / all）
./install.sh
```

更多环境配置见 [安装文档目录](installation/)。安装后在对话中通过 `$vibe-workflow`（或 `/vibe-workflow`）调用；`init` 是对话协议，不需要额外 CLI。

### 3.2 接管已有仓库（`init`）

```text
$vibe-workflow init 审计当前仓库，沿用已有文档与构建入口，合并通用工作约定并沉淀已核验技术栈摘要。
```

- **规则入口定位**：优先沿用项目既有的 `AGENT.md` 或 `AGENTS.md`，不重命名、不生成第二份；无入口时默认根目录 `AGENTS.md`。
- **最小合并与幂等**：只补缺失语义，保留人工规则与冲突条款；相同输入重复 `init` 保持字节不变。明确要求“只读审计”时不写文件。
- **写入边界**：仅 `init`、空仓库新项目进入 Planning 或用户明确同意时写入规则文件与技术栈受管理区域（`<!-- vibe-workflow:stack-rules:start -->`）；日常 Tiny/Bounded 任务只在上下文核对命令，不改写规则文件。

### 3.3 启动新项目与跨会话恢复

- **空仓库新项目**：首轮需求澄清不创建任何工程文件；范围与验收确认且获准进入 Planning 后，自动完成最小规则入口与技术栈摘要建立，无需另说 `init`。
- **跨会话恢复**：先读真实 `AGENT.md`/`AGENTS.md` → 文档入口 → `PROGRESS.md` → 当前任务关联的需求/设计与代码，并用 Git 和测试核验现状；聊天口述不能覆盖仓库事实。

### 3.4 日常 Git 与正式发布

| 用户请求 | 实际流程 |
|---|---|
| “提交并推送这次改动” | 轻量 Git：核对分支、diff 与已有证据 → 执行 Commit/Push，不触发发版或开 PR |
| “为这次修改开一个 PR” | 轻量 Git：核对 head/base 与 diff → 推送分支并创建 PR，不自动合并或部署 |
| “把已验证版本发布为 vX.Y.Z” | 正式 Shipping：核对验证状态与明确目标授权 → 按项目命令更新版本、推送/打 Tag/发布并核验回执 |

## 4. 文档体系与 9 份精简模板

优先沿用项目既有路径（软兼容 `SPEC.md`、`AGENT.md`、`PROPOSED_DESIGN.md`、`TECH_DESIGN.md` 与 `docs/vibe/`），只在职责缺失且任务需要时选用对应模板。根目录 `DESIGN.md` 留给前端 UI/视觉设计系统（有 UI 才按需建立）；中大型需求在 `docs/vibe/features/<slug>/` 聚拢维护需求、目标方案与计划，正式发版时在 `docs/vibe/releases/<release-id>/` 汇总整版验收并原地标封存（不物理搬迁、避免断链）。

| 模板 | 适用时机 | 核心职责 |
|---|---|---|
| [AGENT_RULES.md](../skills/vibe-workflow/assets/templates/AGENT_RULES.md) | `init` / 新项目接入 | 项目级 Agent 通用行为约定与技术栈命令入口 |
| [PRD.md](../skills/vibe-workflow/assets/templates/PRD.md) | 新产品或正式功能 | 需求概要、目标/非目标、用户场景、功能规则与可判定 AC、待决问题 |
| [TECH_DESIGN.md](../skills/vibe-workflow/assets/templates/TECH_DESIGN.md) | 总体架构或单需求技术方案 | 顶部标注 `CURRENT`（总体已核验架构）或 `PROPOSED`/`APPROVED`（单需求目标方案），与前端 UI `DESIGN.md` 严格区分 |
| [IMPLEMENTATION_PLAN.md](../skills/vibe-workflow/assets/templates/IMPLEMENTATION_PLAN.md) | 中大型功能实施前 | 执行前提、改动文件、垂直任务与依赖、AC 验证映射与恢复预案 |
| [PROGRESS.md](../skills/vibe-workflow/assets/templates/PROGRESS.md) | 跨会话进度跟踪 | 首屏最多 3 行摘要、定位信息、任务状态表与熔断快照（按需） |
| [VERIFICATION.md](../skills/vibe-workflow/assets/templates/VERIFICATION.md) | Release 验收与发布 | AC 证据矩阵、自动化与真机结果、缺口与发布判定 |
| [API.md](../skills/vibe-workflow/assets/templates/API.md) | 按需：对外 API/SDK | 接入入口、认证权限、输入输出（引用 OpenAPI/Schema）、错误与示例 |
| [DECISION.md](../skills/vibe-workflow/assets/templates/DECISION.md) | 按需：重大长期取舍 | 问题上下文、实质备选与代价、人类决定与回退影响 |
| [BUG.md](../skills/vibe-workflow/assets/templates/BUG.md) | 按需：复杂/跨模块缺陷 | 症状、复现步骤、根因证据、尝试记录与回归验证 |

### 按项目配置证据策略（可选）

需要自定义日志与证据上限时，可在项目 `AGENT.md` / `AGENTS.md` 中直接写明（默认策略见 [artifacts.md#证据存储与保留策略](../skills/vibe-workflow/references/artifacts.md#证据存储与保留策略)）：

```markdown
## 验证与证据
- 默认 summary：记录命令、退出码、代码基线与证据指针；输入未变直接复用。
- 单份本地日志上限 2 MiB（节选须注明），HAR/录屏/trace 默认关闭，项目本地软预算 200 MiB。
- 超过 7 天仅列为清理候选；活跃、被引用或支撑正式发布的证据受保护。
```

### 与其他专业技能并存（可选）

Vibe Workflow 核心流程不依赖任何外部技能。如果你本机同时安装了其他工作流、评审、测试或 UI 设计技能（如 Superpowers、gstack、grilling、impeccable 等），可查阅可选适配表 [ecosystem-adapters.md](../skills/vibe-workflow/references/ecosystem-adapters.md) 了解单一 owner 与防冲突边界。
