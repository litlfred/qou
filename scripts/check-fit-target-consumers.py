#!/usr/bin/env python3
"""Refuse a production script that reads a witness built from a fitted target.

Bean qou-cuur item (c). A witness whose values were obtained by inverting a
measured value (for example the Delta_lambda table of
``delta_lambda_empirical_tabulation.py``, which solves for Delta_lambda from the
CODATA nucleus masses) must never feed a production prediction. Until now that
was protected by prose only: a banner in the script and an ``auditOnly`` field
on the witness. ``auditOnly`` cannot carry the rule, because it means "not
expected to wire to a content block" and production scripts read 9 auditOnly
witnesses on purpose (measured 2026-12-20, bean qou-cuur).

So the fitted-target fact gets its own marker, from either source:

* the top-level ``fitTarget`` field of a witness, which
  ``WitnessBuilder.set_fit_target`` writes; or
* an entry in ``computations/fit-targets.json``, for a witness that was built
  before the field existed (adding the field by hand would break its
  ``scriptHash`` provenance).

The same file lists, under ``namesWitnessesAsData``, scripts that name witness
files as data about witnesses (provenance audits, test fixtures) rather than
reading their values; their outputs are not tainted by those names.

What the check does:

1. FIT  = witnesses marked as above.
2. TAINT: a witness whose producing script (its ``scriptFile``) names a FIT or
   TAINTED witness file is itself tainted, to a fixed point. So the six readers
   of the Delta_lambda table need no marker of their own.
3. PRODUCTION = the script families listed in the skill
   ``production-vs-exploratory-discipline`` §PRODUCTION, plus every
   ``computations/`` module they import, transitively.
4. A PRODUCTION script whose source names a FIT or TAINTED witness file, other
   than its own output, is a violation. Exit 1 if there is any, or if the
   registry names a witness that does not exist.

The match is by witness file name in the script's source text, which is how
these scripts load witnesses. A path built at run time from pieces is invisible
to it; a clean run is evidence, not proof.

    python3 scripts/check-fit-target-consumers.py           # gate
    python3 scripts/check-fit-target-consumers.py --list    # show FIT and TAINT
    python3 scripts/check-fit-target-consumers.py --json
"""
from __future__ import annotations

import argparse
import ast
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
COMP = ROOT / "computations"
REGISTRY = COMP / "fit-targets.json"

# skill production-vs-exploratory-discipline §PRODUCTION, "Concrete locations".
PRODUCTION_GLOBS = (
    "computations/*_50dps.py",
    "computations/canonical_*.py",
    "computations/mass_table_ppb.py",
    "computations/per_observable_100x_status.py",
    "computations/onepb_status_dashboard.py",
    "computations/m_p_borromean_verification_50dps.py",
)
SKIP_DIRS = {".lake", "node_modules", "fsh-guts", "__pycache__"}


def _skipped(p: Path) -> bool:
    return any(part in SKIP_DIRS for part in p.parts)


def load_witnesses() -> dict[str, dict]:
    out: dict[str, dict] = {}
    for p in COMP.rglob("*.witness.json"):
        if _skipped(p):
            continue
        try:
            d = json.loads(p.read_text(encoding="utf-8"))
        except (OSError, ValueError):
            continue
        if isinstance(d, dict):
            out[str(p.relative_to(ROOT))] = d
    return out


def load_registry() -> tuple[dict[str, str], set[str]]:
    """(fitted witnesses -> what was inverted, scripts that name witnesses as data)."""
    if not REGISTRY.exists():
        return {}, set()
    data = json.loads(REGISTRY.read_text(encoding="utf-8"))
    fit = {k: v["fitTarget"] for k, v in data.get("witnesses", {}).items()}
    meta = set(data.get("namesWitnessesAsData", {}))
    return fit, meta


def read(path: Path) -> str:
    try:
        return path.read_text(encoding="utf-8", errors="replace")
    except OSError:
        return ""


def names_witness(src: str, witness_rel: str) -> bool:
    """True when the source text names the witness file (by its basename)."""
    base = Path(witness_rel).name
    return re.search(r"(?<![\w.-])" + re.escape(base) + r"(?![\w-])", src) is not None


