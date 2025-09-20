# Comprehensive filename fix script
Write-Host "Starting comprehensive filename fix..." -ForegroundColor Green

# Enable detailed error reporting
$ErrorActionPreference = "Continue"
$VerbosePreference = "Continue"

# Set execution policy for this session
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process -Force

Write-Host "Execution policy set to Bypass for this session" -ForegroundColor Yellow

# Function to safely rename a file
function Rename-FileSafely {
    param(
        [string]$FilePath,
        [string]$NewName
    )
    
    Write-Host "Attempting to rename: $(Split-Path $FilePath -Leaf)" -ForegroundColor Cyan
    Write-Host "  To: $NewName" -ForegroundColor Cyan
    
    try {
        $directory = Split-Path $FilePath -Parent
        $newPath = Join-Path $directory $NewName
        
        Write-Host "  Checking if target exists..." -ForegroundColor Gray
        if (Test-Path $newPath) {
            Write-Host "  Target already exists: $NewName" -ForegroundColor Yellow
            return $false
        }
        
        Write-Host "  Performing rename operation..." -ForegroundColor Gray
        Rename-Item -Path $FilePath -NewName $NewName -ErrorAction Stop
        Write-Host "✓ SUCCESS: Renamed $(Split-Path $FilePath -Leaf) -> $NewName" -ForegroundColor Green
        return $true
    }
    catch {
        Write-Host "✗ ERROR renaming $(Split-Path $FilePath -Leaf):" -ForegroundColor Red
        Write-Host "  Exception: $($_.Exception.Message)" -ForegroundColor Red
        Write-Host "  Error ID: $($_.FullyQualifiedErrorId)" -ForegroundColor Red
        Write-Host "  Category: $($_.CategoryInfo.Category)" -ForegroundColor Red
        return $false
    }
}

# Get all HTML files
Write-Host "`nScanning for HTML files..." -ForegroundColor Yellow
try {
    $htmlFiles = Get-ChildItem -Recurse -Filter "*.html" -ErrorAction Stop
    Write-Host "Found $($htmlFiles.Count) HTML files" -ForegroundColor Green
} catch {
    Write-Host "ERROR scanning for HTML files: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "Press any key to exit..."
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    exit 1
}

$renamedCount = 0
$errorCount = 0

Write-Host "`nProcessing $($htmlFiles.Count) HTML files..." -ForegroundColor Yellow

foreach ($file in $htmlFiles) {
    $originalName = $file.Name
    $newName = $originalName
    
    # Fix specific patterns
    $newName = $newName -replace ' #(\d+) ', ' No$1 '
    $newName = $newName -replace ' #', ' No'
    $newName = $newName -replace ' & ', ' and '
    $newName = $newName -replace ':', '-'
    $newName = $newName -replace '\?', ''
    $newName = $newName -replace '\*', ''
    $newName = $newName -replace '"', ''
    $newName = $newName -replace '<', 'lt'
    $newName = $newName -replace '>', 'gt'
    $newName = $newName -replace '\|', '-'
    $newName = $newName -replace '  +', ' '  # Replace multiple spaces with single space
    $newName = $newName.Trim()
    
    # Only process if name changed
    if ($originalName -ne $newName) {
        if (Rename-FileSafely -FilePath $file.FullName -NewName $newName) {
            $renamedCount++
        } else {
            $errorCount++
        }
    }
}

Write-Host "`n========================================" -ForegroundColor Green
Write-Host "COMPREHENSIVE FIX COMPLETED!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host "Files successfully renamed: $renamedCount" -ForegroundColor Green
Write-Host "Errors encountered: $errorCount" -ForegroundColor Red

# Show some examples
Write-Host "`nExample of fixed filenames:" -ForegroundColor Yellow
$examples = Get-ChildItem -Recurse -Filter "*.html" | Where-Object { $_.Name -match "No[0-9]" } | Select-Object -First 10
foreach ($example in $examples) {
    Write-Host "  $($example.Name)" -ForegroundColor Cyan
}

Write-Host "`nAll problematic characters have been fixed:" -ForegroundColor Green
Write-Host "  # -> No" -ForegroundColor White
Write-Host "  & -> and" -ForegroundColor White
Write-Host "  : -> -" -ForegroundColor White
Write-Host "  ? -> (removed)" -ForegroundColor White
Write-Host "  * -> (removed)" -ForegroundColor White
Write-Host "  \" -> (removed)" -ForegroundColor White
Write-Host "  < -> lt" -ForegroundColor White
Write-Host "  > -> gt" -ForegroundColor White
Write-Host "  | -> -" -ForegroundColor White

Write-Host "`n========================================" -ForegroundColor Green
Write-Host "SCRIPT COMPLETED - PRESS ANY KEY TO EXIT" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host "`nPress ANY KEY to close this window..." -ForegroundColor Yellow
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
