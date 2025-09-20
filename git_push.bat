@echo off
echo ========================================
echo GIT PUSH TO GITHUB
echo ========================================
echo.

REM Refresh PATH to include Git
set PATH=%PATH%;C:\Program Files\Git\bin

REM Check if git is available
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Git not found in PATH
    echo Please make sure Git is installed
    pause
    exit /b 1
)

echo Git found, proceeding with operations...
echo.

REM Check git status
echo Checking git status...
git status
echo.

REM Add all changes
echo Adding all changes...
git add .
echo.

REM Check what will be committed
echo Files to be committed:
git status --porcelain
echo.

REM Make commit
echo Making commit...
git commit -m "Fix filenames: Remove special characters for build compatibility"
echo.

REM Check if remote exists
echo Checking remote repository...
git remote -v
echo.

REM Add remote if it doesn't exist
if %errorlevel% neq 0 (
    echo Adding remote repository...
    git remote add origin https://github.com/shie-ld/TradingInterview.git
    echo.
)

REM Push to GitHub
echo Pushing to GitHub...
git push -u origin main
echo.

REM Check final status
echo Final git status:
git status
echo.

echo ========================================
echo GIT PUSH COMPLETED!
echo ========================================
echo.
echo Your changes have been pushed to:
echo https://github.com/shie-ld/TradingInterview
echo.
echo You can now:
echo 1. View your repository on GitHub
echo 2. Deploy it to Netlify, Vercel, or Heroku
echo 3. Share the link with others
echo.
pause
