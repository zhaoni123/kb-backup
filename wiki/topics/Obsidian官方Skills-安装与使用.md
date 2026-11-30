---
title: "Obsidian 官方 Skills：安装与使用（含雨不停知识库实测）"
aliases: ["Obsidian官方Skills", "obsidian-skills", "Grok Bot插件"]
type: topic
status: draft
created: 2026-11-25
tags: [Obsidian, Agent-Skills, 工具, 官方, AI协作]
source: ["抖音「学霸妈妈讲AI」（作品 7711621982004989235）＋官方文档 obsidian.md/help/skills＋GitHub obsidianmd/obsidian-skills（53,692★）"]
---

# Obsidian 官方 Skills：安装与使用

> **本质一句**：这不是「装进 Obsidian 的插件」，而是一套**教 AI 助手操作 Obsidian 的官方技能包**——装在 agent 侧，让 AI 懂 Obsidian 的文件格式和运行中的 App。视频说的「Grok Bot 插件」是同一套东西在 xAI 那边的入口名。

## 一、真身（2026-11-25 三路核实）

| 项 | 事实 |
|---|---|
| 官方仓库 | `obsidianmd/obsidian-skills`（GitHub 官方组织） |
| 热度 | 53,692 star；2026-11-20 仍在推送 |
| 官方文档 | obsidian.md/help/skills |
| 对接方式 | ChatGPT/Codex/Cursor/Grok Bot＝官方插件一键加；Claude Code＝plugin marketplace；**其他 agent＝把 skills 文件夹拷进技能目录**（我们的路径） |
| 安全审查 | 12 个文件全部是 SKILL.md 说明文档＋参考资料，**无脚本、无网络外发、无凭证收集**，PASS |

## 二、本机安装实录（2026-11-25 14:10 完成）

