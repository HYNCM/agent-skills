# agent-skills

个人跨平台 AI Agent 技能仓库，遵循开放 **Agent Skills** 标准，一次编写同时兼容 **OpenAI Codex**、**Claude Code** 与 **Antigravity**。

## 仓库结构

```text
agent-skills/
├── AGENTS.md                                    # OpenAI Codex / 通用仓库级规范
├── CLAUDE.md                                    # Claude Code 仓库级规范
├── scripts/
│   └── install.sh                               # 一键同步至 OpenAI / Claude / Antigravity
└── skills/
    └── vertical-agent-mastery-coach/            # 垂直领域 Agent 深度实战与实证导师
        ├── SKILL.md                             # 核心技能定义（三端共用）
        ├── agents/
        │   └── openai.yaml                      # OpenAI Codex 界面与触发策略配置
        └── references/
            └── rubric.md                        # 按需加载的专业词表与实证验收标准
```

## 已收录技能

| 技能名称 | 适用平台 | 核心能力 |
| :--- | :--- | :--- |
| `vertical-agent-mastery-coach` | OpenAI Codex / Claude Code / Antigravity | 将模糊的 Agent 学习或实践需求重构为具备妄想级目标、一手信源、开源私有化约束与客观实证验收的 7 步实战带教流程（默认预置 GIS / 三维 WebGIS / 城市与电网数字孪生槽位）。 |

## 安装与使用

### 方式一：使用一键安装脚本（推荐）

```bash
git clone https://github.com/HYNCM/agent-skills.git
cd agent-skills

# 同时安装到 OpenAI Codex、Claude Code 和 Antigravity
chmod +x scripts/install.sh
./scripts/install.sh --target all

# 如需本地修改后实时生效，可改用软链接模式
./scripts/install.sh --target all --mode link
```

### 方式二：按平台单独部署

- **OpenAI Codex**：将 `skills/vertical-agent-mastery-coach` 复制到 `~/.agents/skills/`（全局）或项目根目录 `.agents/skills/`（项目级），在 Codex 中自动触发或输入 `$vertical-agent-mastery-coach` 显式调用。
- **Claude Code**：将 `skills/vertical-agent-mastery-coach` 复制到 `~/.claude/skills/`（全局）或项目根目录 `.claude/skills/`（项目级），在 Claude Code 中自动触发或通过 `/vertical-agent-mastery-coach` 调用。
- **Antigravity**：将 `skills/vertical-agent-mastery-coach` 复制到 `~/.gemini/config/skills/`（全局）或工作区 `.agents/skills/`（项目级）。

## 协议

本仓库基于 **MIT** 协议开源。
