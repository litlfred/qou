#!/usr/bin/env bash
# lint-gates.sh — every language's linter, in one REPORT-ONLY ratchet.
#
# WHY THIS EXISTS
# ---------------
# Owner, 2026-11-28: linting is part of the development process for every
# language we use. Measured that day (lint baseline, bean qou-p52r), qou ran no
# lint at all: no clippy, no rustfmt, no ruff, no shellcheck, no actionlint, and
# no Lean environment linter. `lake exe runLinter MathlibExt` "passed" while
# checking ZERO declarations, because each community library's root module
# imports nothing — so the library-wide `#lint` the hygiene skill asks for had
# never run.
#
# NOT A PRE-MERGE GATE. Owner ruling 2026-11-27 (docs/coordination/owner-
# rulings.md): the only red gate before a merge is the JSON-LD KG publication
# check. This script runs AFTER the merge, on `main`, as part of the agent-run
# post-merge QA sweep — beside scripts/precision-gates.sh and
# scripts/check-sidecars.sh. It is also yours to run before committing, the way
# precision-gates.sh is. `.github/workflows/lint-report.yml` is the dispatch-
# only Actions route to the same script; it has no push or PR trigger.
#
# WHAT IT DOES
#   Runs each tool, reduces its output to counts, prints one table, and compares
#   each count with scripts/lint-baseline.json:
#     ruff        — ruff.toml's must-pass set (E9 F63 F7 F82 F401 F403), per rule
#     clippy      — `cargo clippy --workspace --all-targets` errors + warnings
#     rustfmt     — `cargo fmt --check`, files that would change
#     (shellcheck) `shellcheck -S error` over scripts/**/*.sh
#     actionlint  — .github/workflows, actionlint >= 1.7.12
#     eslint      — platform eslint config over tracked TS/JS (when installed)
#     lean-lint   — Batteries runLinter per community library (warm .lake only)
#     lean-bp     — scripts/lean-best-practices-lint.py CRITICAL findings
#     lean-sorry / lean-axiom — tokens outside comments and strings
#   A tool missing from the environment is SKIPPED with a note, never failed.
#
# THE LEAN AGGREGATOR IS GENERATED, NOT COMMITTED. runLinter lints the
# declarations of the module it is given plus that module's package, so it
# needs a module that imports the whole library. The script writes one per
# library into a temp symlink farm (the same shape as lean-overlay-env.sh — a
# partial LEAN_PATH root shadows its namespace, see lean-build-hygiene §2A),
# compiles it against the warm oleans with `lean` directly (never `lake
# build`), and runs runLinter on it. Nothing under folio/ is touched. Modules
# with no olean are left out and counted in the note.
#
# USAGE
#   scripts/lint-gates.sh                    # run everything, compare (~1-3 min warm)
#   scripts/lint-gates.sh --only ruff,clippy # a subset (tool names as above)
#   scripts/lint-gates.sh --list             # print the tool list and exit
#   scripts/lint-gates.sh --json out.json    # also write the counts as JSON
#   scripts/lint-gates.sh --write-baseline   # LOWER baseline entries to the
#                                            # current counts; add new keys
#
# EXIT CODE (a ratchet)
#   0  no count rose above its baseline (skipped tools and new keys never fail)
#   1  at least one count ROSE — a regression introduced since the baseline
#
# DO NOT MAKE A RED RUN GREEN BY RAISING A BASELINE. --write-baseline only ever
# lowers an existing entry. Fix the finding, or, for a finding that is right as
# written, suppress it at the site with the tool's own mechanism and a reason
# (`# noqa: F401  # re-export`, `#[allow(clippy::x)] // why`, `@[nolint x]`).
# When a count reaches 0, promote that rule to a hard error in its own tool
# config — that is the end state each row is draining towards.
set -uo pipefail

ROOT=$(git rev-parse --show-toplevel 2>/dev/null) || { echo "not a git repo"; exit 0; }
cd "$ROOT" || exit 0

