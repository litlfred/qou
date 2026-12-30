#!/usr/bin/env python3
"""lean-validation-sync — set a block's `lean.validation` from a real Lean check.

WHY. A block's `lean: { ref, validation }` field is written by hand when the
block is made, and almost always as `"not_checked"`. No tool ever wrote it
back: the only code that computes a status from the Lean
(`folio-assistant-sci/pipeline/lean-status-overlay.ts`) does so in memory at
PDF build time, by grepping the `.lean` for `sorry`, and never saves it. So the
field stays `not_checked` for good (1,102 of 1,306 blocks with a validation
value on 2026-12-07, bean qou-fjpw (a)). This script is the missing write-back,
and it checks with Lean, not with a grep.

WHAT IT CHECKS. For each block whose validation is `not_checked`:

  1. Map its `lean.ref` to the module that declares it
     (`scripts/lean-decl-modules.py`). A ref may name a declaration or a module.
  2. Use a built `.olean` only when it was built from THIS checkout's source:
     the module's `.olean.srcsha` must equal the sha256 of the `.lean` here,
     and the same must hold for every module in its import closure inside the
     paper's Lake package (Mathlib is pinned by lake-manifest.json). Anything
     else is reported `stale` and left alone.
  3. Load those modules in one `lean` process and ask Lean for the axioms each
     declaration depends on (`Lean.collectAxioms`); for a module ref, the union
     over the module's own constants.
       - only propext / Classical.choice / Quot.sound  -> `leanok`
       - other axioms, no `sorryAx`                    -> `axioms_only`
       - `sorryAx`                                     -> left `not_checked`
       - name not in the environment, empty module     -> left `not_checked`

Nothing is marked without that check. A block whose module has no fresh olean
(not built in the cache, or the cache predates the source), or whose ref
resolves to a content-block sibling (the `QOUBlocks` library, not in the
restored cache), is counted and left as it is; build those modules and re-run.

    python3 scripts/lean-validation-sync.py --cache <lake lib/lean dir> --lake-root <checkout with .lake/packages>
    python3 scripts/lean-validation-sync.py ... --write          # update the .ts files
    python3 scripts/lean-validation-sync.py ... --json out.json  # per-block verdicts

Defaults: --cache and --lake-root are this checkout.
"""
from __future__ import annotations

import argparse
import glob
import hashlib
import json
import os
import re
import subprocess
import sys
import tempfile
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PAPER = ROOT / "folio" / "quantum-observable-universe"
LEAN_ROOT = PAPER / "lean"
sys.path.insert(0, str(ROOT / "scripts" / "lib"))
from paper_roots import paper_roots  # noqa: E402
from qou_lean_libs import LOCAL_LIBS  # noqa: E402  (read from the lakefile)
STD_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
LEAN_BLOCK = re.compile(r"lean:\s*\{(.*?)\}", re.S)

CHECK_HEADER = '''import Lean
open Lean Elab Command
elab "#axq " n:ident : command => do
  let env ← getEnv
  let name := n.getId
  match env.find? name with
  | none => logInfo m!"AXQ|{name}|MISSING"
  | some _ =>
    let axs ← liftCoreM (collectAxioms name)
    logInfo m!"AXQ|{name}|{axs.toList}"
elab "#axmod " n:ident : command => do
  let env ← getEnv
  let mname := n.getId
  match env.getModuleIdx? mname with
  | none => logInfo m!"AXM|{mname}|MISSING"
  | some idx =>
    let names := env.header.moduleData[idx.toNat]!.constNames
    let mut all : Std.HashSet Name := {}
    for c in names do
      if c.isInternal then continue
      let axs ← liftCoreM (collectAxioms c)
      for a in axs do all := all.insert a
    logInfo m!"AXM|{mname}|{names.size}|{all.toList}"
'''


