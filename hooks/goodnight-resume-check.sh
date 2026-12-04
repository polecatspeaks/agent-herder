#!/bin/sh
# SessionStart hook: announce a /goodnight resume packet if one exists.
# The packet is written by your own end-of-session routine (the originating project
# uses a "goodnight" skill, not shipped here; see templates/worked-resume-packet.md) when a session
# closes with agents still in flight. Background agents die with their session, so the
# packet is a re-dispatch spec the next session must read FIRST.
# Where the packet lives: set HERDER_RESUME_PACKET to match wherever your routine
# writes it. The default is a file inside the project.
packet="${HERDER_RESUME_PACKET:-${CLAUDE_PROJECT_DIR:-$PWD}/.claude/resume-packet.md}"
if [ -f "$packet" ]; then
  echo "[goodnight] RESUME PACKET FOUND from the previous session: $packet"
  echo "[goodnight] Unfinished work is recorded there. Read it FIRST, fold it into the"
  echo "[goodnight] working-state memory, re-dispatch what it names, then DELETE the packet."
fi
exit 0
