#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title Caffeinate
# @raycast.mode silent
# @raycast.needsConfirmation false
# @raycast.argument1 { "type": "text", "placeholder": "minutes", "optional": true }
# @raycast.description Keep the Mac and its display awake (until Decaffeinate without minutes)

if [ -n "$1" ] && [[ ! $1 =~ ^[0-9]+$ ]]; then
  echo "Minutes must be a whole number" >&2
  exit 1
fi

pidfile="${TMPDIR:-/tmp}/tinycast-caffeinate.pid"
[ -f "$pidfile" ] && kill "$(cat "$pidfile")" 2>/dev/null

if [ -n "$1" ]; then
  nohup caffeinate -di -t $(($1 * 60)) >/dev/null 2>&1 &
  msg="Awake for $1 min"
else
  nohup caffeinate -di >/dev/null 2>&1 &
  msg="Awake until Decaffeinate"
fi
echo $! >"$pidfile"
echo "$msg"
