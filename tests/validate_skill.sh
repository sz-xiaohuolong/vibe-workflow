#!/usr/bin/env bash
set -euo pipefail
# 防止外部优化选项让 Python 忽略校验断言。
unset PYTHONOPTIMIZE

test_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_dir="$(cd "$test_dir/.." && pwd)"
skill_dir="$repo_dir/skills/vibe-workflow"
default_validator="${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-creator/scripts/quick_validate.py"
validator="${SKILL_CREATOR_VALIDATOR:-$default_validator}"

if [[ -f "$validator" ]]; then
  uv run --no-project --with pyyaml python "$validator" "$skill_dir"
else
  echo "未找到 Skill Creator 校验器 $validator，继续内置检查"
fi

uv run --no-project --with pyyaml python - "$repo_dir" "$skill_dir" <<'PY'
import pathlib
import re
import sys
import unicodedata
import yaml

repo_dir = pathlib.Path(sys.argv[1])
skill_dir = pathlib.Path(sys.argv[2])

# 1. 入口元数据、篇幅与单行长度
skill_text = (skill_dir / "SKILL.md").read_text(encoding="utf-8")
skill_lines = skill_text.splitlines()
assert skill_text.startswith("---\n"), "缺少技能元数据"
assert "---" in skill_lines[1:], "技能元数据缺少结束分隔符"
header = yaml.safe_load("\n".join(skill_lines[1:skill_lines.index("---", 1)]))
assert header["name"] == "vibe-workflow"
assert 20 <= len(header["description"]) <= 160, "触发说明需简洁明确"
assert len(skill_lines) <= 80, f"入口过长：{len(skill_lines)} 行，最多 80 行"
long_lines = [(i + 1, len(line)) for i, line in enumerate(skill_lines) if len(line) > 260]
assert not long_lines, f"入口单行超过 260 字符： {long_lines}"

# 2. 客户端元数据
metadata = yaml.safe_load((skill_dir / "agents/openai.yaml").read_text(encoding="utf-8"))
assert set(metadata) == {"interface"}, metadata
interface = metadata["interface"]
assert set(interface) == {"display_name", "short_description", "default_prompt"}, interface
assert interface["display_name"] == "Vibe Workflow"
assert 25 <= len(interface["short_description"]) <= 64, len(interface["short_description"])
assert "$vibe-workflow" in interface["default_prompt"]

# 3. 按需资料与模板清单
expected_refs = {f"references/{name}.md" for name in (
    "discovery", "development", "project-context", "delivery", "integrations"
)}
expected_templates = {f"assets/templates/{name}.md" for name in (
    "AGENTS", "PRD", "TECH_DESIGN", "PROGRESS"
)}
actual_refs = {str(p.relative_to(skill_dir)) for p in (skill_dir / "references").rglob("*.md")}
actual_templates = {str(p.relative_to(skill_dir)) for p in (skill_dir / "assets/templates").rglob("*.md")}
assert actual_refs == expected_refs, f"参考资料清单不符： {actual_refs ^ expected_refs}"
assert actual_templates == expected_templates, f"模板清单不符： {actual_templates ^ expected_templates}"
assert not (skill_dir / "README.md").exists(), "技能目录不应含 README.md"
assert not (skill_dir / "scripts").exists(), "技能目录不应含 scripts"
assert not (skill_dir / "assets/examples").exists(), "技能目录不应含 assets/examples"

# 4. 检查技能、当前说明和使用指南中的相对链接与标题锚点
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
    repo_dir / "CONTRIBUTING.md",
    repo_dir / "tests/scenarios.md",
    repo_dir / "tests/rubric.md",
    repo_dir / "README.zh-CN.md",
    repo_dir / "docs/CONSTITUTION.md",
    repo_dir / "docs/USER_GUIDE.zh-CN.md",
    repo_dir / "docs/SKILL_UPDATES.zh-CN.md",
] + list((repo_dir / "docs/concepts").glob("*.md")) + list((repo_dir / "docs/installation").glob("*.md"))

anchor_cache: dict[pathlib.Path, set[str]] = {}
broken_links = []
link_re = re.compile(r"\[[^\]]+\]\(([^)\s]+)\)")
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
                broken_links.append(f"{md.relative_to(repo_dir)} -> {raw_target} (路径不存在)")
                continue
        if anchor and target_file.is_file() and target_file.suffix == ".md":
            if target_file not in anchor_cache:
                anchor_cache[target_file] = extract_anchors(target_file)
            if anchor not in anchor_cache[target_file]:
                broken_links.append(f"{md.relative_to(repo_dir)} -> {raw_target} (未找到锚点 #{anchor})")

