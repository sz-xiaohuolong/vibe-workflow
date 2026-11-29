#!/usr/bin/env bash
set -euo pipefail

test_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_dir="$(cd "$test_dir/.." && pwd)"
skill_dir="$repo_dir/skills/vibe-workflow"
default_validator="${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-creator/scripts/quick_validate.py"
validator="${SKILL_CREATOR_VALIDATOR:-$default_validator}"

if [[ -f "$validator" ]]; then
  uv run --no-project --with pyyaml python "$validator" "$skill_dir"
else
  echo "Skill Creator validator not found at $validator; continuing with built-in checks"
fi

uv run --no-project --with pyyaml python - "$repo_dir" "$skill_dir" <<'PY'
import pathlib
import re
import sys
import unicodedata
import yaml

repo_dir = pathlib.Path(sys.argv[1])
skill_dir = pathlib.Path(sys.argv[2])

# 1. SKILL.md frontmatter, length, and anti-compression check
skill_text = (skill_dir / "SKILL.md").read_text(encoding="utf-8")
skill_lines = skill_text.splitlines()
assert skill_text.startswith("---\nname: vibe-workflow\ndescription: Use when "), "SKILL.md frontmatter invalid"
assert skill_text.count("\n---\n") >= 1, "SKILL.md missing closing frontmatter delimiter"
assert len(skill_lines) <= 200, f"SKILL.md too long: {len(skill_lines)} lines (budget <= 200)"
long_lines = [(i + 1, len(line)) for i, line in enumerate(skill_lines) if len(line) > 260]
assert not long_lines, f"SKILL.md has overly dense compressed lines (>260 chars): {long_lines}"

# 2. openai.yaml metadata check
metadata = yaml.safe_load((skill_dir / "agents/openai.yaml").read_text(encoding="utf-8"))
assert set(metadata) == {"interface"}, metadata
interface = metadata["interface"]
assert set(interface) == {"display_name", "short_description", "default_prompt"}, interface
assert interface["display_name"] == "Vibe Workflow"
assert 20 <= len(interface["short_description"]) <= 64, len(interface["short_description"])
assert "$vibe-workflow" in interface["default_prompt"]

# 3. Clean file inventory check
expected_refs = {
    "references/routing.md",
    "references/gates.md",
    "references/init.md",
    "references/execution.md",
    "references/verification-and-release.md",
    "references/artifacts.md",
    "references/ecosystem-adapters.md",
}
expected_templates = {
    "assets/templates/AGENT_RULES.md",
    "assets/templates/PRD.md",
    "assets/templates/TECH_DESIGN.md",
    "assets/templates/IMPLEMENTATION_PLAN.md",
    "assets/templates/PROGRESS.md",
    "assets/templates/VERIFICATION.md",
    "assets/templates/API.md",
    "assets/templates/DECISION.md",
    "assets/templates/BUG.md",
}
actual_refs = {str(p.relative_to(skill_dir)) for p in (skill_dir / "references").glob("*.md")}
actual_templates = {str(p.relative_to(skill_dir)) for p in (skill_dir / "assets/templates").glob("*.md")}
assert actual_refs == expected_refs, f"references mismatch: {actual_refs ^ expected_refs}"
assert actual_templates == expected_templates, f"templates mismatch: {actual_templates ^ expected_templates}"
assert not (skill_dir / "README.md").exists(), "unexpected README.md inside skill dir"
assert not (skill_dir / "scripts").exists(), "unexpected scripts dir inside skill dir"
assert not (skill_dir / "assets/examples").exists(), "unexpected assets/examples dir inside skill dir"

# 4. Relative link AND #anchor validation across skill, active docs, and READMEs
def github_slug(heading: str) -> str:
    text = heading.strip()
    text = re.sub(r"`([^`]*)`", r"\1", text)
    text = re.sub(r"\[([^\]]+)\]\([^)]+\)", r"\1", text)
    text = text.lower()
    out = []
    for ch in text:
        cat = unicodedata.category(ch)
        if ch in (" ", "-"):
            out.append("-")
        elif ch == "_" or cat.startswith(("L", "N")):
            out.append(ch)
    return "".join(out)

def extract_anchors(md_path: pathlib.Path) -> set[str]:
    anchors = set()
    counts: dict[str, int] = {}
    in_code = False
    for line in md_path.read_text(encoding="utf-8").splitlines():
        if line.strip().startswith("```"):
            in_code = not in_code
            continue
        if in_code:
            continue
        m = re.match(r"^#{1,6}\s+(.+?)\s*#*$", line)
        if m:
            base = github_slug(m.group(1))
            if base in counts:
                counts[base] += 1
                anchors.add(f"{base}-{counts[base]}")
            else:
                counts[base] = 0
                anchors.add(base)
    return anchors

def strip_code_blocks(text: str) -> str:
    out = []
    in_code = False
    for line in text.splitlines():
        if line.strip().startswith("```"):
            in_code = not in_code
            continue
        if not in_code:
            out.append(line)
    return "\n".join(out)

check_docs = list(skill_dir.rglob("*.md")) + [
    repo_dir / "README.md",
    repo_dir / "README.zh-CN.md",
    repo_dir / "docs/CONSTITUTION.md",
    repo_dir / "docs/USER_GUIDE.zh-CN.md",
    repo_dir / "docs/SKILL_UPDATES.zh-CN.md",
] + list((repo_dir / "docs/concepts").glob("*.md")) + list((repo_dir / "docs/installation").glob("*.md"))

