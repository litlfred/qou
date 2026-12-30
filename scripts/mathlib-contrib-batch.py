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


def _load_naming_audit():
    import importlib.util
    p = os.path.join(REPO, "scripts", "mathlib-contrib-naming-audit.py")
    spec = importlib.util.spec_from_file_location("_mcna", p)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


_MATH_AREAS = {
    "Algebra", "RingTheory", "LinearAlgebra", "GroupTheory", "RepresentationTheory",
    "FieldTheory", "NumberTheory", "Analysis", "MeasureTheory", "Probability",
    "Topology", "AlgebraicTopology", "Geometry", "AlgebraicGeometry", "CategoryTheory",
    "Combinatorics", "Data", "Order", "Logic", "SetTheory", "Dynamics", "Computability",
}
_SKIP_TOP = {"Basic", "Defs", "Lemmas", "Instances", "Tactic", "Notation"}


def _is_naming_clean(mcna, new_mod: str, src: str) -> bool:
    """True when moving `src` to `new_mod` introduces no mathlib-contrib-naming-audit finding."""
    seg = new_mod.split(".")
    kept = [s for s in seg[1:] if s not in mcna.PAPER_FOLDERS]
    if any(mcna.model_words(s) for s in kept):
        return False
    if any(n == "QOU" or n.startswith("QOU.") for n in mcna.NS_RX.findall(mcna.strip(src))):
        return False
    imps = mcna.IMP_RX.findall(src)
    if not any(i.startswith("Mathlib.Data.") for i in imps):
        if seg[1] == "Data":
            return False
        mid = [s for s in seg[2:-1] if s not in mcna.PAPER_FOLDERS]
        if not mid and seg[1] in _MATH_AREAS:
            has_topic = any(
                (q := i.split("."))[0] == "Mathlib" and len(q) >= 4
                and q[1] in _MATH_AREAS and q[2] not in _SKIP_TOP
                for i in imps
            )
            if not has_topic:
                return False
    return True


_DECL_RX = re.compile(
    r"^\s*(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+|unsafe\s+|partial\s+)*"
    r"(?:def|abbrev|theorem|lemma|structure|inductive|class|opaque|axiom)\s+([A-Za-z_α-ωΑ-Ω][\w'.α-ωΑ-Ω]*)"
)
_PRIV_RX = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:\w+\s+)*?private\b")
_NS_STACK_RX = re.compile(r"^\s*namespace\s+([\w.α-ωΑ-Ω]+)")
_SEC_RX = re.compile(r"^\s*section\b")
_END_RX = re.compile(r"^\s*end(?:\s+([\w.α-ωΑ-Ω]+))?\b")
_LINE_CMT_RX = re.compile(r"--.*$")


def _public_fqns(mcna, src: str) -> set[str]:
    out = set()
    stack: list[tuple[str, str]] = []
    for raw in mcna.strip(src).splitlines():
        ln = _LINE_CMT_RX.sub("", raw)
        if not ln.strip():
            continue
        if (m := _NS_STACK_RX.match(ln)):
            for part in m.group(1).split("."):
                stack.append(("ns", part))
            continue
        if _SEC_RX.match(ln) and not _DECL_RX.match(ln):
            parts = ln.strip().split()
            stack.append(("sec", parts[1] if len(parts) > 1 else ""))
            continue
        if (m := _END_RX.match(ln)) and stack:
            ename = m.group(1) or ""
            for _ in (ename.split(".") if "." in ename else [""]):
                if stack:
                    stack.pop()
            continue
        if (m := _DECL_RX.match(ln)) and not _PRIV_RX.match(ln):
            ns = ".".join(x for kind, x in stack if kind == "ns")
            out.add(f"{ns}.{m.group(1)}" if ns else m.group(1))
    return out


