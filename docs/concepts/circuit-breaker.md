# Circuit Breaker & Recovery Protocol

> How Vibe Workflow prevents blind retry loops, cascading regressions, and codebase degradation. Canonical rules live in [execution.md](../../skills/vibe-workflow/references/execution.md#连续失败熔断circuit-breaker).

---

## 1. When Does the Circuit Breaker Trip?

Halt patching immediately when ANY of the following occurs:

1. **3 Consecutive Failures**: The same bug, test failure, or build error fails across 3 consecutive attempts.
2. **Cascading Regressions**: Fixing issue A breaks previously passing behavior B or C.
3. **Falsified Core Assumptions**: Runtime evidence disproves a foundational architectural or design assumption.
4. **Uncontrolled Blast Radius**: A bounded change begins sprawling across unrelated modules.

---

## 2. Recovery Protocol

```text
STOP PATCHING
  ├── 1. Preserve user work and return to Last Known Good State (never destructive reset)
  ├── 2. Record a Debug Snapshot (symptom, repro command, failed attempts, diff, hypotheses)
  ├── 3. Set Operational Status = REPLAN_REQUIRED
  └── 4. Switch to a clean context window for root-cause investigation or replanning
```

> **Lifting the Breaker**: Merely asking to "try one more parameter" does not lift the breaker. Execution resumes only when **new diagnostic evidence**, **human-supplied external clues**, or a **confirmed new plan** re-grounds the next step.
