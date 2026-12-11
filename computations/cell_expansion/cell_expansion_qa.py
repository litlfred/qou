#!/usr/bin/env python3
"""QA review for the Möbius cell-term expansion (sec:cell-expansion).

One command checks that the cell-term catalogue is complete and current:

  identities   the Möbius identities of QOU/Core/CellExpansion.lean, on random
               integer observables: exhaustive sum, uniqueness of cell terms,
               residual = missing cells, rank truncation, star locality,
               connected-only cells for separable observables.
  invariants   the catalogue facts the audit and paper state, read back from
               the committed outputs (shape counts, Coulomb two-body, bulk-cap
               rank truncation, trace cells, sublink exhaustiveness, ...).
  lean         CellExpansion.lean has no sorry/axiom and still defines every
               theorem the paper and audit cite.
  paper        every cell-expansion block exists and its label is present.
  producers    every script in this folder is registered here with its
               outputs (nothing unregistered, no output without a producer).
  --rerun      re-runs every producer in place and reports any output that
               changed (staleness); the committed files are restored after.

    python3 computations/cell_expansion/cell_expansion_qa.py            # fast checks
    python3 computations/cell_expansion/cell_expansion_qa.py --rerun    # + staleness (~2 min)
    python3 computations/cell_expansion/cell_expansion_qa.py --self-test

Exit 0 when every check passes, 1 otherwise. Empirical values (AME2020) are
never asserted here; only derived numbers and identities are.
"""
from __future__ import annotations

import argparse
import hashlib
import itertools
import json
import os
import random
import re
import subprocess
import sys
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(HERE))

from mobius_cells import CellExpansion, connected  # noqa: E402

LEAN = ROOT / "folio/quantum-observable-universe/lean/QOU/Core/CellExpansion.lean"
FOLIO = ROOT / "folio/quantum-observable-universe"
AUDIT = ROOT / "docs/audits/2026-12-11-mobius-cell-catalogue.md"

# producer -> outputs it writes (relative to HERE); libraries have no outputs
PRODUCERS = {
    "nuclear_cell_terms.py": ["nuclear_cell_terms.out.md", "nuclear_cell_terms.out.json"],
    "sublink_cell_terms.py": ["sublink_cell_terms.out.md", "sublink_cell_terms.out.json"],
    "stokes_cap_split.py": ["stokes_cap_split.out.md"],
    "bond_rule_readings.py": ["bond_rule_readings.out.md", "bond_rule_readings.out.json"],
    "octahedron_reading.py": ["octahedron_reading.out.md", "octahedron_reading.out.json"],
    "trace_bond_count_cells.py": ["trace_bond_count_cells.out.md", "trace_bond_count_cells.out.json"],
    "trace_cells_a4.py": ["trace_cells_a4.out.md", "trace_cells_a4.out.json"],
}
LIBRARIES = {"mobius_cells.py", "fcc_shapes.py", "cell_expansion_qa.py"}

LEAN_THEOREMS = [
    "cellTerm", "sum_cellTerm", "cellTerm_unique", "cellTerm_residual_off_family",
    "cellTerm_vanish_off_iff", "cellTerm_rank_truncation_iff", "cellTerm_star_local",
    "cellTerm_eq_zero_of_not_connected", "sum_connected_cellTerm",
    "separable_iff_cellTerm", "cellTerm_map_equiv", "pairApart_hereditary",
]
PAPER_BLOCKS = {
    "measurement-observation/cell-term.md": "def:cell-term",
    "measurement-observation/cell-expansion-exhaustive.md": "thm:cell-expansion-exhaustive",
    "measurement-observation/cell-expansion-connected.md": "thm:cell-expansion-connected",
    "measurement-observation/cell-expansion-catalogue.md": "rem:cell-expansion-catalogue",
    "nuclear-interactions/nuclear-cell-catalogue.md": "rem:nuclear-cell-catalogue",
}


