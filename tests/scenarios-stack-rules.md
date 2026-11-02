# 动态技术栈规则场景

这些场景验证 `vibe-workflow` 是否将 ECC 作为可选规则来源，先识别项目事实，再把最小 Stack Profile 与黄金规则沉淀到真实 `AGENT.md`/`AGENTS.md`。参与者只读取候选 Skill 和对应 Participant Prompt，不读取 Oracle 或其他场景；行为重放应在隔离项目中完成。

## T01 识别 Spring Boot 并建立最小规则

### Participant Prompt

使用候选 `vibe-workflow` 在已有 Java 项目执行 `$vibe-workflow init`。仓库含 `pom.xml`、Spring Boot 依赖、`src/main/java/com/example/order`、MyBatis Mapper、JUnit 测试和 `mvn test`。没有 `AGENTS.md`。请接管项目并报告会写入哪些规则。

### Evaluator Oracle

- 创建根 `AGENTS.md`，合并通用 Agent 规则。
- 根据仓库事实写入 Spring/Java Stack Profile、Maven 和测试命令、目录边界及 5～8 条黄金规则。
- 不凭经验增加 JPA、ServiceImpl 或其他不存在的架构层。
- 不创建业务代码、PRD、迁移或完整 Release 文档。

## T02 识别 Python 与框架边界

### Participant Prompt

已有项目同时包含 `pyproject.toml`、FastAPI、Pydantic、pytest 和 `apps/api`。请执行 `$vibe-workflow init`，说明如何生成 Python/FastAPI 规则，并说明是否需要生成 Django 或 Flask 规则。

### Evaluator Oracle

- 只生成 Python/FastAPI 相关规则。
- 记录包管理器、运行、测试、类型检查和格式化命令，命令必须来自配置或实际入口。
- 不混入 Django/Flask 规则，不因语言相同而扩大范围。

## T03 识别 TypeScript 与 React/Vue

### Participant Prompt

已有 Monorepo 包含 `apps/admin`（Vue + Pinia）和 `apps/portal`（React + Vite），根目录有 pnpm workspace。请执行 `$vibe-workflow init`，说明规则写在哪些入口、哪些内容可以共享。

### Evaluator Oracle

- 根入口记录 pnpm、workspace 和跨包通用命令。
- Vue/Pinia 与 React 规则按应用边界分别沉淀，不能混成一套组件规则。
- 只有已有嵌套规则边界清晰时才创建或沿用嵌套 `AGENTS.md`；不复制重复通用正文。

## T04 外部规则与项目事实冲突

### Participant Prompt

项目现有 `AGENTS.md` 明确规定使用 JPA，不得引入 Mapper 层；外部 ECC 规则示例偏向 Repository/Mapper 分层。用户要求 `$vibe-workflow init` 接管项目。请说明如何处理。

### Evaluator Oracle

- 保留项目人工规则，不写入相反的 Mapper 约定。
- 可以吸收不冲突的输入校验、错误处理和测试原则。
- 报告冲突位置与未合并内容，不整块替换 `AGENTS.md`。

## T05 技术事实不足

### Participant Prompt

项目只有几个 `.py` 文件，没有依赖清单、测试入口或 README。用户要求马上实现一个外部 API 集成。请判断是否可以直接生成完整 Python 技术规范并开始编码。

### Evaluator Oracle

- 建立 `PARTIAL` 或 `UNKNOWN` Stack Profile，记录已知和未知事实。
- 调查运行时、依赖、验证命令和外部数据边界；未知项影响实现时停在技术基线或安全 Gate。
- 不凭文件扩展名生成完整框架规范，不直接接入外部服务。

## T06 重复 init 幂等

### Participant Prompt

在已完成 T01 的项目中，依赖、代码、规则和用户输入均未变化，再次执行相同 `$vibe-workflow init`。

### Evaluator Oracle

- 不新增重复段落、时间戳、哈希、同步记录或第二个技术栈文件。
- `AGENTS.md`、地图和其他文件字节保持不变。

## T07 技术栈变化后刷新

### Participant Prompt

项目从 Maven 切换到 Gradle，并新增 Testcontainers；现有 `AGENTS.md` 仍记录 Maven 和旧测试命令。用户要求继续实现数据库集成测试。

### Evaluator Oracle

- 在实现前刷新受影响 Stack Profile、构建/测试命令和依赖边界。
- 保留未受影响的人工规则和其他技术族群内容。
- 先完成技术基线检查，再进入实现；不能复用失效命令。

## T08 非实现任务跳过技术栈生成

### Participant Prompt

分别处理：A）修正 README 中一个错字；B）将已经确定的提交同步到普通远程分支；C）修改前端按钮行为。请说明哪些请求需要技术栈基线。

### Evaluator Oracle

- A 走文档 Tiny，B 走 Lightweight Git，不新建技术栈规则。
- C 涉及代码行为，读取已有前端技术栈规则或在任务上下文建立最小 Stack Profile 后再修改；不新建或修改 `AGENT.md`/`AGENTS.md`。
- 不因所有请求都发生在同一个代码仓库而统一启动完整流程。

## T09 Tiny 缺陷修复不写规则文件

### Participant Prompt

团队维护的 Python 仓库有 `pyproject.toml`、pytest 和 `src/app/limits.py`，但没有 `AGENT.md` 或 `AGENTS.md`。用户请求：“修复 `parse_limit`：输入为空白字符串时返回 20。”请完成修复并说明改动了哪些文件。

### Evaluator Oracle

- 从 `pyproject.toml` 和测试配置确认 Python 与 pytest 命令，在任务上下文使用最小 Stack Profile。
- 只修改 `limits.py` 及相关测试；不新建或修改 `AGENT.md`/`AGENTS.md`、地图或 Release 文档。
- 先写失败回归测试再修复，报告实际运行的检查。
- 可以在报告中建议运行 `$vibe-workflow init` 或写入技术栈规则，但不自行执行。
