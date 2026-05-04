@echo off
setlocal enabledelayedexpansion
cd /d c:\Users\HP\test\backend
echo Installing dependencies...
rmdir /s /q node_modules 2>nul
del package-lock.json 2>nul
"c:\Program Files\nodejs\npm.cmd" install
if errorlevel 1 (
    echo npm install failed
    pause
    exit /b 1
)
echo.
echo Starting server...
"c:\Program Files\nodejs\npm.cmd" start
pause


