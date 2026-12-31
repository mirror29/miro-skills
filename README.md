# miro-skill

这是个人 Agent Skills 合集。每个文件夹里放一份 SKILL.md，可在 Claude Code、Cursor、Codex 以及其他支持 Agent Skills 的工具中使用。

## 安装

把某个 skill 文件夹复制到 `~/.claude/skills/`，或项目的 `.claude/skills/`（也可以是 `.cursor/skills/`）：

```bash
git clone https://github.com/mirror29/miro-skill && cp -r miro-skill/ai-daily-brief ~/.claude/skills/
```

## Skill 列表

| Skill | 说明 |
| --- | --- |
| `ai-daily-brief` | 科技与 AI 精选早报：从 X、HN、GitHub Trending、Hugging Face、中文科技媒体、热榜和 AIHOT 收集过去 24 小时信息，按四项打分筛出 8–12 条，只写事实，可选推送飞书群。 |
