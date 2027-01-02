#!/usr/bin/env bash
# Session-start section: activate tracked `.githooks/` (warn-only pre-commit
# authoring checks, including the 5-volume voice-leak ratchet). Idempotent across
# main clones and linked git worktrees.
# bpmn-node: Task_MdProse
set -u

repo_root="$(git rev-parse --show-toplevel 2>/dev/null)" || exit 0
[ -d "$repo_root/.githooks" ] || exit 0

current="$(git config --get core.hooksPath 2>/dev/null || true)"
if [ "$current" != ".githooks" ]; then
  if git config core.hooksPath .githooks 2>/dev/null; then
    echo "**Git hooks:** enabled \`core.hooksPath=.githooks\` (warn-only authoring pre-commit voice-leak check)."
    echo
  fi
fi
exit 0
