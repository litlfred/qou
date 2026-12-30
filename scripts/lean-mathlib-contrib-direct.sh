#!/usr/bin/env bash
# Build the MathlibContrib oleans that `lean`-direct verification needs.
#
# MathlibContrib is a Lake package in the `MathlibContrib/` subdirectory of
# litlfred/mathlib4 (epic qou-tcvs). `lake build` fetches and builds it by
# itself. `lean`-direct never calls Lake, so this script fetches the revision
# pinned in the paper lakefile and compiles it with `lean` into
# `.lake/packages/mathlib-contrib-direct/.lake/build/lib/lean`, which every
# lean-direct script already puts on LEAN_PATH (`.lake/packages/*/...`).
#
# Needs the restored Mathlib oleans. Does nothing when the pinned revision is
# already built. Usage: scripts/lean-mathlib-contrib-direct.sh
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LAKEFILE="$ROOT/folio/quantum-observable-universe/lean/lakefile.toml"
read -r URL REV < <(python3 - "$LAKEFILE" <<'PY'
import sys, tomllib
for r in tomllib.load(open(sys.argv[1], "rb"))["require"]:
    if r["name"] == "mathlibContrib":
        print(r["git"], r["rev"])
PY
)
[ -n "${REV:-}" ] || { echo "no mathlibContrib requirement in $LAKEFILE" >&2; exit 1; }
DEST="$ROOT/.lake/packages/mathlib-contrib-direct"
OUT="$DEST/.lake/build/lib/lean"
if [ "$(cat "$DEST/built-rev" 2>/dev/null)" = "$REV" ]; then
  echo "MathlibContrib ${REV:0:12} already built"; exit 0
fi
# shellcheck source=scripts/lean-direct-env.sh
. "$ROOT/scripts/lean-direct-env.sh"

SRC="$DEST/src"
rm -rf "$DEST"; mkdir -p "$SRC" "$OUT"
git -C "$SRC" init -q
git -C "$SRC" remote add origin "$URL"
git -C "$SRC" sparse-checkout set MathlibContrib
git -C "$SRC" fetch -q --depth=1 --filter=blob:none origin "$REV"
git -C "$SRC" checkout -q FETCH_HEAD

LEAN_PATH="$OUT:$LEAN_PATH" python3 - "$SRC/MathlibContrib" "$OUT" <<'PY'
import concurrent.futures as cf, os, pathlib, re, subprocess, sys
src, out = map(pathlib.Path, sys.argv[1:])
files = {".".join(p.relative_to(src).with_suffix("").parts): p
         for p in [src / "MathlibContrib.lean", *(src / "MathlibContrib").rglob("*.lean")]}
deps = {m: {i for i in re.findall(r"^import\s+([\w.]+)", p.read_text(), re.M) if i in files}
        for m, p in files.items()}

def build(m):
    o = out.joinpath(*m.split(".")).with_suffix(".olean")
    o.parent.mkdir(parents=True, exist_ok=True)
    r = subprocess.run(["lean", "-DautoImplicit=false", "-s", "65536", str(files[m]),
                        "-o", str(o), "-i", str(o.with_suffix(".ilean"))],
                       capture_output=True, text=True)
    return m, r.returncode, r.stdout + r.stderr

done, todo, running = set(), set(files), set()
with cf.ThreadPoolExecutor(int(os.environ.get("JOBS", os.cpu_count() or 2))) as ex:
    while todo or running:
        ready = {m for m in todo if deps[m] <= done}
        todo -= ready
        running |= {ex.submit(build, m) for m in ready}
        if not running:
            sys.exit(f"import cycle among {sorted(todo)}")
        finished, running = cf.wait(running, return_when=cf.FIRST_COMPLETED)
        for f in finished:
            m, rc, text = f.result()
            if rc:
                ex.shutdown(cancel_futures=True)
                sys.exit(f"FAILED {m}\n{text}")
            done.add(m)
print(f"MathlibContrib: {len(done)} modules built")
PY
echo "$REV" > "$DEST/built-rev"
