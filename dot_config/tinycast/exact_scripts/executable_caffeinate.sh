#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title Caffeinate
# @raycast.mode silent
# @raycast.needsConfirmation false
# @raycast.argument1 { "type": "text", "placeholder": "minutes", "optional": true }
# @raycast.description Toggle keep-awake (Mac + display). With minutes: (re)start for that long.

if [ -n "$1" ] && [[ ! $1 =~ ^[0-9]+$ ]]; then
  echo "Minutes must be a whole number" >&2
  exit 1
fi

state="${TMPDIR:-/tmp}/tinycast-caffeinate" # "<pid> <end epoch, 0 = no limit>"
read -r pid _ 2>/dev/null <"$state"
if [ -n "$pid" ] && ps -p "$pid" -o comm= | grep -q 'caffeinate$'; then
  kill "$pid"
  rm -f "$state"
  if [ -z "$1" ]; then
    echo "Decaffeinated: Mac can sleep again"
    exit 0
  fi
fi

if [ -n "$1" ]; then
  nohup caffeinate -di -t $(($1 * 60)) >/dev/null 2>&1 &
  echo "$! $(($(date +%s) + $1 * 60))" >"$state"
  echo "Caffeinated for $1 min"
else
  nohup caffeinate -di >/dev/null 2>&1 &
  echo "$! 0" >"$state"
  echo "Caffeinated until toggled off"
fi
