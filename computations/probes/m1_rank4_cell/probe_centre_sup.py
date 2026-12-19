#!/usr/bin/env python3
"""M1 exhaustive centre sup for the 4He four-nucleon cell (PREREGISTRATION_CENTRE_SUP.md).
Route, letters and nucleon cells exactly as PR 13472 spin_half_cells.py (P1 routes, cup-cap e = q - sigma, P_(2,1)),
but the trace is kept per Wedderburn block (two-row shape r, total spin J = (12-2r)/2) of H_12.
Run from repo root: python3 -I computations/probes/m1_rank4_cell/probe_centre_sup.py"""
import sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "bond_word_cupcap"))
import flint, bond_word_cupcap_probe as B  # noqa: E402
from flint import arb, arb_mat  # noqa: E402
flint.ctx.prec = 200
q = B.q; d = q + 1/q; h = q - 1/q; E0 = B.E0T


def tbond(a, b, var):
    over = var == "over"; gs = list(range(a, b - 1))
    return [("S" if over else "I", g) for g in gs] + [("E", b - 1)] + [("I" if over else "S", g) for g in reversed(gs)]


ROUTE4 = [(1, 2, 3), (2, 5, 6), (2, 1, 7), (3, 8, 9), (3, 4, 10), (3, 0, 11)]
A = 4


def per_block(rep, var, bonded):
    out = []
    for r, (dim, gens, wt) in enumerate(rep.blocks):
        one = arb_mat(dim, dim)
        for i in range(dim):
            one[i, i] = 1
        L = lambda k, g: {"S": gens[g], "I": gens[g] - h * one, "E": q * one - gens[g]}[k]
        acc = one
        after = [[] for _ in range(A)]
        if bonded:
            for blk, a, b in ROUTE4:
                after[blk] += tbond(a, b, var)
        for k in range(A):
            e1 = q * one - gens[3 * k]; e2 = q * one - gens[3 * k + 1]; t = d * d - 1
            p3 = one - (d / t) * (e1 + e2) + (1 / t) * (e1 * e2 + e2 * e1)
            acc = acc * (one - p3)
            for kk, g in after[k]:
                acc = acc * L(kk, g)
        out.append(wt * sum((acc[i, i] for i in range(dim)), arb(0)))
    return out


rep = B.TwoRow(3 * A)
print(f"E0 = {E0.str(10)} MeV; blocks r = 0..{len(rep.blocks)-1} (J = (12-2r)/2)")
for var in ("over", "under"):
    pb, fr = per_block(rep, var, True), per_block(rep, var, False)
    sp, sf = sum(pb, arb(0)), sum(fr, arb(0))
    print(f"[{var}] total network B = {(-E0 * (sp / sf).log()).str(10)} MeV (PR 13472: 15.77)")
    ratios = []
    for r, (x, y) in enumerate(zip(pb, fr)):
        J = (12 - 2 * r) / 2
        if abs(float(y.mid())) < 1e-40:
            print(f"  J={J}: free weight 0 (block absent under P_(2,1)); bonded {x.str(6)}")
            continue
        pi, nu = x / sp, y / sf
        rt = pi / nu
        ratios.append((J, rt))
        print(f"  J={J}: pi={pi.str(8)} nu={nu.str(8)} pi/nu={rt.str(8)}  shift -E0 ln = "
              + ((-E0 * rt.log()).str(8) + " MeV" if float(rt.mid()) > 0 else "n/a (pi/nu <= 0)"))
    pos = [(J, rt) for J, rt in ratios if float(rt.mid()) > 0]
    if len(pos) == len(ratios):
        lo = min(pos, key=lambda t: float(t[1].mid())); hi = max(pos, key=lambda t: float(t[1].mid()))
        print(f"  range of central cell shift: [{(-E0*hi[1].log()).str(6)}, {(-E0*lo[1].log()).str(6)}] MeV "
              f"(max at J={lo[0]})")
    else:
        print("  some pi_J/nu_J <= 0: cone reading is not a log on those blocks (stated, not used)")
