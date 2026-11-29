<p align="center">
  <img src="assets/vibe-workflow-hero.svg" alt="Vibe Workflow Banner" width="100%">
</p>

<p align="center">
  <strong>A universal, lightweight lifecycle workflow skill for AI-assisted software engineering.</strong><br>
  <em>Scale process rigor to task risk—from single-line fixes to multi-release delivery.</em>
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License: MIT"></a>
  <a href="docs/CONSTITUTION.md"><img src="https://img.shields.io/badge/Spec-agentskills.io-purple.svg" alt="Specification: agentskills.io"></a>
  <a href="#-multi-agent-compatibility"><img src="https://img.shields.io/badge/Agents-Codex%20%7C%20Claude%20%7C%20Gemini%20%7C%20Cursor-blueviolet.svg" alt="Supported Agents"></a>
</p>

<p align="center">
  <a href="#-quick-start">Quick Start</a> •
  <a href="#-why-vibe-workflow">Why Vibe Workflow</a> •
  <a href="#-multi-agent-compatibility">Compatibility</a> •
  <a href="docs/CONSTITUTION.md">Constitution</a> •
  <a href="README.zh-CN.md">简体中文</a>
</p>

---

## 💡 What is Vibe Workflow?

AI coding agents can generate hundreds of lines of code in seconds—yet on **multi-step, multi-session software projects**, they frequently derail:

- **Scope Creep**: A casual remark leads the agent to alter schemas or drop constraints silently.
- **Context Drift**: In a new session, the agent relies on faded chat memory and contradicts verified architecture.
- **Blind Retry Loops**: The same failing test is patched 5 times in a row until adjacent modules break.
- **False Completion**: The agent declares `Done!` without fresh test or build output matching the current diff.

**Vibe Workflow is a skill-agnostic, lightweight engineering workflow skill.** It imposes zero third-party skill dependencies and routes each request proportionally to its risk: **Tiny edits and ordinary Git stay fast and ceremony-free**, while multi-session features, risky migrations, and releases stay guarded by clear human gates and verifiable evidence.

---

## 🎭 Why Vibe Workflow

| Failure Mode | Without Vibe Workflow | With Vibe Workflow |
| :--- | :--- | :--- |
| **Vague New Requirements** | Guesses missing boundaries and scaffolds throwaway code. | **Clarify First**: First-round clarification creates zero engineering files or code until scope is confirmed. |
| **Mid-Flight Scope Changes** | Silently edits behavior and breaks assumptions. | **Requirement Change Gate**: Pauses affected work and presents a concise impact proposal before changing effective specs. |
| **Repeated Failures** | Blind-patches until the codebase collapses. | **Circuit Breaker**: Halts after 3 consecutive failures, preserves the last stable point, and forces root-cause replanning. |
| **False Completion Claims** | Claims "all done" from stale or missing checks. | **Fresh Evidence Rule**: Completion claims require real results matching current inputs/environment—reusing valid evidence without blind reruns. |
| **Over-Engineered Tiny Fixes** | Forces PRDs, worktrees, or full QA on a copy tweak. | **Path Routing & Tiny Protection**: Single-point low-risk edits run directly with minimal checks and zero ceremony docs. |

---

## ⚡ Five Core Engineering Pillars

1. **Risk-Proportional Routing**: Ordinary Git (`COMMIT`/`PUSH`/`OPEN_PR`) uses Lightweight Git; `Tiny` edits run directly without Release docs, rule-file writes, or heavy gates; `Bounded` uses short task notes; only `Complex / Release` uses the full lifecycle.
2. **Repository as Memory, Minimal Context**: Code, Git, real tests, and living docs hold durable truth. Agents load only the minimal context required for the current task and softly preserve existing project layouts (`SPEC.md`, `AGENT.md`, `docs/vibe/`).
3. **Tiered Decision Gates**: Humans own product scope, public compatibility, security/permissions, paid external services, and irreversible actions; agents own internal implementation. Schema gates scale by data risk (lightweight check for prototypes with no existing data vs. full 5-step reversible migration for production data).
4. **Decoupled Verification & Shipping**: `Verification Status` (`VERIFIED | PARTIAL | UNVERIFIED | FAILED`) reflects real evidence only. If a human explicitly accepts risk and authorizes releasing an unverified build, the agent records the real status, gaps, and risk acceptance honestly without forging `VERIFIED`.
5. **Circuit Breaker & Skill-Agnostic Boundary**: 3 consecutive failures or cascading regressions trip `REPLAN_REQUIRED` in a clean context. The core workflow requires no external skills; an optional [ecosystem adapter guide](skills/vibe-workflow/references/ecosystem-adapters.md) handles conflict boundaries if you pair it with other skills.

---

## 🔄 7-Stage Lifecycle (For Complex / Release Work)

