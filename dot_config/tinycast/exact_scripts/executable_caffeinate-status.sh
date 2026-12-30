#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title Caffeinate Status
# @raycast.mode silent
# @raycast.needsConfirmation false
# @raycast.description Show whether Caffeinate keeps the Mac awake

pid=$(cat "${TMPDIR:-/tmp}/tinycast-caffeinate.pid" 2>/dev/null) # written by caffeinate.sh
if [ -n "$pid" ] && ps -p "$pid" -o comm= | grep -q 'caffeinate$'; then
  echo "Caffeinated"
else
  echo "Not caffeinated"
fi
