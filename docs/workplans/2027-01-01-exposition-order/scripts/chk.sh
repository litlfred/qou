# chk.sh base prefix
S=${SCRATCH}; B=$1; X=$2
(python3 scripts/fsh-guts-deletion-guard.py --base $B > $S/${X}A 2>&1; echo rc $? >> $S/${X}A) &
(bun run folio/pipeline/voice-leak-diff.ts --base $B > $S/${X}B 2>&1; echo rc $? >> $S/${X}B) &
(bash scripts/paper-preflight.sh --base $B > $S/${X}C 2>&1; echo rc $? >> $S/${X}C) &
(python3 scripts/strangler-ratchet-diff.py --fast --base $B > $S/${X}D 2>&1; echo rc $? >> $S/${X}D) &
(bash scripts/kg-update-check.sh --check --base $B > $S/${X}E 2>&1; echo rc $? >> $S/${X}E) &
wait; for x in A B C D E; do echo "== $x"; tail -7 $S/$X$x | cut -c1-260; done