BASELINE="$ROOT/scripts/lint-baseline.json"
PAPER_LEAN="folio/quantum-observable-universe/lean"
mapfile -t LEAN_LIBS < <(python3 "$ROOT/scripts/lib/qou_lean_libs.py" | grep -vx QOU)  # read from the lakefile
ACTIONLINT_MIN="1.7.12"
TOOLS=(ruff clippy rustfmt shellcheck actionlint eslint lean-lint lean-bp lean-sorry term-links lean-callouts internal-refs block-layout lean-refs lean-kg references-bib ts-string-escapes)

ONLY="" JSON_OUT="" WRITE_BASELINE=0
while [ $# -gt 0 ]; do
  case "$1" in
    --only) ONLY=",$2,"; shift 2 ;;
    --json) JSON_OUT="$2"; shift 2 ;;
    --write-baseline) WRITE_BASELINE=1; shift ;;
    --list) printf '%s\n' "${TOOLS[@]}"; exit 0 ;;
    -h|--help) sed -n '2,/^set -uo/p' "$0" | sed 's/^# \{0,1\}//; /^set -uo/d'; exit 0 ;;
    *) echo "lint-gates: unknown argument $1" >&2; exit 2 ;;
  esac
done
want() { [ -z "$ONLY" ] || [[ "$ONLY" == *",$1,"* ]]; }

command -v python3 >/dev/null || { echo "lint-gates: python3 is required to parse tool output — SKIPPED"; exit 0; }

export LEAN_NUM_THREADS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
       OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
NICE="nice -n 15"

WORK=$(mktemp -d "${TMPDIR:-/tmp}/lint-gates.XXXXXX")
trap 'rm -rf "$WORK"' EXIT
RESULTS="$WORK/results.tsv"   # key \t count-or-SKIP \t note
: > "$RESULTS"

put()  { printf '%s\t%s\t%s\n' "$1" "$2" "${3:-}" >> "$RESULTS"; }
skip() { put "$1" SKIP "$2"; }

# ---------------------------------------------------------------- ruff
run_ruff() {
  command -v ruff >/dev/null || { skip ruff "ruff not installed (pip install ruff)"; return; }
  ruff check --output-format json --exit-zero . > "$WORK/ruff.json" 2>"$WORK/ruff.err"
  python3 - "$WORK/ruff.json" >> "$RESULTS" <<'PY'
import json, sys, collections
groups = ["E9", "F63", "F7", "F82", "F401", "F403"]
c = collections.Counter({g: 0 for g in groups})
for f in json.load(open(sys.argv[1])):
    code = f.get("code") or "E9"          # a parse error has no code: count it as E9
    for g in groups:
        if code.startswith(g):
            c[g] += 1
            break
for g in groups:
    print(f"ruff:{g}\t{c[g]}\t")
PY
}

