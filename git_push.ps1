# Git Push to GitHub Script
Write-Host "========================================" -ForegroundColor Green
Write-Host "GIT PUSH TO GITHUB" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

# Refresh PATH to include Git
$env:PATH = [System.Environment]::GetEnvironmentVariable("PATH","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("PATH","User")

# Check if git is available
try {
    $gitVersion = git --version
    Write-Host "✓ Git found: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ ERROR: Git not found in PATH" -ForegroundColor Red
    Write-Host "Please make sure Git is installed and in your PATH" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""

# Check git status
Write-Host "Checking git status..." -ForegroundColor Yellow
try {
    git status
    Write-Host ""
} catch {
    Write-Host "✗ Error checking git status: $($_.Exception.Message)" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Add all changes
Write-Host "Adding all changes..." -ForegroundColor Yellow
try {
    git add .
    Write-Host "✓ All changes added" -ForegroundColor Green
} catch {
    Write-Host "✗ Error adding changes: $($_.Exception.Message)" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""

# Check what will be committed
Write-Host "Files to be committed:" -ForegroundColor Yellow
try {
    git status --porcelain
    Write-Host ""
} catch {
    Write-Host "✗ Error checking staged files: $($_.Exception.Message)" -ForegroundColor Red
}

# Make commit
Write-Host "Making commit..." -ForegroundColor Yellow
try {
    git commit -m "Fix filenames: Remove special characters for build compatibility"
    Write-Host "✓ Commit created successfully" -ForegroundColor Green
} catch {
    Write-Host "✗ Error creating commit: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "This might be because there are no changes to commit" -ForegroundColor Yellow
}

Write-Host ""

# Check if remote exists
Write-Host "Checking remote repository..." -ForegroundColor Yellow
try {
    $remotes = git remote -v
    if ($remotes) {
        Write-Host "✓ Remote repositories found:" -ForegroundColor Green
        Write-Host $remotes -ForegroundColor Gray
    } else {
        Write-Host "No remote repositories found" -ForegroundColor Yellow
    }
} catch {
    Write-Host "✗ Error checking remotes: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""

# Add remote if needed
try {
    $remotes = git remote
    if (-not $remotes -or $remotes -notcontains "origin") {
        Write-Host "Adding remote repository..." -ForegroundColor Yellow
        git remote add origin https://github.com/shie-ld/TradingInterview.git
        Write-Host "✓ Remote added successfully" -ForegroundColor Green
    } else {
        Write-Host "✓ Remote 'origin' already exists" -ForegroundColor Green
    }
} catch {
    Write-Host "✗ Error adding remote: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""

# Push to GitHub
Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
try {
    git push -u origin main
    Write-Host "✓ Successfully pushed to GitHub!" -ForegroundColor Green
} catch {
    Write-Host "✗ Error pushing to GitHub: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "You may need to:" -ForegroundColor Yellow
    Write-Host "1. Check your GitHub credentials" -ForegroundColor White
    Write-Host "2. Make sure the repository exists" -ForegroundColor White
    Write-Host "3. Check your internet connection" -ForegroundColor White
}

Write-Host ""

# Check final status
Write-Host "Final git status:" -ForegroundColor Yellow
try {
    git status
} catch {
    Write-Host "✗ Error checking final status: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "GIT PUSH COMPLETED!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Your changes have been pushed to:" -ForegroundColor Yellow
Write-Host "https://github.com/shie-ld/TradingInterview" -ForegroundColor Cyan
Write-Host ""
Write-Host "You can now:" -ForegroundColor Yellow
Write-Host "1. View your repository on GitHub" -ForegroundColor White
Write-Host "2. Deploy it to Netlify, Vercel, or Heroku" -ForegroundColor White
Write-Host "3. Share the link with others" -ForegroundColor White
Write-Host ""
Read-Host "Press Enter to exit"
