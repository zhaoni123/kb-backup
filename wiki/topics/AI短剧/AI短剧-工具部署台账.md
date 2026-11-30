---
title: "AI短剧-工具部署台账"
tags: [AI, 短剧, 工具, 部署, 台账]
source: ["《AI 漫剧制作全流程》第2–8章 书页截图（第3章表3-1/3-2、第4章表4-4）", "本机实测 2026-11-25 21:5x（doctor.py 体检输出）", "raw/93_AI短剧/_00_生产流水线/"]
status: stable
---

# AI 短剧 · 工具部署台账

> **一句话结论**：课程涉及的 30 件工具已全部归位——**11 件本机可直接跑、2 件缺密钥、1 件网络不通、1 件未装、13 件只能网页账号、3 件判定不装**。
>
> **⚠️ 2026-11-30 复核更新**：上句是 2026-11-25 的快照。本机全量补装后体检为 **READY=8／KEY=6／ACCT=13／N/A=3、MISS=1（仅 infsh）**（剪映已识别、OpenClaw 已装）；逐项明细见 [[2026-11-30_本机工具全量部署台账]]。
> **Seedance 2.0 装不了本地，但已找到可编程的路**：即梦账号已登录（基础会员·积分 825），且平台自带**官方 CLI**（`dreamina`，2026-11-25 由首页用户菜单「即梦插件与 CLI」发现，待实测）；要批量再上火山方舟 ARK。
> 统一入口是技能 **`aidj-toolchain`**，一句话体检：`python {baseDir}/scripts/doctor.py`。
> **三个即梦 CLI 已全部落地**（2026-11-25 22:30）：`dreamina` 1.4.22／`dreamina-canvas` 1.4.2／**`jimeng-novel` 1.0.11（短剧主力，自带 84 文件技能包）**。操作权威页见 **[[即梦CLI三件套-部署与用法]]**，本节只留事实与坑。

## 〇、先把「部署」这个词说清

课程里的工具分三种形态，只有第一种能真正"装"：

| 形态 | 例子 | 能做的部署动作 | 能自动化吗 |
|---|---|---|---|
| **本机程序／CLI／技能** | ffmpeg、剪映、OpenClaw、DeepSeek API、edge-tts | 装、配 key、写脚本、做技能 | ✅ 能 |
| **云端网页平台** | 即梦、Seedream、可灵、Veo、海螺、Vidu、Fish Audio、豆包 | 注册、实名、记入口、备提示词 | ❌ 只能人工点（**唯一例外：即梦有官方 CLI，见第二节路 D**） |
| **API 服务** | 火山方舟 ARK、inference.sh、Gemini、ElevenLabs | 开通、拿 key、接脚本 | ✅ 能（要付费） |

所以本页说的"全局部署"，做的是三件事：
1. **本机能装的装到位**（含一个真正可调用的技能 `aidj-toolchain`）；
2. **云端账号类登记清楚**：入口、免费额度、能干什么、不能干什么，写死在一页上；
3. **一键体检**：任何时候跑 `doctor.py`，30 秒知道今天哪件能用——不靠记忆。

技能本体在权威库 `D:/赵妮知识库/raw/70_工具技能/aidj-toolchain/`，四个运行时目录（`.workbuddy`／`.agents`／`.trae`／`.claude`）通过目录联接共用，改一处全体生效。

## 一、状态总表（2026-11-25 实测）

图例：✅ 可跑 ｜ 🔑 缺密钥 ｜ 🌐 网络不通 ｜ ❌ 未装 ｜ 👤 需网页账号 ｜ — 不部署