class Report:
    def __init__(self):
        self.rows = []

    def check(self, group, name, ok, detail=""):
        self.rows.append((group, name, bool(ok), detail))
        return bool(ok)

    @property
    def ok(self):
        return all(r[2] for r in self.rows)

    def print(self):
        for g, n, ok, d in self.rows:
            print(f"{'PASS' if ok else 'FAIL'}  [{g}] {n}" + (f"  ({d})" if d else ""))
        bad = sum(not r[2] for r in self.rows)
        print(f"\n{len(self.rows) - bad}/{len(self.rows)} checks pass")


# ── identities ──────────────────────────────────────────────────────────────
def random_observable(sites, rng, rank=None):
    table = {}
    for k in range(len(sites) + 1):
        for S in itertools.combinations(sites, k):
            table[frozenset(S)] = rng.randint(-9, 9) if (rank is None or k <= rank) else 0
    # O(T) = sum of the planted cells inside T
    return lambda T: sum(v for S, v in table.items() if S <= frozenset(T)), table


def check_identities(rep, seed=11, n=6):
    rng = random.Random(seed)
    sites = tuple(range(n))
    X = frozenset(sites)
    O, planted = random_observable(sites, rng)
    ce = CellExpansion(O)
    rep.check("identities", "exhaustive: sum of cell terms = O(X)", ce.check_exhaustive(X))
    rep.check("identities", "unique: recovered cells = planted cells",
              all(ce.phi(S) == v for S, v in planted.items()))
    # residual = missing cells: model keeps cells of size <= 2
    M = lambda T: sum(v for S, v in planted.items() if S <= frozenset(T) and len(S) <= 2)
    res = CellExpansion(lambda T: O(T) - M(T))
    rep.check("identities", "residual cells = missing cells",
              all(res.phi(S) == (v if len(S) > 2 else 0) for S, v in planted.items()))
    O3, _ = random_observable(sites, rng, rank=3)
    ce3 = CellExpansion(O3)
    rep.check("identities", "rank truncation: rank-3 observable has no cell above 3",
              all(ce3.phi(frozenset(S)) == 0 for k in range(4, n + 1)
                  for S in itertools.combinations(sites, k)))
    # star locality: a sum of local weights on a path graph has cells only on connected sets
    adj = lambda a, b: abs(a - b) == 1
    w = {frozenset(S): rng.randint(-5, 5) for k in (1, 2, 3) for S in itertools.combinations(sites, k)
         if connected(frozenset(S), adj)}
    L = lambda T: sum(v for S, v in w.items() if S <= frozenset(T))
    ceL = CellExpansion(L)
    rep.check("identities", "separable ⇒ cells vanish off connected clusters",
              all(ceL.phi(frozenset(S)) == 0 for k in range(1, n + 1)
                  for S in itertools.combinations(sites, k) if not connected(frozenset(S), adj)))
    # a non-separable observable must be caught (known positive)
    bad = lambda T: 1 if frozenset(T) >= {0, 2} else 0
    ceB = CellExpansion(bad)
    rep.check("identities", "known positive: non-separable observable has a disconnected cell",
              ceB.phi(frozenset({0, 2})) != 0)
    # exact rationals too
    Of = lambda T: Fraction(len(T) ** 2, 3)
    rep.check("identities", "exhaustive over ℚ", CellExpansion(Of, zero=Fraction(0)).check_exhaustive(X))


# ── invariants read back from outputs ───────────────────────────────────────
def num(pattern, text):
    m = re.search(pattern, text)
    return float(m.group(1)) if m else None


