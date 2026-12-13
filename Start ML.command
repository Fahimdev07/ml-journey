#!/bin/bash
# Mac version of Start ML.bat: get the latest work from GitHub, then open VS Code.
cd "$(dirname "$0")" || exit 1

echo "Getting your latest work from GitHub (for example work saved on the desktop)..."
if git pull --rebase --autostash; then
  echo
  echo "Up to date. Opening VS Code..."
  code . notebooks/00_start_here.ipynb
  echo "You can close this window."
else
  echo
  echo "Could not get the latest work from GitHub. Your work on this Mac is safe."
  echo "Check your internet, or ask for help before trying again."
fi
