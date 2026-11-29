# Context Governor

> Load only the minimal verified facts needed for the current task. Canonical rules live in [routing.md](../../skills/vibe-workflow/references/routing.md#最小上下文原则context-governor).

---

## 1. Minimal Sufficient Context

**More context does not equal better output.** Mixing archived releases, rejected proposals, and massive git logs into the active window degrades reasoning and inflates token cost.

- **Tiny & Lightweight Git**: Load only applicable repository rules (`AGENT.md`/`AGENTS.md`), directly affected files, and immediate status—never traverse project docs.
- **Initial Takeover (`init`) / Complex Task**: Load applicable rules, README, dependency manifests & build/test commands, existing doc index, and current working tree state.
- **Cross-Session Resume**: Load `AGENT.md`/`AGENTS.md` → doc index → `PROGRESS.md` → only the relevant PRD/Design/Plan sections and affected code, then verify status against Git and real test results.

## 2. Default Exclusions & Refresh Triggers

- **Excluded by Default**: Archived past releases, unrelated modules/tests, full git history, `node_modules`/build artifacts, and rejected proposals. Pull historical artifacts only by explicit reference when investigating regressions, migrations, or decision rationale.
- **Refresh Context**: Update `PROGRESS.md` and start a clean context window when switching to a new vertical slice, after an approved requirement change invalidates old assumptions, after a Circuit Breaker trip, or before independent review/verification.
