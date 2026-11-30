---
title: "即梦 CLI 三件套 · 部署与用法"
tags: [AI, 短剧, 工具, 即梦, CLI, 部署]
source: ["用户 2026-11-25 22:07–22:29 连续发来即梦首页/营销工作室/CLI 页面三张截图＋两条官方安装命令", "本机实测 2026-11-25 22:17–22:30（dreamina 1.4.22 / dreamina-canvas 1.4.2 / jimeng-novel 1.0.11）", "官方技能包：~/.dreamina_cli/dreamina/SKILL.md、~/.agents/skills/dreamina-canvas-cli/、~/.agents/skills/jimeng-drama/"]
status: stable
---

# 即梦 CLI 三件套 · 部署与用法

> **本质一句话**：即梦把"网页点按"拆成了三个可编程入口——**出图的、画布的、做整部短剧的**。做短剧只需要第三个（`jimeng-novel`），它自带一套 84 文件的方法论技能包，把书上第 4–8 章变成了可执行命令。
> 本页是操作权威页；部署状态与体检汇总见 [[AI短剧-工具部署台账]]。

## 一、三个 CLI 不是一回事（最容易混的地方）

| | `dreamina` | `dreamina-canvas` | **`jimeng-novel`** |
|---|---|---|---|
| 一句话 | 单条图/视频生成器 | 画布创作台 | **短剧/漫剧整部制片** |
| 版本 | 1.4.22（build 10-28） | 1.4.2（build 11-24） | **1.0.11（scm-399）** |
| 类型 | Go 单文件 | Go 单文件 | Go 单文件＋Node 运行时 |
| 装在哪 | `C:/Users/www/bin/dreamina.exe` | `C:/Users/www/bin/dreamina-canvas.exe` | `~/.local/share/jimeng-novel/releases/jimeng-novel-1.0.11-windows-amd64-4232f12d5ff9/jimeng-novel.exe` |
| 技能包 | 1 份 SKILL.md（11 KB） | 28 文件／420 KB | **84 文件／1.65 MB** |
| 技能落地 | `~/.workbuddy/skills/dreamina-cli/` | `~/.agents/skills/dreamina-canvas-cli/` | `~/.agents/skills/jimeng-drama/`（同时装到 `.codex`／`.claude`） |
| 该用哪个 | 临时出一条 | 要在画布上手工编排 | **做整集、做全剧** |

三个**各自独立 OAuth**，不是一个 token 通用。**三个都必须清代理**，否则一律 `502 Bad Gateway`（与 [[飞书推送通道|飞书接口直连]] 同源：本机代理对 passport 端点转发不可靠）。

## 二、安装（三条命令，两个坑）

### 1. `dreamina`（通用生成）
```bash
curl -fsSL https://jimeng.jianying.com/cli | bash
```
实际行为：下二进制 → `~/bin/dreamina.exe`；下 `SKILL.md` → `~/.dreamina_cli/dreamina/`；写用户 PATH。
**坑**：脚本报「SKILL.md MD5 校验不通过，期望 2e5684… 实际 \2e5684…」是 Windows `md5sum` 输出带 `*` 前缀导致的假警报，文件本身一致。

### 2. `dreamina-canvas`（画布）
```powershell
irm https://jimeng.jianying.com/canvas-cli/install.ps1 | iex
```
**坑（已踩）**：在本机 PowerShell 工具里直接跑 `install.ps1` 会报 `Remove-Item: missing path operand`（内部 finally 清理段拿到空路径），`install.bat` 同源问题。**可用做法是手动两步**：
1. 下 `https://jimeng.jianying.com/canvas-cli/install/1_0_0_72/dreamina-canvas_windows_amd64.exe`（37 MB）→ 放 `~/bin/`；
2. 下同目录 `skill.tar.gz`（155 KB）→ `tar -xzf` → 拷 `dreamina-canvas-cli/` 到 `~/.agents/skills/`。
校验：`dreamina-canvas --format json version` 应回 `"ok":true`、`"version":"1.4.2"`。

