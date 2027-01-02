#!/usr/bin/env python3
"""Move the next batch of Lean modules from qou into MathlibContrib (epic qou-tcvs).

Owner rulings 2026-12-29 (docs/coordination/owner-rulings.md): files move in batches of
about 1,000 with one approval per batch, into theme folders inside MathlibContrib, under
tidy subject-grouped names checked by scripts/mathlib-contrib-naming-audit.py.

What one run does, in a qou checkout and a litlfred/mathlib4 checkout:

  1. Reads docs/coordination/lean-placement-plan.json (regenerate it first with
     scripts/lean-placement-plan.py --write). A module can move when its target is
     MathlibContrib or a theme folder, it carries no name collision, and every qou module
     it imports has already moved (is a shim) or moves in the same batch.
  2. Takes the next --size modules in dependency order, grouped by target.
  3. Copies each into the fork at its plan name, rewriting qou imports to MathlibContrib
     names, and puts the licence header in the fork's form (Apache 2.0, owner
     2026-12-29; the qou copy keeps its own licence).
  4. Runs scripts/mathlib-contrib-tidy-names.py --only on the batch and renames to the
     tidy names.
  5. Records the analytic definitions of moved QOU/Transcendental/ modules for the
     per-theorem strangler (scripts/data/mathlib-contrib-analytic-defs.json), then
     replaces each qou file with a one-line import shim and regenerates the fork's
     root import list.

Usage:
  python3 scripts/mathlib-contrib-batch.py --fork <mathlib4 checkout> [--size 1000]
      [--names out.json] [--dry-run]
`--names` gets {old qou module: new MathlibContrib module}. --dry-run only lists the
selection. Building and checking are separate steps (see skills/local/lean-mathlibext-curator.md).
"""
from __future__ import annotations
from pathlib import Path

import argparse
import collections
import json
import os
import re
import subprocess
import sys
import tempfile

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LEAN = os.path.join(REPO, "folio", "quantum-observable-universe", "lean")
PLAN = os.path.join(REPO, "docs", "coordination", "lean-placement-plan.json")
TIDY = os.path.join(REPO, "scripts", "mathlib-contrib-tidy-names.py")
BASE = {"Mathlib", "MathlibContrib", "Lean", "Init", "Std", "Aesop", "Batteries", "Qq",
        "ProofWidgets", "ImportGraph", "Plausible", "LeanSearchClient"}
IMPORT = re.compile(r"^(\s*(?:public\s+)?import\s+)(\S+)(.*)$")

# Licence lines in the form owner PR litlfred/mathlib4#42 gave them.
LICENCE = [
    (re.compile(r"^(Copyright \(c\) 2026[^.]*)\. Released under (the )?CC BY 4\.0( license)?\.\s*$"),
     r"\1. All rights reserved.\nReleased under Apache 2.0 license as described in the file LICENSE."),
    (re.compile(r"^Released under (the )?CC BY 4\.0.*$"),
     "Released under Apache 2.0 license as described in the file LICENSE."),
    (re.compile(r"^Released under (the )?MIT license\.\s*(Authors:.*)?$"),
     "Released under Apache 2.0 license as described in the file LICENSE."),
]


def path_of(mod: str) -> str:
    return os.path.join(LEAN, *mod.split(".")) + ".lean"


def header_len(lines: list[str]) -> int:
    """Number of leading lines that can hold imports: blank lines, `--` comments, the
    copyright `/- ... -/` block and the import lines themselves. Lean allows imports only
    there, so an `import` inside a later docstring is text, not an import."""
    i, in_block = 0, False
    while i < len(lines):
        t = lines[i].strip()
        if in_block:
            in_block = "-/" not in t
        elif t.startswith("/-") and not t.startswith("/-!"):
            in_block = "-/" not in t[2:]
        elif not (t == "" or t.startswith("--") or re.match(r"(public\s+)?import\s", t)):
            break
        i += 1
    return i


def imports(text: str) -> list[str]:
    lines = text.split("\n")
    return [m.group(2) for l in lines[:header_len(lines)] if (m := IMPORT.match(l))]


