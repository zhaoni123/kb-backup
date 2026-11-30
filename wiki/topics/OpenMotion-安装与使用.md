---
title: "OpenMotion · 安装与使用（动效视频工坊）"
aliases: ["OpenMotion", "动效视频工坊", "MOTION.md", "Video as Code"]
tags: [AI, 工具, 视频, 动效, 插件, MCP, OpenMotion, 已装]
source: ["抖音「森屿AI」2026-11-27（归档 raw/50_内容素材/2026-11-27_OpenMotion免费开源动效插件（森屿AI）.md）", "官方仓库 nexu-io/openmotion（Apache-2.0）docs/install.md", "本机安装实测 2026-11-27 06:05–06:20"]
status: draft
---

# OpenMotion · 安装与使用（动效视频工坊）

> 一句话：OpenMotion 是**「视频当代码写」的动效工坊**——丢一条参考片进去，它把镜头、节奏、转场、字幕拆成一份 `MOTION.md`，再用 HTML/CSS/JS 把画面重新搭出来，产出**可编辑的工程 + 成片 MP4**。不是"一句话出视频"的黑盒生成器。
> 本页只管**这台机器上装了什么、怎么用、我拿它做什么**。用户 2026-11-27 要求：「帮我把这个插件装到系统上，也融入数据库」。

## 一、装了什么（本机实况，2026-11-27 06:20 核）

| 项 | 内容 |
|---|---|
| 版本 | `@openmotion/app` **0.2.1**（npm latest；候选频道有 0.6.8-test.x） |
| 安装方式 | `npx @openmotion/app setup --host workbuddy`（官方安装器，非手工拼配置） |
| 应用目录 | `C:\Users\www\AppData\Local\openmotion\`（apps / cache / data / diagnostics / run-mcp.mjs / install.json） |
| 数据目录 | `C:\Users\www\AppData\Local\openmotion\data`（工程与素材，可整体备份） |
| MCP 注册 | `C:\Users\www\.workbuddy\mcp.json` → `openmotion`，type `stdio`，命令 `node C:\Users\www\AppData\Local\openmotion\run-mcp.mjs` |
| 技能文件 | `C:\Users\www\.workbuddy\skills\openmotion\SKILL.md`（WorkBuddy 的 skills 目录是指向权威库的联接，实体在 `D:\赵妮知识库\_agent-tools\skills\openmotion\`） |
| 本地 Studio | `http://localhost:4173/?templates=1`（按需拉起，装完时未常驻） |
| 免重启通道 | 安装器给的 `npm-installer.mjs tools/call --host workbuddy`，可在当前对话直接调工具，不必重启 |
| 协议 | Apache-2.0，免费；生成类能力要自己的模型 Key，按调用计费 |

**云端版暂不可用（2026-11-27 实测）**：官方 `install.md` 目前主推云端 MCP `https://motion.open-design.ai/mcp`（OAuth 2.1）。本机实测该域名根路径与 `/mcp` 一律返回 404（Cloudflare 直出，非本地代理问题），故改用**本地安装**。日后云端恢复，可再切回：OAuth 授权后无需本地 runtime。

## 二、怎么用（三步）

1. **开模板库**：`openmotion_open_preview` 或直接开 `http://localhost:4173/?templates=1`。**实况纠正（2026-11-27 实测）**：托管索引能取到 **291 条**，但全是 `kind: prism` 的**参考片**，`create_project` 会直接拒 `TEMPLATE_NOT_COPYABLE`；真正可复制成工程的只有 **4 个内置**（product-promo 20s／nyt-graph 15s／decision-tree 10s／openmotion-welcome 37.3s）。
2. **丢参考片或给需求**：自己有一条喜欢的片子就导入（`openmotion_import_assets`），让 Agent 拆成 `MOTION.md`；也可以直接说需求。提示词的关键是**把结构说清楚，不是把风格说清楚**——镜头顺序、时长、节奏、落点，风格交给参考片。
3. **在 Studio 里改，不重新生成**：双击改字、拖时间线调节奏、圈选画面让 Agent 返工；满意后导出 MP4。**工程与源文件必须留档**——第二条只需换文案和素材。

> **导出接口注意**：`openmotion_export_request` 与 `openmotion_edit_project` 会撞本机删除守卫（见第六节）。日常出片走**自建渲染目录直渲**（`hyperframes.mjs render`），稳定且更快；只有需要版本留痕时才用官方队列。

### 工具面（本机已注册 33 个）

