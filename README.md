# vibe-coding-starter

跨项目通用的 **AI Vibe Coding 七大文档 + `.agents/` 常驻规则工程模板**。严格遵循软件工程的单一职责（SRP）、单一事实源（DRY）、变更频率隔离与单向无环依赖原则，零业务耦合，可一键移植到任意新项目或已有项目。

---

## 主要目录介绍

```text
vibe-coding-starter/
├── .agents/
│   ├── rules/
│   │   ├── vibe-coding.md            # 通用 always_on 入口指针（唯一事实源指向 AGENTS.md）
│   │   └── karpathy-guidelines.md    # 常驻编码行为准则（Think / Simplicity / Surgical / Goal-Driven）
│   └── skills/
│       └── karpathy-guidelines/      # 上游 MIT 原版 Karpathy Guidelines 技能归档
├── AGENTS.md                         # Part A（跨项目通用开发流程）+ Part B（新项目专属约束模板）
├── README.md                         # 项目简介、主要目录与启动方式模板（移植后替换为新项目介绍）
├── ARCHITECTURE.md                   # 系统架构、数据流与技术选型模板
├── TASKS.md                          # 当前正在进行的完整功能任务（已完成速览最多保留 3 条）
├── PROGRESS.md                       # 已验收完整功能账本模板
├── DECISIONS.md                      # 重要架构决策（ADR）与完整模块功能作用模板
├── HANDOFF.md                        # 跨对话/新模型的动态交接快照模板
├── apply.ps1                         # Windows PowerShell 一键移植脚本（复制到目标项目）
├── apply.sh                          # macOS / Linux 一键移植脚本（复制到目标项目）
└── LICENSE                           # MIT License
```

---

## 一键移植方式

### 方式 1：新建项目（GitHub Template 一键生成）
点击本仓库右上角 **`Use this template` → `Create a new repository`**，拉取到本地后：
1. 填写 [AGENTS.md](./AGENTS.md) 的 **Part B**（项目业务红线、技术栈与验证命令）。
2. 将 `README.md` 替换为你的项目介绍与主要目录说明。
3. 删除 `apply.ps1`、`apply.sh` 即可开始开发。

### 方式 2：移植到已有项目（命令行一键拉取并复制）

**Windows PowerShell：**
```powershell
git clone --depth 1 https://github.com/SansSouciH/vibe-coding-starter.git "$env:TEMP\vibe-coding-starter"
& "$env:TEMP\vibe-coding-starter\apply.ps1" -Target "<你的项目根目录>" -AddGitignore
Remove-Item -Recurse -Force "$env:TEMP\vibe-coding-starter"
```

**macOS / Linux：**
```bash
git clone --depth 1 https://github.com/SansSouciH/vibe-coding-starter.git /tmp/vibe-coding-starter
bash /tmp/vibe-coding-starter/apply.sh "<你的项目根目录>" --add-gitignore
rm -rf /tmp/vibe-coding-starter
```

> 参数说明：
> - 默认**不会覆盖**目标项目已存在的 `README.md` 或同名文档（如需强制覆盖可加 `-Force` / `--force`）。
> - 加上 `-AddGitignore` / `--add-gitignore` 会自动把七大文档与 `.agents/` 追加到目标项目的 `.gitignore`（仅本地生效，不污染业务代码提交历史）。