def blocks():
    for paper in paper_roots(ROOT):
        for ts in sorted(glob.glob(str(paper / "*" / "*.ts"))):
            if Path(ts).parent.name == "lean":
                continue
            src = open(ts, encoding="utf-8").read()
            m = LEAN_BLOCK.search(src)
            if not m:
                continue
            v = re.search(r'validation:\s*"([a-z_]+)"', m.group(1))
            r = re.search(r'ref:\s*"([^"]+)"', m.group(1))
            yield ts, (v.group(1) if v else None), (r.group(1) if r else None)


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--cache", default=str(LEAN_ROOT / ".lake/build/lib/lean"))
    ap.add_argument("--lake-root", default=str(ROOT))
    ap.add_argument("--write", action="store_true")
    ap.add_argument("--json")
    ap.add_argument("--timeout", type=int, default=3600)
    a = ap.parse_args()
    cache = Path(a.cache)

    dm = json.loads(subprocess.run([sys.executable, str(ROOT / "scripts/lean-decl-modules.py")],
                                   capture_output=True, text=True, check=True).stdout)
    decls, mods = dm["decls"], set(dm["modules"])

    memo: dict[str, bool | None] = {}

    def fresh(m: str) -> bool:
        if m in memo:
            return memo[m] is not False
        if not m.startswith(LOCAL_LIBS):
            memo[m] = True
            return True
        src = LEAN_ROOT / (m.replace(".", "/") + ".lean")
        sha = cache / (m.replace(".", "/") + ".olean.srcsha")
        if not src.exists() or not sha.exists() or \
                hashlib.sha256(src.read_bytes()).hexdigest() != sha.read_text().strip():
            memo[m] = False
            return False
        memo[m] = None  # in progress (import cycles cannot occur in Lean)
        ok = all(fresh(i) for i in re.findall(r"^import\s+(\S+)", src.read_text(encoding="utf-8"), re.M))
        memo[m] = ok
        return ok

    rows, state = [], Counter()
    for ts, val, ref in blocks():
        if val != "not_checked":
            continue
        row = {"ts": os.path.relpath(ts, ROOT), "ref": ref}
        rows.append(row)
        if not ref:
            row["state"] = "no-ref"
        else:
            name = ref.split(":", 1)[-1]
            row["name"] = name
            if name in decls:
                row["kind"], row["module"] = "decl", decls[name]
            elif name in mods:
                row["kind"], row["module"] = "module", name
            if "module" not in row:
                row["state"] = "unindexed"
            elif not row["module"].startswith(LOCAL_LIBS):
                row["state"] = "block-sibling-not-cached"
            else:
                row["state"] = "fresh" if fresh(row["module"]) else "stale"
        state[row["state"]] += 1

    todo = [r for r in rows if r["state"] == "fresh"]
    verdict: dict[str, dict] = {}
    if todo:
        lines = [f"import {m}" for m in sorted({r["module"] for r in todo})] + [CHECK_HEADER]
        lines += [("#axq " if r["kind"] == "decl" else "#axmod ") + r["name"]
                  for r in {r["name"]: r for r in todo}.values()]
        env = dict(os.environ)
        lp = []
        for d in sorted(glob.glob(f"{a.lake_root}/.lake/packages/*/.lake/build/lib")):
            lp.append(d + "/lean" if os.path.isdir(d + "/lean") else d)
        lp += [str(cache), f"{a.lake_root}/folio/unital-groebner-bases/lean/.lake/build/lib/lean"]
        env["LEAN_PATH"] = ":".join(lp)
        with tempfile.TemporaryDirectory() as td:
            f = Path(td) / "ValidationSync.lean"
            f.write_text("\n".join(lines) + "\n", encoding="utf-8")
            p = subprocess.run(["lean", "-DautoImplicit=false", "-s", "65536", str(f)],
                               capture_output=True, text=True, env=env, timeout=a.timeout)
        out = (p.stdout + p.stderr).replace("\n", " ")
        if p.returncode != 0:
            print(out[-4000:], file=sys.stderr)
            print("lean failed; nothing written", file=sys.stderr)
            return 2
        for m in re.finditer(r"(AX[QM])\|([^|]+)\|(?:(\d+)\|)?(MISSING|\[[^\]]*\])", out):
            k, n, cnt, rest = m.groups()
            axs = set() if rest == "MISSING" else {x.strip() for x in rest[1:-1].split(",") if x.strip()}
            if rest == "MISSING" or (k == "AXM" and cnt == "0"):
                v = None
            elif "sorryAx" in axs:
                v = None
            elif axs <= STD_AXIOMS:
                v = "leanok"
            else:
                v = "axioms_only"
            verdict[n] = {"validation": v, "axioms": sorted(axs),
                          "why": "missing-or-empty" if rest == "MISSING" or cnt == "0" else
                          ("sorry" if "sorryAx" in axs else "checked")}

    changed = Counter()
    for r in todo:
        vd = verdict.get(r["name"])
        r["check"] = vd
        if not vd or not vd["validation"]:
            changed["left not_checked (" + (vd["why"] if vd else "no-output") + ")"] += 1
            continue
        changed[vd["validation"]] += 1
        if a.write:
            path = ROOT / r["ts"]
            src = path.read_text(encoding="utf-8")
            m = LEAN_BLOCK.search(src)
            body = m.group(0).replace('validation: "not_checked"', f'validation: "{vd["validation"]}"', 1)
            path.write_text(src[:m.start()] + body + src[m.end():], encoding="utf-8")

    print(f"not_checked blocks: {len(rows)}")
    for k, n in state.most_common():
        print(f"  {k:28s} {n}")
    print("checked with Lean (fresh oleans):")
    for k, n in changed.most_common():
        print(f"  {k:28s} {n}")
    print("written" if a.write else "dry run (use --write to update the .ts files)")
    if a.json:
        Path(a.json).write_text(json.dumps(rows, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    return 0


if __name__ == "__main__":
    sys.exit(main())
