# 任务路由与 Document Budget

## 何时读取

收到新任务、判断是否需要正式文档、区分 Tiny/Bounded/Architectural、处理 Spike，或决定是否并行时读取本文件。

## 路由顺序

先识别操作意图：仅保存或共享当前开发进度的 `COMMIT | PUSH_BRANCH | COMMIT_AND_PUSH | OPEN_PR` 直接走 [Lightweight Git Workflow](execution.md#lightweight-git-workflow)，不按 Feature/Release 重走复杂度、Document Budget 和 Shipping。若请求同时包含开发任务，开发部分仍按下述路由执行；Git 部分按已获授权的范围执行。正式 Publish / Deploy / Release 或已知会触发发布的 Git 目标继续过 Shipping Gate。

```text
Applicable repository rules
→ Product/Risk/Decision Gates
→ Task Type
→ Complexity
→ Technology Baseline
→ Document Budget
→ Quality Profile
→ Dependency / Shared-state analysis
→ Serial or Parallel execution
```

Gate 必须先于复杂度和调度。不要先说“只是 Tiny”再检查权限；不要先把 Schema Task 分给 Agent 再补方案审批。

## Task Type

| Type | 判断 | 主要路径 |
|---|---|---|
| `NEW_PROJECT` | 没有已确认产品基线或现有系统 | 自动需求对质优先使用 Matt 的 `grilling`；用户显式请求时使用 `grill-me`；进入 Requirement Gate |
| `FEATURE` | 新增或改变用户可观察能力 | 判断是否属于当前 frozen scope；边界不清按 Thinking 调用规则对质 |
| `BUG` | 实现偏离当前有效预期 | reproduce → root cause (`gstack:investigate`) → regression test → fix |
| `REFACTOR` | 保持行为，改变内部结构 | 明确不变项、测试保护、最小范围；可借助 `gstack:deslop-shared-libs` 巡检 |
| `SPIKE` | 验证技术可行性或交互原型 | **Discovery Spike 协议**：限定时限与丢弃边界；探针产物仅供可行性决策，严禁直接作为正式实现并入主代码，严禁标记为正式功能完成 |
| `REQUIREMENT_CHANGE` | 改变冻结的产品意图 | 停止受影响工作，进入 Human Gate |

如果 Bug 调查证明实现符合 PRD、真正错误是产品预期，则改为 `REQUIREMENT_CHANGE`。
Pre-Freeze 需求探索阶段：自动需求对质优先使用 Matt 的 `grilling`，澄清边界并形成可测 AC；用户显式请求 `grill-me` 时使用该用户入口，不自动调用。调用前核对技能来源和调用限制；技能不可用时立即降级为内置结构化提问协议，不以仅限用户调用的入口替代。需要产品减法评审时可补充 `gstack:office-hours`，但不设为必经前置流程。严禁首轮创建工程文档、脚手架或业务代码。

## Complexity

### Tiny

同时满足：影响单点、行为明确、低风险、无跨模块共享状态、无 Gate、可在一个小验证闭环内完成。

使用用户精确请求作为 task-local frozen intent。直接执行“相关文件 → 修改 → 最小检查 → 报告”，不要求 Release ID，不新建 PROJECT_BRIEF、PRD、TECH_DESIGN、PLAN 或证据目录。已有 PROGRESS/CHANGE 约定只做最小同步。

Tiny 默认由当前 Agent 原地执行，不启动需求访谈、autoplan、子代理、worktree、完整 Review/QA 或 retro。Production 项目也按本次实际风险选择检查。无行为变化的文档、文案、静态值编辑不强制 TDD；实际行为变化仍需相关验证，风险 Gate 优先。Tiny 若修改代码、依赖或运行时配置，仍须先在任务上下文中完成当前范围所需的最小技术栈基线，不因此写入规则文件或创建完整 Release 文档套件。

若当前用户消息已精确指定单点、低风险且无语义变化的修改，它已经是该 Tiny Task 的明确人类决定；不要因为旧 baseline 的字面值不同而制造第二次 Human Gate。只有仍需 Agent 选择产品含义、边界、风险或 Acceptance 时，才升级为 `REQUIREMENT_CHANGE`。

示例：按钮文案、局部样式、明确的静态配置值。

### Bounded

有一个有限业务闭环，可能跨少量文件或会话，边界、Acceptance 和风险已知。沿用现有记录保存目标、AC、必要任务和验证，不强制新 Release、设计文档、多角色评审或子代理。已有批准直接作为输入，无未决产品选择时不重新访谈。

示例：在当前 Release 已批准范围内增加“删除录音”完整闭环。

### Architectural

满足任一项：新项目/子系统、跨多个领域且实质耦合、改变长期接口/数据/权限、存在影响长期方向的实质方案、迁移、跨外部系统且锁定长期契约或部署方式、失败难以回退。

需要完整的需求、规格、设计/决定、计划与验证职责，但沿用已有等价文档，不按文件数量衡量完整性。仅多文件、多会话或短计划不构成 Architectural。

### 跨模块可观察触发

只要改动触及以下任一项，至少按 Bounded 记录影响与验证，不能仅凭代码行数或单个文件判为 Tiny：

1. 同一持久化资源有多个写入入口或读取方。
2. 状态跨 API、SSE、缓存或后台任务传播。
3. 受影响流程涉及 Agent、MCP 工具、向量索引或检索结果的生产与消费。
4. 同一行为跨 Web/桌面/移动端、不同运行时或第三方服务。
5. 改动权限、密钥或数据暴露面。
6. Schema/迁移及依赖它的状态机、读写路径。

至少列出写入入口、读取方、传播/刷新/恢复路径、失败与取消路径、受影响及已检查未受影响的模块，并把对应行为映射到 AC 和验证。若触及长期公共契约、核心模型、迁移或难以回退的选择，升级 Architectural；第 5、6 类还须先通过 Security/Schema Gate。跨模块 Bug 沿用 BUG 记录并补影响范围，不因此强制新建完整 Release 文档。无共享状态、无跨边界影响的局部纯函数改动不因技术关键词出现而升级。

## Gate 覆盖规则

以下标签覆盖 Tiny/Bounded：

- Auth、Payment、Permission、Sensitive data
- Database schema、Migration、Destructive data operation
- Public API、Compatibility、Platform boundary
- Secret、Paid external service、Network data boundary
- Publish、Deploy、Release；普通 Git 的目标、授权及危险操作由 Lightweight Git Workflow 检查

代码行数不是风险等级。一行匿名下载条件修改属于 Security Gate；nullable 字段仍属于 Schema Gate。

## Technology Baseline

技术栈基线是进入 Building 前的实现准备 Gate，不是新的产品阶段。适用对象是代码、行为配置、依赖、测试、构建脚本和部署入口修改；纯文档、普通 Git、只读审计和不影响运行时的静态编辑跳过。

进入实现前必须：

1. 定位并读取真实 `AGENT.md`/`AGENTS.md`，包括其中的通用约定和技术栈区域。
2. 根据[技术栈规则沉淀](stack-rules.md)从清单/锁文件、运行时版本、配置、源码、测试和一手文档建立最小 Stack Profile。
3. 确认语言、框架、包管理器、构建/测试命令、目录边界和本任务相关的错误/安全/接口约定；只有满足[写入时机](stack-rules.md#写入时机)才写入真实规则入口，已有规则可复用时不重写。
4. 确认 Stack Profile 为 `ESTABLISHED`，或为 `PARTIAL` 且未核验内容不影响当前 Task；有阻塞未知项时停在调查或 Human/Risk Gate。
5. 把规则路径、依据和验证命令放入 Task Context Pack 或 Task Handoff Contract，然后才开始 Building。

技术栈基线的事实优先级为：用户和宿主指令、项目人工规则、已核验项目事实、官方文档/一手工具、可选的 ECC 规则、通用规则。框架惯例不能覆盖项目现状；不自动带入固定测试覆盖率、文件行数、不可变性或 Agent 委派要求。

当清单、锁文件、运行时、框架、受影响包或验证命令变化，或验证暴露出规则过时时，下一次受影响实现前刷新基线。刷新只修改受影响的受管理区域，不整块覆盖人工内容，不建立第二套技术规则文件。

## Document Budget

| 情况 | 必需持久化内容 |
|---|---|
| Tiny，未采用 vibe docs | 不强制新增 Release 文档；代码实现若缺少技术栈基线，只在任务上下文建立最小 Stack Profile，不写规则文件；执行精确请求 + diff + evidence，报告可附写入建议 |
| Tiny，已有受治理项目 | 按现有约定更新 PROGRESS/CHANGE 中相关一行 |
| Bounded | Task/Feature contract、AC、相关 tests/evidence |
| Architectural | 受影响的规格、目标设计、计划和验证事实；沿用等价文档，必要时记录 DEC；正式 Release 才建立发布基线 |
| Bug | 简单修复沿用现有任务/Issue；复杂或跨模块时才增加 BUG 记录与影响分析 |
| Spike | 问题、范围、证据、结论、是否丢弃；不得标成功能完成 |

不要为了流程创建空目录、重复台账或没有事实所有权的文档。

## 自主决定与 Human Gate

Agent 自主决定：内部函数/类命名、私有接口、helper 抽取、局部文件组织、测试文件组织、沿用仓库既有模式的实现细节。

向用户请求决定：产品范围、目标用户、核心流程、平台边界、关键限制、Acceptance、公开兼容性、数据语义、权限、安全、付费服务和不可逆动作。

判断问题：这个选择是否会改变用户承诺、外部契约、数据含义、权限边界、长期成本或难以回退的方向？否，则通常是 Implementation Detail。

## 串行与并行

### Ready Frontier 并行调度法则

在 `IMPLEMENTATION_PLAN.md` 中，只有前置依赖已全部完成且验证通过的任务才属于 **Ready Frontier（就绪前沿）**。

只有同时满足以下条件才允许 Execution Parallel（多 Agent / 多任务并行分发）：

- Task 属于当前的 **Ready Frontier**（前置依赖全部完成）。
- Task 没有未完成的 Human / Risk Gate。
- 不修改同一核心文件、Schema、迁移或共享写状态（互不相交的模块/上下文）。
- 每个 Task 具有独立的 Task Handoff Contract、Acceptance 和单测验证。
- 有明确的 Integration / Review Gate。

**可以并行**：属于 Ready Frontier 的独立纯函数实现、互不相交模块的只读调查、独立子模块单元测试。

**必须串行**：
- Schema 与依赖它的状态机/读写模型。
- 共享公共 API contract 的服务两端。
- 修改同一核心代码文件。
- 存在未完成的架构 Decision 或 Human Gate。

Exploration Race 可让多个 Agent 独立提出方案；比较和决定完成前不得并行实现。

## 计划执行与并行的优先级

简单计划由当前 Agent 直接执行。复杂、已批准的 written plan 若确需委派，选择一个顶层 owner：当前会话可用 `superpowers:subagent-driven-development`，检查点执行可用 `superpowers:executing-plans`，不能并列运行。SDD 的实现子代理按任务串行，不用于并行实现。

`dispatching-parallel-agents` 可用于独立调查/分析；并行实现只有在宿主允许、无共享写状态、各自隔离工作区且具备集成验证时才由唯一 owner 调度。SDD 运行期间不另开并行实现器。预计上下文、协调和重复验证成本高于收益时保持串行。
