#!/usr/bin/env bash
# 赵妮知识库 · 改完即推
# 用法: bash "_backup/backup.sh" "简述本次改动"
# 行为: 幂等（无变更输出 NO_CHANGES）；备份 CLAUDE.md + wiki/*.md + _backup/rules/*.mdc
# 说明: 代理设置从注册表读取（Windows）；私有远端 skills-backup 需先在源库配置。
set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MSG="${1:-chore: 例行备份}"
cd "$ROOT" || exit 1

# 1. 是否 git 仓库
if [ ! -d .git ]; then
  echo "[backup] 本库尚未初始化 git。首次使用请先："
  echo "  cd '$ROOT' && git init && git remote add origin <私有远端>"
  echo "[backup] 跳过推送（框架阶段允许）。"
  exit 0
fi

# 2. 代理：优先用已有环境变量，注册表只作为补充（reg.exe 可能被安全策略拦截）
set_proxy() {
  local proxy
  # 已有环境代理则保留，不覆盖（避免 reg 被拦截时把可用代理清掉）
  if [ -n "${https_proxy:-}" ] || [ -n "${HTTPS_PROXY:-}" ]; then
    return 0
  fi
  # 2026-11-30 修：系统代理开关关闭时（ProxyEnable=0），注册表里常残留着已失效的 ProxyServer
  # （本机实测残留 127.0.0.1:58309，导致直连本可成功却被导去死代理）。故先看开关再用。
  enable=$(reg query "HKCU\\Software\\Microsoft\\Windows\\CurrentVersion\\Internet Settings" /v ProxyEnable 2>/dev/null | grep -i ProxyEnable | awk '{print $NF}')
  if [ "${enable:-}" != "0x1" ]; then
    return 0
  fi
  proxy=$(reg query "HKCU\\Software\\Microsoft\\Windows\\CurrentVersion\\Internet Settings" /v ProxyServer 2>/dev/null \
    | grep -i ProxyServer | awk '{print $NF}')
  if [ -n "$proxy" ]; then
    export http_proxy="http://$proxy" https_proxy="http://$proxy"
  fi
}
set_proxy

# 3. 暂存备份范围（雨不停规则 + 本机核心规则文件）
git add CLAUDE.md AGENTS.md WIKI-SCHEMA.md wiki/ _backup/rules/ _backup/backup.sh _backup/backup-loop.ps1 _backup/backup-hourly.cmd .gitignore 2>/dev/null

if git diff --cached --quiet; then
  echo "NO_CHANGES"
  exit 0
fi

# 4. 提交并推送
git commit -m "$MSG" || { echo "[backup] commit 失败"; exit 1; }
# 2026-11-30 修：原先 `git push` 依赖 upstream，main 未设 upstream 时会 fatal 但被 2>/dev/null 吞掉，表现为"本地有 commit、远端不动"。改为显式目标分支。
if git push origin HEAD:main; then
  echo "[backup] 推送成功"
else
  echo "[backup] 推送失败（见上方 git 报错：无网络/凭据失效/被拒）；下次运行会补推。"
  exit 0
fi