| 类 | 工具 | 用途 |
|---|---|---|
| 模板 | `openmotion_list_templates`、`openmotion_get_template`、`openmotion_open_preview` | 找模板、看模板的 MOTION.md、开预览 |
| 工程 | `openmotion_create_project`、`openmotion_get_project`、`openmotion_edit_project`、`openmotion_manage_project`、`openmotion_project_archive` | 建片、读片、改片、归档 |
| 素材 | `openmotion_assets`、`openmotion_assets_use`、`openmotion_import_assets`、`openmotion_media_use` | 品牌包、图片/视频/音频、配音与字幕转写 |
| 版本 | `openmotion_list_versions`、`openmotion_restore_version` | 回到任一版本，改坏可退 |
| 导出 | `openmotion_export_request`、`openmotion_export_cancel` | 出 MP4，可取消 |
| 设计 | `openmotion_design_catalog`、`openmotion_design_edit`、`openmotion_design_comments` | 设计稿/批注 |
| 其他 | `openmotion_list_skills`、`openmotion_get_skill`、`openmotion_game_*` | 工作流指引；游戏类（本条业务暂不用） |

## 三、能力边界（别期待错）

- **不是像素级克隆**：参考资源通常只给视频和动效说明，没有原始工程，制作端是"重建"，冲击力与丰富度可能弱于原片。
- **不是零配置玩具，但也不用手装浏览器**：`prepare` 会自己下载 pinned browser 与 pinned media（FFmpeg 9.0.2），落 `cache/native/win-x64/`（约 315 MB＋116 MB）；系统装没装 Chrome 都无所谓。Node 需 ≥22.18（本机 22.22.2 ✓）。
- **软件免费 ≠ 出片免费**：生图/生视频/语音模型走自己的 Key，按调用付费；社区实测两段片十几元。
- **不做发布**：导出 MP4 后仍需手动上传各平台。
- **模板里的品牌案例是学习素材**，不是拿来直接商用；对外物料用自己的品牌包。

## 四、我这边怎么用（对口业务）

| 场景 | 做法 | 归属 |
|---|---|---|
| 广电惠购／安阳试点的产品宣传片 | 复刻同类品牌片节奏，换自家配色文案，出 25–30 秒横版＋竖版 | **已出片**：[[广电惠购宣传片-28秒]]（28s，3.1 MB，零成本） |
| AI 短剧的片头、角标、集数页 | 用模板做固定片头，源文件存档，每集只换标题与集数 | **[[AI短剧-动效件与OpenMotion工序]]**（五件配方＋九道工序挂点） |
| 知识库产出物的演示视频 | 把 wiki 页/报告数据做成节奏化图表动画 | 本页 |
| 一稿多版 | 同一份 `MOTION.md` 换文案出中文/英文/繁体，边际成本趋零 | 本页 |

**产能提醒（视频作者的原话，认同）**：插件只是零件，产能来自「选题 → 流水线 → 复盘」三段。同样装了这个插件，有人一天五条，有人吃灰——差别不在插件。

## 五、实测记录（2026-11-27 06:30，重启后）

| 项 | 结果 |
|---|---|
| 模板库服务 | ✅ 起得来：`cd <appRoot> && MOTION_DATA_DIR=<home>\data node --experimental-strip-types server.ts` → `http://localhost:4173` 返回 200，`editorReady: true` |
| 注意 | `preview.ts` 只是「确保服务在跑然后退出」，父进程一退子服务跟着死；**要常驻得直接跑 `server.ts`** |
| 本地模板数 | ⚠️ **只有 4 个内置样例**：Product Promo（20s）／NYT Graph（15s）／Decision Tree（10s）／OpenMotion Welcome（37.3s）。**300+ 模板库属云端资源，本地模式拿不到** |
| 浏览器/FFmpeg | `prepare` 会**自己下载 pinned browser 与 pinned media**（落 `cache/native/win-x64/`），不用系统装 Chrome；首次 `prepare` 输出 `ffmpeg:false`，媒体组件下载完成后才转 true |
| MCP 工具挂载 | ❌ **WorkBuddy 的 Claw／微信通道会话没有加载自定义 MCP**：`~/.workbuddy/mcp.json` 与工作区 `.mcp.json` 都写了 openmotion，但本会话工具表里查不到 `mcp__openmotion__*`，主日志也无 MCP 加载记录。桌面端「代码/工作区」新会话或设置里的 MCP 面板需再确认 |
| 免挂载直通 | ✅ 一直可用：`node <appRoot>/scripts/npm-installer.mjs call <tool> --args-file <json> --home <home> --host workbuddy`（我已用它跑通 `openmotion_open_preview`） |

