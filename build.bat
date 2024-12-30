@echo off
REM Build script for Windows
REM Because even Windows users deserve to rescue princesses

echo.
echo ========================================
echo   BUILDING RESCUE PRINCESS IN PHP
echo ========================================
echo.

REM PHP is the only runtime requirement
where php >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo [ERROR] PHP is not installed or not in PATH!
    echo Please install PHP from https://www.php.net/
    echo.
    pause
    exit /b 1
)

REM Composer can generate an optimized autoloader, but the game also has its own.
where composer >nul 2>nul
if %ERRORLEVEL% equ 0 (
    echo Generating optimized Composer autoloader...
    call composer install --no-interaction --optimize-autoloader
    if %ERRORLEVEL% neq 0 (
        echo [ERROR] Composer install failed!
        pause
        exit /b 1
    )
) else (
    echo Composer is not installed; using the built-in autoloader.
)

echo.
echo Build complete!
echo.
echo ========================================
echo   BUILD SUCCESSFUL!
echo ========================================
echo.
echo You can now run the game with: run.bat
echo Or: php game.php
echo.
pause
