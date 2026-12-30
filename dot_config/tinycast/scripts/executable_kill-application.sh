#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title Kill Application
# @raycast.mode silent
# @raycast.needsConfirmation false
# @raycast.argument1 { "type": "text", "placeholder": "app name" }
# @raycast.description Quit an app by process name (case-insensitive), force-kill after 3 s

name="$1"
if ! pgrep -ixq "$name"; then
  echo "No running app named \"$name\"" >&2
  exit 1
fi

pkill -ix "$name"
for _ in 1 2 3 4 5 6; do
  sleep 0.5
  pgrep -ixq "$name" || { echo "$name quit"; exit 0; }
done

pkill -9 -ix "$name"
echo "$name force-killed"