def producer_path(w: dict) -> Path | None:
    sf = w.get("scriptFile")
    if not isinstance(sf, str) or not sf:
        return None
    for cand in (ROOT / sf, COMP / sf, COMP / Path(sf).name):
        if cand.is_file():
            return cand
    return None


def local_imports(path: Path) -> set[Path]:
    """computations/ modules a script imports (top-level names only)."""
    try:
        tree = ast.parse(read(path))
    except SyntaxError:
        return set()
    found: set[Path] = set()
    for node in ast.walk(tree):
        names: list[str] = []
        if isinstance(node, ast.Import):
            names = [a.name for a in node.names]
        elif isinstance(node, ast.ImportFrom) and node.module and node.level == 0:
            names = [node.module]
        for n in names:
            cand = COMP / (n.split(".")[0] + ".py")
            if cand.is_file():
                found.add(cand)
    return found


def production_set() -> set[Path]:
    seeds: set[Path] = set()
    for g in PRODUCTION_GLOBS:
        seeds.update(p for p in ROOT.glob(g) if p.is_file())
    seen: set[Path] = set()
    stack = list(seeds)
    while stack:
        p = stack.pop()
        if p in seen:
            continue
        seen.add(p)
        stack.extend(local_imports(p) - seen)
    return seen


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--list", action="store_true", help="print FIT and TAINT sets")
    ap.add_argument("--json", action="store_true", help="machine-readable output")
    a = ap.parse_args()

    witnesses = load_witnesses()
    fit: dict[str, str] = {}
    for rel, d in witnesses.items():
        ft = d.get("fitTarget")
        if isinstance(ft, str) and ft.strip():
            fit[rel] = ft
    unknown = []
    reg_fit, meta = load_registry()
    for rel, ft in reg_fit.items():
        if rel in witnesses:
            fit.setdefault(rel, ft)
        else:
            unknown.append(rel)

    # Taint: a witness whose producer names a fit or tainted witness.
    tainted: dict[str, str] = {}  # witness -> the upstream that tainted it
    marked = set(fit)
    changed = True
    while changed:
        changed = False
        for rel, d in witnesses.items():
            if rel in marked:
                continue
            prod = producer_path(d)
            if prod is None or str(prod.relative_to(ROOT)) in meta:
                continue
            src = read(prod)
            for up in sorted(marked):
                if names_witness(src, up):
                    tainted[rel] = up
                    marked.add(rel)
                    changed = True
                    break

    prod = production_set()
    violations = []
    for p in sorted(prod):
        src = read(p)
        for w in sorted(marked):
            own = producer_path(witnesses[w])
            if own is not None and own.resolve() == p.resolve():
                continue  # the script's own output, not an input
            if names_witness(src, w):
                violations.append({
                    "script": str(p.relative_to(ROOT)),
                    "reads": w,
                    "why": fit.get(w) or f"tainted via {tainted[w]}",
                })

    report = {
        "fit": fit,
        "tainted": tainted,
        "registryEntriesWithNoWitness": unknown,
        "productionScripts": len(prod),
        "violations": violations,
    }
    if a.json:
        print(json.dumps(report, indent=2))
    else:
        if a.list:
            print("FIT (fitted-target witnesses):")
            for w, ft in sorted(fit.items()):
                print(f"  {w}\n      {ft}")
            print("TAINTED (producer reads a fit or tainted witness):")
            for w, up in sorted(tainted.items()):
                print(f"  {w}  <- {up}")
        for u in unknown:
            print(f"WARN registry names a missing witness: {u}", file=sys.stderr)
        print(f"check-fit-target-consumers: {len(fit)} fit, {len(tainted)} tainted, "
              f"{len(prod)} production scripts, {len(violations)} violation(s)")
        for v in violations:
            print(f"  VIOLATION {v['script']} reads {v['reads']} ({v['why']})")
    return 1 if violations or unknown else 0


if __name__ == "__main__":
    sys.exit(main())
