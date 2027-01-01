#!/usr/bin/env bash
# precommit-ts-escape-warn.sh — WARN (never block) when a commit touches a
# folio/**/*.ts block manifest containing unescaped LaTeX backslashes in string
# literals (`\mathrm`, `\tau`, `\times`, `\frac`, `\beta`, etc.).
#
# WHY THIS EXISTS (2026-12-30, issue #21695, owner directive 12:27-12:28Z)
# ------------------------------------------------------------------------
# Single-backslash LaTeX macros inside JS/TS `"..."` / `'...'` strings either
# crash `site-publish.yml` (`lean-kg-ingest.ts:307` `JSON.parse` on `title:`,
# #21695) or silently turn `\tau`, `\nu`, `\frac`, `\rho`, `\beta`, `\varphi`
# into ASCII control characters (`TAB`, `LF`, `FF`, `CR`, `BS`, `VT`) and strip
# backslashes from other macros (`"\mathrm"` -> `"mathrm"`).
#
# Governed by KG process `Process_PrecommitContentLint`
# (`processes/tools/precommit-content-lint.bpmn`, activity `Task_TsManifests`;
# skill `skills/local/precommit-content-lint.md`).
#
# WARN-ONLY, always exit 0, like every other precommit-*-warn hook dispatched by
# `scripts/pretooluse-bash-dispatch.sh`.
# bpmn-node: Task_TsManifests
set -u

payload="$(cat 2>/dev/null || true)"
cmd=""
if command -v jq >/dev/null 2>&1; then
  cmd="$(printf '%s' "$payload" | jq -r '.tool_input.command // empty' 2>/dev/null || true)"
fi
[ -z "$cmd" ] && cmd="$payload"

printf '%s' "$cmd" | grep -qE '(^|[;&|(])[[:space:]]*git[[:space:]]+(-[^[:space:]]+[[:space:]]+)*commit([[:space:]]|$)' || exit 0

root="$(git rev-parse --show-toplevel 2>/dev/null)" || exit 0
cd "$root" 2>/dev/null || exit 0

checker="$root/scripts/check-ts-string-escapes.py"
[ -f "$checker" ] || exit 0
command -v python3 >/dev/null 2>&1 || exit 0

hits="$(python3 -I "$checker" --staged 2>/dev/null)"
rc=$?
[ "$rc" -eq 0 ] || [ -z "$hits" ] && exit 0

{
  echo "⚠ ts-string-escapes: unescaped LaTeX backslash(es) in folio/**/*.ts string literal(s):"
  printf '%s\n' "$hits"
  echo '  In TypeScript string literals, write double backslashes (\\mathrm, \\tau, \\frac),'
  echo '  or single-backslash macros crash site-publish JSON.parse (#21695) / become control chars.'
  echo '  Check: python3 scripts/check-ts-string-escapes.py --staged  (warn-only hook)'
}
exit 0