| # | 工具 | 层 | 书出处 | 状态 | 调用方式／入口 | 费用 |
|---|---|---|---|---|---|---|
| 1 | **DeepSeek** | 剧本 | 表3-1／表4-4 | ✅ | `llm.py --provider deepseek` | 按 token，极便宜 |
| 2 | **通义千问** | 剧本 | 表3-1／表4-4 | ✅ | `llm.py --provider qwen` | 按 token |
| 3 | **Kimi** | 剧本 | 本库补位 | ✅ | `llm.py --provider kimi` | 按 token |
| 4 | OpenAI／ChatGPT | 剧本 | 表3-1／表4-4 | 🌐 | key 在，api.openai.com 本机不可达 | 按 token |
| 5 | 豆包 | 剧本 | 表3-1／表4-4 | 👤 | doubao.com → AI 创作 | 免费额度 |
| 6 | 文心一言 | 剧本 | 表3-1 | 👤 | yiyan.baidu.com | 免费额度 |
| 7 | 讯飞星火 | 剧本 | 表3-1 | 👤 | xinghuo.xfyun.cn | 免费额度 |
| 8 | **即梦 AI** | 资产 | 表3-1 | 👤 **已登录·已绑剪映** | jimeng.jianying.com｜账号「雨不停1」·**剪映号 7108074884**·**基础会员**·**积分 825**（2026-11-25 截图；账号页 [[即梦账号-雨不停1]]） | 会员制＋积分 |
| 9 | Seedream | 资产 | 表3-1 | 👤 内嵌 | 即梦左侧栏 Seedream **5.5**（New）／火山方舟 | 按量 |
| 10 | Nano Banana | 资产 | 表3-1 | 🔑 | 技能已装、uv 在，缺 `GEMINI_API_KEY` | 有免费额度 |
| 11 | Midjourney | 资产 | 表3-1 | 👤 | midjourney.com | 订阅制 |
| 12 | ComfyUI | 资产 | 表3-1 | — | 不装（工作室级） | — |
| 13 | 剪映分镜模板 | 分镜 | 表3-1 | ✅ | 随剪映客户端 | 免费 |
| 14 | 创客贴／Canva | 分镜 | 表3-1 | 👤 | chuangkit.com／canva.cn | 免费＋订阅 |
| 15 | **Seedance 2.0** | 视频 | 表3-1／3-2 | 👤 **可 CLI** | 即梦 → 视频生成 → 切 2.0；或 `dreamina text2video`（待装） | 积分制 |
| 16 | 可灵 AI | 视频 | 表3-1 | 👤 | klingai.com | 积分制 |
| 17 | Veo | 视频 | 表3-1 | 👤 | Gemini／infsh | 贵（1.2–1.8×Seedance） |
| 18 | 海螺 AI | 视频 | 表3-1 | 👤 | hailuoai.com | 积分制 |
| 19 | Vidu | 视频 | 表3-1 | 👤 | vidu.cn | 积分制 |
| 20 | inference.sh | 视频 | 本库补位 | ❌ | `curl -fsSL https://cli.inference.sh \| sh` | 按次付费 |
| 21 | Fish Audio | 音频 | 表3-1 | 👤 | fish.audio | 按量 |
| 22 | ElevenLabs | 音频 | 表3-1 | 🔑 | `sag` 技能，缺 `ELEVENLABS_API_KEY` | 按字符 |
| 23 | IndexTTS2 | 音频 | 表3-1 | — | 需自建环境约 5GB | 免费 |
| 24 | **edge-tts** | 音频 | 本库补位 | ✅ | `tts.py` | **免费** |
| 25 | **Whisper** | 音频 | 本库补位 | ✅ | `whisper`（Python 3.8 环境） | 免费本地 |
| 26 | **剪映专业版 11.7** | 剪辑 | 表3-1 | ✅ | `D:\JianyingPro\JianyingPro.exe` | 免费（部分功能会员） |
| 27 | **ffmpeg** | 剪辑 | 本库补位 | ✅ | `edit.py` | 免费 |
| 28 | Premiere Pro | 剪辑 | 表3-1 | — | 不装（重工程） | — |
| 29 | **OpenClaw 2026.5.7** | 编排 | 第2章 | ✅ | `openclaw` | 视套餐 |
| 30 | **多平台批量发布** | 发布 | 第8章 | ✅ | skill「多平台批量发布系统」 | 免费 |

**汇总：✅11｜🔑2｜🌐1｜❌1｜👤13｜—3。**

## 二、Seedance 2.0 单独说（问得最多的一个）

**问题：部署了没有？答：没有，而且它本来就没有"部署"这回事。**

