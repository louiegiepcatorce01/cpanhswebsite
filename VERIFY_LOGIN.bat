@echo off
REM ============================================
REM CPANHS Website - Authentication Verification
REM ============================================

setlocal enabledelayedexpansion

echo.
echo ========================================
echo   CPANHS Website - Login Verification
echo ========================================
echo.

REM Check if files exist
echo [*] Checking critical files...
echo.

if exist "js\auth.js" (
    echo [✓] js\auth.js found
) else (
    echo [X] js\auth.js NOT FOUND - CRITICAL!
    goto error
)

if exist "js\admin.js" (
    echo [✓] js\admin.js found
) else (
    echo [X] js\admin.js NOT FOUND - CRITICAL!
    goto error
)

if exist "js\dashboard.js" (
    echo [✓] js\dashboard.js found
) else (
    echo [X] js\dashboard.js NOT FOUND - CRITICAL!
    goto error
)

if exist "admin.html" (
    echo [✓] admin.html found
) else (
    echo [X] admin.html NOT FOUND - CRITICAL!
    goto error
)

if exist "admin-dashboard.html" (
    echo [✓] admin-dashboard.html found
) else (
    echo [X] admin-dashboard.html NOT FOUND - CRITICAL!
    goto error
)

if exist "css\admin.css" (
    echo [✓] css\admin.css found
) else (
    echo [X] css\admin.css NOT FOUND - CRITICAL!
    goto error
)

echo.
echo [✓] All critical files found!
echo.

REM Check if auth.js has CREDENTIALS
echo [*] Checking for CREDENTIALS object...
findstr /C:"const CREDENTIALS" js\auth.js >nul
if !errorlevel! equ 0 (
    echo [✓] CREDENTIALS object found in auth.js
) else (
    echo [X] CREDENTIALS object NOT found in auth.js!
    goto error
)

REM Check if admin.html has correct script order
echo [*] Checking admin.html script order...
for /F "tokens=1,2" %%A in ('findstr /N "src=\"js" admin.html') do (
    if "%%B"=="<script src=" (
        echo [✓] Found: %%B
    )
)

echo.
echo ========================================
echo   File Verification Complete!
echo ========================================
echo.
echo [✓] LOGIN SYSTEM IS READY TO TEST
echo.
echo Next Steps:
echo   1. Run: python -m http.server 8000
echo   2. Open: http://localhost:8000/admin.html
echo   3. Login with: admin / admin123
echo   4. Check DevTools Console (F12) for debug messages
echo.
echo To change credentials:
echo   1. Edit: js\auth.js
echo   2. Find: const CREDENTIALS
echo   3. Change username and password
echo   4. Save and test
echo.
goto end

:error
echo.
echo [X] VERIFICATION FAILED!
echo.
echo Please make sure you're running this from:
echo   c:\Users\Kai\Documents\cpanhswebsite
echo.
echo If files are missing, see LOGIN_FIXED.md
echo.

:end
echo.
pause