### 3. `jimeng-novel`（短剧，**主力**）
```bash
curl -s https://jimeng.jianying.com/novel-cli | bash
```
**坑（已踩）**：Windows 分支会 `powershell.exe -File install.ps1`，而安全策略禁止从 bash 调 PowerShell；`install.ps1` 内部又用 `Get-Command py` 探测 Python，本机 `py.exe` 有两个候选（`C:\Windows\py.exe` 与 WindowsApps），`$command.Source` 拼成串后报「无法将…项识别为 cmdlet」。
**可用做法**：从脚本里取出 base64 的 `install.py`，直接用本机 Python 跑本地包：
```bash
python novel-install.py --package-file novel-package.tar.gz
```
包地址在脚本头部 `DEFAULT_PACKAGE_URL`（本次 63 MB），产物：`jimeng-novel.exe`＋三处 skill 目录。

## 三、`jimeng-novel` 命令地图（做短剧只用这一套）

```bash
jimeng-novel init --title <剧名>              # 当前目录绑定画布，写 .jimeng/config.json
jimeng-novel model list --type image          # 选模型
jimeng-novel model describe <模型key>          # 参数＋参考价
jimeng-novel account get                      # 账号/会员
jimeng-novel credit get                       # 余额＋本项目已实扣（要报账跑这个）

# 资产：角色卡上生图
jimeng-novel node create --key 'cast/<角色>.<造型>' --type image --model <模型> \
  --prompt-file cast/<角色>.md#<造型>
jimeng-novel credit estimate --key 'cast/<角色>.<造型>'   # ★ 报总价和余额，同意后再提
jimeng-novel node run --key 'cast/<角色>.<造型>' --wait 120 --out cast/

# 片段：带角色参考
jimeng-novel node create --key E01/S01 --type video --model <模型> \
  --prompt-file shots/E01.md#S01 --ref '<角色>=file:cast/<角色>.<造型>.png' --param duration=5
jimeng-novel node run --key E01/S01 --wait 480 --out out/E01/
jimeng-novel node result --key E01/S01 --wait 480 --out out/E01/   # 未完成就再跑这条

jimeng-novel canvas get                       # 画布概览：所有节点状态＋当前资产
jimeng-novel frames out/E01/ --every 1        # ★ 审片：抽帧拼成带时间码的图
jimeng-novel compose --clip out/E01/S01.mp4 --clip out/E01/S02.mp4 --srt out/E01.srt --out out/E01.mp4
                                              # ★ 本地合成，不花积分
jimeng-novel script outline|episode|result    # 剧本线（DreamScript）
jimeng-novel transcribe                       # 台词识别转 SRT（服务端，计费待确认）
jimeng-novel upscale                          # 视频超分（服务端，扣积分）
jimeng-novel watermark on|off                 # 账号 AIGC 水印开关
jimeng-novel space list|use                   # 团队空间
```

**两条省钱/防错机制**：
- `credit estimate` 报总价与余额；`node run` 前必须先给用户看价。**报价不花钱**。
- `node batch --input-file nodes.json` 一次提交一批（一集视频节点、一批道具图），比逐条快得多。

## 四、和九道工序怎么对上（这张表是拿来干活的）

| 工序（[[AI短剧-生产流水线SOP]]） | 以前怎么做 | 现在用哪条命令 |
|---|---|---|
| G1 故事 | 人写／LLM | `script outline`（DreamScript 路线） |
| G2 剧本 | 人写＋LLM | `script episode`，配 `references/script/episode-writing.md` |
| G3 资产 | 网页逐张抽卡 | `node create --key cast/… --type image` ＋ `credit estimate` 报价 |
| G4 分镜 | md 手写 | `shots/E01.md` 顶部分段表＋ `node batch` 批量建 |
| G5 试镜 | 人工复制提示词 | 低档 `--param duration=5` 跑 4 镜，`frames` 抽帧看形态 |
| G6 生成 | 人工排队 | `node run --wait` / `node result`，并发上限挡住就 `list` 不重投 |
| G7 音频 | edge-tts | `transcribe` 校对台词；配音仍走 `tts.py` |
| G8 剪辑 | ffmpeg/剪映 | **`compose`**（拼接＋统一编码/分辨率/帧率＋烧字幕，不花积分） |
| G9 发布 | 多平台 skill | 不变 |

