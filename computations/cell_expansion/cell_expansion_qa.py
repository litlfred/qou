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
PORTCAP_LEAN = ROOT / "folio/quantum-observable-universe/lean/QOU/Nuclear/ThreeStrandPortCapDerivation.lean"
PORTCAP_THEOREMS = ["occupancy_eq_cap3Strand", "joint_le_left", "joint_le_right",
                    "joint_of_independent", "geomean_not_joint"]
FOLIO = ROOT / "folio/quantum-observable-universe"
AUDIT = ROOT / "docs/audits/2026-12-11-mobius-cell-catalogue.md"
PAPER_NUC = FOLIO / "nuclear-interactions/nuclear-cell-catalogue.md"

# producer -> outputs it writes (relative to HERE); libraries have no outputs
PRODUCERS = {
    "nuclear_cell_terms.py": ["nuclear_cell_terms.out.md", "nuclear_cell_terms.out.json"],
    "sublink_cell_terms.py": ["sublink_cell_terms.out.md", "sublink_cell_terms.out.json"],
    "stokes_cap_split.py": ["stokes_cap_split.out.md"],
    "bond_rule_readings.py": ["bond_rule_readings.out.md", "bond_rule_readings.out.json"],
    "octahedron_reading.py": ["octahedron_reading.out.md", "octahedron_reading.out.json"],
    "trace_bond_count_cells.py": ["trace_bond_count_cells.out.md", "trace_bond_count_cells.out.json"],
    "trace_cells_a4.py": ["trace_cells_a4.out.md", "trace_cells_a4.out.json"],
    "trace_single_bond_labels.py": ["trace_single_bond_labels.out.md", "trace_single_bond_labels.out.json"],
    "literal_cells_a4.py": ["literal_cells_a4.out.md", "literal_cells_a4.out.json"],
    "trace_bond_spin_channels.py": ["trace_bond_spin_channels.out.md", "trace_bond_spin_channels.out.json"],
    "trace_bond_spin_channels_unitary.py": ["trace_bond_spin_channels_unitary.out.md",
                                            "trace_bond_spin_channels_unitary.out.json"],
    "trace_bond_exchange_sectors.py": ["trace_bond_exchange_sectors.out.md", "trace_bond_exchange_sectors.out.json"],
    "pauli_ladder_cells_a4.py": ["pauli_ladder_cells_a4.out.md", "pauli_ladder_cells_a4.out.json"],
    "ope_pair_cells_a4.py": ["ope_pair_cells_a4.out.md", "ope_pair_cells_a4.out.json"],
    "fm_three_body_cells_a4.py": ["fm_three_body_cells_a4.out.md", "fm_three_body_cells_a4.out.json"],
}
LIBRARIES = {"mobius_cells.py", "fcc_shapes.py", "cell_expansion_qa.py"}

LEAN_THEOREMS = [
    "cellTerm", "sum_cellTerm", "cellTerm_unique", "cellTerm_residual_off_family",
    "cellTerm_vanish_off_iff", "cellTerm_rank_truncation_iff", "cellTerm_star_local",
    "cellTerm_eq_zero_of_not_connected", "sum_connected_cellTerm",
    "separable_iff_cellTerm", "cellTerm_map_equiv", "pairApart_hereditary",
    "cellTerm_cellSum", "cellTerm_split_eq_zero", "cellTerm_restrict_eq_zero", "cellTerm_finset_sum",
]
# independent reference: fixed (translation-only) FCC lattice animals, sizes 1..6
FCC_FIXED = [1, 6, 50, 475, 4881, 52835]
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