三个事实：
1. **它是纯云端模型**。没有客户端、没有本地权重、不吃显卡——所谓"安装"只有「登录网页」这一步。
2. **它没有对个人开放的免费 API**。要程序化调用只能走**火山方舟**（企业级、要开通、按量计费），本机现在没有 ARK key。
3. **网页版能白嫖**：抖音账号登录即梦 → 视频生成 → 模型切 Seedance 2.0 → 新号每日约 66 积分≈11 秒视频。
4. **但它有官方 CLI**（2026-11-25 新发现，见 2A）——不是第三方野路子，是即梦自家发的命令行，带 OAuth 登录、画布、积分审批。

### 2A、官方 CLI：从"人工点"变成"能排队"的那条缝

**发现路径**：用户 2026-11-25 22:07 发来即梦首页截图，右侧用户菜单第四行就是 **「即梦插件与 CLI」**（原件 `raw/50_内容素材/2026-11-25_即梦AI首页_会员与CLI入口_提取.md`）。此前本页写「只能人工点」，是按"平台没有对外接口"推的——**这个判断已被截图推翻**。

**外部资料交叉印证**（口径标 `[外部资料]`，本库未实测）：
- 安装：Windows `irm https://jimeng.jianying.com/canvas-cli/install.ps1 | iex`，或 `curl -fsSL https://jimeng.jianying.com/cli | bash`
- 验证：`dreamina-canvas --format json version` ／ `dreamina --help`
- 登录：`dreamina login` 拉起本地浏览器授权；`dreamina user_credit` 查积分
- 出图：`dreamina text2image --prompt "$(cat p.txt)" --ratio 16:9`
- 出片：`dreamina text2video` ／ `multimodal2video`，提交返回 `submit_id`，需轮询进度
- 画布模式：`dreamina-canvas`（另一套，被第三方插件用来在画布上建节点）
- **并发限制：即梦最多 3 个任务同时排队/生成**——这条决定 32 镜批量的排队脚本必须限流
- 出片打「AI生成」水印，CLI 侧去不掉

| 用途 | 模型·参数（2026-11 报价，`[外部资料]`） | 积分 |
|---|---|---|
| 资产图 | seedream 4.5 · 2K | 约 3/张 |
| 单集 15 秒 | seedance_2.0_mini · 720p | 约 90 |
| 单集 15 秒 | seedance_2.0_fast_vip · 720p | 约 90 |
| 单集 15 秒 | seedance_2.5_draft · 480p | 约 135 |
| 单集 15 秒 | seedance_2.5 · 720p | 约 300 |
| **营销模型 5 秒** | 即梦营销工作室 · 16:9 · 720P（**平台内实测直读**，2026-11-25 22:15 截图生成按钮：`+300 5秒`） | **300/5 秒＝60 分/秒** |
| **✅ CLI 实测真值（2026-11-26）** | `dreamina text2video --model_version=seedance2.0 --duration=5 --ratio=9:16 --video_resolution=720p`（提交回显 `credit_count`＋扣分前后快照 772→732 双证） | **40/5 秒＝8 分/秒**（比上表 mini 档约数 90/15 秒＝6 分/秒略高；营销工作室 300/5 秒是它 **7.5 倍**） |

**对本库的算法意义**：现有 825 积分，按 720p mini 档约 90 积分/15 秒 → **短剧通用视频线约 135 秒可用**；但**营销工作室线 825 分只够 2 条 5 秒**（键上明写 300/5 秒，贵近 10 倍）。两条线**不许混算预算**，做短剧不要进营销工作室。

**营销线还有个口径未定**：同屏既有 `+300 5秒` 又有参数条 `15s`，到底是「每 5 秒 300」还是「500… 最低档参考价」，本库不猜，标 `[待实测]`，装完 CLI 用扣分前后快照一次定死。原件 `raw/50_内容素材/2026-11-25_即梦营销工作室_报价300分5秒_提取.md`。

### 2B、已实测：官方 CLI 装上了（2026-11-25 22:17）

用户点开首页「即梦插件与 CLI」后发来第三张截图（原件 `raw/50_内容素材/2026-11-25_即梦CLI页面_全能画布与短剧创作双CLI_提取.md`），页面把 CLI 分成两条产品线：

