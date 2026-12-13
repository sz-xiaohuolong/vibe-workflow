# 技能更新与编排调整记录

## 2026-12-13：按可验证的成果推进

- [技能入口](../skills/vibe-workflow/SKILL.md)不再要求先分级、走完固定阶段或逐项等待审批。先查复用机会，按影响补验证，未授权的重大操作单独暂停。
- 资料收为五篇，模板保留项目入口、需求、技术设计和进度四种。旧项目不迁移、不删历史文档。专业能力只在需要时查阅，不是运行依赖。
- 默认将允许提交且通过必要验证的本次成果提交到本地。推送、自动部署和正式发布分别检查授权。详见[使用指南](USER_GUIDE.zh-CN.md)。
- 仓库安装脚本保留指向源码的多级链接，遇到不同的技能副本或编辑器规则时停止，不清空目录或覆盖已有规则。
- 新增[当前行为场景](../tests/scenarios.md#当前场景)，旧记录仅作历史对照。下方旧技能链接指向重构前快照。

---

## 2026-11-29：验证盲区声明、隐性决策披露与防摘要衰减

聚焦验证与汇报闭环的 4 项轻量增强（全仓仅净增少量核心规则，不新增文件或门禁，严格保持 Tiny 保护线）：

- **验证盲区与同源局限声明**：在 [verification-and-release.md](https://github.com/sz-xiaohuolong/vibe-workflow/blob/1c700b01fe7d9f617d0aab7672ca9dc92b573db9/skills/vibe-workflow/references/verification-and-release.md) 与 [VERIFICATION.md](https://github.com/sz-xiaohuolong/vibe-workflow/blob/1c700b01fe7d9f617d0aab7672ca9dc92b573db9/skills/vibe-workflow/assets/templates/VERIFICATION.md) 中明确先展示原始命令与输出摘要、再给结论，同时说明通过的检查“证明了什么”与“没证明什么”（含同源测试局限）；高风险改动若说不清检查可能漏掉什么，须转人工评审。
- **隐性决策显性披露**：在 [execution.md](https://github.com/sz-xiaohuolong/vibe-workflow/blob/1c700b01fe7d9f617d0aab7672ca9dc92b573db9/skills/vibe-workflow/references/execution.md) 与 [AGENT_RULES.md](https://github.com/sz-xiaohuolong/vibe-workflow/blob/1c700b01fe7d9f617d0aab7672ca9dc92b573db9/skills/vibe-workflow/assets/templates/AGENT_RULES.md) 中补充 Bounded 及以上任务汇报单列本轮自主拍板的关键默认值与边界假设（无则略过，Tiny 不强制），降低理解债务。
- **新鲜上下文盲区自检**：高风险 Bounded 与 Complex 任务收口前增加一次低成本的新鲜上下文盲区反问（找出最可能遗漏的 1–2 个边界或假设）。
- **任务委派防摘要衰减**：在 [execution.md](https://github.com/sz-xiaohuolong/vibe-workflow/blob/1c700b01fe7d9f617d0aab7672ca9dc92b573db9/skills/vibe-workflow/references/execution.md) 的委派清单明确要求关键事实直指原始权威文档、代码或报错原文，禁止下游仅凭多手摘要开工。

---

## 2026-11-28：通用轻量化重构与全仓同步治理

面向“通用轻量级工作流 Skill”定位，对过度设计、高重复防御条款、重型门禁与模板割裂完成系统瘦身：

- **入口与参考文档大幅收敛**：`SKILL.md` 拆散超长压缩段落、清晰收敛为 6 条核心不变量 + 4 条执行路径 + 7 阶段概览；11 份 `references/` 归并去重为 7 份职责单一文档（`routing.md`、`gates.md`、`init.md`、`execution.md`、`verification-and-release.md`、`artifacts.md`、`ecosystem-adapters.md`），消除同一例外条款在 9～11 个文件反复打补丁的问题。
- **核心流程彻底技能无关**：移除 `SKILL.md`、`CONSTITUTION.md` 与核心参考文档中硬编码的第三方技能名、`awesome-design-md` URL 及未定义的 `ECC` 污染；将可选第三方生态映射与防冲突边界下沉到单篇按需文档 [ecosystem-adapters.md](https://github.com/sz-xiaohuolong/vibe-workflow/blob/1c700b01fe7d9f617d0aab7672ca9dc92b573db9/skills/vibe-workflow/references/ecosystem-adapters.md)。
- **守护 Tiny 路径与分级门禁**：代码型 Tiny 取消“5 步技术栈 Gate + 6 字段 Stack Profile”，仅在上下文核对命令与约定（完整技术栈沉淀仅在 `init`、新项目进入 Planning 或用户同意时写入）；UI 视觉设计流程不再穿透 Tiny 局部调整；Schema Gate 区分“无存量数据/原型”与“有存量/生产数据”；保留 `Verification Status` 与 `Shipping Authorization` 分离，同时支持人类显式知情承担风险时记录缺口后放行发布（绝不伪造 `VERIFIED`）。
- **文档治理与模板统一瘦身**：将 15 份新旧割裂模板（7 中文详版 + 6 旧英文简版 + 2 地图/规则）统一收敛为 9 份风格一致的精简中文模板（`AGENT_RULES`、`PRD`、`TECH_DESIGN`、`IMPLEMENTATION_PLAN`、`PROGRESS`、`VERIFICATION`、`API`、`DECISION`、`BUG`）；明确根目录 `DESIGN.md` 留给前端 UI/视觉设计系统，中大型需求按 `docs/vibe/features/<slug>/` 聚拢维护，正式发版时在 `docs/vibe/releases/<release-id>/` 轻汇总验收并原地封存需求目录（零断链）；填写提示全部内聚在可见正文（修复 `PROGRESS.md` HTML 注释违规），删除冗余的 `document-quality.md` 与 194 行虚构正反例，并保持对存量项目 `SPEC.md`、`AGENT.md`、`PROPOSED_DESIGN.md`、`TECH_DESIGN.md` 的软兼容。
- **全仓同步与校验升级**：同步重写英文 `README.md`（修复中英混排、5/6 支柱与写入时机矛盾）、`README.zh-CN.md`、`docs/USER_GUIDE.zh-CN.md`、`docs/concepts/*`、`adapters/*` 与 `install.sh`；升级 [validate_skill.sh](../tests/validate_skill.sh) 补齐真实 `#anchor` 锚点校验、核心技能无关门禁与结构契约断言。

---

## 2026-10-25：通用 Agent 规则与动态技术栈基线

- 通用 `AGENT_RULES.md` 吸收 ECC 的轻量原则：复用优先、KISS/DRY/YAGNI、边界输入校验、显式错误处理、Secret 防护、行为改动优先回归验证，以及委派结果必须由 owner 收回和核验；不把固定覆盖率、文件行数、不可变性或特定 Agent 调用设为全项目硬门槛。
- 新增 `references/stack-rules.md`（已于 2026-11-28 合并至 [init.md](https://github.com/sz-xiaohuolong/vibe-workflow/blob/1c700b01fe7d9f617d0aab7672ca9dc92b573db9/skills/vibe-workflow/references/init.md)）：实现前按项目事实识别 Java/Spring、Python/FastAPI/Django/Flask、TypeScript/React/Vue 等技术族群，建立最小 Stack Profile、验证命令、目录边界和 5～8 条黄金规则；仅 `init`、新项目接入或用户同意时写入真实 `AGENT.md`/`AGENTS.md`，Tiny/Bounded 只在任务上下文使用。
- 技术栈规则采用渐进式披露：ECC 和官方文档作为可选来源，详细规则按需读取；规则冲突保留项目人工约定，未知项影响实现时进入技术基线 Gate；纯文档、普通 Git、只读审计和不影响运行时的 Tiny 编辑跳过规则生成。
- 同步更新初始化、路由、上下文、编排、执行、产物、宪法和用户指南；重复 `init` 在事实不变时保持规则文件字节不变。

## 2026-10-20：标准文档模板展开与 PRD 命名

- 重写五份核心模板：需求概要 `PROJECT_BRIEF`、产品需求 `PRD`、方案设计 `PROPOSED_DESIGN`、当前技术设计 `TECH_DESIGN` 和实施计划 `IMPLEMENTATION_PLAN`。标准章节提供可填写字段、表格和具体契约，按实际条件裁剪，适用内容必须展开。
- 新需求模板由 `SPEC.md` 改为 `PRD.md`，标题为“产品需求文档（PRD）”；保留概要与完整需求分工，背景、目标和用户在 PRD 中先有可独立阅读的摘要，再引用概要。沿用 `REQ-xxx` / `AC-xxx`，不增加平行编号。
- 技术方案与当前架构分开；实施任务对应文件、交付结果、步骤、验证预期和恢复依据。开发状态、实际日期、偏差和证据仍由进度与验证记录维护。
- 旧项目的 `SPEC.md` 作为 PRD 等价入口继续沿用，不自动迁移、复制或改写历史；`SPECIFIED` 等机器状态保持不变。指南、活跃引用与适用校验同步更新，既有测试原始记录保留。
- 性能、容量、工期、覆盖率、告警和灰度参数以实际依据为准；模板不默认引入数据库、缓存、重试、特性开关，也不强制每阶段独立提交。
- 静态校验通过；旧 SPEC 入口的独立执行发现旧计划重复记录状态，保留首轮输出、补清写法并独立复验通过。检查范围、文件差异与限制见[标准模板验证记录](../tests/results/template-writing.md)。

以下“四类工程文档写作规范”是此前同日优化的记录，保留其当时范围和验证结论；当前模板与命名以上述调整为准。

## 2026-10-20：四类工程文档写作规范

- 内置 `references/document-quality.md` 和 `assets/examples/document-quality.md`（已于 2026-11-28 内聚至模板正文与 [artifacts.md](https://github.com/sz-xiaohuolong/vibe-workflow/blob/1c700b01fe7d9f617d0aab7672ca9dc92b573db9/skills/vibe-workflow/references/artifacts.md)），覆盖需求分析、方案设计、实施计划、进度；保留原文件名和编号。
- 四类模板按实际条件展开流程、状态、测试接缝及交接信息；简单更新保持局部，复杂任务保留约束、依赖、验证和恢复，不增加审批。
- 完成三类固定场景的生成对照与事实检查，修复了初次输出自行补定匹配语义的问题；静态校验通过，用户阅读体验待评阅。原始输出、修正依据和检查限制见[对照记录](../tests/results/document-quality.md)。

## 2026-10-15：项目规则自动接入

- 已有项目正常 `$vibe-workflow init`：先读适用规则与文档入口，再合并通用约定；已有授权不重复申请。明确只读时只报告建议差异。
- 空仓库直接启动新项目：首轮需求澄清不写文件，范围与验收确认且获准进入 Planning 后自动最小接入，正式实现前完成，无需再执行 init。Tiny、普通 Git、临时目录单点任务和普通恢复不触发。
- 公共正文只维护在[单份模板](https://github.com/sz-xiaohuolong/vibe-workflow/blob/1c700b01fe7d9f617d0aab7672ca9dc92b573db9/skills/vibe-workflow/assets/templates/AGENT_RULES.md)，合并行为集中在[初始化协议](https://github.com/sz-xiaohuolong/vibe-workflow/blob/1c700b01fe7d9f617d0aab7672ca9dc92b573db9/skills/vibe-workflow/references/init.md)。已有语义等价内容不重复，人工内容和冲突规则保留；维护区域不构成整块覆盖授权。相同输入重复 init 保持字节不变；模板更新在各项目下次 init 时核对，不批量改写历史项目。
- 优先沿用项目已采用的 `AGENT.md` 或 `AGENTS.md`，没有入口时使用用户指定名称，否则默认 `AGENTS.md`。地图、恢复规则、生命周期、模板和指南同步指向实际入口；文件名兼容不保证宿主自动加载。
- 没有增加 CLI、安装工具、PR、worktree、第二套事实源或本仓库根规则文件。原需求门禁、有效证据复用、个人开发发布和证据预算继续适用。

验证场景、真实文件结果与未覆盖范围见[规则接入回归记录](../tests/results/agent-rules-v0.3.md)。

## 依赖状态

先前逐项比对覆盖 Matt、Superpowers、gstack 共 26 个直接及备选技能。本次按套件更新，避免入口正文与运行资源版本不一致；新增编排选项 qa-only、land-and-deploy 随 gstack 更新。

| 套件 | 更新结果 | 核验依据 |
|---|---|---|
| Matt grilling | 保持已更新的版本；中文入口描述保留 | 上游提交 `49dd158d1076134a641b33efb035946536778336` |
| Matt grill-me | 更新委托文本为调用 `grilling`；保留仅用户调用限制 | 同一上游提交；安装后主文件与下载源一致 |
| Superpowers | 通过 Codex 插件管理安装并启用 `7.0.0` | 官方仓库 `v7.0.0`，提交 `bb92a77741419a4ab5f06e711a283343f1ada0c3`；插件列表显示 installed/enabled |
| gstack | `1.91.42.0` → `1.91.95.0` | 提交 `dbf400ec3f1ffb96a429f0d0b29ca932b3d6c6f0`；运行器重建、宿主安装刷新、版本迁移完成 |

Superpowers 官方仓库内的市场名称是 `superpowers-dev`，本次固定到 `v7.0.0`，并非使用浮动开发分支。旧缓存保留；运行中会话的技能清单未验证热刷新，后续新会话应重新发现实际可用入口。

gstack 的 Claude、Cursor、Codex 全局安装均显示 `1.91.95.0`。Codex 缺失的 VERSION、question-registry、jargon-list、设计评审、测试价值标准、安全专家等运行资源现已存在。本机 `gstack-` 前缀定制保留；核对当前 55 份源码差异均只涉及名称前缀。

升级前的 gstack 定制、配置与安装登记，以及 grill-me 原文件，分别备份到本机 `~/.codex/skill-backups/gstack/20261013-114250/` 与 `~/.codex/skill-backups/grill-me/20261013-114633/`。

## 上游变化及本次适配

- Superpowers 7 的 brainstorming 以意图访谈为主：冻结需求不再把它当 Planning 固定前置，避免第二轮需求采访和重复计划。
- gstack 更新完善 autoplan 的恢复、门禁决策标识和产物校验；复杂多维方案才选 autoplan，不再叠加它已完成的单项评审。
- gstack 更新增强 review、排障和结果解析；vibe-workflow 选择一个主审查/排障能力，简单任务直接执行最小协议。
- 新版 gstack 对跨服务评审同意和推理成本有更多控制；已有全局偏好保持，外部调用仍须符合本次任务范围。
- 安装更新补齐非 Claude 宿主资源，并按已使用宿主裁剪生成内容；不将上游示例节省量当成本机实测，也不据此删除项目证据。
- 只读验收使用 qa-only；qa 修改后重验受影响部分。ship 的 PR 回执与实际部署分开，真实发布按授权接 land-and-deploy 或项目流程。

## 工作流规则

[主入口](https://github.com/sz-xiaohuolong/vibe-workflow/blob/1c700b01fe7d9f617d0aab7672ca9dc92b573db9/skills/vibe-workflow/SKILL.md) 从 252 行减为 106 行，复杂规则按需读取。主要变化：

1. **按本次任务选择流程**：Tiny 不强制 Release ID、成套文档、TDD、子代理、worktree 或全量 QA；Bounded 沿用既有计划。权限、迁移和发布等风险仍先检查。
2. **统一技能调用边界**：目标、冻结输入、范围、权威路径、副作用、验证预算和停止点；一个执行 owner，SDD 实现任务串行。显式入口及项目规则优先，未改全局启动钩子。
3. **按证据是否仍适用决定重跑**：读取真实结果，核对输入、依赖、配置和环境。换阶段、提交、切换技能不是独立重跑理由；修复或环境变化才重验失效部分。
4. **默认保留摘要**：需要时才写 `.evidence`；HAR/视频/trace 默认关闭。缺省每项目 200 MiB 软预算、每日志 2 MiB 必要输出、1 个成功样本和 3 次有价值失败样本，可由项目 AGENTS 覆盖。
5. **个人发布默认直发**：原生 Git + 项目发布命令，只有用户显式要求才创建 PR；同步远程不隐含打 Tag、创建 Release 或部署。保护分支拒绝直推时报告限制，不自动绕过或另开 PR。
6. **保留与清理分开**：7 天只使文件成为候选；活跃、被引用、固定保留及不可重建证据受保护，历史清理需要授权。这些规则不是自动清理器，也不能限制 Codex 自身日志。

README、工程宪法、使用指南、生命周期概念页与验证模板同步更新。[项目配置示例](https://github.com/sz-xiaohuolong/vibe-workflow/blob/1c700b01fe7d9f617d0aab7672ca9dc92b573db9/docs/USER_GUIDE.zh-CN.md#按项目配置证据策略可选)可直接复用。

## 核验结果与限制

- 静态校验通过：Skill Creator、元数据、相对资源路径、七阶段和 Git/Shipping 契约。`skills-ref` 未安装，使用现有 Skill Creator 校验器。
- 两个隔离实际修改与十一项决策走查见[行为验证记录](../tests/results/lightweight-v0.3.md)。没有运行真实产品部署、完整浏览器 QA 或付费跨模型评审。
- gstack 的 `setup --status` 返回 1：Claude 安装的检查器将普通 `review` 与前缀 `gstack-review` 的条件路径同时视为必需路径。实际所需 `../gstack-qa/sections/exploratory.md` 存在；Codex/Cursor 节选路径检查全部通过。未为消除误报修改上游生成文件或创建重复技能。
- gstack 源码目录内另有版本正确的 Codex 项目渲染，状态为未登记；全局 Codex 安装已登记且已刷新，未为旧渲染重复运行安装。
- CSO 镜像预载为 4/6；两项下载达到每项 30 秒时限。本次没有运行增强扫描，不能声称它已完整可用；未继续反复拉取镜像。

## 上游来源

- [Matt grill-me 固定版本](https://github.com/mattpocock/skills/blob/49dd158d1076134a641b33efb035946536778336/skills/productivity/grill-me/SKILL.md)
- [Superpowers 7.0.0](https://github.com/obra/superpowers/releases/tag/v7.0.0)
- [gstack 固定提交更新日志](https://github.com/garrytan/gstack/blob/dbf400ec3f1ffb96a429f0d0b29ca932b3d6c6f0/CHANGELOG.md)
- [gstack 本次版本差异](https://github.com/garrytan/gstack/compare/52eec18c6347a018ba51a9c9daf1766ce25ef6c8...dbf400ec3f1ffb96a429f0d0b29ca932b3d6c6f0)
