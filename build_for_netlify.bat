@echo off
echo ========================================
echo BUILDING FOR NETLIFY DEPLOYMENT
echo ========================================
echo.

REM Refresh PATH to include Node.js
set PATH=%PATH%;C:\Program Files\nodejs

REM Check if Node.js is available
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Node.js not found in PATH
    echo Please make sure Node.js is installed
    pause
    exit /b 1
)

echo Node.js found, proceeding with build...
echo.

REM Create public directory if it doesn't exist
if not exist "public" (
    echo Creating public directory...
    mkdir public
)

REM Generate static directory data
echo Generating static directory structure...
node generate_static_data.js
if %errorlevel% neq 0 (
    echo ERROR: Failed to generate static data
    pause
    exit /b 1
)

REM Copy the static HTML file as index.html for Netlify
echo Copying static HTML file...
copy index_static.html index.html
if %errorlevel% neq 0 (
    echo ERROR: Failed to copy HTML file
    pause
    exit /b 1
)

REM Copy all HTML files to public directory for direct access
echo Copying HTML files to public directory...
xcopy "Courses" "public\Courses" /E /I /Y
xcopy "Questions" "public\Questions" /E /I /Y
xcopy "Firms" "public\Firms" /E /I /Y

echo.
echo ========================================
echo BUILD COMPLETED SUCCESSFULLY!
echo ========================================
echo.
echo Files ready for Netlify deployment:
echo - index.html (main file)
echo - public/directory.json (directory structure)
echo - public/Courses/ (all course files)
echo - public/Questions/ (all question files)
echo - public/Firms/ (all firm files)
echo - netlify.toml (configuration)
echo.
echo You can now:
echo 1. Deploy to Netlify by dragging this folder
echo 2. Or connect to GitHub repository
echo 3. Or use Netlify CLI: netlify deploy
echo.
pause