| 线 | 定位 | 六条能力里的关键项 |
|---|---|---|
| **全能画布 CLI** | 做素材 | 图/视频/音频生成·**样片模式**·画布感知编排·工作流批量·时间轴粗剪·3D 导演台 |
| **短剧创作 CLI** | 做整集 | **Agent 驱动多集批量生产**·剧本到成片全链路·**上下文承接与本地资产复用**·Seedance 全系列（含样片模式）·**DreamScript**（短剧自研剧本件）·**Anycook**（短剧自研角色一致性） |

两条都标「已支持团队版」，页面各有一个「复制命令给 Agent」按钮。

**实测安装结果**：

| 项 | 值 |
|---|---|
| 版本 | **`dreamina` 1.4.22**（build 2026-10-28） |
| 二进制 | `C:/Users/www/bin/dreamina.exe`（已加入用户 PATH） |
| 官方技能文档 | `~/.dreamina_cli/dreamina/SKILL.md`（11,442 字节，自带 MD5 `2e5684…df85`） |
| 安装脚本 | `https://jimeng.jianying.com/cli`（HTTP 200，8.8 KB，审过：只下二进制＋SKILL.md＋写 PATH，无 sudo 无遥测） |

**命令面**（`dreamina -h` 实测）：
`login`／`relogin`／`logout`／`session`／`user_credit`／`text2image`／`image2image`／`image_upscale`／`text2video`／`image2video`／`frames2video`／`multiframe2video`／`multimodal2video`／`query_result`／`list_task`／`version`

**`text2video` 参数边界**（试镜直接照这个写）：
- 模型：**用后端合法全名**（2026-11-26 实测，`2.0fast_vip` 这类简写会被拒 `ret=10001 invalid param:version`）：`seedance2.0`／`seedance2.0fast`（默认）／`seedance2.0mini`／`seedance2.0_vip`／`seedance2.0fast_vip`／`seedance2.5`／`seedance2.5_flash`，另兼容别名 `3.0fast`／`3.0fast`／`seedance1.0fast`。**注意旧表里的 `2.0fast`／`2.0_vip` 等简写是错的，以本行为准**。
- 比例：`1:1 3:4 16:9 4:3 9:16 21:9`——**9:16 竖屏可用**
- 时长：2.5 可 4–30 秒；其余 4–15 秒（默认 5）
- 分辨率：**2.0 全系只有 720p**；`2.0_vip` 有 720p/1080p/4k；`2.5` 有 480p/720p/1080p 且 **仅 VIP**
- `--video_resolution` 必填；省略 `--ratio` 走 16:9
- 2.5 配 `image2video`／`frames2video` 时**必须省略 `--ratio`**（跟首帧走，显式给会报错）

**三条坑（写死，别重踩）**：
1. **并发上限**：返回 `ExceedConcurrencyLimit`（ret `1310`）＝被并发挡住，不等于任务在排队。此时先 `list_task` 看在手任务，**不要循环重投**（fail 不扣费，已实测确认）。**✅ 2026-11-26 实测**：基础会员在有一条 `querying` 任务在手时，第二条 `seedance2.0` 直接被 1310 挡下——**实际并发可能是 1**（"上限 3"未经基础会员验证）。破解法：**改用 VIP 变体 `seedance2.0fast_vip` 提交成功**，而且①**更便宜**（5 秒 720p 扣 **30 分**，普通 `seedance2.0` 是 40 分）②**排队短得多**（预估 115 秒 vs 普通档约 10 小时）。→ 基础会员遇到排队长/并发挡，**优先试 `seedance2.0fast_vip`**，但注意 fast 变体画质可能略降，正式片要试镜判断。CLI **无 cancel 命令**，排队中的任务撤不掉。
2. **首用合规确认**：部分模型首次要**先在即梦 Web 端用该模型跑过一次**，否则提交后返回 `AigcComplianceConfirmationRequired`。→ **试镜前必须先在网页端手动出一条 seedance2.0 的片子**，否则 CLI 全被这一条挡死。**✅ 2026-11-26 已实测验证**：网页端跑过后，CLI 提交 `seedance2.0` 5 秒单正常返回 `submit_id`、未报合规确认 → **闸门确已弹开，第 0 步严格验收通过**（详见 `raw/70_工具技能/Seedance2.0/CLI解锁实测_5秒测试单_2026-11-26.md`）。
   - **登录坑**：CLI OAuth 与网页端独立；必须 `dreamina login` 标准流程（前台持续轮询）拿 token，**别用 `--headless`**（码状态错位会报「授权链接无效」），简化 `cli-auth` 入口页也无效，必须用 CLI 打印的完整 `verification_uri`。全程清代理。