def check_invariants(rep, D=None):
    D = D or HERE
    nuc = (D / "nuclear_cell_terms.out.md").read_text()
    counts = [int(x) for x in re.findall(r"- size \d+: (\d+) shapes, \d+ clique", nuc)]
    rep.check("invariants", "FCC shape counts 1,1,4,20,131,1211", counts == [1, 1, 4, 20, 131, 1211], str(counts))
    for z in ("Z=1 N=1", "Z=1 N=2", "Z=2 N=2", "Z=6 N=6"):
        rep.check("invariants", f"production model exhaustive on {z}",
                  re.search(rf"### {z} .*exhaustive check: True", nuc) is not None)
    coul = [abs(float(x)) for x in re.findall(r"Coulomb, rank [3-6] \(all clusters\): (\S+) MeV", nuc)]
    rep.check("invariants", "Coulomb exactly two-body (ranks 3–6 below 1e-30; structural)",
              coul and max(coul) < 1e-30, f"max {max(coul) if coul else None:.1e}")
    for z, r5, r6 in (("Z=6 N=6", -406.42, 811.24), ("Z=8 N=8", -1037.51, 2543.30)):
        blk = nuc.split(f"### {z}")[1].split("###")[0] if f"### {z}" in nuc else ""
        a, b = num(r"rank 5: (\S+) MeV", blk), num(r"rank 6: (\S+) MeV", blk)
        rep.check("invariants", f"{z} hidden cells rank 5/6 = {r5}/{r6}",
                  a is not None and b is not None and abs(a - r5) < 0.01 and abs(b - r6) < 0.01, f"{a}/{b}")

    st = (D / "stokes_cap_split.out.md").read_text()
    r5 = [abs(float(x)) for x in re.findall(r"(?:bulk|simplex) .*r5 (\S+),", st)]
    rep.check("invariants", "bulk-frozen cap: rank-5 cells vanish", r5 and max(r5) < 1e-30)
    r6s = [abs(float(x)) for x in re.findall(r"simplex .*r6 (\S+);", st)]
    rep.check("invariants", "bulk cap without hinges: nothing above rank 4", r6s and max(r6s) < 1e-30)
    nc = [int(x) for x in re.findall(r"simplex .*nonzero cell: (\d+)", st)]
    rep.check("invariants", "simplex arm: no non-clique cells", nc and max(nc) == 0)

    sub = json.loads((D / "sublink_cell_terms.out.json").read_text())
    rep.check("invariants", "sublink expansions exhaustive (all words; structural)",
              all(v.get("exhaustive") for v in sub.values()), ", ".join(sub))
    bor = next((v for k, v in sub.items() if "Borromean" in k), None)
    rep.check("invariants", "Borromean pair cells exactly 1",
              bor is not None and all(c == "1" for s, c in bor["cells"].items() if s.count(",") == 1))

    tr = json.loads((D / "trace_bond_count_cells.out.json").read_text())
    s = {int(k): v for k, v in tr["summary"].items()}

    def vals(k):
        return {int(a): b for a, b in s[k]["values"].items()}
    rep.check("invariants", "trace: one pair cell of 1 bond", vals(2) == {1: 1})
    rep.check("invariants", "trace: no face or tetrahedron cells", vals(3) == {0: 4} and vals(4) == {0: 20})
    rep.check("invariants", "trace: octahedron cell +3 bonds, ν3 = 9",
              list(tr["octahedron"]) == [3, 9, 12])

    a4 = json.loads((D / "trace_cells_a4.out.json").read_text())
    rep.check("invariants", "trace A≤4: pair 2.9532, tetra −0.460/−0.419",
              abs(a4["b2"] - 2.9532388) < 1e-6 and abs(a4["over"]["b4_4He"] + 0.4603) < 5e-4
              and abs(a4["under"]["b4_4He"] + 0.4187) < 5e-4)

    sc = json.loads((D / "trace_bond_spin_channels.out.json").read_text())
    rep.check("invariants", "spin-1/2 sector: one bond reads exactly 1 for every order",
              all(abs(v["total_bonds"] - 1) < 1e-12 for v in sc.values()))
    su = json.loads((D / "trace_bond_spin_channels_unitary.out.json").read_text())
    rep.check("invariants", "unitary shadow: spin-1/2 sector still exactly 1 bond in modulus",
              all(abs(su[o]["total_bonds_abs"] - 1) < 1e-12 for o in ("11", "pn", "np", "pp", "nn")))
    ex = json.loads((D / "trace_bond_exchange_sectors.out.json").read_text())
    rep.check("invariants", "exchange sectors recombine to exactly 1 bond",
              all(abs(float(v["all"][2]) - 1) < 1e-6 for v in ex.values()))
    ope = json.loads((D / "ope_pair_cells_a4.out.json").read_text())
    rep.check("invariants", "OPE: every arm has pp = nn = 0 (1S0 unbound) and pn > 0",
              all(v["singlet_unbound"] and v["pn"] > 0 for v in ope.values()), f"{len(ope)} arms")
    lc = json.loads((D / "literal_cells_a4.out.json").read_text())
    ok = True
    for var in ("over", "under"):
        r = lc["missing"][var + "_4He_by_rank"]
        tr = lc["trace"][var]
        tot_trace = 4 * tr["pn"] + tr["pp"] + tr["nn"] + 2 * tr["pnn"] + 2 * tr["ppn"] + tr["ppnn"]
        d = lc["data"]
        tot_data = 4 * d["pn"] + d["pp"] + d["nn"] + 2 * d["pnn"] + 2 * d["ppn"] + d["ppnn"]
        ok &= abs(sum(r.values()) - (tot_data - tot_trace)) < 1e-9
    rep.check("invariants", "literal cells: 4He missing by rank sums to data − trace", ok)
    sb = json.loads((D / "trace_single_bond_labels.out.json").read_text())
    rep.check("invariants", "trace: one bond reads exactly 1 for all labels, ports, mirror bits",
              sb["words"] == 90 and sb["max_abs_dev_upper"] < 1e-40, f"{sb['max_abs_dev_upper']:.1e}")
    oj = json.loads((D / "octahedron_reading.out.json").read_text())
    pb = next((r for r in oj["rows"] if (r["Z"], r["N"]) == (82, 126)), None)
    rep.check("invariants", "208Pb: 111 octahedra worth 125.58 MeV",
              pb is not None and pb["octahedra"] == 111 and abs(pb["octa_MeV"] - 125.58) < 0.01,
              f"{pb and pb['octahedra']}, {pb and round(pb['octa_MeV'], 3)}")
    meas = oj["summary"].get("measured_only", {})
    rep.check("invariants", "measured-only AME summary present, estimated entries excluded",
              meas.get("n_measured", 0) > 0 and meas.get("n_estimated_excluded", 0) > 0)