def select(plan: dict, size: int, *, clean_names: bool = True,
           exclude: set[str] | None = None,
           fork_pkg: str | None = None) -> list[str]:
    rows = plan["modules"]
    mcna = _load_naming_audit() if (clean_names or fork_pkg) else None
    excl = exclude or set()
    taken_fqns: set[str] = set()
    if fork_pkg and os.path.isdir(os.path.join(fork_pkg, "MathlibContrib")):
        for dp, _, fs in os.walk(os.path.join(fork_pkg, "MathlibContrib")):
            for fn in fs:
                if fn.endswith(".lean"):
                    taken_fqns |= _public_fqns(
                        mcna, open(os.path.join(dp, fn), errors="replace").read()
                    )
    movable = {m for m, r in rows.items()
               if r["target"] not in ("QOU", "shim") and "collision" not in r
               and os.path.exists(path_of(m))}
    deps, blocked, untidy, excluded, fqn_clash = {}, set(), 0, 0, 0
    mod_fqns: dict[str, set[str]] = {}
    for m in movable:
        rel_lean = os.path.relpath(path_of(m), REPO)
        src = open(path_of(m)).read()
        if m in excl or rel_lean in excl:
            blocked.add(m)
            excluded += 1
        elif clean_names and mcna is not None and not _is_naming_clean(mcna, rows[m]["new"], src):
            blocked.add(m)
            untidy += 1
        elif fork_pkg and mcna is not None:
            fq = _public_fqns(mcna, src)
            if fq & taken_fqns:
                blocked.add(m)
                fqn_clash += 1
            else:
                mod_fqns[m] = fq
        ds = set()
        for x in imports(src):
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
    # A module importing a held/excluded/untidy one cannot move; nor can anything above it.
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
    candidates = sorted(ok, key=lambda m: (layer[m], rows[m]["target"], rows[m]["new"]))
    selected: list[str] = []
    selected_set: set[str] = set()
    for m in candidates:
        if len(selected) >= size:
            break
        if not (deps[m] <= selected_set):
            continue
        fq = mod_fqns.get(m, set())
        if fq & taken_fqns:
            fqn_clash += 1
            continue
        taken_fqns |= fq
        selected.append(m)
        selected_set.add(m)
    if blocked or fqn_clash:
        print(f"held back: {len(blocked)} total (untidy={untidy}, excluded={excluded}, "
              f"fqn_clash={fqn_clash}); clean import-closed pool: {len(ok)}", file=sys.stderr)
    return selected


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
    data = ptt.moved_defs()
    todo_tr = [m for m in batch
               if (rel := m.replace(".", "/") + ".lean").startswith("QOU/Transcendental/")
               and rel not in data]
    if not todo_tr:
        return
    defrx = ptt._defrx(ptt.analytic_def_names())
    for m in todo_tr:
        p = Path(path_of(m)).resolve()
        rel = m.replace(".", "/") + ".lean"
        ns = ptt.NAMESPACE.search(p.read_text(encoding="utf-8", errors="replace"))
        full = [(ns.group(1) + "." if ns else "") + d["name"]
                for d in ptt.scan_module(p, defrx)["decls"] if d["side"] == "def-analytic"]
        if full:
            data[rel] = full
    ptt.MOVED_DEFS.write_text(json.dumps(dict(sorted(data.items())), indent=1, ensure_ascii=False) + "\n")


def _load_excludes(path: str | None) -> set[str]:
    if not path:
        return set()
    raw = open(path).read().strip()
    if not raw:
        return set()
    if raw.startswith("{") or raw.startswith("["):
        obj = json.loads(raw)
        return set(obj.keys() if isinstance(obj, dict) else obj)
    return {ln.strip() for ln in raw.splitlines() if ln.strip() and not ln.strip().startswith("#")}


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--fork", required=True, help="litlfred/mathlib4 checkout")
    ap.add_argument("--size", type=int, default=1000)
    ap.add_argument("--names", default="/dev/stdout")
    ap.add_argument("--exclude", default=None,
                    help="Optional JSON/text list of qou module names or repo-relative .lean paths to skip")
    ap.add_argument("--allow-untidy", action="store_true",
                    help="Do not filter out modules that would trigger mathlib-contrib-naming-audit findings")
    ap.add_argument("--dry-run", action="store_true")
    a = ap.parse_args()
    pkg = os.path.join(a.fork, "MathlibContrib")
    plan = json.load(open(PLAN))
    rows = plan["modules"]
    batch = select(plan, a.size, clean_names=not a.allow_untidy,
                   exclude=_load_excludes(a.exclude), fork_pkg=pkg)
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
