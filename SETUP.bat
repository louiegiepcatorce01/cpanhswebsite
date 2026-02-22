@echo off
REM CPANHS Website - Setup & Testing (Windows)
REM This batch file helps you get started with the website

setlocal enabledelayedexpansion

:menu
cls
echo ================================
echo CPANHS Website Setup Guide
echo ================================
echo.
echo What would you like to do?
echo.
echo 1. View website locally
echo 2. Test admin login
echo 3. Check file structure
echo 4. View troubleshooting tips
echo 5. Open in File Explorer
echo 6. Exit
echo.

set /p choice="Enter your choice [1-6]: "

if "%choice%"=="1" goto start_server
if "%choice%"=="2" goto test_admin
if "%choice%"=="3" goto show_structure
if "%choice%"=="4" goto troubleshooting
if "%choice%"=="5" goto open_explorer
if "%choice%"=="6" goto exit_script
goto menu

:start_server
cls
echo Starting local server...
echo.
echo Checking Python...

python --version >nul 2>&1
if errorlevel 1 (
    py --version >nul 2>&1
    if errorlevel 1 (
        echo Python not found!
        echo.
        echo Please install Python from: https://www.python.org/downloads/
        echo.
        echo Alternative: Double-click index.html to open it directly
        pause
        goto menu
    )
    echo Python found!
    echo.
    echo Starting server on http://localhost:8000
    echo.
    echo Open your browser and visit: http://localhost:8000
    echo Press Ctrl+C in this window to stop the server
    echo.
    py -m http.server 8000
) else (
    echo Python found!
    echo.
    echo Starting server on http://localhost:8000
    echo.
    echo Open your browser and visit: http://localhost:8000
    echo Press Ctrl+C in this window to stop the server
    echo.
    python -m http.server 8000
)
goto menu

:test_admin
cls
echo ================================
echo Admin Login Test
echo ================================
echo.
echo 1. Open http://localhost:8000/admin.html in your browser
echo    (or open admin.html directly)
echo.
echo 2. Use these credentials:
echo    Username: admin
echo    Password: admin123
echo.
echo 3. After login, you should see:
echo    - Admin Dashboard
echo    - Sidebar menu with options
echo    - Content editor
echo    - Image manager
echo    - Logout button
echo.
echo WARNING: Change these credentials in production!
echo Edit file: js\admin.js
echo Find: DEMO_CREDENTIALS
echo.
pause
goto menu

:show_structure
cls
echo ================================
echo Project File Structure
echo ================================
echo.
echo cpanhswebsite/
echo  +-- PUBLIC PAGES
echo  |   +-- index.html (Home page)
echo  |   +-- about.html
echo  |   +-- academics.html
echo  |   +-- events.html
echo  |   +-- updates.html
echo  |   +-- contact.html
echo  |   +-- animation-showcase.html (Demo)
echo  |
echo  +-- ADMIN PAGES
echo  |   +-- admin.html (Login)
echo  |   +-- admin-dashboard.html (Dashboard)
echo  |
echo  +-- CSS FOLDER
echo  |   +-- styles.css (Global styles)
echo  |   +-- animations.css (Animations)
echo  |   +-- home.css (Homepage)
echo  |   +-- admin.css (Admin styles)
echo  |   +-- dashboard.css (Dashboard)
echo  |   +-- And more...
echo  |
echo  +-- JS FOLDER
echo  |   +-- auth.js (Authentication)
echo  |   +-- admin.js (Login)
echo  |   +-- dashboard.js (Dashboard)
echo  |   +-- cms.js (Content management)
echo  |   +-- animations.js (Animations)
echo  |   +-- tinymce/ (Text editor)
echo  |   +-- And more...
echo  |
echo  +-- IMAGES FOLDER
echo  |   +-- cpanhslogo.png
echo  |   +-- school-bg.jpg
echo  |   +-- backgrounds/
echo  |
echo  +-- DOCUMENTATION
echo      +-- PROJECT_GUIDE.md (Complete guide)
echo      +-- ANIMATIONS_GUIDE.md (Animation docs)
echo      +-- ENHANCEMENT_SUMMARY.md
echo      +-- README.md
echo.
pause
goto menu

:troubleshooting
cls
echo ================================
echo Troubleshooting Guide
echo ================================
echo.
echo PROBLEM: Website won't load
echo ============
echo SOLUTION: 
echo  * Make sure Python is running
echo  * Visit http://localhost:8000
echo  * Try opening index.html directly
echo  * Clear browser cache
echo.
echo PROBLEM: Admin login fails
echo ============
echo SOLUTION:
echo  * Username: admin
echo  * Password: admin123
echo  * Check if localStorage is enabled
echo  * Try private/incognito mode
echo.
echo PROBLEM: Images not showing
echo ============
echo SOLUTION:
echo  * Check image files exist in /images/ folder
echo  * Verify image paths are correct
echo  * Try refreshing the page
echo.
echo PROBLEM: Page styles look wrong
echo ============
echo SOLUTION:
echo  * Hard refresh: Ctrl+Shift+R
echo  * Clear browser cache
echo  * Check CSS files are in /css/ folder
echo.
echo PROBLEM: Animations not working
echo ============
echo SOLUTION:
echo  * Check browser supports CSS animations
echo  * Disable browser extensions temporarily
echo  * Update your browser
echo.
echo For detailed help, see PROJECT_GUIDE.md
echo.
pause
goto menu

:open_explorer
echo Opening file explorer...
explorer .
goto menu

:exit_script
echo.
echo Thank you for using CPANHS Website!
echo.
pause
exit /b 0
