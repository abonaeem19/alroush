@echo off
REM ════════════════════════════════════════════════════════════════
REM Create delivery ZIP - alrosh-v4-FINAL.zip
REM ════════════════════════════════════════════════════════════════

chcp 65001 >nul
cd /d "%~dp0"

echo.
echo ===============================================
echo   Creating delivery ZIP
echo ===============================================
echo.

REM التحقق من PowerShell (متاح في Windows 10/11)
where powershell >nul 2>nul
if errorlevel 1 (
  echo [X] PowerShell not found.
  pause
  exit /b 1
)

REM حذف نسخة قديمة إن وجدت
if exist "..\alrosh-v4-FINAL.zip" (
  echo Deleting old ZIP...
  del /Q "..\alrosh-v4-FINAL.zip"
)

echo Compressing...
echo.

REM PowerShell compress (مستبعداً .bak والـ snapshots)
powershell -NoProfile -Command ^
  "Get-ChildItem -Path '.' -Recurse | Where-Object { $_.FullName -notmatch '\\.mcp_snapshots|\.bak$' } | Compress-Archive -DestinationPath '..\alrosh-v4-FINAL.zip' -Force"

if exist "..\alrosh-v4-FINAL.zip" (
  echo.
  echo ===============================================
  echo   SUCCESS
  echo ===============================================
  echo.
  echo   File: alrosh-v4-FINAL.zip
  echo   Path: %CD%\..\alrosh-v4-FINAL.zip
  echo.
  echo   Ready to upload to:
  echo     - Netlify Drop: https://app.netlify.com/drop
  echo     - Hostinger File Manager
  echo     - Or share with the team
  echo.
) else (
  echo [X] Failed to create ZIP
)

pause
