# Vibe Workflow 的设计原则

用户决定交付范围和不可替代的取舍。AI 自己查清事实，在授权内持续推进，并用可核对的结果说明完成了什么。执行以[技能入口](../skills/vibe-workflow/SKILL.md)为准。

- [怎样安排工作](concepts/lifecycle.md)：按可验证的成果推进，不按固定阶段打卡。
- [何时需要用户决定](concepts/decision-gates.md)：看实际后果与已有授权，不看改了几行。
- [失败后怎样继续](concepts/circuit-breaker.md)：有新证据才沿原方向继续。
- [哪些资料值得保留](concepts/artifacts.md)：为使用和维护写文档，不为流程生产文件。
- [如何跨会话接续](concepts/context-governor.md)：让后来的人能用项目事实核对进度。

专业能力可以替换，任务范围和验收标准不能被工具改变。增加规则前，先说明它能避免哪种真实失败，再用[行为场景](../tests/scenarios.md#当前场景)检验。
