"""Exact (3,3,m) pair characters in H_6 as polynomials in x = h^2, and the exact pair edges.

Thread "Model JWST little red dots as aeon relics", owner 2026-11-28 ("keep working. derive").
The window probe (nucleon_pair_window_q_scan_probe.py) bisected the pair edge q_D numerically.
This probe derives it.

Method. Each H_6 block character of the bonded-pair word (3,3,m) is a Laurent polynomial in q
with integer coefficients. It is evaluated at N = 2D+1 exact decimal points q_j = 1 + j/8 at
500 digits, the Laurent coefficients in degrees [-D, D] are solved for, rounded to integers
(maximum deviation reported), and the result is checked at extra points not used in the solve
(residual reported). Being invariant under q -> 1/q, it is rewritten as a polynomial in
x = (q - 1/q)^2 and factored with sympy. The confined set in x is then computed exactly.

Model units, mathematics only: no measured value is read.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
import chain_reaction_cascade_probe as P  # noqa: E402
import nucleon_pair_window_q_scan_probe as W  # noqa: E402

DPS = 500
D = 44
EXTRA = 7
MS = range(1, 9)
BLOCKS = ["(6)", "(5,1)", "(4,2)", "(3,3)"]


def main() -> int:
    P.DPS = DPS
    mp.mp.dps = DPS
    n = 2 * D + 1
    pts = [mp.mpf(1) + mp.mpf(j) / 8 for j in range(1, n + EXTRA + 1)]
    vals = {m: [] for m in MS}
    for q in pts:
        W.setq(mp.nstr(q, 30))
        mp.mp.dps = DPS
        for m in MS:
            vals[m].append(W.pair_chars(3, 3, m)[:4])
    A = mp.matrix([[q ** e for e in range(-D, D + 1)] for q in pts[:n]])
    Q, X = sp.symbols("q x")
    x_nucleon = sp.sqrt(3) - 1
    out = {"degree_bound": D, "dps": DPS, "pairs": {}}
    for m in MS:
        chis = {}
        for b in range(4):
            c = mp.lu_solve(A, mp.matrix([v[b] for v in vals[m][:n]]))
            ints = {e: int(mp.nint(c[i])) for i, e in enumerate(range(-D, D + 1))}
            dev = max(abs(c[i] - ints[e]) for i, e in enumerate(range(-D, D + 1)))
            res = max(abs(mp.fsum(v * q ** e for e, v in ints.items() if v) - vv[b])
                      for q, vv in zip(pts[n:], vals[m][n:]))
            f = sum(v * Q ** e for e, v in ints.items() if v)
            deg = max([abs(e) for e, v in ints.items() if v] or [0])
            cs = sp.symbols("c0:%d" % (deg // 2 + 2))
            poly = sum(cc * X ** i for i, cc in enumerate(cs))
            eq = sp.expand((poly.subs(X, (Q - 1 / Q) ** 2) - f) * Q ** (deg + 2))
            sol = sp.solve(sp.Poly(eq, Q).coeffs(), cs, dict=True)
            fx = sp.expand(poly.subs(sol[0]))
            chis[BLOCKS[b]] = {"chi_of_x": str(sp.factor(fx)),
                               "max_integer_deviation": mp.nstr(dev, 3),
                               "extra_point_residual": mp.nstr(res, 3), "_expr": fx}
        conf = sp.Interval(0, x_nucleon)
        for v in chis.values():
            conf = conf.intersect(sp.solveset(v["_expr"] >= 0, X, sp.Interval(0, 2)))
        for v in chis.values():
            del v["_expr"]
        edge = conf.sup
        out["pairs"]["(3,3,%d)" % m] = {
            "characters": chis,
            "confined_x_set": str(conf),
            "edge_x": str(sp.nsimplify(edge)) if edge.is_algebraic else str(edge),
            "edge_x_minpoly": str(sp.minimal_polynomial(edge, X)),
            "edge_x_value": str(sp.N(edge, 30)),
        }
        print(json.dumps({"m": m, **out["pairs"]["(3,3,%d)" % m]}), flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
