@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo.
echo =====================================================
echo   Al Roush v4 - Local Preview Server
echo =====================================================
echo.

REM التحقق من Python
where python >nul 2>nul
if errorlevel 1 (
  echo [X] Python not found.
  echo.
  echo Install from: https://www.python.org/downloads/
  echo Or open index.html directly in Chrome.
  pause
  exit /b 1
)

echo Starting local server on port 8000...
echo.
echo   Open in browser: http://localhost:8000
echo.
echo   Press Ctrl+C to stop
echo.
echo =====================================================
echo.

REM افتح المتصفح بعد ثانيتين
start "" cmd /c "timeout /t 2 >nul & start http://localhost:8000"

python -m http.server 8000
