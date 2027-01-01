#!/usr/bin/env bash
# lean-shadow-verify.sh — verify a .lean file against the library SOURCE, not
# against whatever the restored olean cache happens to hold.
#
# WHY THIS EXISTS
#
# `lean`-direct verification (AGENTS.md §"VERIFY a single file with
# lean-direct") checks a file against the restored `lake-cache/qou-<slug>`
# olean tree.  That tree is a SNAPSHOT.  When a library signature moves after
# the snapshot was taken, a content-block file that calls the OLD signature
# still compiles — `exit 0` — while being red against the source it names.
#
# Measured, 2026-09-05: the cache was built 2026-08-30; commit 794c34897d7
# (2026-09-03) retyped `SeminormalRep.wtrace`'s genericity hypothesis from
# `q ^ 2 ≠ 1` to `GenericParameter.NotRootOfUnity q` across seven library
# consumers.  `descartes-knot-eigenbasis.lean` is a content-block sibling, was
# not among them, kept passing `q ^ 2 ≠ 1`, recorded `exit 0`, and landed on
# main broken.  This script reproduces the two errors in ~2 minutes.
#
# At the time of writing, 305 QOU modules had both a prebuilt olean and a
# source change since the snapshot, so the blind spot is not specific to that
# file.  Bean `qou-56qy`.
#
# WHAT IT DOES
#
#   1. copies the QOU olean tree into a shadow dir (Lean resolves a module
#      from the first LEAN_PATH root holding that package directory, so the
#      shadow must be complete, not a sparse overlay);
#   2. computes the modules whose SOURCE changed since the tree was built,
#      plus everything in the targets' import cone that transitively depends
#      on one, in topological order;
#   3. rebuilds exactly those from source into the shadow;
#   4. runs `lean` on the targets against the shadow.
#
# Mathlib is untouched — only the QOU package is rebuilt, which is why this is
# minutes rather than the 40-minute `lake build` storm.  It never invokes
# `lake`, so it cannot evict the restored cache.
#
# USAGE
#   scripts/lean-shadow-verify.sh <file.lean> [<file.lean> ...]
#   SHADOW=/path/to/reuse scripts/lean-shadow-verify.sh <file.lean>
#
# The shadow is ~2.3 GB.  It is removed on exit unless SHADOW is set, in which
# case it is kept and reused (the rebuild is skipped if it is already current).

set -uo pipefail

ROOT=$(git rev-parse --show-toplevel)
PKG="$ROOT/folio/quantum-observable-universe/lean"
export PATH="$HOME/.elan/bin:$PATH"

# A bare `lean` does NOT apply the lakefile's [leanOptions].  That is not
# cosmetic: `autoImplicit` defaults TRUE in `lean` and is set FALSE in both
# lakefiles, so bare lean-direct silently auto-binds unbound identifiers that
# Lake rejects.  Measured 2026-09-05 on QOU/MassTheory/AtomWordShadow.lean,
# same file and same LEAN_PATH: `lean` exit 0 / 0 errors,
# `lean -DautoImplicit=false` exit 1 / 6 errors.  `-s 65536` mirrors the paper
# lakefile's moreLeanArgs.  Bean `qou-56qy`.
LEAN_OPTS="${LEAN_OPTS:--DautoImplicit=false -s 65536}"

