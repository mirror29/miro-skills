# miro-skills

这是 Szymon（mirror29）的个人 Agent Skills 合集，包含自用 skill 和收录的精选 skill，可在 Claude Code、Codex、Gemini CLI、GitHub Copilot 等支持 Agent Skills 的工具中使用。

## 安装方式

在 Claude Code、Codex 等支持 Agent Skills 的工具里，直接说：

```
帮我安装这个 skill：https://github.com/mirror29/miro-skills/tree/main/<skill-name>
```

把 `<skill-name>` 换成你想装的那个，比如 `ai-daily-brief`、`agent-cast`、`leader`、`neat-freak`。Agent 会自己 clone 到对应目录，不用你操心路径。

装的时候把整个 Skill 文件夹一起放进去，别只复制单个 `SKILL.md`——里面还带着配套脚本和参考资料，光看文字干不了活。另外，扫硬盘、联网调研、生成文件这些能力都需要 Agent 有读写文件和上网权限，纯网页聊天框用不了；具体用哪个模型或搜索工具都行，不挑厂商。

手动安装就把整个目录放进 Agent 读取的 skills 目录：

| 工具 | 所有项目可用 | 只在某个项目里用 |
|---|---|---|
| Claude Code | `~/.claude/skills/<skill-name>/` | `.claude/skills/<skill-name>/` |
| Codex、Gemini CLI、GitHub Copilot 等 | `~/.agents/skills/<skill-name>/` | `.agents/skills/<skill-name>/` |

也可以把全部八个 Skill 当成一个插件装，以后跟着版本更新。Claude Code 里输入：

```text
/plugin marketplace add mirror29/miro-skills
/plugin install miro-skills@miro-skills
```

更新：在 `/plugin` 的 Installed 里选 miro-skills 点 Update now，或在终端运行 `claude plugin update miro-skills@miro-skills`。第三方插件目录默认不自动更新，想省心就在 `/plugin` 的 Marketplaces 里选 miro-skills，打开 Enable auto-update。

Codex 在终端运行：

```bash
codex plugin marketplace add mirror29/miro-skills
codex plugin add miro-skills@miro-skills
```

更新：`codex plugin marketplace upgrade miro-skills`。

插件装出来的 Skill 会带 `miro-skills:` 前缀（比如 `miro-skills:leader`）。插件和手动复制选一种就行，别两边都装，免得列表里出现两份一样的。

## Skill 列表

### 我的 Skill

| Skill | 说明 |
| --- | --- |
| [`ai-daily-brief`](./ai-daily-brief/SKILL.md) | 科技与 AI 精选早报：从 X、HN、GitHub Trending、Hugging Face、中文科技媒体、热榜和 AIHOT 收集过去 24 小时信息，按四项打分筛出 8–12 条，只写事实，可选推送飞书群。 |

### 收录的 Skill（来自数字生命卡兹克 khazix-skills，MIT）

以下七个 Skill 整夹收录自 [数字生命卡兹克的 khazix-skills](https://github.com/KKKKhazix/khazix-skills)，内容未改。它们仍按原始 MIT 许可使用，全文见 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md)。

| Skill | 说明 |
| --- | --- |
| [`agent-cast`](./agent-cast/SKILL.md) | 让你正在用的 AI 助手，随时叫电脑上装的其他 AI 过来一起出方案、看方案、干活、审改动 |
| [`leader`](./leader/SKILL.md) | 帮你把一句模糊的想法定义成一个清晰的目标，让 AI 拿着自己跑几个小时到完成 |
| [`storage-analyzer`](./storage-analyzer/SKILL.md) | 一句话扫描 Mac / Windows / Linux 整机磁盘，三色分级给清理决策，网页上一键移废纸篓 |
| [`aihot`](./aihot/SKILL.md) | 让 Agent 用一句话拿到 aihot.news 每天的 AI HOT 日报和全部 AI 动态，无需 API Key |
| [`neat-freak`](./neat-freak/SKILL.md) | 干完活跑一下 `/neat`，自动对齐项目文档、CLAUDE.md、Agent 记忆，并审计规则有没有被执行 |
| [`hv-analysis`](./hv-analysis/SKILL.md) | 想搞懂一个产品/公司/概念是怎么回事，丢给它，给你一份万字 PDF 研究报告 |
| [`khazix-writer`](./khazix-writer/SKILL.md) | 装上之后，Agent 用我的口吻和节奏写公众号长文 |

## 许可

本仓库原创内容（含 `ai-daily-brief`）采用 [MIT License](./LICENSE)（Copyright (c) 2026 mirror29）。

收录的 Skill 仍按其原始 MIT 许可使用，见 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md)。

---

感谢 [数字生命卡兹克](https://github.com/KKKKhazix) 开源 [khazix-skills](https://github.com/KKKKhazix/khazix-skills)。
