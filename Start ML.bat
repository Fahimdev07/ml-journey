@echo off
title Start ML
cd /d "%~dp0"

echo Getting your latest work from GitHub (for example notebooks you saved from Colab)...
git pull --rebase --autostash
echo.

echo Opening Jupyter in your browser. Keep this black window open while you work.
echo When you are done: close the browser tab, then close this window.
echo.
call ".venv\Scripts\activate.bat"
jupyter lab --notebook-dir=notebooks
pause