# ---------------------------------------------------------------- clippy
run_clippy() {
  command -v cargo >/dev/null || { skip clippy "cargo not installed"; return; }
  cargo clippy --version >/dev/null 2>&1 || { skip clippy "clippy component missing (rustup component add clippy)"; return; }
  local driver; driver=$(rustup which clippy-driver 2>/dev/null || command -v clippy-driver)
  # --cap-lints warn: a deny-by-default lint would otherwise stop the crate,
  # and every crate depending on it would go unchecked (hecke-engine's one
  # error hides hecke-engine-c's seven). Default levels come from clippy itself.
  "$driver" -W help 2>/dev/null | awk '$2=="deny"||$2=="forbid"{print $1}' > "$WORK/deny.txt"
  # Build scripts run, and hecke-engine-c's cbindgen build.rs rewrites its
  # committed include/hecke_engine.h. A report must not dirty the tree, so any
  # tracked file that was clean before the run and changed during it is put
  # back. (The header drift itself is real and is a separate finding.)
  git diff --name-only > "$WORK/dirty-before.lst"
  $NICE cargo clippy --workspace --all-targets --keep-going --message-format=json -- --cap-lints warn \
    > "$WORK/clippy.json" 2>"$WORK/clippy.err"
  git diff --name-only | grep -vxF -f "$WORK/dirty-before.lst" | while IFS= read -r f; do
    git checkout -q -- "$f" && echo "lint-gates: restored $f (rewritten by a cargo build script)" >&2
  done
  python3 - "$WORK/clippy.json" "$WORK/deny.txt" >> "$RESULTS" <<'PY'
import json, sys
deny = {l.strip().replace("-", "_") for l in open(sys.argv[2]) if l.strip()}
seen, err, warn = set(), 0, 0
for line in open(sys.argv[1]):
    try: m = json.loads(line)
    except ValueError: continue
    if m.get("reason") != "compiler-message": continue
    d = m["message"]
    if d["level"] not in ("warning", "error"): continue
    sp = [s for s in d["spans"] if s["is_primary"]]
    if not sp: continue                    # "N warnings emitted" summaries
    code = (d.get("code") or {}).get("code") or ""
    k = (code, sp[0]["file_name"], sp[0]["line_start"], sp[0]["column_start"])
    if k in seen: continue                 # lib + lib-test report the same site
    seen.add(k)
    if d["level"] == "error" or code.replace("-", "_") in deny: err += 1
    else: warn += 1
note = "" if deny else "deny list unavailable: deny-by-default lints counted as warnings"
print(f"clippy:error\t{err}\tdeny-by-default lints + compile errors {note}".rstrip())
print(f"clippy:warning\t{warn}\t")
PY
}

# ---------------------------------------------------------------- rustfmt
run_rustfmt() {
  command -v cargo >/dev/null || { skip rustfmt "cargo not installed"; return; }
  cargo fmt --version >/dev/null 2>&1 || { skip rustfmt "rustfmt component missing"; return; }
  cargo fmt --all --check > "$WORK/fmt.txt" 2>&1
  local n; n=$(grep -E '^Diff in ' "$WORK/fmt.txt" | sed -E 's/^Diff in (.*):[0-9]+:$/\1/' | sort -u | wc -l)
  put rustfmt:files "$n" "files cargo fmt would change"
}

# ---------------------------------------------------------------- shellcheck
run_shellcheck() {
  command -v shellcheck >/dev/null || { skip shellcheck "shellcheck not installed (pip install shellcheck-py)"; return; }
  git ls-files -z 'scripts/*.sh' > "$WORK/sh.lst"
  local n=0
  if [ -s "$WORK/sh.lst" ]; then
    n=$(xargs -0 shellcheck -S error -f gcc < "$WORK/sh.lst" 2>/dev/null | grep -c ': error: ')
  fi
  put shellcheck:error "$n" "shellcheck -S error, scripts/**/*.sh"
}

# ---------------------------------------------------------------- actionlint
run_actionlint() {
  command -v actionlint >/dev/null || { skip actionlint "actionlint not installed (>= $ACTIONLINT_MIN)"; return; }
  local v; v=$(actionlint --version 2>/dev/null | head -1 | sed 's/^v//')
  if [ "$(printf '%s\n%s\n' "$ACTIONLINT_MIN" "$v" | sort -V | head -1)" != "$ACTIONLINT_MIN" ]; then
    skip actionlint "actionlint $v < $ACTIONLINT_MIN"; return
  fi
  # The shellcheck/pyflakes integration is off: the count must not depend on what
  # else happens to be installed. shellcheck has its own row.
  local n; n=$(actionlint -oneline -shellcheck= -pyflakes= 2>/dev/null | grep -c .)
  put actionlint "$n" "actionlint $v"
}