anchor_cache: dict[pathlib.Path, set[str]] = {}
broken_links = []
link_re = re.compile(r"(?<!!)\[[^\]]+\]\(([^)\s]+)\)")
for md in check_docs:
    content = strip_code_blocks(md.read_text(encoding="utf-8"))
    for raw_target in link_re.findall(content):
        if raw_target.startswith(("http://", "https://", "mailto:", "file://")):
            continue
        if raw_target.startswith("#"):
            target_file = md
            anchor = raw_target[1:]
        else:
            rel_part, _, anchor = raw_target.partition("#")
            target_file = (md.parent / rel_part).resolve()
            if not target_file.exists():
                broken_links.append(f"{md.relative_to(repo_dir)} -> {raw_target} (missing path)")
                continue
        if anchor and target_file.is_file() and target_file.suffix == ".md":
            if target_file not in anchor_cache:
                anchor_cache[target_file] = extract_anchors(target_file)
            if anchor not in anchor_cache[target_file]:
                broken_links.append(f"{md.relative_to(repo_dir)} -> {raw_target} (missing anchor #{anchor})")

assert not broken_links, f"Broken links/anchors:\n" + "\n".join(broken_links)

# 5. Anti-placeholder, anti-ECC leakage, and skill-agnostic core checks
placeholder_re = re.compile(r"\b(TODO|TBD)\b|Briefly describe|Add the task-specific")
for md in skill_dir.rglob("*.md"):
    assert not placeholder_re.search(md.read_text(encoding="utf-8")), f"scaffold placeholder in {md}"

core_agnostic_files = [
    skill_dir / "SKILL.md",
    repo_dir / "docs/CONSTITUTION.md",
    skill_dir / "references/routing.md",
    skill_dir / "references/gates.md",
    skill_dir / "references/init.md",
    skill_dir / "references/execution.md",
    skill_dir / "references/verification-and-release.md",
    skill_dir / "references/artifacts.md",
    skill_dir / "assets/templates/AGENT_RULES.md",
    skill_dir / "assets/templates/VERIFICATION.md",
]
third_party_re = re.compile(
    r"\b(superpowers|gstack|impeccable|grill-me|autoplan|awesome-design-md|ECC)\b",
    re.IGNORECASE,
)
leaks = []
for f in core_agnostic_files:
    matches = third_party_re.findall(f.read_text(encoding="utf-8"))
    if matches:
        leaks.append(f"{f.relative_to(repo_dir)}: {sorted(set(matches))}")
assert not leaks, f"Core skill-agnostic files leaked third-party/ECC terms:\n" + "\n".join(leaks)

# 6. Behavioral & structural contract checks
execution = (skill_dir / "references/execution.md").read_text(encoding="utf-8")
gates = (skill_dir / "references/gates.md").read_text(encoding="utf-8")
verify = (skill_dir / "references/verification-and-release.md").read_text(encoding="utf-8")
adapters = (skill_dir / "references/ecosystem-adapters.md").read_text(encoding="utf-8")
progress_tpl = (skill_dir / "assets/templates/PROGRESS.md").read_text(encoding="utf-8")
rules_tpl = (skill_dir / "assets/templates/AGENT_RULES.md").read_text(encoding="utf-8")

# 6a. Lightweight Git decoupled from Shipping
git_section = execution.split("## Lightweight Git Workflow\n", 1)[1].split("\n## ", 1)[0]
actions = re.findall(r"^\| `(\w+)` \|", git_section, re.M)
assert actions == ["COMMIT", "PUSH_BRANCH", "COMMIT_AND_PUSH", "OPEN_PR"], actions

# 6b. Tiny protection & UI boundary
assert "Tiny 保护" in skill_text
assert "Tiny 局部" in adapters

# 6c. Tiered Schema Gate & Verification/Shipping separation
assert "无存量数据" in gates and "有存量数据" in gates
assert "Verification Status" in gates and "Shipping Authorization" in gates
assert "带风险发布" in gates
assert "READY_TO_SHIP" in verify and "Verification Status" in verify

# 6d. Circuit Breaker
assert "连续 3 次" in execution and "REPLAN_REQUIRED" in execution

# 6e. AGENT_RULES deduplication & single canonical copy
assert rules_tpl.startswith("# Agent 工作约定\n")
assert re.findall(r"^## (\d)\. ", rules_tpl, re.M) == list("123456")
clauses = re.findall(r"^- (.+)$", rules_tpl, re.M)
assert clauses and len(clauses) == len(set(clauses)), "Duplicate clauses in AGENT_RULES.md"

# 6f. Visible guidance in templates (no HTML-comment-only structural rules)
assert "<!--" not in progress_tpl, "PROGRESS.md should keep guidance visible, not inside HTML comments"
assert "<!--" not in rules_tpl, "AGENT_RULES.md should keep guidance visible, not inside HTML comments"
assert "Workflow State" in progress_tpl and "Operational Status" in progress_tpl and "Debug Snapshot" in progress_tpl

# 6g. Clear separation between root DESIGN.md (UI) vs TECH_DESIGN.md (architecture) & Scheme A archival
artifacts_doc = (skill_dir / "references/artifacts.md").read_text(encoding="utf-8")
assert "DESIGN.md" in artifacts_doc and "TECH_DESIGN.md" in artifacts_doc
assert "features/<feature-slug>" in artifacts_doc and "原地" in artifacts_doc

print(f"Core layout: 1 SKILL.md ({len(skill_lines)}L), {len(actual_refs)} references, {len(actual_templates)} templates")
print(f"Verified relative links + #anchors across {len(check_docs)} markdown files: 0 broken")
print("Skill-agnostic core, anti-bloat & behavioral contracts: PASS")
PY

if command -v skills-ref >/dev/null 2>&1; then
  skills-ref validate "$skill_dir"
else
  echo "skills-ref: unavailable; built-in + Skill Creator checks used"
fi

echo "vibe-workflow static validation: PASS"