def fixed_animals(nmax):
    """Translation-only connected FCC clusters, enumerated without O_h (independent of fcc_shapes)."""
    nbrs = [v for v in __import__("itertools").product((-1, 0, 1), repeat=3) if sum(x * x for x in v) == 2]
    norm = lambda c: frozenset(tuple(x - m for x, m in zip(p, min(c))) for p in c)
    level, counts = {norm({(0, 0, 0)})}, [1]
    for _ in range(nmax - 1):
        nxt = set()
        for c in level:
            for p in c:
                for v in nbrs:
                    q = tuple(a + b for a, b in zip(p, v))
                    if q not in c:
                        nxt.add(norm(c | {q}))
        level = nxt
        counts.append(len(level))
    return counts


def orbit_size(shape):
    """|O_h orbit| of a free shape, computed from 48 signed permutation matrices."""
    import itertools as it
    pts = [p for p, _ in shape] if shape and isinstance(shape[0][0], tuple) else list(shape)
    norm = lambda c: frozenset(tuple(x - m for x, m in zip(p, min(c))) for p in c)
    imgs = set()
    for perm in it.permutations(range(3)):
        for sg in it.product((1, -1), repeat=3):
            imgs.add(norm([tuple(sg[i] * p[perm[i]] for i in range(3)) for p in pts]))
    return len(imgs)


def check_shapes(rep, nmax=5):
    from fcc_shapes import lattice_animals
    fixed = fixed_animals(nmax)
    rep.check("independent", f"fixed FCC animals = reference {FCC_FIXED[:nmax]}", fixed == FCC_FIXED[:nmax], str(fixed))
    free = lattice_animals(nmax)
    burn = [sum(orbit_size(sh) for sh in free[k]) for k in range(1, nmax + 1)]
    rep.check("independent", "free shapes × O_h orbit sizes = fixed counts (Burnside)", burn == FCC_FIXED[:nmax], str(burn))


def check_kauffman(rep):
    import sympy as sp
    from sublink_cell_terms import f_link, A, D
    z = lambda e: sp.simplify(e) == 0
    rep.check("independent", "bracket: unknot = d (σ1, σ1⁻¹)", z(f_link(2, [(1, 1)]) - D) and z(f_link(2, [(1, -1)]) - D))
    rep.check("independent", "bracket: Markov stabilisation", z(f_link(3, [(1, 1), (1, 1), (2, 1)]) - f_link(2, [(1, 1), (1, 1)])))
    rep.check("independent", "bracket: braid relation",
              z(f_link(3, [(1, 1), (2, 1), (1, 1)]) - f_link(3, [(2, 1), (1, 1), (2, 1)])))
    t = A ** -4
    rep.check("independent", "bracket: trefoil Jones t + t³ − t⁴",
              z(f_link(2, [(1, 1)] * 3) / D - (t + t ** 3 - t ** 4)))


# numbers quoted in prose, each tied to the output it must agree with
def prose_numbers(D=None):
    D = D or HERE
    nuc = (D / "nuclear_cell_terms.out.md").read_text()
    oj = json.loads((D / "octahedron_reading.out.json").read_text())
    pb = next(r for r in oj["rows"] if (r["Z"], r["N"]) == (82, 126))
    m = oj["summary"]["measured_only"]["min"]
    a4 = json.loads((D / "trace_cells_a4.out.json").read_text())
    c12 = nuc.split("### Z=6 N=6")[1].split("###")[0]
    n185 = int(re.search(r"nonzero strong cell term: \d+ of \d+; non-clique among them: (\d+)", c12).group(1))
    return [
        (PAPER_NUC, f"${n185}$ such shapes", "12C non-clique shapes with a cell"),
        (PAPER_NUC, f"${round(pb['octa_MeV'], 1)}$ MeV", "208Pb octahedra MeV"),
        (PAPER_NUC, f"${round(-max(m['A17-56_median'], m['A57-150_median'], m['A151-400_median']))}$ and "
                    f"${round(-min(m['A17-56_median'], m['A57-150_median'], m['A151-400_median']))}$ per cent",
         "R-min measured band medians"),
        (PAPER_NUC, f"${a4['over']['b4_4He']:+.3f}$ / ${a4['under']['b4_4He']:+.3f}$".replace("+-", "-"), "trace tetra cell"),
        (AUDIT, f"{pb['octahedra']} octahedra", "208Pb octahedron count"),
    ]


