@echo off
title Save to GitHub
cd /d "%~dp0"

git add -A
git diff --cached --quiet
if %errorlevel%==0 (
    echo Nothing new to save. Everything is already on GitHub.
    echo.
    pause
    exit /b
)

set "msg="
set /p msg="What did you do today? (for example: week 1 numpy exercises) "
if "%msg%"=="" set "msg=Daily update"

git commit -q -m "%msg%"
git pull --rebase -q
if errorlevel 1 (
    echo.
    echo Could not get the latest work from GitHub. Your work is saved on this PC.
    echo Ask for help before trying again.
    pause
    exit /b
)
git push -q
if errorlevel 1 (
    echo.
    echo Could not upload to GitHub. Check your internet, then double-click this again.
    pause
    exit /b
)

echo.
echo Saved to GitHub! See it at https://github.com/Fahimdev07/ml-journey
echo.
pause
