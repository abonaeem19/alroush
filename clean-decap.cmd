@echo off
chcp 65001 >nul

REM ════════════════════════════════════════════════════════════════
REM  ⚠ هذا السكريبت معطّل بأمر مدير المشروع
REM  لا يجوز تشغيله إلا بعد:
REM    1. أخذ نسخة Backup كاملة من المشروع
REM    2. التأكد من أن لوحة PHP Admin تعمل بشكل كامل
REM    3. اختبار جميع وظائف CRUD على الخدمات والمشاريع والإعدادات
REM    4. التأكد من أن الموقع يعرض البيانات من JSON بنجاح
REM ════════════════════════════════════════════════════════════════

echo.
echo ===================================================
echo   ⛔ تم تعطيل هذا السكريبت
echo ===================================================
echo.
echo  لا يجوز تشغيل هذا السكريبت قبل اعتماد لوحة PHP.
echo.
echo  لتشغيله لاحقاً (بعد التأكد من عمل كل شيء):
echo  1. افتح هذا الملف في Notepad
echo  2. احذف هذه الكتلة من البداية حتى pause
echo  3. شغّله
echo.
pause
exit /b 0

REM ─── الكود الفعلي للحذف (معطّل حالياً) ───
REM if exist "admin\index.html"  del /Q "admin\index.html"
REM if exist "admin\config.yml"  del /Q "admin\config.yml"
REM if exist "admin\inbox.html"  del /Q "admin\inbox.html"
REM if exist "admin\README.md"   del /Q "admin\README.md"
REM if exist "CMS-SETUP.md"      del /Q "CMS-SETUP.md"
