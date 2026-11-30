---
title: "flomo 写入工作流（知识库 → flomo）"
tags: [概念, 工作流, flomo, 写入, 双向同步]
source: ["IM 截图 2026-11-22 flomo MCP/API 页", "skill flomo-write-back", "_backup/rules/flomo-write-back.mdc"]
status: stable
---

# flomo 写入工作流（知识库 → flomo）

> 一句话定义：通过 flomo 官方「通过 API 自动写入」专属 URL，把知识库里的内容（每日学习汇总、知识点、给孩子的材料等）以 markdown 写回用户 flomo 账户，让知识在手机端随时可见；与只读的连接器导入形成**双向闭环**。

## 为什么需要
flomo 是用户平时的速记入口，手机端随身；知识库是事实源与提炼层，但不在手机上。打通写方向后：
- **读（已有）**：flomo 连接器 → 全量导出 341 条入库，见 [[flomo备忘导入总览]]。
- **写（本次）**：写入 API → 把整理好的内容回灌 flomo，形成 `flomo ⇄ 知识库` 闭环。

## 凭证与安全（最高优先级）
- 写入 URL 是**专属写凭证**，等同密码：泄露后他人可随意向用户 flomo 写内容（flomo 页面红字警示）。
- 存储位置仅两处：`C:/Users/www/.workbuddy/skills/flomo-write-back/config/config.json` 与 raw 提取件 `raw/IM收件箱/文件/2026-11-22_flomo-MCP-API写入页_提取.md`。
- **一律脱敏**：wiki、日志、对话、提交中只写 `.../iwh/****/****`，从不复述全值。

## 技术流程
1. 准备正文：从知识库取内容或用户指定，组织成 markdown；标签用 `#标签名` 写进正文。
2. 预览：脚本 `--file/--text --title --tags --dry-run`，确认正文与标签。
3. 写入：`POST <api_url>`，头 `Content-Type: application/json`，body `{"content":"<markdown>","content_type":"markdown"}`。
4. 校验响应：`code==0` 成功并计数；非 0 失败、不计数、如实反馈。
5. 回执：报写入条数 + 标题/标签（URL 脱敏）。

## 硬约束
- 每日 ≤100 条（flomo 官方），脚本按北京时间记数。
- 先预览后写入（误写难撤销，flomo 无批量删除）。
- 不写身份证/银行卡/密码等到 flomo 云端。
- 不擅自改写用户原文；长文标来源。

## 当前状态（2026-11-22 05:46）——✅ 已激活可用
用户重置后提供新写入 URL，脚本自检**真实写入成功**（`code=0 / 已记录`，creator_id 2159501）。技能、脚本、规则、raw 提取件全部就绪，写入链路正式可用。旧截图 URL 已失效（返回 `code=-1 API 地址验证失败`），作废勿用。凭证全值仅存本地 config 与 raw 提取件，wiki/对话脱敏；标识段已更新为 `MjE1OTUwMQ`。脚本正确区分成功/失败（失败不计数、不虚报）。

## 触发方式
说「把这个写进 flomo」「同步到 flomo」「记一条 flomo」即可；执行层见 `rules/flomo-write-back.mdc`，工具见 skill `flomo-write-back`。

## 相关页面
- [[flomo备忘导入总览]]（读方向）
- [[每日学习材料入库工作流]]（每日汇总可作为写入源）
- [[工作要求与习惯]]（第 4 节第 15 条）

## 来源

- IM 截图 2026-11-22 flomo MCP/API 页
- skill flomo-write-back
- rules/flomo-write-back.mdc

> 2026-11-23 巡检补录：来源转录自本页 frontmatter `source`，未新增事实。