def check_prose(rep, D=None):
    for path, needle, what in prose_numbers(D):
        rep.check("prose", f"{what}: '{needle}' in {path.name}", needle in path.read_text())


# ── Lean, paper, producers ──────────────────────────────────────────────────
AXIOM_RE = re.compile(r"^\s*(@\[[^\]]*\]\s*)?((private|protected|noncomputable)\s+)*axiom\b", re.M)


def lean_findings(src, names):
    body = re.sub(r"/-.*?-/|--[^\n]*", "", src, flags=re.S)
    bad = bool(re.search(r"\b(sorry|admit)\b", body) or AXIOM_RE.search(body))
    missing = [t for t in names if not re.search(rf"\b(theorem|lemma|def|noncomputable def)\s+{t}\b", body)]
    return bad, missing


def check_lean(rep, compile_=False):
    pb, pm = lean_findings(PORTCAP_LEAN.read_text() if PORTCAP_LEAN.exists() else "", PORTCAP_THEOREMS)
    rep.check("lean", f"port-cap theorems cited in the audit defined ({len(PORTCAP_THEOREMS)}), no sorry/axiom",
              not pb and not pm, ", ".join(pm))
    if compile_:
        r = subprocess.run(["lean", str(LEAN)], cwd=ROOT, capture_output=True, text=True)
        rep.check("lean", "CellExpansion.lean compiles", r.returncode == 0, (r.stdout + r.stderr)[-200:])
    src = LEAN.read_text() if LEAN.exists() else ""
    rep.check("lean", "CellExpansion.lean exists", bool(src))
    body = re.sub(r"/-.*?-/|--[^\n]*", "", src, flags=re.S)
    rep.check("lean", "no sorry / admit / axiom", not lean_findings(src, [])[0])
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
    """Known positives: each detector must fire on a planted fault, through the real checks."""
    import shutil
    import tempfile
    rep = Report()
    with tempfile.TemporaryDirectory() as td:
        T = Path(td)
        for f in HERE.glob("*.out.*"):
            shutil.copy(f, T / f.name)
        clean = Report(); check_invariants(clean, T)
        rep.check("self-test", "invariants pass on an unmodified copy", clean.ok)
        tj = json.loads((T / "trace_bond_count_cells.out.json").read_text())
        tj["octahedron"] = [2, 9, 12]
        (T / "trace_bond_count_cells.out.json").write_text(json.dumps(tj))
        a4 = json.loads((T / "trace_cells_a4.out.json").read_text())
        a4["over"]["b4_4He"] += 0.01
        (T / "trace_cells_a4.out.json").write_text(json.dumps(a4))
        bad = Report(); check_invariants(bad, T)
        failed = {n for g, n, ok, d in bad.rows if not ok}
        rep.check("self-test", "corrupted octahedron cell caught", any("octahedron" in n for n in failed))
        rep.check("self-test", "corrupted A≤4 tetra cell caught", any("A≤4" in n for n in failed))
        prose = Report(); check_prose(prose, T)
        rep.check("self-test", "prose check flags a number that no longer matches", not prose.ok)
    rep.check("self-test", "Lean: sorry caught", lean_findings("theorem x : True := by sorry", [])[0])
    rep.check("self-test", "Lean: private axiom caught", lean_findings("private axiom foo : False", [])[0])
    rep.check("self-test", "Lean: attributed axiom caught", lean_findings("@[simp] axiom foo : False", [])[0])
    rep.check("self-test", "Lean: missing theorem caught", lean_findings("theorem a : True := trivial", ["b"])[1] == ["b"])
    rep.check("self-test", "Lean: commented sorry ignored", not lean_findings("-- sorry\ntheorem a : True := trivial", [])[0])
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
    ap.add_argument("--lean", action="store_true", help="also compile CellExpansion.lean (needs lean on PATH + LEAN_PATH)")
    ap.add_argument("--json", help="write the verdict table here")
    a = ap.parse_args()
    if a.self_test:
        return self_test()
    rep = Report()
    check_identities(rep)
    check_invariants(rep)
    check_shapes(rep, 6 if a.rerun else 5)
    check_kauffman(rep)
    check_prose(rep)
    check_lean(rep, compile_=a.lean)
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
