@echo off
setlocal EnableExtensions DisableDelayedExpansion

rem ===========================================================================
rem Bili Live Danmaku - create a Windows desktop shortcut
rem
rem Creates "Bili Live Danmaku.lnk" on the current user's Desktop.
rem The shortcut targets scripts\start-bili-live-danmaku.cmd and uses
rem src\bili_live_danmaku\static\assets\bilibili-avatar.ico as its icon.
rem Run this file directly, no arguments are required.
rem
rem For other Windows machines, copy the repository anywhere and run this
rem script; paths are resolved relative to the script location, so no drive
rem letters are hard-coded.
rem ===========================================================================

powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference = 'Stop'; $repo = Split-Path -Parent (Split-Path -Parent '%~f0'); $target = Join-Path $repo 'scripts\start-bili-live-danmaku.cmd'; if (-not (Test-Path -LiteralPath $target)) { throw ('Launcher not found: ' + $target) }; $shortcutPath = Join-Path ([Environment]::GetFolderPath('Desktop')) 'Bili Live Danmaku.lnk'; $ws = New-Object -ComObject WScript.Shell; $lnk = $ws.CreateShortcut($shortcutPath); $lnk.TargetPath = $target; $lnk.WorkingDirectory = $repo; $lnk.WindowStyle = 1; $lnk.Arguments = ''; $lnk.Description = 'Start Bili Live Danmaku WebUI'; $icon = Join-Path $repo 'src\bili_live_danmaku\static\assets\bilibili-avatar.ico'; if (Test-Path -LiteralPath $icon) { $lnk.IconLocation = $icon + ',0' } else { $uv = Get-Command uv.exe -ErrorAction SilentlyContinue; if ($uv) { $lnk.IconLocation = $uv.Source + ',0' } }; $lnk.Save(); Write-Host ('Created desktop shortcut: ' + $shortcutPath)"
if errorlevel 1 (
    echo [ERROR] Failed to create the desktop shortcut.
    pause
    exit /b 1
)

echo Done.
exit /b 0
