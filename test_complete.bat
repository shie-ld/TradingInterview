@echo off
echo ========================================
echo COMPLETE STATIC VERSION TEST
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

REM Step 1: Generate static data
echo Step 1: Generating static directory structure...
if not exist "public" mkdir public
node generate_static_data.js
if %errorlevel% neq 0 (
    echo ERROR: Failed to generate static data
    pause
    exit /b 1
)
echo ✓ Static data generated successfully
echo.

REM Step 2: Copy files
echo Step 2: Preparing static files...
copy index_static.html index.html >nul
if exist "Courses" xcopy "Courses" "public\Courses" /E /I /Y >nul
if exist "Questions" xcopy "Questions" "public\Questions" /E /I /Y >nul
if exist "Firms" xcopy "Firms" "public\Firms" /E /I /Y >nul
echo ✓ Files copied successfully
echo.

REM Step 3: Check if files exist
echo Step 3: Verifying files...
if exist "index.html" (
    echo ✓ index.html exists
) else (
    echo ✗ index.html missing
)

if exist "public\directory.json" (
    echo ✓ public/directory.json exists
) else (
    echo ✗ public/directory.json missing
)

if exist "public\Courses" (
    echo ✓ public/Courses directory exists
) else (
    echo ✗ public/Courses directory missing
)

if exist "public\Questions" (
    echo ✓ public/Questions directory exists
) else (
    echo ✗ public/Questions directory missing
)

echo.

REM Step 4: Start test server
echo Step 4: Starting test server...
echo.
echo ========================================
echo TEST SERVER STARTING
echo ========================================
echo.
echo The static version will be available at:
echo http://localhost:3001
echo.
echo Test these features:
echo 1. File explorer loads correctly
echo 2. Search works across all files
echo 3. Recent files tracking works
echo 4. Starred files functionality works
echo 5. HTML files open when clicked
echo 6. Grid and list view toggle works
echo 7. Breadcrumb navigation works
echo.
echo Press Ctrl+C to stop the server when done testing
echo.

node test_server.js
