# Simple test script to diagnose the issue
Write-Host "=== DIAGNOSTIC SCRIPT ===" -ForegroundColor Green
Write-Host "This script will test the filename fixing process step by step" -ForegroundColor Yellow

# Set execution policy
Write-Host "`n1. Setting execution policy..." -ForegroundColor Cyan
try {
    Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process -Force
    Write-Host "✓ Execution policy set successfully" -ForegroundColor Green
} catch {
    Write-Host "✗ Failed to set execution policy: $($_.Exception.Message)" -ForegroundColor Red
}

# Test file scanning
Write-Host "`n2. Testing file scanning..." -ForegroundColor Cyan
try {
    $testFiles = Get-ChildItem -Recurse -Filter "*.html" | Select-Object -First 5
    Write-Host "✓ Found $($testFiles.Count) test files" -ForegroundColor Green
    foreach ($file in $testFiles) {
        Write-Host "  - $($file.Name)" -ForegroundColor Gray
    }
} catch {
    Write-Host "✗ Failed to scan files: $($_.Exception.Message)" -ForegroundColor Red
}

# Test problematic files
Write-Host "`n3. Looking for files with # character..." -ForegroundColor Cyan
try {
    $problemFiles = Get-ChildItem -Recurse -Filter "*.html" | Where-Object { $_.Name -match '#' }
    Write-Host "Found $($problemFiles.Count) files with # character" -ForegroundColor Yellow
    foreach ($file in $problemFiles | Select-Object -First 3) {
        Write-Host "  - $($file.Name)" -ForegroundColor Gray
    }
} catch {
    Write-Host "✗ Failed to find problematic files: $($_.Exception.Message)" -ForegroundColor Red
}

# Test rename operation on one file
Write-Host "`n4. Testing rename operation..." -ForegroundColor Cyan
if ($problemFiles.Count -gt 0) {
    $testFile = $problemFiles[0]
    $originalName = $testFile.Name
    $newName = $originalName -replace ' #', ' No'
    
    Write-Host "Original: $originalName" -ForegroundColor Gray
    Write-Host "New: $newName" -ForegroundColor Gray
    
    if ($originalName -ne $newName) {
        try {
            Write-Host "Attempting rename..." -ForegroundColor Yellow
            Rename-Item -Path $testFile.FullName -NewName $newName -ErrorAction Stop
            Write-Host "✓ SUCCESS: Renamed test file" -ForegroundColor Green
            
            # Rename it back
            Write-Host "Renaming back to original..." -ForegroundColor Yellow
            Rename-Item -Path (Join-Path $testFile.Directory.FullName $newName) -NewName $originalName
            Write-Host "✓ Test completed successfully" -ForegroundColor Green
        } catch {
            Write-Host "✗ Rename failed: $($_.Exception.Message)" -ForegroundColor Red
            Write-Host "Error details:" -ForegroundColor Red
            Write-Host "  - Exception: $($_.Exception.GetType().FullName)" -ForegroundColor Red
            Write-Host "  - Message: $($_.Exception.Message)" -ForegroundColor Red
            Write-Host "  - Stack: $($_.Exception.StackTrace)" -ForegroundColor Red
        }
    } else {
        Write-Host "No changes needed for test file" -ForegroundColor Yellow
    }
} else {
    Write-Host "No problematic files found to test" -ForegroundColor Yellow
}

Write-Host "`n========================================" -ForegroundColor Green
Write-Host "DIAGNOSTIC COMPLETE" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host "`nPress ANY KEY to exit..." -ForegroundColor Yellow
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
