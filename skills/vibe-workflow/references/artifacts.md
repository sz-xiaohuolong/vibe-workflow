# 文档事实源、模板与写作原则

## 何时读取

新建或实质修改项目工程文档、厘清文档事实所有权、处理文档同步或配置证据保留策略时读取。普通 Git 与无文档变化的 Tiny 任务无需加载。

## 先接管，后补齐（存量项目软兼容）

1. 优先沿用仓库已有文档路径与命名，不强制迁移到 `docs/vibe/`。
2. 存量项目已有 `SPEC.md` 或等价需求文件时，继续作为 PRD 事实源沿用，不改名、不复制第二份；既有 `AGENT.md`、`PROPOSED_DESIGN.md`、`TECH_DESIGN.md` 与 `docs/vibe/releases/` 目录同样沿用。
3. 只有职责确实缺失且任务需要时，才选用下方对应模板；不为填满目录创建空文件。

## 事实所有权与精简模板目录

一个事实只在一处维护，其余位置通过链接引用，不平行复制两套状态表或规格正文。

| 模板 | 适用时机 | 负责维护的核心事实 |
|---|---|---|
| [AGENT_RULES.md](../assets/templates/AGENT_RULES.md) | `init` / 新项目接入 | 项目级 Agent 通用行为约定与技术栈规则入口（写入 `AGENT.md`/`AGENTS.md`） |
| [PRD.md](../assets/templates/PRD.md) | 新产品或正式功能需求 | 需求概要、目标与非目标、用户场景、功能规则与可判定 AC、适用交互与待决问题 |
| [TECH_DESIGN.md](../assets/templates/TECH_DESIGN.md) | 总体架构或单需求技术方案 | 顶部标明 `CURRENT`（总体已核验架构）或 `PROPOSED`/`APPROVED`（单需求目标方案）；与前端 UI 设计文件 `DESIGN.md` 严格区分 |
| [IMPLEMENTATION_PLAN.md](../assets/templates/IMPLEMENTATION_PLAN.md) | 中大型功能或 Release 实施前 | 环境前提、改动文件、任务步骤与依赖、AC 验证映射与恢复步骤 |
| [PROGRESS.md](../assets/templates/PROGRESS.md) | 跨会话/多任务进度跟踪 | 首屏简短摘要（当前事实/阻塞/下一步）、当前定位、任务状态与证据入口 |
| [VERIFICATION.md](../assets/templates/VERIFICATION.md) | Release 或重要交付验收 | AC 证据矩阵、自动化与真实环境结果、风险检查、验证与发布结论 |
| [API.md](../assets/templates/API.md) | 按需：对外暴露 API/SDK | 接入入口、认证权限、输入输出（优先引用已有 OpenAPI/Schema）、错误与示例 |
| [DECISION.md](../assets/templates/DECISION.md) | 按需：重大长期取舍 | 问题上下文、实质备选与代价、人类决定及回退影响 |
| [BUG.md](../assets/templates/BUG.md) | 按需：复杂/跨模块 Bug | 症状、复现步骤、根因证据、尝试记录与回归验证 |

> **命名与归档分工**：
> - **根目录 `DESIGN.md`（按需）**：归属前端 UI / 视觉设计系统（颜色、字体、组件风格与布局约定），仅 UI 项目按需维护，不与技术架构 `TECH_DESIGN.md` 混名。
> - **按需求建子目录，正式 Release 原地封存 + 轻汇总**：仅当需求确实需要多份文档（PRD + 目标方案 + 计划）时，在 `docs/vibe/features/<slug>/` 聚拢维护（Tiny 和简单单文件 Bounded 不建目录）。正式发版时新建 `docs/vibe/releases/<release-id>/`，存放整版 `VERIFICATION.md` 及纳入需求链接清单/变更摘要；被纳入的 `features/<slug>/` 原地标记随该 Release 封存（不物理移动、不复制第二套文档，避免断链），并将已实现验证的架构变更同步到活文档 `docs/vibe/TECH_DESIGN.md`。
> - **低频文档合并与兼容**：概要内聚在 `PRD.md` 头部；文档索引放在项目 README、`AGENT.md`/`AGENTS.md` 或既有地图中；若存量项目已有 `PROJECT_BRIEF.md`、`CHANGE.md`、`PROJECT.md`、`DOCUMENT_MAP.md`、`PROPOSED_DESIGN.md` 或 `RETRO.md`，继续沿用即可。