3. **提交 ≠ 成功**：`submit_id` ＋ `gen_status=querying` 只代表受理；只有 `gen_status=success` 才算成。查结果统一 `query_result --submit_id=<id> --download_dir=<dir>`，**不要下 `image_url`/`video_url` 那些预览链**。

**安装时的一个假警报**：脚本报「SKILL.md MD5 校验不通过，期望 2e5684… 实际 \2e5684…」——是 Windows 下 `md5sum` 输出带 `*` 前缀导致的比对失败，**文件本身完全一致**，不用管。

**`** 尚未证实的一条**：页面上的「短剧创作 CLI」（DreamScript／Anycook）在 `dreamina -h` 的命令面里**没有对应子命令**，推测走另一套入口（`dreamina-canvas` 或团队版单独发包），`[待核实]`。当前 `dreamina` 能干的是「单条图/视频生成＋会话＋任务管理」，**不是**「一句话出整集」。

### 2C、画布 CLI 也装上了，而且它自带一套「导演」文档（2026-11-25 22:23）

用户把页面上「复制命令给 Agent」的原命令贴了过来（`canvas-cli/install.sh|ps1|bat`）。这条是**另一个 CLI**，不是前面那个 `dreamina`：

| | `dreamina` | `dreamina-canvas` |
|---|---|---|
| 版本 | 1.4.22 | **1.4.2**（build 2026-11-24，public ／ cn ／ prod） |
| 定位 | 单条图/视频生成＋会话＋任务管理 | **画布创作**：建画布、节点、后编辑、超清、配音、音乐、全套编排 |
| 装到 | `~/bin/dreamina.exe` | `~/bin/dreamina-canvas.exe` |
| 技能包 | 单文件 SKILL.md（11 KB） | **`~/.agents/skills/dreamina-canvas-cli/`，28 个文件／420 KB** |

**技能包里真正值钱的东西**（不是说明书，是一套可调用的创作方法论）：

| 文档 | 大小 | 内容 |
|---|---|---|
| `SKILL.md` | 36 KB | 主入口：启动三查、参数优先级、简单生图短路径、画布定位 |
| `director.md` | 22 KB | **导演**：分镜、运镜、时序 |
| `identity-and-references.md` | 27 KB | **角色一致性**：身份与参考素材——正对书上「一致性」这个最大成本项 |
| `credits-and-hitl.md` | 5.9 KB | **积分与人工批准**（见下） |
| `recovery-and-idempotency.md` | 9 KB | 断点恢复与幂等，不重复扣费 |
| `director/jimeng-director-aesthetic/` | 8 份 | 美学／角色动作／碰撞与表演／镜头配方 `shot-recipes`／故事与摄影／时序诊断／验证回归 |
| `creative-skills/film-and-short-videos/cinematic-long-take/` | — | **电影感长镜头**子技能（另有电商爆款短视频、未来感电子广告两条） |

**常用命令**（`--format json` 全局可用）：
`briefing`（渠道规则/默认模型）｜`auth login --no-browser`／`auth wait --device-code`／`auth account`｜`canvas create 名称 --use`／`canvas current`｜`node create image|video|audio --run`｜`node quote`→`node confirm --credit-ceiling`→`node run`｜`node upscale image`｜`operation status|wait`

**会员默认模型**（非会员是 Seedream 5.0 Lite ／ Seedance 1.0 Fast）：图片 **Seedream 5.5 · 2K**，视频 **Seedance 2.5 · 720P**。

**积分批准机制（这条最重要）**：`node quote` 只报价不花钱；不带 `--credit-ceiling` 且非交互时，命令**停在报价之后、退出码 10、一分不扣**，并回 `minimumCreditCeiling`。→ 意味着我可以先"报一次价"给你看，你点头再花，**不会闷着扣积分**。`--yes` 不带金额上限，仅在明确授权范围时用。

**安装坑（照抄会挂）**：官方 `install.ps1` 在本机 PowerShell 工具里跑会报 `Remove-Item: missing path operand`（内部清理段拿到空路径），换 `install.bat` 或 `irm|iex` 也未必稳。**实测可行的是手动两步**：
1. 下二进制 `https://jimeng.jianying.com/canvas-cli/install/1_0_0_72/dreamina-canvas_windows_amd64.exe`（37 MB）→ 放 `~/bin/`；
2. 下 `.../skill.tar.gz`（155 KB）→ `tar -xzf` → 拷 `dreamina-canvas-cli/` 到 `~/.agents/skills/`。
两个产物 `curl --noproxy '*'` 都是 HTTP 200。校验：`dreamina-canvas --format json version` 应回 `ok:true`。