def relicense(text: str) -> str:
    lines = text.split("\n")
    for i, line in enumerate(lines[:8]):
        for rx, rep in LICENCE:
            if rx.match(line):
                m = re.search(r"Authors:.*$", line) if "MIT" in line else None
                lines[i] = rx.sub(rep, line) + (("\n" + m.group(0)) if m else "")
                break
    return "\n".join(lines)


def resolve(rows: dict, x: str) -> str:
    """Follow a shim whose target is another qou module (a theme library such as
    ElectricalNetworks) to that module; a shim into MathlibContrib resolves to itself."""
    seen = set()
    while x in rows and rows[x]["target"] == "shim" and not rows[x]["new"].startswith("MathlibContrib."):
        if x in seen:
            break
        seen.add(x)
        x = rows[x]["new"]
    return x


def select(plan: dict, size: int) -> list[str]:
    rows = plan["modules"]
    movable = {m for m, r in rows.items()
               if r["target"] not in ("QOU", "shim") and "collision" not in r
               and os.path.exists(path_of(m))}
    deps, blocked = {}, set()
    for m in movable:
        ds = set()
        for x in imports(open(path_of(m)).read()):
            if x.split(".")[0] in BASE:
                continue
            x = resolve(rows, x)
            r = rows.get(x)
            if r is None or r["target"] == "shim":
                continue
            if x in movable:
                ds.add(x)
            else:
                blocked.add(m)
        deps[m] = ds
    # A module importing a held one cannot move; nor can anything above it.
    changed = True
    while changed:
        changed = False
        for m in movable - blocked:
            if deps[m] & blocked:
                blocked.add(m)
                changed = True
    ok = movable - blocked
    layer, order = {}, []
    todo = set(ok)
    depth = 0
    while todo:
        ready = {m for m in todo if deps[m] <= set(layer)}
        if not ready:
            sys.exit(f"import cycle among {len(todo)} movable modules")
        for m in ready:
            layer[m] = depth
        todo -= ready
        depth += 1
    order = sorted(ok, key=lambda m: (layer[m], rows[m]["target"], rows[m]["new"]))
    if blocked:
        print(f"held back (import a module that stays): {len(blocked)}", file=sys.stderr)
    return order[:size]


