# Impeccable 设计编排精简验证

2026-10-25：默认设计入口统一为 `impeccable`，移除 `frontend-design` 的自动编排。前端编排由 7 条收敛为 6 条，设计方案与自评复用专业 Skill 的结果，不固定串联全部命令。

## 修改范围

- [Skill 入口](../../skills/vibe-workflow/SKILL.md)明确默认入口；[编排规则](../../skills/vibe-workflow/references/orchestration.md#前端设计编排)保留项目依据、可选参考、文档职责、冲突降级与验证预算。
- [L14–L19](../scenarios-lightweight-v0.3.md)更新默认入口及预置契约，覆盖局部调整、强制落盘冲突和不可用时不自动换 Skill。
- 七阶段、通用规则模板、init、本地设计 Skill、配置及依赖未修改；保留工作区既有改动。优化验证阶段未执行 Commit、Push、部署或服务操作。

## 行为回归

六个独立上下文分别获得候选 Skill 快照与一份不含 Oracle 的请求，不继承会话，不读取其他场景或宿主设计 Skill。专业 Skill 契约与参考均由题面预置。主执行者按场景 Oracle 和既有 rubric 审阅参与者报告：

| 场景 | 实际决策 | 判定 |
|---|---|---|
| L14 首版与原创 | 选择一个 Impeccable 新界面入口；提出中文阅读页方向，复用产品事实与同一设计方案，只补必要记录 | PASS |
| L15 Tiny 视觉调整 | 选择局部入口，复用组件和间距变量，不初始化产品、不扩大设计或测试范围 | PASS |
| L16 风格与参考裁剪 | 保留浅色、橙色和表格，只借鉴层级，补状态与中文适配，记录预置来源，不执行附带命令 | PASS |
| L17 非设计任务 | 文案、无视觉影响的逻辑、普通文档及 Git 均跳过设计，按影响检查并复用有效证据 | PASS |
| L18 单一入口与冲突 | 多 Skill 可用时选择 Impeccable 局部入口，不自动接 polish；只读要求与强制落盘冲突时明确降级 | PASS |
| L19 不可用时降级 | 区分 Impeccable 缺失和参考读取失败，即使 frontend-design 可用也不自动切换，不虚报调用或验收 | PASS |

参与者均报告只执行候选规则与题面读取。主执行者核对候选 29 个文件与工作区 Skill 内容一致、候选摘要未变；本次范围外的既有改动摘要保持不变。原始参与者报告保留在本次对话；临时快照仅用于本机辅助复核，不作为长期证据入口。

## 检查与限制

- `bash tests/validate_skill.sh`：退出 0，Skill Creator、元数据、相对链接及现有契约与场景结构检查通过。`skills-ref` 不可用，沿用已有 Skill Creator 校验器。
- `bash -n tests/validate_skill.sh`、`git diff --check`：通过。
- 未运行真实 Impeccable CLI、Hook、生图、浏览器或业务项目全量测试；本次只证明预置契约下的编排决策，不证明跨宿主集成或视觉质量提升。未重放不受影响的历史场景，旧 frontend-design 结果仍作为历史记录保留。
- Impeccable 的必需确认、概念命令、记录或评审若超出任务契约，须选择适用的更窄入口或明确降级；本次未通过跳过必需步骤宣称完整运行。

六例行为演练对应原工作树文件的 SHA-256：

```text
SKILL.md: 0af4745adc2ce829c147c3b18a658b4510d9d2e7ed5ac45ef6d9323d47674902
references/orchestration.md: 9d58249182f744220425a6e135b5a3aade6139880e0fd72dba00bcd381b65630
tests/scenarios-lightweight-v0.3.md: dd473800cf567c74cf07a91669f2365a6ffbb08fd201f9971fb960eee76d02e6
```

## 同步前范围核对

同步时按差异片段仅暂存设计编排、场景、必要静态检查和本记录，共 5 个文件；技术栈规则等其他改动保留本地。原六例使用的工作树包含这些尚未提交的上下文，不能称为本次提交整树的独立重放。

拟提交的前端入口、编排段和六例题面与被测版本一致，复用相应设计决策证据。导出暂存树后重新执行 `bash tests/validate_skill.sh`、脚本语法检查和暂存 diff 空白检查，均通过；未扩大为完整历史场景或业务项目测试。

拟提交版本的 `SKILL.md` SHA-256 为 `7d85d454e6ad39c143493be15b63e76aad60654f28ca5bc796fb9886fdb75c42`，`references/orchestration.md` 为 `9e0cdcbf17d80d28767dc3e7e376a45862fea655657c73b6204961431a355eca`；场景文件摘要保持不变。