**两个 CLI 都要各自登录**，不是一个 token 通用：`dreamina` 与 `dreamina-canvas` 各有一份 OAuth 状态，**同样必须清代理**（否则 `502 Bad Gateway`）。

**三条路的代价对比：**

| 路 | 要做什么 | 能用上 2.0 吗 | 能自动化吗 | 适合 |
|---|---|---|---|---|
| A 即梦网页 | 抖音登录＋实名，贴提示词人工跑 | ✅ 是 | ❌ | **今天就要看结果＝走这条** |
| **D 即梦官方 CLI** | `dreamina login` 扫码 → `text2video` 提交轮询 | ✅ 是（走同一账号积分） | ✅ 能，但**并发上限 3** | **推荐：试镜就可以用，不用手点** |
| B 火山方舟 ARK | 开通视频生成→建 key→`export ARK_API_KEY` | ✅ 是 | ✅ 能（并发更高） | 整集量产 |
| C inference.sh | 装 CLI＋登录＋充值 | ❌ 只有 1.5 Pro | ✅ 能 | 补拍单镜，不整集 |

**为什么路 D 优先于 A**：同一个账号、同一份积分、同一批模型，但省掉"复制粘贴 32 次"和"盯着进度条"；结果还能自动落到 `videos/`，直接进 `edit.py` 拼接。**A 是 D 装不上时的退路，不是首选。**

**为什么路 A 值得先走**：试镜只需要 4 镜、13–21 抽、一两个小时，拿到的是「风格 gate 有没有结论」。
这一个结论决定后面 32 镜要不要批量下——**先花两小时，省的是几十小时返工**。
而且 A 是唯一能用上 2.0 的路，B 和 C 拿到的都不是书上那台"质量引擎"。

### 2D、账号同源：即梦已绑剪映号（2026-11-25 22:31）

即梦网页弹「是否绑定该剪映账号」，候选只有一个：**雨不停1 · 剪映号 `7108074884`**。这说明两边本来就是同一身份，绑完的好处是后期链路不用换号：即梦产物直接进剪映，项目预设（9:16／30fps／44100Hz）、字幕样式、调色模板每集复用——正对第 8 章「去 AI 化」和资产标准化三条原则。账号明细见 [[即梦账号-雨不停1]]。

**顺手核到一个价**：同一屏底部参数条写着 `图片生成 · Seedream 5.5 · 智能比例 1.5K · 4张 · 自动背景 · 0积分畅用 · 4/张`。即 **1.5K 图 4 积分/张**，且有 `0积分畅用` 活动位。与营销工作室 `+300／5秒`（约 60 分/秒）差两个数量级——**出图便宜、出视频贵**，所以流水线顺序必须是「先出图定风格，再图生视频」，反过来就是烧钱。

## 三、已经通的四层，怎么串起来跑

