---
title: "可视化图表 MCP（AntV mcp-server-chart）"
tags: [概念, 工具, MCP, 图表]
type: 工具
source: ["raw/70_工具技能/mcp-server-chart/2026-11-28_可视化图表MCP_原件与实测记录.md", "WPS云盘 12_工作区文件夹/学习文档/2026-03-01/可视化图表.md"]
status: draft
---

# 可视化图表 MCP（AntV mcp-server-chart）

> 一句话：**一行 data 换一张图的服务**——AntV 官方出的 MCP 服务器，27 个 `generate_*` 工具，数据进去、图片 URL 出来。补的正是「桑基／漏斗／雷达／词云／组织图／透视表」这些手写很费事、又常被要的图型。

> **原件那句「15+ 种图表」已经过时**：原件是更早一版 README 的摘抄，当前 0.9.10 实测 **27 个**工具。而原件里那串 ModelScope 托管地址**已失效**（HTTP 410 `Url is expired`）——云端托管链接是临时的，**能用的路只有本机 npx**。

## 一、三条实测（2026-11-28，本机跑过，可复现）

| 事实 | 结果 |
|---|---|
| ModelScope 托管地址 | **410 过期**，不可用；链接型托管别当长期方案 |
| 本机 npx 起服 | **通**。`npx -y @antv/mcp-server-chart@0.9.10`，stdio 握手正常，node v22.22.2 已具备 |
| 真出图 | **通**。折线／漏斗／雷达三张都返回 `mdn.alipayobjects.com` 图片 URL，同时在 `_meta.spec` 回带可复现的图表 spec |

**一个必踩的坑**：**npx 必须钉版本 `@0.9.10`**。不钉版本那次握手报 `0.8.x`，调漏斗图、雷达图直接 `400 Failed to generate chart`——**症状像数据填错，实为版本旧**。

## 二、27 个工具（按用途）

| 用途 | 工具 |
|---|---|
| 趋势 | `line_chart`、`area_chart` |
| 对比 | `bar_chart`、`column_chart`、`dual_axes_chart`、`waterfall_chart` |
| 分布 | `histogram_chart`、`boxplot_chart`、`violin_chart`、`scatter_chart` |
| 占比 | `pie_chart`、`liquid_chart` |
| 转化 | `funnel_chart` |
| 流向／关系 | `sankey_chart`、`network_graph`、`venn_chart` |
| 结构 | `organization_chart`、`mind_map`、`treemap_chart`、`fishbone_diagram`、`flow_diagram` |
| 地理 | `district_map`、`path_map`、`pin_map`（仅中国境内、依赖高德） |
| 文本／表 | `word_cloud_chart`、`spreadsheet`（带 rows＋values 即出透视表） |

入参只有 `data` 数组＋可选 `style`（背景色／调色板／纹理）：折线 `[{time,value,group?}]`、漏斗 `[{category,value}]`、雷达 `[{name,value,group?}]`。

## 三、三条边界（决定能不能用，不看能力看代价）

1. **数据会外发**。默认渲染走蚂蚁公共服 `antv-studio.alipay.com/api/gpt-vis`（免费、免 key）。→ **案件、财务、当事人姓名数据一律不得走公网出图**；要私有化就自建 [GPT-Vis-SSR](https://github.com/antvis/GPT-Vis/tree/main/bindings/gpt-vis-ssr)，把 `VIS_REQUEST_SERVER` 指到内网。
2. **给的是 URL，不是文件**。图在阿里 CDN 上，保存期未标注。→ 正式材料的图**必须下载落 raw**，别只存链接（本库既有规矩）。
3. **地图三件只认中国**，走高德、私有化不支持。→ 对外用地图，边界合规另按库内地图规范执行。

## 四、装不装：跟现有手段的分工

| 场景 | 用什么 | 为什么 |
|---|---|---|
| 对话里看一眼、要能改数 | **`show_widget` 手写 SVG** | 内联、可交互、不联网、不外发 |
| 进 PPT、还要改数 | **PPT 原生图表** | 可编辑；塞静态图等于自断手脚 |
| 桑基／漏斗／雷达／词云／组织图／透视表 | **这个 MCP** | 这些手写成本最高、它一行 data 就出 |
| 批量十几张（月报／看板／复盘） | **这个 MCP** | 快、格式统一 |
| 含敏感数据的任何图 | **手写** | 数据不出机器 |

**一句判据：这张图要不要改数、能不能外发**——要改或不能外发，手写；不改、可外发、又不好画，用它。

## 五、接法（免 API key）

**A. 本机 stdio（已验，推荐）**：`~/.workbuddy/mcp.json` 加一项，注意**版本号别省**：

```json
{"mcpServers":{"mcp-server-chart":{"command":"npx","args":["-y","@antv/mcp-server-chart@0.9.10"]}}}
```

**B. 本地 HTTP（多客户端共用）**：`npm i -g @antv/mcp-server-chart@0.9.10`，`mcp-server-chart --transport streamable` → `localhost:1122/mcp`（或 `--transport sse` → `/sse`）。

> 官方另配 `chart-visualization` 技能（自动选图型），但我们已有选型判断，多一层反而绕，暂不装。

## 六、状态与待办

- **当前未装**（只做了离机验证，没改 `mcp.json`）；本机 `mcp.json` 现只有 `openmotion` 一项，加进去不冲突。
- 装完拿广电惠购真数据试三张：招商漏斗、区县分布地图、会员增长折线。
- 要处理敏感数据 → 先自建渲染服务再谈。

## 相关页面

- [[技能目录]] —— 指针：这是"MCP 服务器"不是 skill，登记在"外部平台工具"表；技能与工具的边界看那页
- [[OpenMotion-安装与使用]] —— 对比：同是本机 stdio MCP，但那件出视频、这件出静态图；它踩过的 `mcp.json` 坑与版本问题在这件上同样适用
- [[广电惠购]] —— 条件：出招商漏斗、区县分布、会员增长曲线时才把它和这页连起来用
- [[工作要求与习惯]] —— 指针：出图前先过「能不能外发」这条，属总纲的敏感信息口径
- [[我是谁-工作背景（创界·广电惠购）]] —— 指针：图给谁看、对外还是对内，口径在那页

## 来源

- 原件：`raw/70_工具技能/mcp-server-chart/2026-03-01_可视化图表_原始粘贴.md`（587 B，与 WPS 原件 md5 一致）
- 实测记录（含原件还原、三次 tools/call 返回、边界与安装命令）：`raw/70_工具技能/mcp-server-chart/2026-11-28_可视化图表MCP_原件与实测记录.md`
- 上游核对 2026-11-28：npm `@antv/mcp-server-chart` **0.9.10**／MIT／AntV 官方／`github.com/antvis/mcp-server-chart`；README 载 26+ 图型、默认渲染服务、`VIS_REQUEST_SERVER`／`SERVICE_ID`／`DISABLED_TOOLS`
