# 仓库级 Agent 规范（OpenAI Codex / 通用 Agent）

本仓库遵循开放 Agent Skills 标准，用于集中管理同时兼容 **OpenAI Codex**、**Claude Code** 与 **Antigravity** 的个人自定义技能。

## 技能编写约束

1. 每个技能存放在 `skills/<skill-name>/` 目录下，且 `<skill-name>` 仅使用小写字母、数字和连字符。
2. `SKILL.md` 的 YAML Frontmatter 必须包含 `name` 与 `description`，且 `name` 与父目录名完全一致。
3. `description` 必须同时写明**做什么**、**何时触发**与**何时不触发**，避免误激活。
4. OpenAI Codex 扩展元数据与触发策略统一维护在 `skills/<skill-name>/agents/openai.yaml` 中。
5. 冗长参考表、词典或检查清单统一拆分至 `references/` 目录，保持主 `SKILL.md` 精炼，符合渐进式披露原则。