def check_invariants(rep):
    nuc = (HERE / "nuclear_cell_terms.out.md").read_text()
    counts = [int(x) for x in re.findall(r"- size \d+: (\d+) shapes, \d+ clique", nuc)]
    rep.check("invariants", "FCC shape counts 1,1,4,20,131,1211", counts == [1, 1, 4, 20, 131, 1211], str(counts))
    for z in ("Z=1 N=1", "Z=1 N=2", "Z=2 N=2", "Z=6 N=6"):
        rep.check("invariants", f"production model exhaustive on {z}",
                  re.search(rf"### {z} .*exhaustive check: True", nuc) is not None)
    coul = [abs(float(x)) for x in re.findall(r"Coulomb, rank [3-6] \(all clusters\): (\S+) MeV", nuc)]
    rep.check("invariants", "Coulomb exactly two-body (ranks 3–6 below 1e-30)",
              coul and max(coul) < 1e-30, f"max {max(coul) if coul else None:.1e}")
    for z, r5, r6 in (("Z=6 N=6", -406.42, 811.24), ("Z=8 N=8", -1037.51, 2543.30)):
        blk = nuc.split(f"### {z}")[1].split("###")[0] if f"### {z}" in nuc else ""
        a, b = num(r"rank 5: (\S+) MeV", blk), num(r"rank 6: (\S+) MeV", blk)
        rep.check("invariants", f"{z} hidden cells rank 5/6 = {r5}/{r6}",
                  a is not None and b is not None and abs(a - r5) < 0.01 and abs(b - r6) < 0.01, f"{a}/{b}")

    st = (HERE / "stokes_cap_split.out.md").read_text()
    r5 = [abs(float(x)) for x in re.findall(r"(?:bulk|simplex) .*r5 (\S+),", st)]
    rep.check("invariants", "bulk-frozen cap: rank-5 cells vanish", r5 and max(r5) < 1e-30)
    r6s = [abs(float(x)) for x in re.findall(r"simplex .*r6 (\S+);", st)]
    rep.check("invariants", "bulk cap without hinges: nothing above rank 4", r6s and max(r6s) < 1e-30)
    nc = [int(x) for x in re.findall(r"simplex .*nonzero cell: (\d+)", st)]
    rep.check("invariants", "simplex arm: no non-clique cells", nc and max(nc) == 0)

    sub = json.loads((HERE / "sublink_cell_terms.out.json").read_text())
    rep.check("invariants", "sublink expansions exhaustive (all words)",
              all(v.get("exhaustive") for v in sub.values()), ", ".join(sub))
    bor = next((v for k, v in sub.items() if "Borromean" in k), None)
    rep.check("invariants", "Borromean pair cells exactly 1",
              bor is not None and all(c == "1" for s, c in bor["cells"].items() if s.count(",") == 1))

    tr = json.loads((HERE / "trace_bond_count_cells.out.json").read_text())
    s = {int(k): v for k, v in tr["summary"].items()}

    def vals(k):
        return {int(a): b for a, b in s[k]["values"].items()}
    rep.check("invariants", "trace: one pair cell of 1 bond", vals(2) == {1: 1})
    rep.check("invariants", "trace: no face or tetrahedron cells", vals(3) == {0: 4} and vals(4) == {0: 20})
    rep.check("invariants", "trace: octahedron cell +3 bonds, ν3 = 9",
              list(tr["octahedron"]) == [3, 9, 12])

    a4 = json.loads((HERE / "trace_cells_a4.out.json").read_text())
    rep.check("invariants", "trace A≤4: pair 2.9532, tetra −0.460/−0.419",
              abs(a4["b2"] - 2.9532388) < 1e-6 and abs(a4["over"]["b4_4He"] + 0.4603) < 5e-4
              and abs(a4["under"]["b4_4He"] + 0.4187) < 5e-4)

    octa = json.loads((HERE / "octahedron_reading.out.json").read_text())["summary"]
    rep.check("invariants", "octahedra readings present (min, min+octa)",
              any("oct" in k for k in octa) and "min" in octa, ", ".join(octa))