assert not broken_links, f"无效链接或锚点：\n" + "\n".join(broken_links)

# 5. 所有资料从入口可达，模板只在需要时才读。
def read(rel):
    return (skill_dir / rel).read_text(encoding="utf-8")

context = read("references/project-context.md")
for rel in expected_refs:
    assert f"]({rel})" in skill_text, f"入口没有指向 {rel}"
for rel in expected_templates:
    assert f"](../{rel})" in context, f"没有说明何时使用 {rel}"
    assert rel not in skill_text, f"模板不应直接放进主流程：{rel}"
    text = read(rel)
    assert text.startswith("# ") and "<!--" not in text and len(text.splitlines()) <= 40, rel
    clauses = re.findall(r"^- (.+)$", text, re.M)
    assert len(clauses) == len(set(clauses)), f"重复条款：{rel}"

adapters = [repo_dir / "adapters" / name for name in (
    "cline/.clinerules", "windsurf/.windsurfrules", "cursor/vibe-workflow.mdc"
)]
for adapter in adapters:
    body = adapter.read_text(encoding="utf-8")
    if adapter.suffix == ".mdc":
        _, config, body = body.split("---\n", 2)
        assert yaml.safe_load(config)["alwaysApply"] is False, adapter
    assert ".agents/skills/vibe-workflow/SKILL.md" in body, adapter

# 6. 核心不得偷偷引入专业技能或旧版强制流程。这些是文本检查，不代替行为验收。
third_party = re.compile(
    r"\b(cix|ui-ux-pro-max|codebase-design|diagnosing-bugs|domain-modeling|context7|superpowers|gstack|impeccable|grill-me|autoplan|awesome-design-md|ECC|grilling|"
    r"agent-reach|neat-freak|tdd|implement|code-review|create-verification-skill|"
    r"maintain-verification-skill|hallmark|ego-browser|agent-browser|mattpocock-skills)\b", re.I | re.ASCII
)
legacy = re.compile(r"\b(Tiny|Bounded|Complex|REPLAN_REQUIRED|READY_TO_SHIP|Workflow State|Operational Status)\b")
for md in skill_dir.rglob("*.md"):
    assert not re.search(r"\b(TODO|TBD)\b|Briefly describe|Add the task-specific", read(md)), md
core = [md for md in skill_dir.rglob("*.md") if md.name != "integrations.md"]
for path in core + adapters + [repo_dir / "docs/CONSTITUTION.md", skill_dir / "agents/openai.yaml"]:
    text = path.read_text(encoding="utf-8")
    for pattern in (third_party, legacy):
        assert not pattern.search(text), f"核心混入工具名或旧流程：{path} {pattern.findall(text)}"

checks = {
    "SKILL.md": ["不强制分级", "独立验证", "连续 3 次", "没有新证据", "轻量复盘", "自动本地提交", "暂存", "推送", "部署", "发布", "复用证据"],
    "references/discovery.md": ["许可证", "2～3", "空库", "存量数据", "恢复", "鉴权"],
    "references/development.md": ["复现", "回归", "新证据", "独立"],
    "references/project-context.md": ["字节不变", "DESIGN.md", "TECH_DESIGN.md", "原地", "只读"],
    "references/delivery.md": ["退出码", "跳过", "工具选择", "知情", "实际回执", "强推"],
    "references/integrations.md": ["用户显式", "不自动触发", "neat-freak", "局部微调"],
    "assets/templates/PROGRESS.md": ["目标", "已验证", "阻塞", "下一步"],
}
for rel, terms in checks.items():
    missing = [term for term in terms if term not in read(rel)]
    assert not missing, f"{rel} 缺少：{missing}"

print(f"技能入口 {len(skill_lines)} 行，{len(actual_refs)} 篇参考，{len(actual_templates)} 个模板")
print(f"{len(check_docs)} 份 Markdown 文档的相对链接与锚点检查通过")
print("核心独立性、篇幅与规则文本检查通过")
PY

if command -v skills-ref >/dev/null 2>&1; then
  skills-ref validate "$skill_dir"
else
  echo "未安装 skills-ref，跳过该可选检查"
fi

echo "vibe-workflow 静态校验通过"
