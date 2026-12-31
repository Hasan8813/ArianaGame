@echo off
setlocal
title ArianaGame Compiler
color 0B

cd /d "%~dp0"
cls

echo ========================================
echo          ARIANA GAME COMPILER
echo ========================================
echo.

if not exist "qawno\pawncc.exe" (
echo [ERROR] Compiler not found!
goto FAILED
)

if not exist "gamemodes\ArianaGame.pwn" (
echo [ERROR] Source file not found!
goto FAILED
)

echo [INFO] Compiling ArianaGame.pwn...
echo.

if exist "gamemodes\ArianaGame.amx" del /q "gamemodes\ArianaGame.amx"

"qawno\pawncc.exe" "gamemodes\ArianaGame.pwn" "-ogamemodes\ArianaGame.amx"

set "RESULT=%ERRORLEVEL%"

echo.
echo ========================================

if not "%RESULT%"=="0" goto FAILED

if not exist "gamemodes\ArianaGame.amx" goto FAILED

echo [SUCCESS] Compilation completed!
echo [OUTPUT] gamemodes\ArianaGame.amx
echo ========================================
pause
exit /b 0

:FAILED
echo [FAILED] Compilation failed!
echo ========================================
pause
exit /b 1