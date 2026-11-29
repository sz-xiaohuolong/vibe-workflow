# Human Decision Gates & Tiered Schema Protocol

> The boundary between human authority and agent autonomy in Vibe Workflow. Canonical rules live in [gates.md](../../skills/vibe-workflow/references/gates.md).

---

## 1. Product Intent vs. Implementation Detail

### Human Decision Authority (Gate Required)
- Product scope additions, feature removal, or user-visible behavior changes.
- Public API breaking changes and backward compatibility contracts.
- Database Schema, DDL, table relationships, migrations, and data backfills (tiered by data risk below).
- Long-term architecture lock-in (e.g., storage vendor, deployment topology, cross-platform contracts).
- Authentication, authorization, sensitive data logging, or permission boundaries.
- External paid services, secrets, or network data perimeter changes.
- Destructive operations, irreversible side effects, and formal publish/deploy/release targets.

> **Lightweight Git Note**: Ordinary `COMMIT`, `PUSH_BRANCH`, `COMMIT_AND_PUSH`, and `OPEN_PR` requests follow [Lightweight Git Workflow](../../skills/vibe-workflow/references/execution.md#lightweight-git-workflow) rather than the formal Shipping Gate, as long as branch/target/diff are unambiguous and no destructive history rewrite or automatic production deploy is triggered.

### Agent Implementation Authority (Autonomous by Default)
- Private class, function, and variable naming.
- Helper extraction and internal module organization.
- Test file organization.
- Local implementation following existing codebase patterns without changing external commitments.

---

## 2. Tiered Database Schema Gate

Schema changes are scaled to actual data risk:

- **No Existing / Production Data (Local Prototype / Empty DB)**: Briefly present table/column business semantics, types/nullability/defaults, and affected read/write paths; proceed after confirmation and verify locally.
- **Existing / Production Data (Shared or Irreversible Changes)**: Follow the 5-step protocol:
  1. **Investigate** current schema, data volume/quality, read/write paths, and downstream dependencies.
  2. **Propose** semantics, constraints/indexes, migration order & lock impact, compatibility window, security, and verifiable rollback/forward-fix plan.
  3. **Explicit Human Approval** of the presented plan and risk.
  4. **Implement** reversible migration scripts.
  5. **Verify** up/down migration and affected queries in an isolated environment.

---

## 3. Decoupled Verification & Shipping

- `Verification Status` (`VERIFIED | PARTIAL | UNVERIFIED | FAILED`) is determined **solely by real execution evidence**.
- Routine releases require `READY_TO_SHIP` plus explicit `Shipping Authorization` for the target.
- If a human explicitly accepts risk and authorizes releasing an unverified/partial build to a specific target, the agent records the real `Verification Status`, exact verification gaps, and explicit human risk acceptance before executing—never forging `VERIFIED`.
