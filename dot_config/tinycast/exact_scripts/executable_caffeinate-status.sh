#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title Caffeinate Status
# @raycast.mode silent
# @raycast.needsConfirmation false
# @raycast.description Show whether Caffeinate keeps the Mac awake, and for how long

state="${TMPDIR:-/tmp}/tinycast-caffeinate" # written by caffeinate.sh
read -r pid end 2>/dev/null <"$state"
if [ -z "$pid" ] || ! ps -p "$pid" -o comm= | grep -q 'caffeinate$'; then
  echo "Not caffeinated"
elif [ "$end" = 0 ]; then
  echo "Caffeinated until toggled off"
else
  echo "Caffeinated: $(((end - $(date +%s) + 59) / 60)) min left (until $(date -r "$end" +%H:%M))"
fi
