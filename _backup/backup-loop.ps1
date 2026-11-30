# 赵妮知识库 · 每小时自动备份循环（免提权：登录自启拉起，常驻后台）
# 日志：_backup\hourly.log（不进 git，仅本机证据）
$ErrorActionPreference = 'SilentlyContinue'
$log  = 'D:\赵妮知识库\_backup\hourly.log'
$bash = 'C:\Program Files\Git\bin\bash.exe'

while ($true) {
    $ts = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
    $out = & $bash -lc "bash '/d/赵妮知识库/_backup/backup.sh' 'chore: 每小时自动备份'" 2>&1
    $res = ($out | Out-String).Trim()
    if ([string]::IsNullOrWhiteSpace($res)) { $res = '(无输出)' }
    Add-Content -Path $log -Value ("[" + $ts + "] " + ($res -replace "`r?`n", ' / ')) -Encoding UTF8
    Start-Sleep -Seconds 3600
}