# ---------------------------------------------------------------- eslint
run_eslint() {
  local plat="" cfg bin
  if [ -f scripts/lib/platform-root.sh ]; then
    # shellcheck source=lib/platform-root.sh
    . scripts/lib/platform-root.sh
    plat=$(qou_platform_root "$ROOT" 2>/dev/null) || plat=""
  fi
  cfg=${LINT_ESLINT_CONFIG:-${plat:+$plat/cat-harness-tools/eslint.config.mjs}}
  [ -n "$cfg" ] && [ -f "$cfg" ] || { skip eslint "platform eslint config not mounted (cat-harness-tools/eslint.config.mjs)"; return; }
  bin=""
  for b in "$ROOT/node_modules/.bin/eslint" "$plat/cat-harness-tools/node_modules/.bin/eslint"; do
    [ -x "$b" ] && { bin=$b; break; }
  done
  [ -n "$bin" ] || { skip eslint "eslint not installed (bun install)"; return; }
  git ls-files -z '*.ts' '*.tsx' '*.mts' '*.cts' '*.js' '*.mjs' '*.cjs' > "$WORK/js.lst"
  xargs -0 "$bin" -c "$cfg" --no-warn-ignored --format json < "$WORK/js.lst" > "$WORK/eslint.json" 2>"$WORK/eslint.err"
  python3 - "$WORK/eslint.json" >> "$RESULTS" <<'PY'
import json, sys
txt = open(sys.argv[1]).read()
# xargs may split the list across several eslint runs: one JSON array each.
dec, i, files = json.JSONDecoder(), 0, []
while i < len(txt):
    while i < len(txt) and txt[i].isspace(): i += 1
    if i >= len(txt): break
    arr, i = dec.raw_decode(txt, i); files += arr
print(f"eslint:error\t{sum(f['errorCount'] for f in files)}\t{len(files)} files")
print(f"eslint:warning\t{sum(f['warningCount'] for f in files)}\t")
PY
}