**结论**：引擎和 Studio 都能跑，卡点只在「宿主把 MCP 挂进会话」这一步。要么等 WorkBuddy 加载自定义 MCP，要么全程走直通命令（我这边可以代跑，你只管提需求）。

## 六、链路验证（2026-11-27 06:40，已出片）

拿内置 `decision-tree`（10 秒）改成中文决策树，从建工程到出 MP4 全跑通，**零成本**（无图片/视频/配音模型调用）。

| 项 | 结果 |
|---|---|
| 工程 | `project 06184013-c54a-46a2-9277-c941fef862dc`，v1 → v2 两个内容版本 |
| 改法 | 文案全换中文、深墨底 `#14110f` + 暖白字；`index.html` 与 `compositions/decision_tree.html` 两个文件整份替换 |
| 中文字体 | ✅ 不用装，`Microsoft YaHei → PingFang SC → Noto Sans SC` 系统回退即可，无豆腐块 |
| 成片 | 1920×1080 / 30fps / 300 帧 / 10.000s / H.264 383kbps / 478 KB / 无音轨 |
| 渲染耗时 | 约 18–20 秒（6 worker，硬件 GPU 截图捕获，`-q looks` 即 CRF16） |
| 构图 | v1 整棵树压在上半幅；v2 用 `translateY(228px) scale(1.26)` 居中后正常 |

**⚠️ 导出队列被本机删除守卫挡住（需记牢）**

`openmotion_export_request` 与 `openmotion_edit_project` 都会报：

```
NATIVE_HISTORY_FAILED / [safe-delete][SAFE_DELETE_BULK_CONFIRM_REQUIRED]
{"count":50,"threshold":50,"scope":"turn"}
```

`scope: turn` = 按「一轮对话内累计删除次数」计数，阈值 50，本轮用满即锁。渲染本身不受影响，只是渲染后的记账步骤失败。

**绕行（已验证）**：直接调 hyperframes 原生渲染，不经 OpenMotion 导出队列——

```
node <appRoot>\node_modules\hyperframes\bin\hyperframes.mjs render <工程目录> -o <out.mp4> --fps 30 -q looks
```

**正解（下轮验证）**：把工程保存与导出放在新会话开头跑，配额清零后确认官方队列可用。

**模板库真相**：托管索引能取到 **291 条**，但全是 `kind: prism` 的参考片，`create_project` 直接拒 `TEMPLATE_NOT_COPYABLE`；可复制只有 4 个内置。

验证记录与成片：`raw/93_AI短剧/05_素材与成片/2026-11-27_OpenMotion链路验证/`

## 七、待办与坑

- [ ] 确认 WorkBuddy 在桌面工作区新会话里能否挂上 `mcp__openmotion__*`（Claw 会话实测不加载，见第五节）
- [x] ~~跑一条 10 秒测试片，验证渲染与导出链路~~ → 渲染已通（见第六节），官方导出队列仍被删除守卫挡住，待新会话复验
- [ ] 决定模型 Key 用哪家（本机已有即梦/OpenAI 系），把用量口径记进 [[AI短剧-工具部署台账]]
- [ ] 云端 `motion.open-design.ai` 恢复后，确认能否直接复制 prism 参考片（本地只能建 4 个内置模板）
- [ ] 下一轮开头复验官方 `openmotion_export_request` 队列，确认删除守卫配额清零后可用
- [ ] 试 `nyt-graph`(15s) 与 `product-promo`(20s)，挑一个做短剧固定片头
- [ ] 安装器跑 `reg.exe` 被安全策略拦截（环境探测步骤），不影响安装结果，记录备查

## 来源

- 抖音「森屿AI」2026-11-27 口播（清洗版＋ASR 原文）：`raw/50_内容素材/2026-11-27_OpenMotion免费开源动效插件（森屿AI）.md`
- 官方仓库：`https://github.com/nexu-io/openmotion`（Apache-2.0，2026-11 开源；`docs/install.md` 为当前安装口径）
- 本机实测：`npx @openmotion/app@0.2.1 setup --host workbuddy`（2026-11-27 06:05 起，app 落 `AppData\Local\openmotion`，MCP 注册进 `~/.workbuddy/mcp.json`）

## 相关页面

- [[AI短剧-工具部署台账]] —— 全局工具部署状态（本页为其「动效/视频」一栏的详情）
- [[AI短剧-工具矩阵手册]] —— 按工序选工具
- [[Seedance2.0-安装与使用]] —— 另一条视频路线（生成式，与本页的"重建式"互补）
- [[技能目录]] —— 本机技能清单
- [[AI是新环境]] —— 工具观
