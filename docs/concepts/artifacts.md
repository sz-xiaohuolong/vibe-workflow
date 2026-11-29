# 产物模型与事实所有权

本页说明核心文档职责。完整模板索引、写作原则与证据保留规则见 [artifacts.md](../../skills/vibe-workflow/references/artifacts.md)。存量项目优先沿用既有路径与命名（兼容 `SPEC.md`、`AGENT.md`、`PROPOSED_DESIGN.md`、`TECH_DESIGN.md` 及 `docs/vibe/`），不强制迁移。

## 1. 命名分工与 9 份统一精简模板

- **根目录 `DESIGN.md`（按需）**：前端 UI / 视觉设计系统（颜色、字体、组件风格与布局规范），仅 UI 项目按需维护，不与技术架构混名。
- **9 份工程文档模板**（单点维护、填写提示内聚在可见正文）：
  - **`AGENT_RULES.md`** → 写入项目 `AGENT.md` / `AGENTS.md`：长期行为约定、文档入口与已核验技术栈命令。
  - **`PRD.md`** → 需求概要、目标与非目标、用户场景、功能规则与可判定 AC、待决问题。
  - **`TECH_DESIGN.md`** → 技术架构设计，顶部标注 `CURRENT`（项目总体已核验架构）或 `PROPOSED`/`APPROVED`（单需求目标方案），严禁把未实现方案写成现状。
  - **`IMPLEMENTATION_PLAN.md`** → 执行前提、文件改动清单、垂直任务与依赖、AC 验证映射与恢复预案。
  - **`PROGRESS.md`** → 首屏最多三行摘要、当前阶段/状态、任务表与熔断快照（按需）。
  - **`VERIFICATION.md`** → AC 证据矩阵、自动化与真实环境检查结果、缺口与发布判定。
  - **`API.md`**（按需）→ 面向外部调用方的接入、认证、参数（优先引用 OpenAPI/Schema）、错误与示例。
  - **`DECISION.md`**（按需）→ 重大长期架构/契约决策及实质备选权衡。
  - **`BUG.md`**（按需）→ 复杂或跨模块缺陷的复现、根因与回归记录。

## 2. 按需求建子目录 → 正式 Release 原地封存（推荐结构）

Tiny 和简单单文件 Bounded 不建目录；仅需多份文档的中大型需求在 `docs/vibe/features/<slug>/` 聚拢维护。正式 Release 建立时，新建 `docs/vibe/releases/<release-id>/` 存放整版 `VERIFICATION.md` 及纳入需求链接清单/变更摘要；对应需求目录**原地标为封存**（不物理搬迁、零断链），并将已实现验证的架构同步到活文档 `docs/vibe/TECH_DESIGN.md`：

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

运行证据默认保留可读摘要，必要原始文件按需暂存在被 `.gitignore` 忽略的 `.evidence/` 中。