# ---------------------------------------------------------------- lean runLinter
run_lean_lint() {
  local build="$PAPER_LEAN/.lake/build/lib/lean"
  local rl="$ROOT/.lake/packages/batteries/.lake/build/bin/runLinter"
  if [ ! -f "$build/MathlibExt.olean" ]; then
    for L in "${LEAN_LIBS[@]}"; do skip "lean-lint:$L" "no warm .lake (bash scripts/lean-cache-restore.sh)"; done; return
  fi
  if [ ! -x "$rl" ]; then
    for L in "${LEAN_LIBS[@]}"; do skip "lean-lint:$L" "Batteries runLinter binary not built in .lake/packages/batteries"; done; return
  fi
  # shellcheck source=lean-direct-env.sh
  if ! . scripts/lean-direct-env.sh >/dev/null 2>&1; then
    for L in "${LEAN_LIBS[@]}"; do skip "lean-lint:$L" "lean toolchain from lean-toolchain not installed"; done; return
  fi
  local L f mod n miss ovl out
  for L in "${LEAN_LIBS[@]}"; do
    if [ ! -d "$build/$L" ]; then skip "lean-lint:$L" "no oleans for $L"; continue; fi
    ovl="$WORK/lean-$L"; mkdir -p "$ovl/$L"
    for f in "$build/$L"/*; do ln -s "$(cd "$(dirname "$f")" && pwd -P)/$(basename "$f")" "$ovl/$L/"; done
    n=0 miss=0
    : > "$ovl/$L/LintGatesAggregator.lean"
    while IFS= read -r f; do
      mod=${f#"$PAPER_LEAN"/}; mod=${mod%.lean}
      if [ -f "$build/$mod.olean" ]; then echo "import ${mod//\//.}" >> "$ovl/$L/LintGatesAggregator.lean"; n=$((n+1))
      else miss=$((miss+1)); fi
    done < <(git ls-files "$PAPER_LEAN/$L/*.lean")
    if ! LEAN_PATH="$ovl:$LEAN_PATH" $NICE lean -R "$ovl" "$ovl/$L/LintGatesAggregator.lean" \
         -o "$ovl/$L/LintGatesAggregator.olean" > "$ovl/compile.log" 2>&1; then
      skip "lean-lint:$L" "aggregator did not compile against the cache: $(head -c 160 "$ovl/compile.log" | tr '\n\t' '  ')"; continue
    fi
    out=$(cd "$ovl" && LEAN_PATH="$ovl:$LEAN_PATH" $NICE "$rl" "$L.LintGatesAggregator" 2>&1)
    local note="$n modules"; [ "$miss" -gt 0 ] && note="$note, $miss without an olean left out"
    if [[ "$out" =~ Found\ ([0-9]+)\ errors\ in\ ([0-9]+)\ declarations ]]; then
      put "lean-lint:$L" "${BASH_REMATCH[1]}" "$note, ${BASH_REMATCH[2]} decls"
    elif [[ "$out" == *"Linting passed"* ]]; then
      put "lean-lint:$L" 0 "$note"
    else
      skip "lean-lint:$L" "runLinter output not recognised: $(printf '%s' "$out" | tail -c 160 | tr '\n\t' '  ')"
    fi
  done
}

# ---------------------------------------------------------------- lean best-practices
run_lean_bp() {
  local tgt key
  for tgt in "$PAPER_LEAN/QOU" all-community; do
    key="lean-bp:QOU"; [ "$tgt" = all-community ] && key="lean-bp:community"
    $NICE python3 scripts/lean-best-practices-lint.py --package "$tgt" --fail-on none \
      --max-print 0 --json-out "$WORK/bp.json" > /dev/null 2>&1
    if [ -s "$WORK/bp.json" ]; then
      put "$key" "$(python3 -c 'import json,sys;print(json.load(open(sys.argv[1]))["severity_counts"]["critical"])' "$WORK/bp.json")" "critical findings"
    else
      skip "$key" "lean-best-practices-lint.py produced no report"
    fi
    rm -f "$WORK/bp.json"
  done
}

# ---------------------------------------------------------------- sorry / axiom
run_lean_sorry() {
  git ls-files -z '*.lean' > "$WORK/lean.lst"
  python3 - "$WORK/lean.lst" >> "$RESULTS" <<'PY'
import re, sys
files = [f for f in open(sys.argv[1], encoding="utf-8").read().split("\0") if f]
def code_only(s):
    """Drop `--` and nested `/- -/` comments (docstrings included) and strings."""
    out, i, n, depth = [], 0, len(s), 0
    while i < n:
        if depth == 0 and s.startswith("--", i):
            j = s.find("\n", i); i = n if j < 0 else j; continue
        if s.startswith("/-", i): depth += 1; i += 2; continue
        if depth and s.startswith("-/", i): depth -= 1; i += 2; continue
        if depth == 0 and s[i] == '"':
            j = i + 1
            while j < n and s[j] != '"': j += 2 if s[j] == "\\" else 1
            i = j + 1; continue
        if depth == 0 or s[i] == "\n": out.append(s[i])
        i += 1
    return "".join(out)
SORRY = re.compile(r"(?<![\w.'])sorry(?![\w.'])")
AXIOM = re.compile(r"(?m)^\s*(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|unsafe)\s+)*axiom\s")
s = a = 0
for f in files:
    try: t = code_only(open(f, encoding="utf-8", errors="replace").read())
    except OSError: continue
    s += len(SORRY.findall(t)); a += len(AXIOM.findall(t))
print(f"lean-sorry\t{s}\ttracked .lean, outside comments/strings")
print(f"lean-axiom\t{a}\ttracked .lean, `axiom` declarations")
PY
}

# ---------------------------------------------------------------- term links
# Defined terms whose first prose use in a block is not wrapped in :refterm
# (owner, 2026-11-28: "make it QA check"). scripts/link-defined-terms.py --apply
# fixes them; this row only lets the count fall.
run_term_links() {
  local n
  n=$(python3 "$ROOT/scripts/link-defined-terms.py" --count 2>"$WORK/term-links.err") \
    || { skip term-links:unlinked "link-defined-terms.py failed: $(head -1 "$WORK/term-links.err")"; return; }
  put term-links:unlinked "$n" "first uses of defined terms not wrapped in :refterm"
}

# ---------------------------------------------------------------- narrative links
# Owner rulings 2026-11-28 (docs/coordination/owner-rulings.md): narrative
# prose names no Lean declarations (lean.ref on the node carries them), and
# every internal chapter / section reference is a link.
run_lean_callouts() {
  local n
  n=$(python3 scripts/lean-callout-check.py --count 2>/dev/null) || { skip lean-callouts "checker failed"; return; }
  put lean-callouts "$n" "Lean declarations named in narrative .md"
}
run_internal_refs() {
  local n
  local papers=() d
  for d in folio/*/; do d="${d%/}"; [ -f "$d/${d##*/}.ts" ] && papers+=(--paper "$d"); done
  n=$(bun run folio-assistant-core/scripts/prose-references.ts "${papers[@]}" --audit unlinked --json 2>/dev/null \
    | python3 -c 'import json, sys; print(len(json.load(sys.stdin)))') || { skip internal-refs "checker failed"; return; }
  put internal-refs "$n" "unlinked Chapter/Section/Appendix references in .md"
}
# Owner, 2026-12-15: content blocks present structured content and never do
# their own layout. Headings, centring and font-size switches in a block body
# render louder than the real chapter and section titles
# (scripts/block-layout-check.py; --fix demotes them).
run_block_layout() {
  local n
  n=$(python3 -I scripts/block-layout-check.py --count 2>/dev/null) || { skip block-layout "checker failed"; return; }
  put block-layout "$n" "headings, centring or font sizes in content-block .md bodies"
}

