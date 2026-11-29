# 验证与发布核对 — <Release 或交付名称>

> 填写说明：本文件记录适用 AC 与关键路径的真实运行结果、证据索引及发布判定。同一份有效结果可支撑多项 AC，不按行机械重跑；不粘贴整段日志。**`Verification Status` 只由真实证据决定，人类风险接受不得将未验证改写为 `VERIFIED`。** 成稿后删除本提示与占位符。

## 控制状态

- **适用范围 / Release**：<Release ID 或功能名称>
- **需求入口**：<PRD/SPEC 路径>
- **质量档位**：`Standard`（或 `Prototype` / `Production`）
- **Verification Status**：`UNVERIFIED`（`VERIFIED | PARTIAL | UNVERIFIED | FAILED`）
- **Shipping Authorization**：`NOT_REQUESTED`（`NOT_REQUESTED | PENDING | APPROVED | DENIED`）
- **核验时间与代码基线**：<日期、commit/工作树摘要>

## 验证范围与复用证据

- **项目形态与验证入口**：<Web / API / CLI / 桌面端及实际测试工具或命令>
- **证据位置**：<CI 运行链接 / 既有记录；确需本地原始产物时放 `.evidence/<release-or-task>/`>
- **复用证据依据**：<复用哪次结果及输入/环境未变依据；无则写无>

## AC 证据矩阵

| REQ / AC | 交付状态 | 验证方式与命令 | 结果 | 证据指针与备注 |
|---|---|---|---|---|
| REQ-001 / AC-001 | `IMPLEMENTED_UNVERIFIED` / `POC_VALIDATED` / `VERIFIED` | <测试或真实操作入口> | `PASS / FAIL / UNVERIFIED` | <退出码、摘要、CI 或 `.evidence` 链接> |

## 自动化与真实环境检查

| 检查项 / 关键路径 | 命令或环境 | 真实结果（退出码/失败数） | 证据指针 |
|---|---|---|---|
| 单元测试 / 构建 / Lint | <实际命令> | <未运行或真实输出摘要> | <链接或无> |
| 真实用户路径（适用时） | <浏览器/真机/真实服务> | <预期 vs 实际> | <截图/日志指针或无> |

## 专项风险与文档一致性（按需保留）

- **安全与权限 / 数据迁移 / 性能恢复**：<适用则记检查结果，不适用写不适用及原因>
- **文档事实同步**：<当前架构文档与 `PROGRESS.md` 是否已反映最新成立事实>

## 未验证缺口与发布判定

- **未验证 / 阻塞项**：<如实列出所有缺口或环境限制；无则写无>
- **Ready To Ship**：`No`（全部适用 AC 具备有效证据且无阻断缺陷时为 `Yes`）
- **发布结论与风险承担记录**：<常规发布写授权依据；若人类显式知情并要求带风险发布，须在此明确记录未验证缺口、已知风险及人类承担风险的授权依据，且上方 `Verification Status` 仍保持真实状态>
