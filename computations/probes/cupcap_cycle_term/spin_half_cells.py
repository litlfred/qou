#!/usr/bin/env python3
"""Spin-1/2 nucleon cells P_(2,1) = 1 - p3 on P1 routes (PREREGISTRATION.md Amendment 3)."""
from fractions import Fraction
import itertools, json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "bond_word_cupcap"))
import flint, bond_word_cupcap_probe as B
from flint import arb, arb_mat
sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "substrate")); import codata_constants as _cc  # canonical AME2020 accessor
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
flint.ctx.prec = 200
q = B.q; d = q + 1/q; h = q - 1/q; E0 = B.E0T
AME = {2: Fraction(str(_cc.AME_B_DEUTERON_MEV_VALIDATION)), 3: Fraction(str(_cc.AME_B_TRITIUM_MEV_VALIDATION)), 4: Fraction(str(_cc.AME_B_HE4_MEV_VALIDATION))}  # AME2020, comparison only
def tbond(a, b, var):
    over = var == "over"; gs = list(range(a, b - 1))
    return [("S" if over else "I", g) for g in gs] + [("E", b - 1)] + [("I" if over else "S", g) for g in reversed(gs)]
ROUTES = {2: [(1, 2, 3)], 3: [(1, 2, 3), (2, 5, 6), (2, 1, 7)],
          4: [(1, 2, 3), (2, 5, 6), (2, 1, 7), (3, 8, 9), (3, 4, 10), (3, 0, 11)]}
def trace_with_cells(rep, A, var, cell, bonded):
    tot = arb(0)
    for dim, gens, wt in rep.blocks:
        one = arb_mat(dim, dim)
        for i in range(dim): one[i, i] = 1
        L = lambda k, g: {"S": gens[g], "I": gens[g] - h*one, "E": q*one - gens[g]}[k]
        acc = one
        after = [[] for _ in range(A)]
        if bonded:
            for blk, a, b in ROUTES[A]: after[blk] += tbond(a, b, var)
        for k in range(A):
            e1 = q*one - gens[3*k]; e2 = q*one - gens[3*k+1]; t = d*d - 1
            p3 = one - (d/t)*(e1+e2) + (1/t)*(e1*e2 + e2*e1)
            acc = acc * (one - p3 if cell == "21" else p3)
            for kk, g in after[k]: acc = acc * L(kk, g)
        tot += wt * sum((acc[i, i] for i in range(dim)), arb(0))
    return tot
out = {}
for A in (2, 3, 4):
    rep = B.TwoRow(3*A)
    for cell in ("21", "3"):
        for var in ("over", "under"):
            r = trace_with_cells(rep, A, var, cell, True) / trace_with_cells(rep, A, var, cell, False)
            Lb = float((-r.log()/d.log()).mid()); Bv = float((-E0*r.log()).mid())
            out[f"A{A}_{cell}_{var}"] = {"L_over_ln2": Lb, "B": Bv}
            print(f"A={A} cell P_({cell}) {var:5s} L/ln[2] = {Lb:.6f}  B = {Bv:.4f} MeV  AME {float(AME[A])}  ({float(100*(Fraction(Bv)-AME[A])/AME[A]):+.1f} %)", flush=True)
(HERE / "spin_half_cells.out.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
