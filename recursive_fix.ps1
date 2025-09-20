# Recursive filename fix script for nested directories
Write-Host "=== RECURSIVE FILENAME FIX ===" -ForegroundColor Green
Write-Host "This script will fix filenames in all subdirectories" -ForegroundColor Yellow

# Set execution policy
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process -Force
Write-Host "✓ Execution policy set" -ForegroundColor Green

# Function to fix a single filename
function Fix-FileName {
    param([string]$FilePath)
    
    $originalName = Split-Path $FilePath -Leaf
    $directory = Split-Path $FilePath -Parent
    $newName = $originalName
    
    # Apply all fixes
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
    $newName = $newName -replace '  +', ' '
    $newName = $newName.Trim()
    
    return $newName
}

# Function to process a directory recursively
function Process-Directory {
    param([string]$DirectoryPath)
    
    Write-Host "`nProcessing directory: $DirectoryPath" -ForegroundColor Cyan
    
    # Get all HTML files in current directory
    try {
        $files = Get-ChildItem -Path $DirectoryPath -Filter "*.html" -ErrorAction Stop
        Write-Host "  Found $($files.Count) HTML files" -ForegroundColor Gray
        
        foreach ($file in $files) {
            $originalName = $file.Name
            $newName = Fix-FileName -FilePath $file.FullName
            
            if ($originalName -ne $newName) {
                Write-Host "  Renaming: $originalName" -ForegroundColor Yellow
                Write-Host "       To: $newName" -ForegroundColor Yellow
                
                try {
                    $newPath = Join-Path $file.Directory.FullName $newName
                    if (Test-Path $newPath) {
                        Write-Host "    ⚠ Target already exists, skipping" -ForegroundColor Red
                        continue
                    }
                    
                    Rename-Item -Path $file.FullName -NewName $newName -ErrorAction Stop
                    Write-Host "    ✓ SUCCESS" -ForegroundColor Green
                    $script:renamedCount++
                } catch {
                    Write-Host "    ✗ ERROR: $($_.Exception.Message)" -ForegroundColor Red
                    $script:errorCount++
                }
            }
        }
    } catch {
        Write-Host "  ✗ Error processing directory: $($_.Exception.Message)" -ForegroundColor Red
    }
    
    # Process subdirectories
    try {
        $subdirs = Get-ChildItem -Path $DirectoryPath -Directory -ErrorAction Stop
        foreach ($subdir in $subdirs) {
            Process-Directory -DirectoryPath $subdir.FullName
        }
    } catch {
        Write-Host "  ✗ Error getting subdirectories: $($_.Exception.Message)" -ForegroundColor Red
    }
}

# Initialize counters
$script:renamedCount = 0
$script:errorCount = 0

# Start processing from current directory
$currentDir = Get-Location
Write-Host "Starting from: $currentDir" -ForegroundColor Green

# Process the root directory and all subdirectories
Process-Directory -DirectoryPath $currentDir

# Show results
Write-Host "`n========================================" -ForegroundColor Green
Write-Host "RECURSIVE FIX COMPLETED!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host "Files successfully renamed: $($script:renamedCount)" -ForegroundColor Green
Write-Host "Errors encountered: $($script:errorCount)" -ForegroundColor Red

# Show some examples of fixed files
Write-Host "`nExample of fixed files:" -ForegroundColor Yellow
$examples = Get-ChildItem -Recurse -Filter "*.html" | Where-Object { $_.Name -match "No[0-9]" } | Select-Object -First 5
if ($examples) {
    foreach ($example in $examples) {
        Write-Host "  $($example.Name)" -ForegroundColor Cyan
    }
} else {
    Write-Host "  No examples found (may need to check subdirectories)" -ForegroundColor Gray
}

Write-Host "`n========================================" -ForegroundColor Green
Write-Host "PRESS ANY KEY TO EXIT" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