[ $# -ge 1 ] || { echo "usage: $0 <file.lean> [...]" >&2; exit 2; }

# WHERE THE QOU OLEANS ARE depends on how the tree was built, and the two
# locations are not interchangeable.  A per-paper `cd $PKG && lake build` writes
# under $PKG/.lake; the `lake-cache/qou-<slug>` restore documented in AGENTS.md
# §"Agents building Lean in a sandbox" seeds the ROOT workspace at $ROOT/.lake.
# Measured 2026-09-05 on a correctly-restored container: 2442 QOU oleans at the
# root, 0 at the per-paper path.  Hardcoding the per-paper path therefore made
# this script exit 2 on exactly the tree it exists to verify against.
#
# ...but "first candidate WITH a QOU/ dir" is not the same test as "the restored
# tree", and what breaks it is the DEFAULT state of a fresh session here.
#
# Measured 2026-09-08.  The cache was restored to the ROOT (2442 QOU oleans),
# and `scripts/lean-build-bg.sh` -- started by a SessionStart hook -- was running
# `lake build` with cwd = $PKG, filling the PAPER tree from scratch.  So the
# paper path HAD a QOU/ dir, the loop took it, and it held exactly TWO oleans.
# The rebuild set was computed against that, and the run died on the first
# Mathlib-importing module.  Watched over the next few minutes the same tree went
# 2 -> 17 QOU oleans and 2352 -> 2950 mathlib oleans: not a stale stub, a tree
# mid-build.  It is present, incomplete, and CHANGING, and "has a QOU/ dir"
# cannot tell that from a restored cache.
#
# So pick by COMPLETENESS, not by order.  This is also the criterion that is
# right in BOTH directions -- see the PKGROOTS note below, where the same
# disagreement runs the other way.  $OLEANS may be set to override.
#
# LIMITATION, stated because it is real: the count is a snapshot of a tree
# another process may be writing.  It is the right call at the moment it is
# taken, and a build that finishes mid-run can make it the wrong one.  Hence the
# warning below -- AGENTS.md §"QUIESCE THE SESSIONSTART BUILD" is the actual fix.
if pgrep -f 'lake build' >/dev/null 2>&1; then
  echo "WARNING: a 'lake build' is running (likely scripts/lean-build-bg.sh from" >&2
  echo "  the SessionStart hook).  It writes into an olean tree this script reads," >&2
  echo "  so the counts below are a snapshot of a MOVING target.  Prefer to let it" >&2
  echo "  finish, or pass OLEANS=<dir> explicitly." >&2
fi
QOU_LIBS=()
for _lb in $(python3 "$(dirname "$0")/lib/qou_lean_libs.py"); do  # read from the lakefile
  [ -d "$PKG/$_lb" ] && QOU_LIBS+=("$_lb")
done
[ "${#QOU_LIBS[@]}" -gt 0 ] || QOU_LIBS=("QOU")

if [ -z "${OLEANS:-}" ]; then
  _best_n=-1
  for cand in "$PKG/.lake/build/lib/lean" "$ROOT/.lake/build/lib/lean"; do
    _has_any=0
    _n=0
    for _lb in "${QOU_LIBS[@]}"; do
      if [ -d "$cand/$_lb" ]; then
        _has_any=1
        _c_lb=$(find "$cand/$_lb" -name '*.olean' -size +0 2>/dev/null | wc -l)
        _n=$((_n + _c_lb))
      fi
    done
    [ "$_has_any" -eq 1 ] || continue
    if [ "$_n" -gt "$_best_n" ]; then _best_n=$_n; OLEANS="$cand"; fi
  done
  [ -n "${OLEANS:-}" ] && echo "olean tree chosen by count: $_best_n oleans across ${QOU_LIBS[*]}"
fi
_oleans_ok=0
if [ -n "${OLEANS:-}" ]; then
  for _lb in "${QOU_LIBS[@]}"; do [ -d "$OLEANS/$_lb" ] && _oleans_ok=1; done
fi
[ "$_oleans_ok" -eq 1 ] || {
  echo "no restored olean tree with any of (${QOU_LIBS[*]}) — looked in:" >&2
  echo "  $PKG/.lake/build/lib/lean" >&2
  echo "  $ROOT/.lake/build/lib/lean" >&2
  echo "restore lake-cache first (AGENTS.md §'Agents building Lean in a sandbox')," >&2
  echo "or set OLEANS=<dir containing QOU/>" >&2
  exit 2
}
echo "olean tree: $OLEANS"

KEEP=1
if [ -z "${SHADOW:-}" ]; then
  SHADOW=$(mktemp -d)
  KEEP=0
  trap 'rm -rf "$SHADOW"' EXIT INT TERM
fi

# The documented reuse path (`SHADOW=<dir>`) does not create the directory --
# only the mktemp branch above did -- so `cp` failed with "cannot create
# directory" on the very first documented invocation.  Pre-existing; bean
# `qou-tpdg`.
mkdir -p "$SHADOW"

for _lb in "${QOU_LIBS[@]}"; do
  if [ -d "$OLEANS/$_lb" ] && [ ! -d "$SHADOW/$_lb" ]; then
    echo "linking $_lb olean tree into shadow ($SHADOW) ..."
    cp -al "$OLEANS/$_lb" "$SHADOW/$_lb" 2>/dev/null ||
      { echo "  hardlink failed; falling back to a real copy" >&2
        rm -rf "$SHADOW/$_lb"; cp -a "$OLEANS/$_lb" "$SHADOW/$_lb"; }
  fi
  for _ext in olean olean.server olean.private ir ir.sig; do
    if [ -f "$OLEANS/$_lb.$_ext" ] && [ ! -e "$SHADOW/$_lb.$_ext" ]; then
      ln "$OLEANS/$_lb.$_ext" "$SHADOW/$_lb.$_ext" 2>/dev/null || cp -a "$OLEANS/$_lb.$_ext" "$SHADOW/$_lb.$_ext"
    fi
  done
done

# UGB too: once a UGB module is rebuilt into $SHADOW/UGB, the shadow answers
# for the WHOLE UGB package (first root holding the package dir wins), so it
# must start as a complete copy.  Same hardlink discipline as above.
UGB_OLEANS="${UGB_OLEANS:-$ROOT/folio/unital-groebner-bases/lean/.lake/build/lib/lean}"
if [ -d "$UGB_OLEANS/UGB" ] && [ ! -d "$SHADOW/UGB" ]; then
  cp -al "$UGB_OLEANS/UGB" "$SHADOW/UGB" 2>/dev/null ||
    { rm -rf "$SHADOW/UGB"; cp -a "$UGB_OLEANS/UGB" "$SHADOW/UGB"; }
  for _ext in olean olean.server olean.private ir ir.sig; do
    [ -f "$UGB_OLEANS/UGB.$_ext" ] && { ln "$UGB_OLEANS/UGB.$_ext" "$SHADOW/UGB.$_ext" 2>/dev/null ||
      cp -a "$UGB_OLEANS/UGB.$_ext" "$SHADOW/UGB.$_ext"; }
  done
fi
export UGB_OLEANS

# Every paper package's build dir, not just qou's: a file may import across
# packages (`folio/.../lean/QOU.lean` imports `UGB`), and a missing entry
# shows up as `unknown module prefix`, which reads exactly like a real error.
SIBLINGS=$(ls -d "$ROOT"/folio/*/lean/.lake/build/lib/lean 2>/dev/null |
             grep -v "^$OLEANS\$" | tr '\n' ':')
# BOTH package locations, PAPER FIRST.  The root Lake workspace has
# `.lake/packages/` and each paper package has its own
# `folio/*/lean/.lake/packages/`; the documented sandbox restore
# (AGENTS.md §"Mathlib cache 403 fallback") fills the PAPER one, so that is the
# tree it GUARANTEES.
#
# The root tree is not reliably broken -- it is not reliably POPULATED, which is
# worse for a gate.  Measured on two containers: on one, root held a 0-byte
# `Mathlib/Tactic.olean`, no `Mathlib/Data/Real/Basic.olean` and 1212 oleans, so
# every Mathlib-importing module failed with "invalid header" / "does not
# exist".  On another, root was a 6990-olean SUPERSET with both files
# byte-identical and the same code was fine.  Globbing the root alone makes this
# correct by luck of environment.  Bean `qou-tpdg`.
# Build this with a LOOP, not `ls -d <pat1> <pat2>`: `ls` SORTS its arguments,
# so it reorders the two patterns ("$ROOT/.lake/..." sorts before
# "$ROOT/content/...") and the root tree would win the pinning above -- which is
# exactly the bug being fixed, reintroduced by the fix.  Shell glob expansion
# keeps the patterns in the order written.
#
# THE PIN STAYS. `scripts/lean-sync-olean-trees.sh` (`182c59191`, bean
# `qou-4h26`) reached this same asymmetry independently and answered it the
# right way round: instead of choosing an order, hardlink the UNION of every
# package tree into every package tree, so which one wins stops mattering.  Its
# header says explicitly that this script's paper-first pinning "is correct and
# is NOT changed here", and an earlier version of this file reordered anyway.
# Reverted -- their fix removes the asymmetry, ordering only re-aims it.
#
# So this block DIAGNOSES, and since 2026-11-21 also runs the union script when
# it finds an imbalance.  Before that the union script had no callers, so until
# an agent ran it by hand, an incomplete
# paper `Mathlib/` still shadows a complete root one and every `import
# Mathlib.Tactic` still fails naming a path for a file that exists in the other
# tree.  Measured here 2026-09-08: paper mathlib 2352 oleans with NO
# `Mathlib/Tactic.olean`, root 3469 with it.
#
# Non-empty oleans only, so the 0-byte `Mathlib/Tactic.olean` of bean
# `qou-tpdg` counts as the absence it behaves like.
PKGROOTS=""
for d in "$ROOT"/folio/*/lean/.lake/packages/*/.lake/build/lib/lean \
         "$ROOT"/.lake/packages/*/.lake/build/lib/lean; do
  [ -d "$d" ] && PKGROOTS="$PKGROOTS$d:"
done

_mlfirst=""; _mlworst=""; _mlbest=""
for _loc in "$ROOT"/folio/*/lean/.lake/packages "$ROOT"/.lake/packages; do
  [ -d "$_loc/mathlib/.lake/build/lib/lean" ] || continue
  _c=$(find "$_loc/mathlib/.lake/build/lib/lean" -name '*.olean' -size +0 2>/dev/null | wc -l)
  [ -z "$_mlfirst" ] && _mlfirst=$_c            # the one that actually shadows
  { [ -z "$_mlbest" ] || [ "$_c" -gt "$_mlbest" ]; } && _mlbest=$_c
  { [ -z "$_mlworst" ] || [ "$_c" -lt "$_mlworst" ]; } && _mlworst=$_c
done
if [ -n "$_mlfirst" ] && [ -n "$_mlbest" ] && [ "$_mlfirst" -lt "$_mlbest" ]; then
  echo "WARNING: the mathlib tree FIRST on LEAN_PATH has $_mlfirst non-empty oleans," >&2
  echo "  but another location has $_mlbest.  Lean resolves a package from the first" >&2
  echo "  root holding that PACKAGE dir, so the smaller one answers for all of" >&2
  echo "  Mathlib and you will see MISSING-OLEAN errors naming files that exist." >&2
  if [ "${LEAN_NO_TREE_SYNC:-0}" = 1 ]; then
    echo "  Fix: scripts/lean-sync-olean-trees.sh   (bean qou-4h26; LEAN_NO_TREE_SYNC=1 set, not run)" >&2
  else
    # Wired 2026-11-21 (bean qou-4h26): the union script had no callers, so
    # this diagnosis fired and nothing fixed it.  It hardlinks (no disk cost),
    # is idempotent, and the trees agree afterwards whichever one wins.
    echo "  Running scripts/lean-sync-olean-trees.sh (set LEAN_NO_TREE_SYNC=1 to skip)." >&2
    "$ROOT/scripts/lean-sync-olean-trees.sh" >&2 || echo "  WARNING: tree sync failed; results may show phantom MISSING-OLEAN." >&2
  fi
fi
LP="$SHADOW:$PKGROOTS$SIBLINGS$OLEANS"

ORDER=$(SHADOW="$SHADOW" OLEANS="$OLEANS" ROOT="$ROOT" QOU_LIBS_STR="${QOU_LIBS[*]}" python3 - "$@" <<'PY'
import os, re, pathlib, subprocess, sys
root = pathlib.Path(os.environ["ROOT"])
pkg = root / "folio/quantum-observable-universe/lean"
oleans = pathlib.Path(os.environ["OLEANS"])
libs = os.environ.get("QOU_LIBS_STR", "QOU").split()
mod2path = {}
for lb in libs:
    for p in [*pkg.glob(f"{lb}/**/*.lean"), *pkg.glob(f"{lb}.lean")]:
        if p.is_file():
            mod2path[str(p.relative_to(pkg).with_suffix("")).replace("/", ".")] = p
# Where each module's prebuilt olean would be, and what KIND it is.  QOU-package
# modules are compared against $OLEANS; the rest are added below.
olean_root = {m: oleans for m in mod2path}
kind = {m: "lib" for m in mod2path}

# UGB package modules.  The UGB oleans in the restored cache can predate a
# module rename (measured 2026-12-19: the cache held `UGB/UnitalGroebner/
# buchberger.olean` etc. and no `Definitions.olean`), so three UGB content
# blocks failed with "object file ... does not exist" -- unverifiable, not red.
# Treat UGB like QOU: anything whose olean is missing or older than its source
# is rebuilt into the shadow.  Bean qou-vexw.
ugb_pkg = root / "folio/unital-groebner-bases/lean"
ugb_oleans = pathlib.Path(os.environ.get("UGB_OLEANS") or (ugb_pkg / ".lake/build/lib/lean"))
for p in [*ugb_pkg.glob("UGB/**/*.lean"), *ugb_pkg.glob("UGB.lean")]:
    if p.is_file() and ".lake" not in p.parts:
        m = str(p.relative_to(ugb_pkg).with_suffix("")).replace("/", ".")
        mod2path.setdefault(m, p); olean_root.setdefault(m, ugb_oleans); kind.setdefault(m, "lib")

# Content-block modules (`import MassEndomorphism.MarkovTraceHeckeFunctional`).
# A content block may import another content block through the generated
# `<Paper>Blocks` libraries (scripts/gen-lean-blocks-shadow.py).  No restored
# cache holds those oleans, so before this every such importer failed with
# "unknown module prefix" -- 6 files on 2026-12-19, all of which compile clean
# once their two upstream blocks are built.  They are rebuilt from source
# whenever they are in a target's import cone.  Bean qou-vexw.
lst = subprocess.run([sys.executable, str(root / "scripts/gen-lean-blocks-shadow.py"), "--list"],
                     cwd=root, capture_output=True, text=True)
for line in lst.stdout.splitlines():
    parts = line.split("\t")
    if len(parts) != 3: continue
    _, m, src = parts
    if m in mod2path:
        continue                      # a library module of the same name wins
    mod2path[m] = root / src; olean_root[m] = None; kind[m] = "block"

imports = {m: [i for i in re.findall(r"^import\s+(\S+)", p.read_text(), re.M) if i in mod2path]
           for m, p in mod2path.items()}

lastcommit, ts = {}, None
git_paths = [str(pkg / lb) for lb in libs if (pkg / lb).exists()] + [
    str(pkg / f"{lb}.lean") for lb in libs if (pkg / f"{lb}.lean").exists()
]
if (ugb_pkg / "UGB").exists():
    git_paths += [str(ugb_pkg / "UGB"), str(ugb_pkg / "UGB.lean")]
log = subprocess.run(["git", "log", "--format=%ct", "--name-only", "--",
                      *git_paths], cwd=root, capture_output=True, text=True).stdout
for line in log.splitlines():
    if not line:
        continue
    if line.isdigit():
        ts = int(line)
    elif line.endswith(".lean"):
        lastcommit.setdefault(line, ts)   # log is newest-first, so first wins

changed = set()
for m, p in mod2path.items():
    if olean_root[m] is None:
        changed.add(m)                     # content block: never prebuilt
        continue
    o = olean_root[m] / (m.replace(".", "/") + ".olean")
    if not o.exists():
        changed.add(m)                     # never built
        continue
    c = lastcommit.get(str(p.relative_to(root)))
    if c is None or c > o.stat().st_mtime:
        changed.add(m)

# import cone of the targets
cone, stack = set(), []
for t in sys.argv[1:]:
    txt = pathlib.Path(t).read_text()
    stack += [i for i in re.findall(r"^import\s+(\S+)", txt, re.M) if i in mod2path]
while stack:
    m = stack.pop()
    if m in cone: continue
    cone.add(m); stack += imports[m]

sys.setrecursionlimit(100000)
dirty, clean = set(), set()
def isdirty(m):
    if m in dirty: return True
    if m in clean: return False
    if m in changed or any(isdirty(d) for d in imports[m]):
        dirty.add(m); return True
    clean.add(m); return False
need = sorted(m for m in cone if isdirty(m))

# Emit topological LEVELS, one per line, not a flat order.  Every module in a
# level has all of its dirty imports in a STRICTLY EARLIER level, so a level's
# modules are mutually independent and can be compiled concurrently.
#
# The frozen `done` snapshot is what makes that true, and the previous version
# did not take one: it mutated `done` inside the scan, so a module appearing
# later in `need` than one it imports saw that import already `done` and joined
# the SAME pass.  Flattened into a serial order that was still correct -- the
# dependency preceded the dependent in the list -- so this is not a latent bug
# being fixed, it is the invariant parallelism needs being established.
# Computing `ready` against a frozen `done` is the whole difference.
levels, done = [], set()
while len(done) < len(need):
    ready = [n for n in need
             if n not in done and all(d in done or d not in need for d in imports[n])]
    if not ready:
        print("CYCLE", file=sys.stderr); sys.exit(1)
    levels.append(ready)
    done.update(ready)
# module -> kind -> source, for rebuild_one (which used to assume every
# module lived in the QOU package).
srcmap = pathlib.Path(os.environ["SHADOW"]) / ".rb" / "srcmap.tsv"
srcmap.parent.mkdir(parents=True, exist_ok=True)
srcmap.write_text("".join(f"{m}\t{kind[m]}\t{mod2path[m]}\n" for m in need))
print(f"# cone={len(cone)} changed_since_snapshot={len(changed)} rebuild={len(need)} "
      f"levels={len(levels)} widest={max((len(l) for l in levels), default=0)}",
      file=sys.stderr)
for lv in levels:
    print(" ".join(lv))
PY
) || exit 1

# PARALLEL REBUILD, LEVEL BY LEVEL (bean qou-srb1).
#
# $ORDER is one topological LEVEL per line; every module in a level has all its
# dirty imports in a strictly earlier level, so a level compiles concurrently
# and levels run in sequence.
#
# WHAT IT BUYS, AND WHERE IT COSTS -- both measured, 4-core container.
#
# The win is real and it is nearly linear.  Controlled A/B over 40 MUTUALLY
# INDEPENDENT modules (one level, no barriers), same modules both arms, page
# cache pre-warmed:
#
#     1 job  x 4 threads   3m05.2 wall   user 2m36.5  sys 51.7   1.12 cores
#     2 jobs x 2 threads   1m34.3 wall   user 2m40.3  sys 47.1   2.20 cores
#                          ^^^^^^ 1.96x, and CPU time is UNCHANGED (3m28 vs
#                          3m27) -- no overhead penalty, the same work spread.
#
# The reason it pays is the 1.12: Lean's OWN threading gets barely one core on
# these modules even at LEAN_NUM_THREADS=4, so the parallelism has to come from
# running separate modules, not from inside one.
#
# 🛑 But it LOSES on a narrow cone, and that is not hypothetical.  A cone-40
# target (39 modules over 15 levels, i.e. 2.6 per level) measured 2m52.8 here
# against 2m45.5 serial -- 4.4% SLOWER, with user and sys both up.  A level of
# one module is serial plus an xargs spawn.  The full content-sweep cone is the
# other regime (1478 modules, 27 levels, widest 555, ~55 per level) and is
# where this is worth having.  NOT measured end-to-end at that size: the A/B
# would have cost ~12 h of machine time, so what is established is the
# mechanism (1.96x on a wide level) and the shape, not a sweep-level number.
#
# The narrow-cone loss is a LEVEL-BARRIER artifact, not a mechanism one: a
# global work queue -- start a module the moment its own deps are done, rather
# than when its whole level is -- would remove it.  That is the follow-up.
#
# Three properties are load-bearing and must survive any future edit:
#
#   1. The per-module `rm -f` STAYS, and stays per module.  The shadow is
#      hardlinked to the real olean tree, so `lean -o` without the unlink writes
#      through the shared inode and mutates the tree the shadow exists to
#      protect.  Parallelism does not change this; it multiplies it.  Verified:
#      the real tree is byte-identical (path, mtime, size, 2793 oleans) after a
#      parallel rebuild AND after one killed with SIGKILL mid-write.
#   2. A worker writes ONLY inside $SHADOW.  Its log goes to $SHADOW/.rb/, one
#      file per module -- the serial version shared a single `.rb.log`, which
#      concurrent workers would interleave into an unreadable failure report.
#   3. Jobs should DIVIDE nproc, and LEAN_NUM_THREADS is nproc/jobs, matching
#      `lean-library-sweep.py --jobs`: a non-divisor wastes the remainder.
#      Only 2x2 and 1x4 were measured here (above); the 3x1 comparison in that
#      script's docs is ITS workload, not this one.  Override REBUILD_JOBS=<n>.
_np=$(nproc 2>/dev/null || echo 2)
REBUILD_JOBS="${REBUILD_JOBS:-$(( _np >= 2 ? _np / 2 : 1 ))}"
[ "$REBUILD_JOBS" -ge 1 ] || REBUILD_JOBS=1
LNT=$(( _np / REBUILD_JOBS )); [ "$LNT" -ge 1 ] || LNT=1

rebuild_one() {
  local m="$1"
  local src="$PKG/${m//./\/}.lean" kind=lib row
  row=$(awk -F'\t' -v m="$m" '$1==m {print $2"\t"$3; exit}' "$SHADOW/.rb/srcmap.tsv" 2>/dev/null)
  if [ -n "$row" ]; then kind=${row%%$'\t'*}; src=${row#*$'\t'}; fi
  local out="$SHADOW/${m//./\/}.olean"
  local log="$SHADOW/.rb/$m.log"
  mkdir -p "$(dirname "$out")" "$SHADOW/.rb"
  # See property 1 above -- do not hoist, do not drop. Also drop v4.35+ multi-part
  # hardlinks (.olean.server, .olean.private, .ir) before `lean -o`.
  rm -f "$out" "$out.server" "$out.private" \
        "${out%.olean}.olean.hash" "${out%.olean}.olean.private.hash" \
        "${out%.olean}.ir" "${out%.olean}.ir.sig" "${out%.olean}.ilean"
  # Lean refuses an input outside its working directory ("must be contained in
  # root directory"), so a module from outside the QOU package compiles from
  # its own directory.
  local wd="$PKG" rel="${src#$PKG/}"
  if [ "$rel" = "$src" ]; then wd=$(dirname "$src"); rel=$(basename "$src"); fi
  if ! (cd "$wd" && LEAN_PATH="$LP" LEAN_NUM_THREADS="$LNT" \
          lean $LEAN_OPTS "$rel" -o "$out") > "$log" 2>&1; then
    if [ "$kind" = block ]; then
      # A content block that fails is itself a sweep TARGET and is reported
      # red there; its importers then fail naming its missing olean.  Aborting
      # the whole rebuild on it would turn one red block into zero coverage.
      rm -f "$out" "$out.server" "$out.private" "${out%.olean}.ir" "${out%.olean}.ir.sig"
      echo "  REBUILD FAILED (content block, non-fatal) $m -- see $log"
      return 0
    fi
    echo "REBUILD FAILED $m"
    grep -v '^note:' "$log" | head -30
    return 1
  fi
  printf '  ok  %s\n' "$m"
  return 0
}
export -f rebuild_one
export PKG SHADOW LP LEAN_OPTS LNT

n=$(printf '%s' "$ORDER" | tr ' ' '\n' | grep -c . || true)
nlev=$(printf '%s' "$ORDER" | grep -c . || true)
echo "rebuilding $n module(s) from source, $nlev level(s), ${REBUILD_JOBS}x${LNT} (jobs x threads) ..."
mkdir -p "$SHADOW/.rb"
i=0
lv=0
while IFS= read -r level; do
  [ -n "$level" ] || continue
  lv=$((lv+1))
  cnt=$(printf '%s\n' $level | grep -c .)
  # On a failure `xargs` lets the siblings ALREADY IN FLIGHT finish, so one or
  # two `ok` lines can follow the REBUILD FAILED.  That is correct and is not a
  # missing kill: the next LEVEL never starts, which is the only thing that
  # could compile against a module that did not build.  Verified with a seeded
  # failure -- error body printed, exit 1, later levels not entered.
  if ! printf '%s\n' $level \
       | xargs -r -n1 -P "$REBUILD_JOBS" bash -c 'rebuild_one "$@"' _; then
    echo "rebuild failed in level $lv/$nlev"
    exit 1
  fi
  i=$((i+cnt))
  printf '  [%d/%d] level %d/%d done (%d module(s))\n' "$i" "$n" "$lv" "$nlev" "$cnt"
done <<< "$ORDER"

if [ -n "${REBUILD_ONLY:-}" ]; then
  # Prepare the shadow and stop.  `scripts/lean-content-sweep.sh` uses this to
  # build one shadow for the union cone of many targets, then runs `lean` on
  # them in parallel itself.
  echo "LEAN_PATH=$LP"
  exit 0
fi

rc=0
for f in "$@"; do
  echo "--- $f"
  LEAN_PATH="$LP" lean $LEAN_OPTS "$f" 2>&1 | grep -v '^note:'
  s=${PIPESTATUS[0]}
  echo "EXIT=$s"
  [ "$s" -eq 0 ] || rc=1
done

[ "$KEEP" -eq 1 ] && echo "shadow kept at $SHADOW (reuse with SHADOW=$SHADOW)"
exit $rc
