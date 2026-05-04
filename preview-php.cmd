@echo off
REM ════════════════════════════════════════════════════════════════
REM   تشغيل خادم PHP محلي للمعاينة (لاختبار لوحة التحكم محلياً)
REM   يحتاج PHP مثبّت على الجهاز
REM ════════════════════════════════════════════════════════════════

chcp 65001 >nul
cd /d "%~dp0"

echo.
echo ===================================================
echo   Al Roush - PHP Preview Server
echo ===================================================
echo.

REM التحقق من تثبيت PHP
where php >nul 2>nul
if errorlevel 1 (
    echo [X] PHP غير مثبت على هذا الجهاز.
    echo.
    echo لتثبيت PHP محلياً:
    echo   1. حمّل XAMPP من: https://www.apachefriends.org
    echo   2. أو حمّل PHP فقط من: https://windows.php.net/download/
    echo   3. أضف PHP إلى متغير PATH
    echo.
    echo لاحقاً عند الرفع على Hostinger، PHP موجود تلقائياً.
    pause
    exit /b 1
)

echo PHP version:
php -v
echo.
echo ===================================================
echo  الموقع شغّال على: http://localhost:8000
echo  لوحة التحكم:     http://localhost:8000/admin/
echo  
echo  بيانات الدخول الافتراضية:
echo    Username: admin
echo    Password: Alroush@2026
echo  
echo  ⚠ غيّر كلمة المرور فوراً بعد أول دخول!
echo ===================================================
echo.
echo اضغط Ctrl+C لإيقاف الخادم
echo.

REM فتح المتصفح بعد ثانيتين
start "" cmd /c "timeout /t 2 /nobreak >nul && start http://localhost:8000/admin/"

REM تشغيل خادم PHP المدمج
php -S localhost:8000 -t .
