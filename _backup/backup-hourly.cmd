@echo off
rem 赵妮知识库 · 每小时自动备份（由计划任务「赵妮知识库-每小时备份」调用）
rem 幂等：无变更时 backup.sh 输出 NO_CHANGES 并退出 0
"C:\Program Files\Git\bin\bash.exe" -lc "bash '/d/赵妮知识库/_backup/backup.sh' 'chore: 每小时自动备份'"
exit /b %ERRORLEVEL%