# ---------------------------------------------------------------- lean.ref links
# Block lean.refs that name no declaration or module of the Lean sources, so
# the definition and volume indices cannot link them (gen-volume-indices.ts).
run_lean_refs() {
  command -v bun >/dev/null || { skip lean-refs "bun not installed"; return; }
  local n
  n=$($NICE bun scripts/gen-volume-indices.ts --unresolved-count 2>/dev/null | tail -1)
  [[ "$n" =~ ^[0-9]+$ ]] || { skip lean-refs "gen-volume-indices.ts failed"; return; }
  put lean-refs "$n" "block lean.refs that resolve to no Lean declaration or module"
}

# Library Lean modules with no node in the paper's knowledge graph: no block's
# lean.ref names the module or a declaration in it (scripts/lean-kg-coverage.py;
# ledger docs/audits/lean-kg-coverage.json). Owner, 2026-11-28.
run_lean_kg() {
  local out
  out=$($NICE python3 -I scripts/lean-kg-coverage.py --count 2>/dev/null) || { skip lean-kg:needs-block "lean-kg-coverage.py failed"; return; }
  put lean-kg:needs-block "$(printf '%s\n' "$out" | awk -F'\t' '$1=="lean-kg:needs-block"{print $2}')" "library Lean modules with no KG node (no block lean.ref)"
}

# The committed references.bib against what the bibliography generates
# (scripts/check-references-bib.ts; C9 story B6, bean qou-8tlx). Owner,
# 2026-12-15 card R4: keep references.bib committed and regenerate it, with
# this drift check reported here. 0 = current, 1 = drifted.
run_references_bib() {
  command -v bun >/dev/null || { skip references-bib "bun not installed"; return; }
  local rc
  $NICE bun scripts/check-references-bib.ts >/dev/null 2>&1; rc=$?
  case $rc in
    0) put references-bib 0 "references.bib matches the generated bibliography" ;;
    1) put references-bib 1 "references.bib has drifted: bun scripts/check-references-bib.ts --write" ;;
    *) skip references-bib "check-references-bib.ts could not run" ;;
  esac
}

