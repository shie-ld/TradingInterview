@echo off
echo ========================================
echo TESTING STATIC VERSION LOCALLY
echo ========================================
echo.

REM Refresh PATH
set PATH=%PATH%;C:\Program Files\nodejs

REM Check Node.js
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Node.js not found
    pause
    exit /b 1
)

echo Node.js found: 
node --version
echo.

REM Create public directory
if not exist "public" (
    echo Creating public directory...
    mkdir public
)

REM Generate static data
echo Generating directory structure...
node generate_static_data.js
if %errorlevel% neq 0 (
    echo ERROR: Failed to generate static data
    pause
    exit /b 1
)

REM Copy static HTML as index.html
echo Copying static HTML file...
copy index_static.html index.html
if %errorlevel% neq 0 (
    echo ERROR: Failed to copy HTML file
    pause
    exit /b 1
)

REM Copy HTML files to public directory
echo Copying HTML files to public directory...
if exist "Courses" (
    echo Copying Courses...
    xcopy "Courses" "public\Courses" /E /I /Y
)
if exist "Questions" (
    echo Copying Questions...
    xcopy "Questions" "public\Questions" /E /I /Y
)
if exist "Firms" (
    echo Copying Firms...
    xcopy "Firms" "public\Firms" /E /I /Y
)

echo.
echo ========================================
echo STATIC VERSION READY FOR TESTING!
echo ========================================
echo.
echo Files created:
echo - index.html (main file)
echo - public/directory.json (directory structure)
echo - public/Courses/ (course files)
echo - public/Questions/ (question files)
echo - public/Firms/ (firm files)
echo.
echo You can now:
echo 1. Open index.html in your browser
echo 2. Test all the features
echo 3. Check if files open correctly
echo.
echo Opening index.html in your default browser...
start index.html
echo.
pause
