#!/bin/bash
# Mac version of Save to GitHub.bat: save everything and upload it to GitHub.
cd "$(dirname "$0")" || exit 1

git add -A
if git diff --cached --quiet; then
  echo "Nothing new to save. Everything is already on GitHub."
  exit 0
fi

read -r -p "What did you do today? (for example: week 1 numpy exercises) " msg
[ -z "$msg" ] && msg="Daily update"

git commit -q -m "$msg"
if ! git pull --rebase -q; then
  echo
  echo "Could not get the latest work from GitHub. Your work is saved on this Mac."
  echo "Ask for help before trying again."
  exit 1
fi
if ! git push -q; then
  echo
  echo "Could not upload to GitHub. Check your internet, then double-click this again."
  exit 1
fi

echo
echo "Saved to GitHub! See it at https://github.com/Fahimdev07/ml-journey"
