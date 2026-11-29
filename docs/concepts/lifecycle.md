# 生命周期与状态恢复

完整生命周期仅用于复杂项目或正式 Release；日常开发按 [routing.md](../../skills/vibe-workflow/references/routing.md) 分流为普通 Git、Tiny 或 Bounded，不为单点修改串联全流程。

## 精简阶段与状态

```text
1. Thinking → 2. Planning → 3. Building → 4. Review → 5. Testing → 6. Shipping → 7. Reflecting
```

对应工作流状态（存量项目沿用 `REQUIREMENTS_FROZEN`/`SPECIFIED`/`DESIGNED`/`PLANNED` 时软兼容）：

```text
Workflow State: THINKING | PLANNING | BUILDING | REVIEWING | VERIFYING | READY_TO_SHIP | RELEASED
Operational Status: ACTIVE | WAITING_HUMAN | BLOCKED | REPLAN_REQUIRED
Verification Status: VERIFIED | PARTIAL | UNVERIFIED | FAILED
Shipping Authorization: NOT_REQUESTED | PENDING | APPROVED | DENIED
```

- **Review 置于系统 Testing 之前**：高成本端到端验收前先审查规格一致性与 diff 风险；行为改动的局部回归测试仍在 Building 中完成。
- **普通 Git 不推进状态**：日常 Commit/Push/PR 走 [Lightweight Git Workflow](../../skills/vibe-workflow/references/execution.md#lightweight-git-workflow)，保持原阶段与真实 `Verification Status`。
- **回退与封存**：需求或设计变更后只回退到最早失效的阶段，复用仍有效的证据；已发布 Release 文档封存为历史快照，不追溯覆盖。

详细规则见 [SKILL.md](../../skills/vibe-workflow/SKILL.md)、[routing.md](../../skills/vibe-workflow/references/routing.md) 与 [verification-and-release.md](../../skills/vibe-workflow/references/verification-and-release.md)。