**技能包里 84 个文件按这条链排好**：
`references/script/`（story-setting／outline／episode-writing／script-review／script-import／ai-script-tools／breakdown）｜`references/assets/`（asset-extraction／asset-review／character-sheet／scene-plate／props-and-storyboard-image／**style-system**）｜`references/shots/`（segmenting／video-prompt／**prompt-anatomy**／continuity／dialogue-and-sound／shot-review）｜`references/previs/`（白模预演）｜`references/post/`（compose／revise）｜`references/doctor/`（诊断）｜`references/subagents/`（storyboard-breakdown／asset-analysis）｜`references/workflow.md`（总流程）。

## 五、项目目录约定（直接照搬，别自创）

```
<剧名>/
  README.md            比例、风格句、集数/单集时长、模型、进度、约束清单
  source/              用户给的原文，只读
  story/setting.md  outline.md  E01.md
  cast/<角色>.md       外观唯一来源；每个造型一个 ## 小节（正文＝提交的 prompt）
  cast/<角色>.<造型>.png
  shots/E01.md         顶部分段表；每段一个 ## S01（正文＝视频 prompt）
  out/E01/S01.mp4 …  out/E01.mp4
  .jimeng/config.json  CLI 写，不手改
```
→ 我们现有的 `03_分镜与画面/`、`02_剧本与设定/` 结构可以**平移到这个骨架**，一集一目录。

## 六、登录（三个都要，都必须清代理）

```bash
# 1) 非交互发起，拿链接
jimeng-novel login --non-interactive -j
# → data.challenge.verificationUri / deviceCode，expiresAt 约 10 分钟

# 2) 挂起等待（官方建议，最多 10 分钟，可续）
jimeng-novel login --wait --device-code '<deviceCode>' --timeout 10m -j

# 3) 验证（不提交生成、不花钱）
jimeng-novel status
jimeng-novel account get
jimeng-novel model list --type image
```
`dreamina-canvas` 同构：`auth login --no-browser --format json` → `auth wait --device-code … --timeout 5m` → `auth account`。

## 七、待验证（写明，别当已达成）

1. `jimeng-novel` 三个 CLI 是否共用登录态——实测**各存各的**，需分别授权。
2. 会员档位与积分口径：`account get` ＋ `credit get` 待登录后回填真实数字。
3. 单镜真实扣分：用 `credit estimate` 对《第八级台阶》S01 报价，再与台账 2A 的外部报价交叉核对。
4. 营销工作室 `+300/5秒` 的分段计价口径（每 5 秒 300 还是最低档参考价）仍未定。
5. `transcribe`／`upscale` 计费规则平台自述"待确认"，先小样试。
6. 页面上「短剧创作 CLI」标的 DreamScript／Anycook，在 `jimeng-novel` 里对应 `script` 子命令与 `style-system`／`character-sheet` 文档，**名称对不上，功能疑同源**，待实测确认。

## 相关

[[AI短剧-工具部署台账]]｜[[AI短剧-生产流水线SOP]]｜[[AI短剧-资产标准化手册]]｜[[Seedance2.0-安装与使用]]｜[[AI短剧-动态生成手册]]｜`raw/50_内容素材/2026-11-25_即梦CLI页面_全能画布与短剧创作双CLI_提取.md`

> 来源段由 2026-11-26 巡检补：以下取自本页 frontmatter `source`（原页面缺「## 来源」段）。

## 来源

- 用户 2026-11-25 22:07–22:29 连续发来即梦首页/营销工作室/CLI 页面三张截图＋两条官方安装命令
- "本机实测 2026-11-25 22:17–22:30（dreamina 1.4.22 / dreamina-canvas 1.4.2 / jimeng-novel 1.0.11）"
- "官方技能包：~/.dreamina_cli/dreamina/SKILL.md、~/.agents/skills/dreamina-canvas-cli/、~/.agents/skills/jimeng-drama/"
