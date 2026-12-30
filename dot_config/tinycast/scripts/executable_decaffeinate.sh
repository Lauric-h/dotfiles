#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title Decaffeinate
# @raycast.mode silent
# @raycast.needsConfirmation false
# @raycast.description Let the Mac sleep again

pidfile="${TMPDIR:-/tmp}/tinycast-caffeinate.pid"
if [ -f "$pidfile" ] && kill "$(cat "$pidfile")" 2>/dev/null; then
  echo "Mac can sleep again"
else
  echo "Not caffeinated"
fi
rm -f "$pidfile"
