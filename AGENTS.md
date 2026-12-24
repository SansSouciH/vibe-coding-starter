# AGENTS.md — AI 工作规则与开发约束

> 本文件分为两部分：**Part A** 为跨项目通用的 AI Vibe Coding 标准开发流程（任何新项目可直接原样复用）；**Part B** 为当前项目专属的业务红线、技术栈与验证/发布规范（新建项目时仅需按实际项目填写 Part B）。

---

# Part A：通用 AI Vibe Coding 开发流程（标准版 · 可跨项目原样复用）

## A1. 七大核心文档分工与维护时机

本项目采用 7 份核心 Markdown 文档分工维护上下文，读写时必须严格对号入座：

| 文件 | 对应职责 | 读取 / 更新时机（严格遵守谨慎原则） |
| :--- | :--- | :--- |
| [AGENTS.md](./AGENTS.md) | AI 工作规则、开发流程与项目约束 | 每次进入项目自动生效；**谨慎修改**，仅在用户明确变更规则时更新 |
| [README.md](./README.md) | 项目介绍、主要目录与启动方式 | 按需查阅；目录结构或启动运维方式变更时更新 |
| [ARCHITECTURE.md](./ARCHITECTURE.md) | 系统架构、数据流和技术选型 | 架构/模块改动前查阅；**谨慎修改**，仅在架构发生实质演进时更新 |
| [TASKS.md](./TASKS.md) | 当前正在进行的完整功能任务 | 每次启动**必读**；**仅记录当前正在完成的完整功能**，验收后标注完成并转接至 `PROGRESS.md` |
| [PROGRESS.md](./PROGRESS.md) | 已经完成的工作与验收账本 | 按需追溯历史；**仅当 `TASKS.md` 中某一完整功能开发验收完成后**转接追加记录 |
| [DECISIONS.md](./DECISIONS.md) | 重要架构决策及完整模块功能作用 | 开发前查阅；**谨慎修改**，仅在**完整模块开发结束后**记录该模块的功能作用（或重大架构决策） |
| [HANDOFF.md](./HANDOFF.md) | 新对话、新模型的实时动态交接快照 | 每次启动**必读**；每次会话结束前刷新交接快照 |

## A2. 会话启动必读与任务接入协议

1. **动手前必读**：每次开启新会话或切换模型进入项目，先依次阅读 [AGENTS.md](./AGENTS.md)、[TASKS.md](./TASKS.md)、[HANDOFF.md](./HANDOFF.md)；按任务需要查阅其余四份文档。
2. **任务接入**：每次新任务由用户直接通过 **AI 会话窗口** 提交；若为完整功能任务，Agent 将其作为进行中事项登记到 [TASKS.md](./TASKS.md)。
3. **先对齐后动工**：涉及复杂架构取舍、破坏性变更或存在多种合理方案时，先简洁说明拟执行方案与涉及文件，经用户确认后再改代码。
4. **编码行为准则**：统一以独立常驻规则 [.agents/rules/karpathy-guidelines.md](./.agents/rules/karpathy-guidelines.md)（完整技能见 [.agents/skills/karpathy-guidelines/SKILL.md](./.agents/skills/karpathy-guidelines/SKILL.md)）为准，本文件不重复展开。

## A3. 验证、收尾回写与文档修改提示协议

> **低频核心文档保护原则**：必须**谨慎更新和修改** [AGENTS.md](./AGENTS.md)、[ARCHITECTURE.md](./ARCHITECTURE.md)、[DECISIONS.md](./DECISIONS.md)。日常零散小改动、样式微调或单点修 Bug **不得**随意改写这三份文档。

每次完成开发并**通过 Part B 定义的全部静态检查、测试与构建验证**后，按以下粒度收尾：
1. **轻量小改动通道（单点 Bug / 参数或文案微调）**：无需先登记 `TASKS.md`，严禁触碰三大核心文档（`AGENTS.md` / `ARCHITECTURE.md` / `DECISIONS.md`）；验证通过并推送代码后，按需刷新 `HANDOFF.md` 即可（仅在需要留痕时简记 `PROGRESS.md`）。
2. **`TASKS.md` → `PROGRESS.md`（按完整功能转接）**：`TASKS.md` 仅记录当前正在进行的完整功能任务。**仅当某一完整功能全部完成并验收通过后**，才将该完整功能的成果与验收结果转接追加到 [PROGRESS.md](./PROGRESS.md) 顶部，并在 [TASKS.md](./TASKS.md) 中标注已完成 `[x]`（`TASKS.md` 已完成速览区最多保留最近 3 条，更早记录只留 `PROGRESS.md`）。
3. **`DECISIONS.md`（按完整模块记录功能作用）**：**仅在每次开发结束一个完整模块后**，在 [DECISIONS.md](./DECISIONS.md) 的「完整模块功能作用记录」中简洁记录该模块的功能作用（不记录细碎改动）。
4. **刷新 `HANDOFF.md`**：仅记录当下动态快照（系统健康状态、运行态服务、未竟待办与临时避坑点），不复述本文件的静态流程。
5. **七大文档修改简要提示（必做）**：每次对话结束回复时，只要本次修改了七大 Vibe Coding 文档（`AGENTS.md`、`README.md`、`ARCHITECTURE.md`、`TASKS.md`、`PROGRESS.md`、`DECISIONS.md`、`HANDOFF.md`）中的任意文件，**必须在回复中明确列出被修改的文件名及各自改动内容的简要提示**。
6. **版本控制与推送**：按 Part B 规定的安全预检与提交推送方式同步代码仓库（严禁提交密钥、本地 `.env`、数据库文件与构建产物）。

---

# Part B：本项目专属约束（新建项目时替换为本项目内容）

> 移植到新项目后，将下方 B1–B4 替换为该项目的真实业务红线、技术栈与验证/发布命令。

## B1. 业务口径与核心红线
- `<在此填写本项目不可违反的业务规则、数据源规范或领域约束>`

## B2. 安全与合规红线
- 零明文密钥入库：所有 API Key / Token / 密码仅存于本地未追踪的 `.env` 或环境变量中，严禁写入代码、文档或 Git 提交。
- `<在此补充权限隔离、资金/数据写入安全、生产锁等红线>`

## B3. 技术栈、环境与提交前必过验证
- **技术栈边界**：`<例如：Python 3.12 + FastAPI / TypeScript + React / Go / Rust 等>`
- **Shell / 环境约束**：`<例如：Windows PowerShell 5.1 勿用 &&，或 Linux/macOS bash>`
- **提交前必过验证**：
  - Lint / 静态检查：`<例如：ruff check / eslint>`
  - 自动化测试：`<例如：pytest -v / vitest run>`
  - 构建检查：`<例如：pnpm typecheck && pnpm build>`

## B4. 仓库提交与推送方式
- `<例如：git add -A && git commit -m "<type>: <summary>" && git push origin main，或项目专属预检推送脚本>`
- 如不希望将七大 Vibe Coding 文档与 `.agents/` 提交到业务仓库，可将其加入项目 `.gitignore` 仅本地维护。
