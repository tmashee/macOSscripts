#!/bin/bash
# Purpose: Kill Microsoft AutoUpdate if it's running
# Logs actions to ~/Library/Logs/kill_microsoft_update.log

LOG="$HOME/Library/Logs/kill_microsoft_update.log"
timestamp() { date "+%Y-%m-%d %H:%M:%S"; }

for name in "Microsoft AutoUpdate" "Microsoft AutoUpdate Helper" "msupdate"; do
  if pgrep -x "$name" >/dev/null 2>&1; then
    echo "$(timestamp): Detected '$name'. Killing..." >> "$LOG"
    pkill -x "$name" || true
  fi
done

if pgrep -f "Microsoft AutoUpdate\.app/Contents/MacOS" >/dev/null 2>&1; then
  echo "$(timestamp): Detected MAU by path. Killing..." >> "$LOG"
  pkill -f "Microsoft AutoUpdate\.app/Contents/MacOS" || true
fi

exit 0
