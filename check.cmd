@echo off
REM ================================================================
REM فحص سريع للتأكد من سلامة المشروع قبل النشر
REM ================================================================
chcp 65001 >nul
cd /d "%~dp0"

echo.
echo =====================================================
echo   Al Roush v4 - Pre-Deploy Check
echo =====================================================
echo.

set ERRORS=0

REM ── فحص الملفات الحرجة ──
echo [1/6] Checking critical files...
call :check "index.html"
call :check "about.html"
call :check "services.html"
call :check "projects.html"
call :check "contact.html"
call :check "request-service.html"
call :check "404.html"
call :check "netlify.toml"

echo.
echo [2/6] Checking data files...
call :check "data\settings.json"
call :check "data\services.json"
call :check "data\projects.json"
call :check "data\testimonials.json"
call :check "data\site-content.json"

echo.
echo [3/6] Checking components...
call :check "components\header.html"
call :check "components\footer.html"
call :check "components\cta.html"

echo.
echo [4/6] Checking Admin Panel...
call :check "admin\index.html"
call :check "admin\config.yml"
call :check "admin\inbox.html"

echo.
echo [5/6] Checking JS files...
call :check "assets\js\utils.js"
call :check "assets\js\main.js"
call :check "assets\js\settings.js"
call :check "assets\js\request-form.js"
call :check "assets\js\contact-form.js"

echo.
echo [6/6] Checking CSS files...
call :check "assets\css\main.css"
call :check "assets\css\variables.css"
call :check "assets\css\responsive.css"

echo.
echo =====================================================
if %ERRORS% EQU 0 (
  echo   ALL FILES OK - Ready to deploy!
  echo =====================================================
  echo.
  echo   Next steps:
  echo     1. Commit ^& push to GitHub
  echo     2. Netlify will auto-deploy
  echo     3. Visit /admin/ to manage content
) else (
  echo   FOUND %ERRORS% MISSING FILES
  echo =====================================================
)
echo.
pause
exit /b %ERRORS%

:check
if exist %~1 (
  echo [OK]  %~1
) else (
  echo [!!]  %~1 - MISSING
  set /a ERRORS+=1
)
exit /b 0
