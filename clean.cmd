@echo off
REM ════════════════════════════════════════════════════════════════
REM  Al Roush v4 - Project Cleanup Script
REM  حذف جميع الملفات غير المستخدمة من المشروع
REM ════════════════════════════════════════════════════════════════

chcp 65001 >nul
setlocal enabledelayedexpansion
cd /d "%~dp0"

echo.
echo =====================================================
echo   Al Roush v4 - Project Cleanup
echo =====================================================
echo.
echo This will permanently delete:
echo   - admin-local.html (old local admin panel)
echo   - ADMIN-LOCAL-GUIDE.md
echo   - assets/js/testimonials.js (unused)
echo   - data/testimonials.json (unused)
echo   - components/cta.html (unused)
echo   - placeholder README.txt files
echo   - .claude/ folder (Claude Code config)
echo   - GO-LIVE.md (merged into CMS-SETUP.md)
echo   - QA-CHECKLIST.md (summarized in README)
echo   - create-zip.cmd, check.cmd (unused tools)
echo   - .mcp_snapshots/ folder (backup snapshots)
echo.
set /p CONFIRM="Continue? (y/n): "
if /i not "%CONFIRM%"=="y" (
    echo Cancelled.
    pause
    exit /b 0
)

echo.
echo Cleaning...
echo.

REM ─── Old admin panel ───
if exist "admin-local.html" (
    del /Q "admin-local.html"
    echo [OK] Deleted: admin-local.html
)
if exist "ADMIN-LOCAL-GUIDE.md" (
    del /Q "ADMIN-LOCAL-GUIDE.md"
    echo [OK] Deleted: ADMIN-LOCAL-GUIDE.md
)

REM ─── Unused JS / JSON ───
if exist "assets\js\testimonials.js" (
    del /Q "assets\js\testimonials.js"
    echo [OK] Deleted: assets\js\testimonials.js
)
if exist "data\testimonials.json" (
    del /Q "data\testimonials.json"
    echo [OK] Deleted: data\testimonials.json
)

REM ─── Unused components ───
if exist "components\cta.html" (
    del /Q "components\cta.html"
    echo [OK] Deleted: components\cta.html
)

REM ─── Placeholder README files ───
if exist "assets\images\logo\README.txt" (
    del /Q "assets\images\logo\README.txt"
    echo [OK] Deleted: assets\images\logo\README.txt
)
if exist "assets\images\projects\README.txt" (
    del /Q "assets\images\projects\README.txt"
    echo [OK] Deleted: assets\images\projects\README.txt
)

REM ─── Claude config ───
if exist ".claude" (
    rmdir /S /Q ".claude"
    echo [OK] Deleted: .claude\ folder
)

REM ─── Redundant docs ───
if exist "GO-LIVE.md" (
    del /Q "GO-LIVE.md"
    echo [OK] Deleted: GO-LIVE.md
)
if exist "QA-CHECKLIST.md" (
    del /Q "QA-CHECKLIST.md"
    echo [OK] Deleted: QA-CHECKLIST.md
)

REM ─── Unused tools ───
if exist "create-zip.cmd" (
    del /Q "create-zip.cmd"
    echo [OK] Deleted: create-zip.cmd
)
if exist "check.cmd" (
    del /Q "check.cmd"
    echo [OK] Deleted: check.cmd
)

REM ─── Backup snapshots ───
if exist ".mcp_snapshots" (
    rmdir /S /Q ".mcp_snapshots"
    echo [OK] Deleted: .mcp_snapshots\ folder
)

REM ─── Self-delete this cleanup script ───
echo.
echo =====================================================
echo   Cleanup complete!
echo =====================================================
echo.
echo Final structure (run 'dir /S' to see all files):
echo.

REM Self-delete after a delay
echo This script will self-delete in 3 seconds...
timeout /t 3 /nobreak >nul
(goto) 2>nul & del "%~f0"