```mermaid
flowchart TD
    S1["1. Thinking<br/>Clarify Scope & Acceptance"] --> S2["2. Planning<br/>PRD / Necessary Design / Plan"]
    S2 --> S3["3. Building<br/>Vertical Slices & Regression Checks"]
    S3 --> S4["4. Review<br/>Spec & Diff Review (Before Testing)"]
    S4 --> S5["5. Testing<br/>Real Paths & Evidence Reuse"]
    S5 --> S6["6. Shipping<br/>Verify Status & Authorized Target"]
    S6 --> S7["7. Reflecting<br/>Seal Snapshot & Promote Repeats"]
    S7 -.->|Next Iteration| S1

    S3 -.->|3 Consecutive Failures| CB[Circuit Breaker ➔ Replan]
    CB -.-> S2
    S4 -.->|Blocking Findings| S3
    S5 -.->|Test Failures| S3
    S4 -.->|Product Drift| S1
```

*Everyday single-point edits and ordinary Git actions bypass this lifecycle via [routing.md](skills/vibe-workflow/references/routing.md) and [Lightweight Git Workflow](skills/vibe-workflow/references/execution.md#lightweight-git-workflow).*

---

## 🚀 Quick Start

### 1. Installation

Install via the open cross-agent CLI:

```bash
npx skills add sz-xiaohuolong/vibe-workflow
```

Or clone and run the unified installer (`claude`, `codex`, `gemini`, `agents`, `project`, `cursor`, `windsurf`, `cline`, `all`, or auto-detect):

```bash
git clone https://github.com/sz-xiaohuolong/vibe-workflow.git
cd vibe-workflow
./install.sh
```

### 2. Common Workflows

- **Onboard an existing repository (`init`)**:
  ```text
  $vibe-workflow init Audit this repo, preserve existing docs, merge general agent conventions, and record verified stack commands.
  ```
  Merges [AGENT_RULES.md](skills/vibe-workflow/assets/templates/AGENT_RULES.md) and verified stack commands into the project's existing `AGENT.md` or `AGENTS.md` (idempotent, preserves human edits; read-only audits never write files).
- **Start a new project**:
  Invoke `$vibe-workflow` in an empty repo—first-round clarification creates no files; once scope and acceptance are confirmed for Planning, minimal `AGENTS.md` setup runs automatically.
- **Resume across sessions**:
  ```text
  $vibe-workflow Resume from repository facts, verify PROGRESS.md against Git/tests, and continue the next task.
  ```
- **Everyday Tiny edits & Git**:
  Ask directly for a scoped bugfix, copy tweak, commit, or push—Vibe Workflow routes it to the lightweight path without ceremony overhead.

---

## 🔌 Multi-Agent Compatibility

Vibe Workflow follows the open `SKILL.md` specification ([agentskills.io](https://agentskills.io/)).

| Agent / Environment | Support Tier | Installation Path / Command |
| :--- | :--- | :--- |
| **Claude Code** | Native Skill | `npx skills add sz-xiaohuolong/vibe-workflow` or `./install.sh claude` |
| **OpenAI Codex** | Native Skill | `./install.sh codex` (`~/.codex/skills/vibe-workflow`) |
| **Antigravity / Gemini CLI** | Native Skill | `./install.sh gemini` or `./install.sh agents` |
| **Project-local Standard** | Native Skill | `./install.sh project` (`.agents/skills/vibe-workflow`) |
| **Cursor** | Thin Rule Adapter | `./install.sh cursor` (`.cursor/rules/vibe-workflow.mdc`) |
| **Windsurf** | Thin Rule Adapter | `./install.sh windsurf` (`.windsurfrules`) |
| **Cline / Roo Code** | Thin Rule Adapter | `./install.sh cline` (`.clinerules`) |

*Platform-specific guides: [docs/installation/](docs/installation/).*

---

## 🛡️ Validation

Run local structural, anchor-link, and contract validation:

```bash
./tests/validate_skill.sh
```

Historical adversarial test logs and scenario suites live in `tests/results/` and `tests/scenarios-*.md`.

---

## 📚 Documentation

- [Engineering Constitution](docs/CONSTITUTION.md) — 10 core principles.
- [User Guide (中文)](docs/USER_GUIDE.zh-CN.md) — End-to-end onboarding, templates, and daily usage.
- [Skill Entrypoint](skills/vibe-workflow/SKILL.md) — Core invariants, path routing, and 7 on-demand references.
- [Concept Guides](docs/concepts/): [Lifecycle](docs/concepts/lifecycle.md) · [Decision Gates](docs/concepts/decision-gates.md) · [Circuit Breaker](docs/concepts/circuit-breaker.md) · [Context Governor](docs/concepts/context-governor.md) · [Artifacts](docs/concepts/artifacts.md).
- [Changelog (中文)](docs/SKILL_UPDATES.zh-CN.md).

---

## 🤝 Contributing & License

See [CONTRIBUTING.md](CONTRIBUTING.md). Distributed under the [MIT License](LICENSE).