def record_moved_analytic_defs(batch, path_of) -> None:
    """Before a QOU/Transcendental/ module becomes a shim, record its analytic definitions in
    scripts/data/mathlib-contrib-analytic-defs.json. The per-theorem strangler reads that list;
    a shim hides the definitions, and without the entry every statement that names one reads
    as algebraic and the module's debt grows (batch 6: 201 modules, 0 -> 1)."""
    import importlib.util
    root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    spec = importlib.util.spec_from_file_location(
        "ptt", os.path.join(root, "scripts/transcendental-per-theorem-audit.py"))
    ptt = importlib.util.module_from_spec(spec); spec.loader.exec_module(ptt)
    defrx = ptt._defrx(ptt.analytic_def_names())
    data = ptt.moved_defs()
    for m in batch:
        p = Path(path_of(m)).resolve()
        rel = m.replace(".", "/") + ".lean"
        if not rel.startswith("QOU/Transcendental/") or rel in data:
            continue
        ns = ptt.NAMESPACE.search(p.read_text(encoding="utf-8", errors="replace"))
        full = [(ns.group(1) + "." if ns else "") + d["name"]
                for d in ptt.scan_module(p, defrx)["decls"] if d["side"] == "def-analytic"]
        if full:
            data[rel] = full
    ptt.MOVED_DEFS.write_text(json.dumps(dict(sorted(data.items())), indent=1, ensure_ascii=False) + "\n")


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--fork", required=True, help="litlfred/mathlib4 checkout")
    ap.add_argument("--size", type=int, default=1000)
    ap.add_argument("--names", default="/dev/stdout")
    ap.add_argument("--dry-run", action="store_true")
    a = ap.parse_args()
    pkg = os.path.join(a.fork, "MathlibContrib")
    plan = json.load(open(PLAN))
    rows = plan["modules"]
    batch = select(plan, a.size)
    print(f"batch {len(batch)} modules: " + ", ".join(
        f"{t} {n}" for t, n in collections.Counter(rows[m]["target"] for m in batch).most_common()),
        file=sys.stderr)
    if a.dry_run:
        for m in batch:
            print(m, "->", rows[m]["new"])
        return
    first = {m: rows[m]["new"] for m in batch}
    shim = {m: r["new"] for m, r in rows.items()
            if r["target"] == "shim" and r["new"].startswith("MathlibContrib.")}
    clash = [n for n in first.values() if os.path.exists(os.path.join(pkg, *n.split(".")) + ".lean")]
    if clash:
        sys.exit(f"{len(clash)} plan names already exist in the fork: {clash[:5]}")

    def rewrite(text: str, ren: dict[str, str], where: str) -> str:
        out = []
        lines = text.split("\n")
        h = header_len(lines)
        for i, line in enumerate(lines):
            mm = IMPORT.match(line) if i < h else None
            if mm:
                x = resolve(rows, mm.group(2))
                y = ren.get(x) or shim.get(x) or x
                if y.split(".")[0] not in BASE:
                    sys.exit(f"{where}: import {x} is neither moved nor in this batch")
                line = mm.group(1) + y + mm.group(3)
            out.append(line)
        return "\n".join(out)

    for m, n in first.items():
        dst = os.path.join(pkg, *n.split(".")) + ".lean"
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        open(dst, "w").write(relicense(rewrite(open(path_of(m)).read(), first, m)))
    with tempfile.NamedTemporaryFile("w", suffix=".txt", delete=False) as f:
        f.write("\n".join(first.values()) + "\n")
        only = f.name
    tmap = os.path.join(tempfile.gettempdir(), "mathlib-contrib-batch-tidy.json")
    subprocess.run([sys.executable, TIDY, pkg, tmap, "--only", only], check=True)
    tidy = json.load(open(tmap))
    final = {m: tidy.get(n, n) for m, n in first.items()}
    if len(set(final.values())) != len(final):
        sys.exit("tidy names collide within the batch")
    for m, n in first.items():
        if final[m] == n:
            continue
        src = os.path.join(pkg, *n.split(".")) + ".lean"
        dst = os.path.join(pkg, *final[m].split(".")) + ".lean"
        if os.path.exists(dst):
            sys.exit(f"tidy name {final[m]} already exists")
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        os.rename(src, dst)
    for d, _, fs in os.walk(os.path.join(pkg, "MathlibContrib"), topdown=False):
        if not fs and not os.listdir(d):
            os.rmdir(d)
    by_first = {first[m]: final[m] for m in batch}
    for m in batch:
        dst = os.path.join(pkg, *final[m].split(".")) + ".lean"
        lines = open(dst).read().split("\n")
        h = header_len(lines)
        out = []
        for i, line in enumerate(lines):
            mm = IMPORT.match(line) if i < h else None
            if mm and mm.group(2) in by_first:
                line = mm.group(1) + by_first[mm.group(2)] + mm.group(3)
            out.append(line)
        open(dst, "w").write("\n".join(out))
    record_moved_analytic_defs(batch, path_of)
    for m in batch:
        n = final[m]
        open(path_of(m), "w").write(f"""import {n}

/-!
# `{m}` (import shim)

This module moved to `{n}` in the `MathlibContrib` package of
litlfred/mathlib4 (epic qou-tcvs). This module re-exports it, so existing
`import {m}` lines keep working.
-/
""")
    root = os.path.join(pkg, "MathlibContrib.lean")
    mods = sorted(os.path.relpath(os.path.join(d, f), pkg)[:-5].replace(os.sep, ".")
                  for d, _, fs in os.walk(os.path.join(pkg, "MathlibContrib")) for f in fs
                  if f.endswith(".lean"))
    open(root, "w").write("".join(f"import {x}\n" for x in mods))
    json.dump(final, open(a.names, "w"), indent=1, sort_keys=True)
    print(f"moved {len(final)}; fork has {len(mods)} modules", file=sys.stderr)


if __name__ == "__main__":
    main()
