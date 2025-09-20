@echo off
echo Fixing problematic filenames...

REM Find and rename files with # character
for /r %%f in (*#*) do (
    set "oldname=%%f"
    set "newname=!oldname:#=No!"
    if not "!oldname!"=="!newname!" (
        echo Renaming: %%~nxf
        ren "%%f" "!newname!"
    )
)

REM Find and rename files with & character
for /r %%f in (*&*) do (
    set "oldname=%%f"
    set "newname=!oldname:&=and!"
    if not "!oldname!"=="!newname!" (
        echo Renaming: %%~nxf
        ren "%%f" "!newname!"
    )
)

REM Find and rename files with : character
for /r %%f in (*:*) do (
    set "oldname=%%f"
    set "newname=!oldname::=-!"
    if not "!oldname!"=="!newname!" (
        echo Renaming: %%~nxf
        ren "%%f" "!newname!"
    )
)

REM Find and rename files with ? character
for /r %%f in (*?*) do (
    set "oldname=%%f"
    set "newname=!oldname:?=!"
    if not "!oldname!"=="!newname!" (
        echo Renaming: %%~nxf
        ren "%%f" "!newname!"
    )
)

REM Find and rename files with * character
for /r %%f in (*\**) do (
    set "oldname=%%f"
    set "newname=!oldname:*=!"
    if not "!oldname!"=="!newname!" (
        echo Renaming: %%~nxf
        ren "%%f" "!newname!"
    )
)

echo.
echo ========================================
echo Filename fixing completed!
echo ========================================
echo.
echo Check the output above for any errors.
echo.
pause
