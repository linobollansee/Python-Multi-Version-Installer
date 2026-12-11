
@echo off
setlocal EnableDelayedExpansion

title Python Multi-Version Installer

echo ========================================
echo       PYTHON VERSION INSTALLER
echo ========================================
echo.

set "versions=2.7 3.5 3.6 3.7 3.8 3.9 3.10 3.11 3.12 3.13 3.14 3.15"

set /a total=12
set /a count=0
set /a failed=0

for %%V in (%versions%) do (
    set /a count+=1

    echo.
    echo [!count!/%total%] Installing Python %%V...
    py install %%V

    if errorlevel 1 (
        echo [FAILED] Python %%V
        set /a failed+=1
    ) else (
        echo [SUCCESS] Python %%V
    )
)

echo.
echo ========================================
echo              SUMMARY
echo ========================================
echo Total versions: %total%
echo Failed: !failed!
echo.

if !failed! gtr 0 (
    echo Some installations failed.
) else (
    echo All installations completed!
)

echo.
echo Installed Python versions:
py list

echo.
pause
