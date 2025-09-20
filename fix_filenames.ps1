# PowerShell script to fix problematic filenames
Write-Host "Finding and renaming files with special characters..." -ForegroundColor Green

# Function to sanitize filename
function Get-SafeFileName {
    param([string]$filename)
    
    # Replace problematic characters
    $safe = $filename -replace '#', 'No'
    $safe = $safe -replace '&', 'and'
    $safe = $safe -replace '<', 'lt'
    $safe = $safe -replace '>', 'gt'
    $safe = $safe -replace ':', '-'
    $safe = $safe -replace '"', ''
    $safe = $safe -replace '|', '-'
    $safe = $safe -replace '\?', ''
    $safe = $safe -replace '\*', ''
    $safe = $safe -replace '  ', ' '  # Replace double spaces with single space
    $safe = $safe.Trim()  # Remove leading/trailing spaces
    
    return $safe
}

# Get all files recursively
$files = Get-ChildItem -Recurse -File

$renamedCount = 0
$errorCount = 0

foreach ($file in $files) {
    $originalName = $file.Name
    $safeName = Get-SafeFileName $originalName
    
    # Only rename if the name actually changed
    if ($originalName -ne $safeName) {
        try {
            $newPath = Join-Path $file.Directory.FullName $safeName
            
            # Check if target file already exists
            if (Test-Path $newPath) {
                Write-Host "Skipping: $originalName (target already exists)" -ForegroundColor Yellow
                continue
            }
            
            # Rename the file
            Rename-Item -Path $file.FullName -NewName $safeName
            Write-Host "Renamed: $originalName -> $safeName" -ForegroundColor Green
            $renamedCount++
        }
        catch {
            Write-Host "Error renaming: $originalName - $($_.Exception.Message)" -ForegroundColor Red
            $errorCount++
        }
    }
}

Write-Host "`n========================================" -ForegroundColor Green
Write-Host "Rename operation completed!" -ForegroundColor Green
Write-Host "Files renamed: $renamedCount" -ForegroundColor Green
Write-Host "Errors: $errorCount" -ForegroundColor Red
Write-Host "========================================" -ForegroundColor Green

# Show some examples of renamed files
Write-Host "`nExample renames:" -ForegroundColor Yellow
$examples = Get-ChildItem -Recurse -File | Where-Object { $_.Name -match "No[0-9]" } | Select-Object -First 5
foreach ($example in $examples) {
    Write-Host "  $($example.Name)" -ForegroundColor Cyan
}

Read-Host "`nPress Enter to exit"