# Unescaped LaTeX backslashes in folio/**/*.ts block-manifest strings (owner,
# 2026-12-30 12:27-12:28Z, issue #21695; Process_PrecommitContentLint).
# ts-string-escapes:title is locked at 0 (crashes site-publish JSON.parse);
# ts-string-escapes tracks all manifest strings (title + authorNotes/body).
run_ts_string_escapes() {
  local out t_cnt m_cnt
  out=$($NICE python3 -I "$ROOT/scripts/check-ts-string-escapes.py" --count 2>"$WORK/ts-escapes.err") \
    || { skip ts-string-escapes "check-ts-string-escapes.py failed: $(head -1 "$WORK/ts-escapes.err")"; return; }
  t_cnt=$(printf '%s\n' "$out" | awk -F'\t' '$1=="ts-string-escapes:title"{print $2}')
  m_cnt=$(printf '%s\n' "$out" | awk -F'\t' '$1=="ts-string-escapes"{print $2}')
  [[ "$t_cnt" =~ ^[0-9]+$ ]] && put ts-string-escapes:title "$t_cnt" "unescaped LaTeX backslashes in folio/**/*.ts title strings (crashes site-publish)"
  [[ "$m_cnt" =~ ^[0-9]+$ ]] && put ts-string-escapes "$m_cnt" "unescaped LaTeX backslashes across all folio/**/*.ts manifest strings"
}

want ruff       && run_ruff
want clippy     && run_clippy
want rustfmt    && run_rustfmt
want shellcheck && run_shellcheck
want actionlint && run_actionlint
want eslint     && run_eslint
want lean-lint  && run_lean_lint
want lean-bp    && run_lean_bp
want lean-sorry && run_lean_sorry
want term-links && run_term_links
want lean-callouts && run_lean_callouts
want internal-refs && run_internal_refs
want block-layout && run_block_layout
want lean-refs  && run_lean_refs
want references-bib && run_references_bib
want lean-kg    && run_lean_kg
want ts-string-escapes && run_ts_string_escapes

# ---------------------------------------------------------------- compare
python3 - "$RESULTS" "$BASELINE" "$WRITE_BASELINE" "${JSON_OUT:-}" <<'PY'
import json, os, sys
res_path, base_path, write, json_out = sys.argv[1], sys.argv[2], sys.argv[3] == "1", sys.argv[4]
rows = [l.rstrip("\n").split("\t") for l in open(res_path) if l.strip()]
base = json.load(open(base_path)) if os.path.exists(base_path) else {}
counts = base.get("counts", {})
rose = []
w = max([len(r[0]) for r in rows] + [4])
print(f"\n{'tool'.ljust(w)}  {'count':>7}  {'base':>7}  status    note")
print(f"{'-'*w}  {'-'*7}  {'-'*7}  --------  ----")
for key, val, note in rows:
    b = counts.get(key)
    bs = "-" if b is None else str(b)
    if val == "SKIP":
        st = "skipped"
    else:
        v = int(val)
        if b is None: st = "new"
        elif v > b: st = "ROSE"; rose.append((key, b, v))
        elif v < b: st = "drained"
        else: st = "ok"
    print(f"{key.ljust(w)}  {val:>7}  {bs:>7}  {st:<8}  {note}")
measured = {k: int(v) for k, v, _ in rows if v != "SKIP"}
if json_out:
    json.dump({"counts": measured, "skipped": {k: n for k, v, n in rows if v == "SKIP"}},
              open(json_out, "w"), indent=2, sort_keys=True)
if write:
    new = dict(counts)
    for k, v in measured.items():
        new[k] = v if k not in new else min(new[k], v)   # lower only, never raise
    base["counts"] = dict(sorted(new.items()))
    with open(base_path, "w") as fh:
        json.dump(base, fh, indent=2); fh.write("\n")
    print(f"\nlint-gates: baseline written to {os.path.relpath(base_path)} (entries only lowered or added)")
print()
if rose:
    for k, b, v in rose:
        print(f"lint-gates: REGRESSION {k}: {b} -> {v}. Fix the new findings; never raise the baseline.")
    sys.exit(1)
drained = [k for k, v, _ in rows if v != "SKIP" and k in counts and int(v) < counts[k]]
if drained:
    print("lint-gates: drained below baseline: " + ", ".join(drained) +
          " — lower it with --write-baseline so the gain is kept.")
print("lint-gates: no count rose above its baseline (report-only; skipped tools never fail).")
PY
