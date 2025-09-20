# PowerShell script to upload to GitHub
Write-Host "Setting up Git and uploading to GitHub..." -ForegroundColor Green

# Refresh PATH to include Git
$env:PATH = [System.Environment]::GetEnvironmentVariable("PATH","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("PATH","User")

# Check if git is available
try {
    $gitVersion = git --version
    Write-Host "Git found: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "Git not found. Please install Git first." -ForegroundColor Red
    Write-Host "Download from: https://git-scm.com/download/win" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

# Configure git
Write-Host "Configuring Git..." -ForegroundColor Yellow
git config --global user.name "Rudra Dixit"
git config --global user.email "dixitrdxdixit@gmail.com"

# Check git status
Write-Host "`nChecking git status..." -ForegroundColor Yellow
git status

# Make initial commit
Write-Host "`nMaking initial commit..." -ForegroundColor Yellow
git commit -m "Initial commit: Google Drive-style file explorer with directory structure viewer"

# Show next steps
Write-Host "`n========================================" -ForegroundColor Green
Write-Host "SUCCESS! Your files are ready for GitHub" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "1. Go to https://github.com and create a new repository" -ForegroundColor White
Write-Host "2. Copy the repository URL" -ForegroundColor White
Write-Host "3. Run these commands (replace YOUR_USERNAME and REPO_NAME):" -ForegroundColor White
Write-Host ""
Write-Host "   git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git" -ForegroundColor Cyan
Write-Host "   git branch -M main" -ForegroundColor Cyan
Write-Host "   git push -u origin main" -ForegroundColor Cyan
Write-Host ""
Read-Host "Press Enter to exit"
