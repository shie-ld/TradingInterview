@echo off
echo Setting up Git and uploading to GitHub...

REM Refresh PATH to include Git
set PATH=%PATH%;C:\Program Files\Git\bin

REM Check if git is available
git --version
if %errorlevel% neq 0 (
    echo Git not found in PATH. Please install Git or add it to your PATH.
    pause
    exit /b 1
)

REM Configure git (you can change these values)
git config --global user.name "Rudra Dixit"
git config --global user.email "dixitrdxdixit@gmail.com"

REM Check git status
echo.
echo Checking git status...
git status

REM Make initial commit
echo.
echo Making initial commit...
git commit -m "Initial commit: Google Drive-style file explorer with directory structure viewer"

REM Show next steps
echo.
echo ========================================
echo SUCCESS! Your files are ready for GitHub
echo ========================================
echo.
echo Next steps:
echo 1. Go to https://github.com and create a new repository
echo 2. Copy the repository URL
echo 3. Run these commands (replace YOUR_USERNAME and REPO_NAME):
echo.
echo    git remote add origin https://github.com/shie-ld/TradingInterview.git
echo    git branch -M main
echo    git push -u origin main
echo.
echo Press any key to exit...
pause