```bash
# 剧本（DeepSeek/千问 任选）
python {baseDir}/scripts/llm.py -f 提示词/反推v2.md --provider deepseek -o 剧本v1.md

# 配音（批量＋核时长，差值 >1 秒会告警）
python {baseDir}/scripts/tts.py --lines 台词.txt --out-dir 05_素材与成片/audio

# 剪辑（拼接→烧字幕→按平台参数导出）
python {baseDir}/scripts/edit.py concat --list shots.txt --out cut.mp4
python {baseDir}/scripts/edit.py burn --video cut.mp4 --srt cut.srt --out cut_sub.mp4
python {baseDir}/scripts/edit.py export --video cut_sub.mp4 --out EP01.mp4

# 视频（闸门，会告诉你缺什么）
python {baseDir}/scripts/video.py
```

**中间空出来的只有一段**：G3 出图、G5 试镜、G6 批量生成。这三步在网页端，
提示词都在 `03_分镜与画面/` 与 `_00_生产流水线/01_EP01_跑批作业单.md` 里，复制粘贴即可。

## 四、缺口与补法

| 缺件 | 补法 | 一句话判断 |
|---|---|---|
| **即梦官方 CLI** | 首页用户菜单「即梦插件与 CLI」→ 按引导装 → `dreamina login` 扫码 | **第一步就做这个**，装完 G5/G6 不再手点 |
| 即梦积分 | 会员中心／购买积分 | 825 分只够约 135 秒 720p，试镜 4 镜不够，先算再跑 |
| ARK key | 控制台开通 | 要做整集量产再上，先别花 |
| `GEMINI_API_KEY` | AI Studio 取 | 想做「特征码锁一致性」再上 |
| `ELEVENLABS_API_KEY` | elevenlabs.io | 要出海才需要 |
| infsh | 装 CLI＋充值 | 只补拍用，替换不了 2.0 |
| OpenAI 网络 | 换出口 | 有 DeepSeek／千问，不缺它 |
| Fish Audio | 网页人工 | 那 5–8 句关键台词，值得手工 |
| IndexTTS2／ComfyUI／Premiere | 不装 | 个人单机，维护成本高于收益 |

密钥只走环境变量，**不落盘、不进 git、不进知识库**。

## 五、口径（与本库其他页一致，不许各写一套）

1. **帧率 30fps**，24fps 素材先转再进剪映（`edit.py` 已内置）。
2. **镜数约 30 镜／4 分钟**（S 3–5／A 约10／B 约15）；工具宣传的「8–12 镜/集」不混算。
3. **抽卡上限 S 8–12／A 4–6／B 1–3**，连续 3 次先归因再抽。
4. **AI 生成标识必勾**，导出时不许省。
5. 配音**80/20 分工**：edge-tts 管 80% 常规对话，Fish Audio 管 5–8 句关键情绪。
6. 导出参数 **1080×1920／30fps／2500–3000 kbps／AAC 44.1k 192k／-14 LUFS**。

## 六、2026-11-27 新增：OpenMotion（动效视频工坊）

视频作者推荐、经本机实测装成的一件**新形态工具**——不是生成模型，也不是网页平台，而是 **MCP 插件**（Agent 通过工具调用驱动本地/云端 Studio）。

| 项 | 内容 |
|---|---|
| 工具 | **OpenMotion**（`@openmotion/app` 0.2.1，Apache-2.0） |
| 层 | 视频（动效/工程化）——补的是「片头、角标、产品演示、图表动画」这一类，不是短剧正片 |
| 状态 | ✅ **已装**：MCP 注册 `~/.workbuddy/mcp.json`（stdio，`run-mcp.mjs`），app 落 `AppData\Local\openmotion`，技能 `raw/70_工具技能/openmotion` |
| 调用方式 | WorkBuddy 重启后 `mcp__openmotion__*`；或安装器直通 `npm-installer.mjs tools/call --host workbuddy` |
| 费用 | 软件免费；生成类能力按自己 Key 的调用计费 |
| 出片实测 | ✅ **2026-11-27 06:40 跑通**：内置决策树 10 秒 → 1920×1080/30fps/478 KB，渲染 18–20 秒，**零成本**。归档 `raw/93_AI短剧/05_素材与成片/2026-11-27_OpenMotion链路验证/` |
| 待解 | 官方 `openmotion_export_request` 队列被本机删除守卫（50 次/轮）挡住，改用 `hyperframes.mjs render` 直渲；下轮新会话复验 |
| 详情 | **[[OpenMotion-安装与使用]]**（含 33 个工具清单、三步用法、坑） |