新建项目的推荐参考结构（可选）：

```text
AGENTS.md
DESIGN.md                      # 前端 UI / 视觉设计系统（仅 UI 项目按需）
docs/vibe/
├── TECH_DESIGN.md             # 总体当前架构（活文档，仅记已核验事实）
├── PROGRESS.md                # 当前进度与下一步
├── API.md                     # 按需
├── decisions/DEC-xxx.md       # 按需
├── bugs/BUG-xxx.md            # 按需
├── features/<feature-slug>/   # 中大型需求工作目录（发版后原地标封存）
│   ├── PRD.md
│   ├── TECH_DESIGN.md         # 本需求目标方案（PROPOSED/APPROVED）
│   └── IMPLEMENTATION_PLAN.md
└── releases/<release-id>/     # 仅正式 Release 建立（轻汇总与验收）
    ├── VERIFICATION.md        # 整版 AC 验收矩阵与发布判定
    └── RELEASE.md             # 可选：纳入需求链接清单、变更摘要与发布回执
```

## 工程文档写作原则

填写细节已直接写入各模板可见正文中，编写与更新时遵守以下 7 条：

1. **结论先行**：开头交代用途、核心结论、范围与已知风险；元数据只留有用字段，不编造负责人、日期或评审结论。
2. **行为写清主语、条件与结果**：用平实准确的中文写清谁在什么条件下做什么、产出什么结果，避免用“按需实现”“完善处理”等空话替代具体约定。
3. **事实与设想严格分开**：绝不把未实现的目标方案写成当前架构事实，也不把计划、批准、POC 或代码存在写成运行验证通过；未知项标“待确认/未核验”。
4. **AC 只展开已确认行为**：不得借示例或模板自行补定未确认的匹配、排序、容错或权限规则；缺少且影响用户可见结果的条件写入待决问题。
5. **明细单点维护，其余用引用**：PRD 与计划不重复维护开发进度或通过状态；状态和证据统一由 `PROGRESS.md` / `VERIFICATION.md` 维护。
6. **按实际影响裁剪**：无界面不写页面状态，无数据变更不造表结构，无埋点不加采集；不把示例数值变成项目承诺。
7. **规则可见且成稿干净**：填写提示保留在模板可见区域（不只藏在 HTML 注释中）；生成正式文档时删去模板提示、空表与占位符。

## 同步原则

在同一轮任务结束或推进阶段前，只同步本次改动实际影响的事实源，不为 Tiny 任务补建整套文档：

- **产品行为变化** → 同步 `PRD.md`（或既有 `SPEC.md`）；
- **单需求目标方案变化** → 同步 `features/<slug>/TECH_DESIGN.md`（或既有 `PROPOSED_DESIGN.md`）；
- **架构实现并验证后** → 仅将已成立部分同步到活文档 `docs/vibe/TECH_DESIGN.md`；
- **对外接口签名/错误变化** → 同轮同步权威接口定义与 `API.md`；
- **任务完成、阻塞或证据更新** → 同步 `PROGRESS.md` 与已有 `VERIFICATION.md` 对应行。

## 证据存储与保留策略

- **摘要为主，原始文件按需落盘**：可读文档只保留命令、commit/工作树、时间、结果摘要与指针，不粘贴整段日志。确需本地暂存原始日志/截图时放在被 `.gitignore` 忽略的 `.evidence/<release-or-task>/`。
- **默认软预算**（可在项目 `AGENT.md`/`AGENTS.md` 覆盖）：默认 `summary` 级别；单份日志节选保留关键输出（默认上限 2 MiB，节选须注明且不截断失败结论）；HAR/视频/trace 默认关闭；可重建样本保留 1 次成功与最近 3 次有诊断价值的失败；项目本地软预算 200 MiB；超过 7 天仅列为清理候选。
- **清理保护**：活跃任务、被文档引用或支撑正式发布且不可重建的证据不得按时间自动删除；清理历史证据前先列候选并取得确认。
