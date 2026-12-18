#!/usr/bin/env python3
"""Nucleons as trivalent TL vertices (e1e2 / e2e1) on P1 routes; exact TL (PREREGISTRATION.md Amendment 4)."""
from fractions import Fraction
import json, sys, math
from pathlib import Path
HERE = Path(__file__).resolve().parent; sys.path.insert(0, str(HERE))
from tl_exact import TL
import sympy as sp
sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "substrate")); import codata_constants as _cc  # canonical AME2020 accessor
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
REPO = HERE.parents[2]
W = json.loads((REPO / "computations" / "gg-hadron-datum-table.witness.json").read_text())["data"]["q0_summary"]
q0 = sp.Float(W["q0"], 40); E0 = sp.Float(W["e0_tower_mev"], 40); d0 = q0 + 1/q0
q = sp.symbols("q", positive=True)
AME = {2: Fraction(str(_cc.AME_B_DEUTERON_MEV_VALIDATION)), 3: Fraction(str(_cc.AME_B_TRITIUM_MEV_VALIDATION)), 4: Fraction(str(_cc.AME_B_HE4_MEV_VALIDATION))}  # AME2020, comparison only
ROUTES = {2: [(1, 2, 3)], 3: [(1, 2, 3), (2, 5, 6), (2, 1, 7)],
          4: [(1, 2, 3), (2, 5, 6), (2, 1, 7), (3, 8, 9), (3, 4, 10), (3, 0, 11)]}
def tbond(a, b, var):
    over = var == "over"; gs = list(range(a, b - 1))
    return [("S" if over else "I", g) for g in gs] + [("E", b - 1)] + [("I" if over else "S", g) for g in reversed(gs)]
def word(A, var, cell, bonded):
    after = [[] for _ in range(A)]
    if bonded:
        for blk, a, b in ROUTES[A]: after[blk] += tbond(a, b, var)
    w = []
    for k in range(A):
        w += ([("E", 3*k), ("E", 3*k+1)] if cell == "e1e2" else [("E", 3*k+1), ("E", 3*k)]) + after[k]
    return w
def tosp(p): return sum(sp.nsimplify(v) * q**k for k, v in p.items())
out = {}
for A in (2, 3, 4):
    t = TL(3*A)
    for cell in ("e1e2", "e2e1"):
        for var in ("over", "under"):
            Xb = t.word(word(A, var, cell, True)); Xf = t.word(word(A, var, cell, False))
            r = sp.simplify(tosp(t.trace(Xb)) / tosp(t.trace(Xf)))
            loops_b = sorted({t.closure_loops(D) for D in Xb}); loops_f = sorted({t.closure_loops(D) for D in Xf})
            rv = float(r.subs(q, q0))
            if rv > 0:
                L = float(-sp.log(rv)/sp.log(d0)); Bv = float(-E0*sp.log(rv)); tail = f"L/ln[2]={L:.6f}  B={Bv:.4f} MeV  AME {float(AME[A])} ({float(100*(Fraction(Bv)-AME[A])/AME[A]):+.1f} %)"
            else:
                L = Bv = None; tail = f"ratio at q0 = {rv:.6g} <= 0: no readout (reading 3 fails)"
            out[f"A{A}_{cell}_{var}"] = {"ratio": str(sp.factor(r)), "ratio_q0": rv, "L": L, "B": Bv}
            print(f"A={A} {cell} {var:5s} ratio={sp.factor(r)}  {tail}  loops bonded {loops_b} free {loops_f}", flush=True)
(HERE / "trivalent_network.out.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