在短剧里怎么用：见 **[[AI短剧-动效件与OpenMotion工序]]**（片头／集数卡／角标／名条／片尾五件，挂 G4·G8·G10 三道门）。

一句话定位：**Seedance 是「生成像素」，OpenMotion 是「用代码重建画面」**——前者出片快、不可改；后者出片慢一点，但工程可 diff、可批量换文案，适合做系列化物料。

## 七、2026-11-30 本机全量复核（部署后实测）

> 背景：知识库换到赵妮本机（`C:/Users/妮`）后，旧台账里的 `C:/Users/www` 路径与"已装"状态多数不成立。2026-11-30 按知识库点名清单做了一次全量补装，`doctor.py` 复跑结果如下。

| 项 | 2026-11-25 快照 | 2026-11-30 实测 | 说明 |
|---|---|---|---|
| ✅ READY | 11 | **8**（doctor 口径） | 口径差异：旧表把"技能在"算可跑，doctor 只认命令真能执行 |
| 🔑 KEY | 2 | **6** | DeepSeek／千问／Kimi／OpenAI／Gemini／ElevenLabs 六个 Key 未配 |
| 👤 ACCT | 13 | 13 | 云端网页类，装不了 |
| ❌ MISS | 1 | **1**（仅 infsh） | 剪映已补上；infsh 装上后被 Defender 清除 |
| — N/A | 3 | 3 | ComfyUI／IndexTTS2／Premiere，仍不装 |

**本次补装的关键件**：

- **剪映专业版 11.6.0.14552**：实际装在 `C:\Users\妮\AppData\Local\JianyingPro\Apps\11.6.0.14552`，不是旧台账写的 `D:\JianyingPro`。已建 `D:\JianyingPro` 目录联接做兼容，doctor 现已识别为 READY。
- **OpenClaw 2026.11.12**：`npm i -g openclaw` 装好，`openclaw --version` 通过；旧台账版本号 2026.5.7 已过时。
- **inference.sh CLI（infsh）**：Git Bash 安装成功（`C:\Users\妮\.local\bin`），但二进制随后被 Microsoft Defender 判为威胁并清除，**最终未装成**，仍计为缺件。要用需先加白名单（管理员）。
- **即梦三件套**：`dreamina` 1.4.22、`dreamina-canvas` 1.4.2、`jimeng-novel` 1.0.12（比操作页记录的 1.0.11 新），均未登录。
- **edge-tts 7.4.1／Whisper 20250625／ffmpeg 8.1**：命令层验证通过（Whisper 需 `PYTHONIOENCODING=utf-8`，否则 `--help` 因 GBK 编码报错，非功能故障）。

**仍未解决（需人或需钱）**：6 个 API Key；即梦三个 CLI 各自扫码登录；火山方舟 ARK 开通；infsh 需 Defender 白名单（或放弃）。密钥只走环境变量，不落盘、不进 git。

明细与安装包登记见 [[2026-11-30_本机工具全量部署台账]]、[[安装包台账]]。

## 相关页面

- [[AI短剧-工具矩阵手册]]（第3章·表 3-1／3-2 原书内容）
- [[AI短剧-生产流水线SOP]]（九道工序九道门，本页是它的工具侧）
- [[AI短剧-开工包]]（作业入口）｜ [[AI短剧-总览]]｜ [[AI短剧制作方法论-六步流程]]
- [[AI短剧-动态生成手册]]（第7章，Seedance 用法与失败修复）｜ [[AI短剧-剪辑后期与资产管理手册]]（第8章）
- [[技能目录]]（全库技能总表，本页是其中「AI 短剧工具链」的展开）
- [[Seedance2.0-安装与使用]]（早期单页篇，入口与规格；本页为全局台账，两者互补不冲突）
- 技能本体：`D:/赵妮知识库/raw/70_工具技能/aidj-toolchain/`（SKILL.md＋doctor/llm/tts/edit/video 五脚本）
