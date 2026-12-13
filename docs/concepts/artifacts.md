# 哪些资料值得保留

如果换一个人接手，他能否找到怎么运行、要做什么、为什么这样设计、现在做到哪？能找到就不用再写一份。项目已有 `SPEC.md`、`PROPOSED_DESIGN.md` 或 `docs/vibe/`，沿用即可。

新项目的工程文档优先放在 `docs/`。当一个需求确实需要多份资料时，可放在 `docs/features/<slug>/`。目标方案不能冒充现状；实现并核实后，再更新 `docs/TECH_DESIGN.md`。界面约定另见项目自己的 `DESIGN.md`。

持续交付可在需求旁保留验收依据。正式发布若需要归档，在 `docs/releases/<release-id>/` 汇总验收与需求链接，原记录就地标明所属版本，不移动、不复制。详见[项目资料与模板](../../skills/vibe-workflow/references/project-context.md)。
