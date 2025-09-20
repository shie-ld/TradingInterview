@echo off
echo ========================================
echo RECURSIVE FILENAME FIX
echo ========================================
echo This will fix filenames in all subdirectories
echo.

REM Enable delayed expansion
setlocal enabledelayedexpansion

set /a renamed=0
set /a errors=0

echo Starting recursive fix...
echo.

REM Process each subdirectory
for /d %%d in (*) do (
    echo Processing directory: %%d
    call :ProcessDirectory "%%d"
)

REM Process files in root directory
echo Processing root directory...
call :ProcessDirectory "."

echo.
echo ========================================
echo RECURSIVE FIX COMPLETED!
echo ========================================
echo Files renamed: !renamed!
echo Errors: !errors!
echo ========================================
echo.
pause
goto :eof

:ProcessDirectory
set "dirpath=%~1"
echo   Processing: %dirpath%

REM Fix files with # character
for %%f in ("%dirpath%\*#*.html") do (
    set "oldname=%%~nxf"
    set "newname=!oldname:#=No!"
    if not "!oldname!"=="!newname!" (
        echo     Renaming: !oldname!
        echo          To: !newname!
        ren "%%f" "!newname!" 2>nul
        if !errorlevel! equ 0 (
            echo     ✓ SUCCESS
            set /a renamed+=1
        ) else (
            echo     ✗ ERROR
            set /a errors+=1
        )
    )
)

REM Fix files with & character
for %%f in ("%dirpath%\*&*.html") do (
    set "oldname=%%~nxf"
    set "newname=!oldname:&=and!"
    if not "!oldname!"=="!newname!" (
        echo     Renaming: !oldname!
        echo          To: !newname!
        ren "%%f" "!newname!" 2>nul
        if !errorlevel! equ 0 (
            echo     ✓ SUCCESS
            set /a renamed+=1
        ) else (
            echo     ✗ ERROR
            set /a errors+=1
        )
    )
)

REM Fix files with : character
for %%f in ("%dirpath%\*:*.html") do (
    set "oldname=%%~nxf"
    set "newname=!oldname::=-!"
    if not "!oldname!"=="!newname!" (
        echo     Renaming: !oldname!
        echo          To: !newname!
        ren "%%f" "!newname!" 2>nul
        if !errorlevel! equ 0 (
            echo     ✓ SUCCESS
            set /a renamed+=1
        ) else (
            echo     ✗ ERROR
            set /a errors+=1
        )
    )
)

REM Fix files with ? character
for %%f in ("%dirpath%\*?*.html") do (
    set "oldname=%%~nxf"
    set "newname=!oldname:?=!"
    if not "!oldname!"=="!newname!" (
        echo     Renaming: !oldname!
        echo          To: !newname!
        ren "%%f" "!newname!" 2>nul
        if !errorlevel! equ 0 (
            echo     ✓ SUCCESS
            set /a renamed+=1
        ) else (
            echo     ✗ ERROR
            set /a errors+=1
        )
    )
)

REM Process subdirectories recursively
for /d %%s in ("%dirpath%\*") do (
    call :ProcessDirectory "%%s"
)