1. `gh repo clone obsidianmd/obsidian-skills`（清代理直连，秒级）。
2. 把 `plugins/obsidian/skills/` 下 **7 个技能文件夹**拷入 WorkBuddy 技能目录 `C:\Users\www\.workbuddy\skills\`：obsidian-markdown、obsidian-cli、obsidian-bases、json-canvas、obsidian-headless、defuddle、knap。已生效。
3. **CLI 实测通过**：本机 Obsidian 装在 `D:\Obsidian\`，`Obsidian.com help` 正常输出；指向雨不停知识库只读实测——`search query="想听清单"` 命中 wiki/notes/想听清单.md 等 3 个文件；`vault` 报告：**8051 文件／744 文件夹／6.7GB**。
4. 遗留：技能目录里另有一个旧社区技能 `obsidian`（指向 brew 版第三方 CLI，非官方），与官方包并存不冲突，是否删待用户拍板。

## 三、七项技能 × 雨不停知识库能做什么

| 技能 | 干什么 | 对我们库的具体用处 |
|---|---|---|
| **obsidian-markdown** | 按官方风味写笔记（wikilinks、callouts、属性、嵌入） | 我写 wiki 页时的格式规范器——frontmatter、双链、来源段的写法直接对齐官方标准 |
| **obsidian-cli** | 通过命令行操作**运行中**的 Obsidian：搜索、读、建笔记、改属性、管理任务 | **已实测可用**。以后可从「文件层操作」升级为「App 层操作」：你开着 Obsidian 时我能实时搜索、把笔记送到你眼前（open） |
| **obsidian-bases** | 建/改 Bases（数据库视图：视图、筛选、公式） | 给台账类页面加数据库视图：错题本、任务派单台账、想听清单、债权文书清单都能变成可筛选的表 |
| **json-canvas** | 建/改 Canvas 白板 | 「执行层总图」「想法看板」这类结构图可由我直接生成/更新 Canvas 文件 |
| **obsidian-headless** | 无桌面端同步/发布（`ob` 命令） | ⚠️ **需要付费 Obsidian Sync 订阅**。未订阅前不可用；订阅后可做无人值守的云端同步/发布 |
| **defuddle** | 网页 → 干净 Markdown | 外链入库第 1 级（WebFetch）的官方补充——正文抽得更干净，可纳入 external-link-ingest 三级递进 |
| **knap** | JSON/CSV 数据渲染 Markdown 模板 | 批量产出类交付件：周报、灶台卡、单词卷这类「数据 → 固定版式」的活 |

## 四、视频里的「夜班」用法 vs 我们已有机制

视频演示：每晚 11 点让 agent 把 /Inbox 原始内容处理成原子化笔记＋双链＋更新 Inbox.base＋变更日志。
**我们已经有同款且更严**：03:00 Ingest 定时任务＋收件箱 7 天清空硬规则＋raw 只读授权边界。差别是视频用 Obsidian Sync 做云端、我们全部本地。**不需要为此新开自动化**；若要试点，可让 Bases 视图挂到收件箱台账上（待拍板）。

## 五、怎么操作、步骤在哪里？（2026-11-25 14:24 倪永存本人问「怎么调用」）

### 先说清楚一件事：Obsidian 里**没有** Skills 菜单

这套 Skills **不是 Obsidian 插件**，在 Obsidian 里翻设置、找插件、点命令面板都找不到它。它装在 **AI 助手那一侧**，是给 AI 看的说明书。**调用方式＝在 AI 助手对话里说人话**，AI 自动判断该用哪个技能，人不需要记住技能名，也不需要敲命令。

### Obsidian 里唯一要动的一处（只为 obsidian-cli 技能）

官方路径（obsidian.md/zh/help/cli，2026-11-25 实查）：

1. 确认 Obsidian 安装程序 ≥ **1.12.7**（本机实测 **1.15.1**，已满足）；
2. **设置 → 常规／通用 → 启用「命令行界面」**；
3. 按弹窗提示**注册 CLI**（把命令加进 PATH），然后**重启终端**；
4. **保持 Obsidian 桌面端开着**（没开时第一条命令会自动把它拉起来）；
5. 验证：终端跑 `obsidian help`／`obsidian version` 有输出即成功。Windows 下 CLI 就是安装目录里那个 **Obsidian.com**（本机 `D:\Obsidian\Obsidian.com`）。

> 我们这台机器以上五步**已全部完成并实测通过**，倪永存在这台电脑上用不需要再动 Obsidian。

> **你其实已经在用了**：发链接、说「入库」「查一下知识库」「发飞书群」，都是在这个助理对话里说的，Skills 一直由 AI 在背后自动调用。不必另外学一个软件，也不需要记技能名。

### 你怎么调用（三条路，按你用的东西选）

**路 A · 就在这台电脑的 WorkBuddy / 助理对话里（最省事，已装好）**
什么都不用装，直接把需求说成一句话即可。技能由 AI 自动调用，例如：

- 「在知识库里搜一下『债权申报』，把相关页列给我」
- 「把《想听清单》打开给我看」
- 「把错题本做成一个可筛选的 Bases 表」
- 「把执行层总图生成一张 Canvas 白板」
- 「把这篇文章抓成干净的 Markdown 存进收件箱」
- 「用 CSV 数据生成这周的周报卡片」

想强制走某个通道，就在句首写明：「**用 Obsidian CLI** 搜……」「**用 Bases 技能** 做……」。

**路 B · 换一台电脑、用别的 AI 助手**（按官方各平台入口）

| 你换用的 | 怎么装/调用 |
|---|---|
| ChatGPT / Codex | ChatGPT 插件目录里添加「Obsidian」 |
| Cursor | Cursor Marketplace 安装「Obsidian」 |
| Grok Bot | 打开「Obsidian for Grok Bot」→ Add to Grok Bot |
| Claude Code | `claude plugin marketplace add obsidianmd/obsidian-skills` 然后 `claude plugin install obsidian@obsidian-skills` |
| Claude 网页版 | 把需要的技能文件夹压成 ZIP → 自定义 → Skills → 上传 |
| Gemini CLI | `gemini extensions install https://github.com/obsidianmd/obsidian-skills` |
| 其他 agent | `npx skills add https://github.com/obsidianmd/obsidian-skills`（会问装到哪个 agent）；或手工把 `plugins/obsidian/skills/` 里的文件夹拷进该 agent 的 skills 目录 |

装完同样**只需在对话里说需求**，没有额外按钮。

**路 C · 只想自己在 Obsidian 里翻笔记，不走 AI 助手**
那就用不上这套 Skills（它是给 AI 看的）。普通 Obsidian 用法照旧，不受影响。

### 给倪永存的一页上手卡
已出《Obsidian官方Skills-倪永存上手卡》（同目录 HTML／PDF，A4 单页），可打印或发飞书群自存，内容是上面三路的极简版＋六句照抄指令。

## 六、使用边界（不可忘）

- obsidian-cli 只在 **Obsidian 桌面端开着、CLI 已启用**时可用；CLI 退出码恒为 0，**必须读输出判断成败**（官方原话）。
- 同一库不要同时开桌面 Sync 与 Headless Sync（官方警告，会冲突）。
- Skills 本身不外发数据，但 agent 读过的笔记会进入对话上下文——**库里有法律卷宗与孩子学习原件，涉及敏感页的操作仍守 raw 只读与隐私纪律**。
- Obsidian CLI 与 npm 上那个叫 `obsidian-cli` 的第三方包**无关**，不要装。

## 相关页面
- [[Obsidian]]（实体页）｜ [[LLM-Wiki方法论]]｜ [[执行层总图]]
- 归档：`raw/50_内容素材/2026-11-25_Obsidian官方Skills（学霸妈妈讲AI）.md` ＋ `_音视频/`
- 官方仓库本地克隆已删（技能文件已拷出），来源可随时重取

## 来源
- 抖音视频（学霸妈妈讲AI，2026-11-25 抓取）；obsidian.md/help/skills（2026-11-25 实查）；GitHub API 实查 53,692★
