function killclaude --description 'Kill all running Claude Code sessions system-wide'
    powershell.exe -NoProfile -Command "Get-Process claude -ErrorAction SilentlyContinue | Stop-Process -Force -PassThru | ForEach-Object { 'killed claude pid ' + \$_.Id }"
end
