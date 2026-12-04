# 仓库级规范（Claude Code）

本仓库遵循开放 Agent Skills 标准，集中维护同时兼容 **Claude Code**、**OpenAI Codex** 与 **Antigravity** 的自定义技能。

## 在本仓库新增或修改技能时

1. 目录结构统一遵循 `skills/<skill-name>/SKILL.md`，辅助文档放入 `references/`，可执行辅助脚本放入 `scripts/`。
2. `SKILL.md` 顶部 YAML Frontmatter 必须包含 `name`（与目录名一致）和精确的路由型 `description`（含触发与反触发条件）。
3. 同步维护 `skills/<skill-name>/agents/openai.yaml`，确保与 OpenAI Codex 生态持续双端兼容。
4. 变更完成后，可使用 `./scripts/install.sh --target claude` 同步至本机 `~/.claude/skills/` 进行端到端验证。