# ── Lean, paper, producers ──────────────────────────────────────────────────
def check_lean(rep):
    src = LEAN.read_text() if LEAN.exists() else ""
    rep.check("lean", "CellExpansion.lean exists", bool(src))
    body = re.sub(r"/-.*?-/|--[^\n]*", "", src, flags=re.S)
    rep.check("lean", "no sorry / admit / axiom", not re.search(r"\b(sorry|admit)\b|^\s*axiom\b", body, re.M))
    rep.check("lean", "imports Mathlib only",
              all(l.split()[1].startswith("Mathlib") for l in src.splitlines() if l.startswith("import ")))
    missing = [t for t in LEAN_THEOREMS if not re.search(rf"\b(theorem|lemma|def|noncomputable def)\s+{t}\b", body)]
    rep.check("lean", f"cited theorems defined ({len(LEAN_THEOREMS)})", not missing, ", ".join(missing))


def check_paper(rep):
    for rel, label in PAPER_BLOCKS.items():
        p = FOLIO / rel
        txt = "".join(x.read_text() for x in (p, p.with_suffix(".ts")) if x.exists())
        rep.check("paper", f"{label}", p.exists() and label in txt and p.with_suffix(".jsonld").exists(), rel)


def check_producers(rep):
    py = {p.name for p in HERE.glob("*.py")}
    rep.check("producers", "every script registered", py <= set(PRODUCERS) | LIBRARIES,
              ", ".join(sorted(py - set(PRODUCERS) - LIBRARIES)))
    outs = {p.name for p in HERE.glob("*.out.*")}
    reg = {o for v in PRODUCERS.values() for o in v}
    rep.check("producers", "every output has a producer", outs <= reg, ", ".join(sorted(outs - reg)))
    rep.check("producers", "every registered output committed", reg <= outs, ", ".join(sorted(reg - outs)))


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest() if p.exists() else None


def check_rerun(rep, timeout=1500):
    env = dict(os.environ, OPENBLAS_NUM_THREADS="1", OMP_NUM_THREADS="1")
    for script, outs in PRODUCERS.items():
        paths = [HERE / o for o in outs]
        before = {p: (p.read_bytes() if p.exists() else None) for p in paths}
        try:
            r = subprocess.run([sys.executable, script], cwd=HERE, env=env, capture_output=True, timeout=timeout)
            rc = r.returncode
        except subprocess.TimeoutExpired:
            rc = "timeout"
        changed = [p.name for p in paths if before[p] != (p.read_bytes() if p.exists() else None)]
        for p, b in before.items():  # restore the committed files
            if b is not None:
                p.write_bytes(b)
        rep.check("rerun", f"{script} reproduces its outputs", rc == 0 and not changed,
                  f"rc={rc}" + (f"; changed: {', '.join(changed)}" if changed else ""))


def self_test():
    """Known positives: each detector must fire on a planted fault."""
    rep = Report()
    ce = CellExpansion(lambda T: 1 if frozenset(T) >= {0, 2} else 0)
    rep.check("self-test", "disconnected cell detected", ce.phi(frozenset({0, 2})) == 1)
    ce = CellExpansion(lambda T: len(T) ** 3)
    rep.check("self-test", "cubic observable has a rank-3 cell", ce.phi(frozenset({0, 1, 2})) != 0)
    rep.check("self-test", "sorry detector fires",
              re.search(r"\b(sorry|admit)\b", "theorem x : True := by sorry") is not None)
    rep.print()
    return 0 if rep.ok else 1


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--rerun", action="store_true")
    ap.add_argument("--self-test", action="store_true")
    ap.add_argument("--json", help="write the verdict table here")
    a = ap.parse_args()
    if a.self_test:
        return self_test()
    rep = Report()
    check_identities(rep)
    check_invariants(rep)
    check_lean(rep)
    check_paper(rep)
    check_producers(rep)
    if a.rerun:
        check_rerun(rep)
    rep.print()
    if a.json:
        Path(a.json).write_text(json.dumps([dict(group=g, check=n, ok=o, detail=d) for g, n, o, d in rep.rows], indent=1))
    return 0 if rep.ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
