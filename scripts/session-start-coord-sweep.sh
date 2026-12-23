#!/usr/bin/env bash
# Session-start primer (SessionStart hook in .claude/settings.json).
#
# The primer is the platform's, cat-harness-tools/scripts/
# session-start-coord-sweep.sh: work-plan, interaction preferences, how far
# main moved, sibling sessions, running processes. qou's own sections (Lean
# artifact freshness, axiom gate liveness) are in scripts/session-start.d/,
# which the platform primer runs. qou's fork merged into it in
# cat-harness-tools PR 2715 and is in the Recycle Bin
# (fsh-guts/retired-scripts/t11-forks/); bean qou-aq9i.
#
# Never fails the session start: a missing platform is said, not fatal.
ROOT="$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel 2>/dev/null)" \
  || ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT" || exit 0
for c in "$ROOT/cat-harness-tools/scripts/session-start-coord-sweep.sh" \
         "$ROOT/folio-assistant/cat-harness-tools/scripts/session-start-coord-sweep.sh"; do
  if [ -f "$c" ] && grep -q 'session-start\.d' "$c"; then
    CLAUDE_PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$ROOT}" exec bash "$c" "$@"
  fi
done
echo "## Coord sweep"
echo
echo "_The platform is not mounted, so the session primer (cat-harness-tools/scripts/session-start-coord-sweep.sh) could not run. Run \`./scripts/mount-fsh-guts.sh\` (log: \`\${TMPDIR:-/tmp}/qou-mount-fsh-guts.log\`)._"
exit 0
