# 进度 — <项目或任务名称>

> 填写说明：首屏摘要表最多保留 3 行，用于快速定位现状、阻塞与下一步。单任务直接用“当前任务”列表，多任务改用一张任务状态表，不同时维护两套；不粘贴整段日志，仅引用证据入口。仅正式 Release 保留 Workflow State 字段；仅实际触发 3 次失败熔断时补充 Debug Snapshot 小节。成稿后删除本提示与占位符。

| 当前事实 | 阻塞或未验证项 | 下一步 |
|---|---|---|
| <本次进展及对应任务/证据入口> | <最关键缺口；无则写无> | <一条可直接执行的动作> |

## 定位信息

- **当前阶段 / 状态**：<Stage / Workflow State（如 `BUILDING`）> · `Operational Status`: `<ACTIVE | WAITING_HUMAN | BLOCKED | REPLAN_REQUIRED>`
- **适用 Release / 需求入口**：<Release ID（正式 Release 时）及 PRD/SPEC 路径或任务已确认意图>
- **最近稳定点**：<已核验 commit 或稳定产物；尚未建立则写未建立>
- **更新时间**：YYYY-MM-DD

## 任务状态

| 任务 / REQ | 交付状态 | 变更范围与真实证据入口 |
|---|---|---|
| <TASK-01 / REQ-001> | `<NOT_STARTED | IN_PROGRESS | IMPLEMENTED_UNVERIFIED | POC_VALIDATED | VERIFIED | BLOCKED>` | <实际改动、已跑检查与结果定位；未运行明确写未运行> |

## Debug Snapshot（仅熔断触发时保留）

- **症状与复现命令**：<具体报错与命令>
- **已失败尝试与 diff 摘要**：<列出已排除的假设>
- **当前稳定点与重规划方向**：<恢复位置及下一步根因排查方向>
