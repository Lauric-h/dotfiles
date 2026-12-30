#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title Caffeinate
# @raycast.mode silent
# @raycast.needsConfirmation false
# @raycast.description Toggle keep-awake (Mac + display)

pidfile="${TMPDIR:-/tmp}/tinycast-caffeinate.pid"
pid=$(cat "$pidfile" 2>/dev/null)
if [ -n "$pid" ] && ps -p "$pid" -o comm= | grep -q 'caffeinate$'; then
  kill "$pid"
  rm -f "$pidfile"
  echo "Decaffeinated: Mac can sleep again"
else
  nohup caffeinate -di >/dev/null 2>&1 &
  echo $! >"$pidfile"
  echo "Caffeinated"
fi
