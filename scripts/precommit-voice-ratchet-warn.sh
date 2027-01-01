#!/usr/bin/env bash
# precommit-voice-ratchet-warn.sh — WARN (never block) when a commit would add
# a voice leak (Lean talk, backticked identifiers, first person, premature q,
# forward links, or L5 internal-jargon / audit-meta wording) to a content block
# across any of the 5 `folio/meqou-*` volumes (or legacy
# `folio/quantum-observable-universe`).
#
# bpmn-node: Task_MdProse
#
# MODES
# -----
# 1. PreToolUse JSON stdin mode (default, invoked by
#    `scripts/pretooluse-bash-dispatch.sh`): reads hook JSON from stdin, checks
#    whether the command is `git commit`, and inspects staged + modified +
#    untracked `.md` blocks.
# 2. Direct git pre-commit hook mode (`--git-hook`, invoked by
#    `.githooks/pre-commit`): reads NO stdin and inspects ONLY staged `.md`
#    blocks (`git diff --cached --name-only --diff-filter=ACMR`).
#
# SCOPE & SPEED: passes `--dirs` and `--files` to `voice-leak-ratchet.ts` so
# only the touched blocks (with their volume's reading order) are scanned.
# Runs in ~0.3 s when `.md` blocks are touched, and <20 ms otherwise.
#
# WARN-ONLY, always exit 0, like every other precommit-*-warn hook here.
set -u

git_hook_mode=0
if [ "${1:-}" = "--git-hook" ]; then
  git_hook_mode=1
fi

if [ "$git_hook_mode" = 0 ]; then
  payload="$(cat 2>/dev/null || true)"
  cmd=""
  if command -v jq >/dev/null 2>&1; then
    cmd="$(printf '%s' "$payload" | jq -r '.tool_input.command // empty' 2>/dev/null || true)"
  fi
  [ -z "$cmd" ] && cmd="$payload"

  printf '%s' "$cmd" | grep -qE '(^|[;&|(])[[:space:]]*git[[:space:]]+(-[^[:space:]]+[[:space:]]+)*commit([[:space:]]|$)' || exit 0
fi

cd "$(git rev-parse --show-toplevel 2>/dev/null)" 2>/dev/null || exit 0

vol_md_re='^folio/(quantum-observable-universe|meqou-[^/]+)/.*\.md$'
if [ "$git_hook_mode" = 1 ]; then
  touched="$(git diff --cached --name-only --diff-filter=ACMR 2>/dev/null \
    | grep -E "$vol_md_re" | sort -u)"
else
  touched="$({ git diff --cached --name-only --diff-filter=ACMR; \
               git diff --name-only --diff-filter=ACMR; \
               git ls-files --others --exclude-standard; } 2>/dev/null \
    | grep -E "$vol_md_re" | sort -u)"
fi
[ -z "$touched" ] && exit 0

ratchet="folio/pipeline/voice-leak-ratchet.ts"
[ -f "$ratchet" ] || exit 0
command -v bun >/dev/null 2>&1 || exit 0

touched_dirs="$(printf '%s\n' "$touched" | awk -F/ '{print $1 "/" $2}' | sort -u | paste -sd, -)"
touched_csv="$(printf '%s\n' "$touched" | paste -sd, -)"

grown="$(bun run "$ratchet" --dirs "$touched_dirs" --files "$touched_csv" 2>/dev/null | sed -n 's/^NEW  //p')"
[ -z "$grown" ] && exit 0

hits=""
while IFS= read -r line; do
  f="${line%%  *}"
  printf '%s\n' "$touched" | grep -qxF "$f" && hits="${hits}  ${line}"$'\n'
done <<< "$grown"
[ -z "$hits" ] && exit 0

emit() {
  echo "⚠ voice-leak ratchet: this commit adds leak counts above the locked baseline:"
  printf '%s' "$hits"
  echo "  Restate the sentence in scholarly third-person mathematical/physical prose;"
  echo "  move Lean names, audit/meta-drafting notes, and witness paths to the block's"
  echo "  .ts authorNotes. Never raise the baseline."
  echo "  Check: bun run folio/pipeline/voice-leak-ratchet.ts  (warn-only hook)"
}

if [ "$git_hook_mode" = 1 ]; then
  emit >&2
else
  emit
fi
exit 0
