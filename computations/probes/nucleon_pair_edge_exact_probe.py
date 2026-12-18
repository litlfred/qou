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

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
import chain_reaction_cascade_probe as P  # noqa: E402
import nucleon_pair_window_q_scan_probe as W  # noqa: E402

DPS = 500
D = 44
EXTRA = 7
MS = range(1, 9)
GRID = 200
MBIG = 400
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
    exprs = {}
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
        print(json.dumps({"m": m, **out["pairs"]["(3,3,%d)" % m]}, default=_mpf_strict_json_default), flush=True)
        exprs[m] = {b: sp.expand(sp.sympify(v["chi_of_x"]).subs(sp.Symbol("x"), X))
                    for b, v in chis.items()}
    print(json.dumps(all_m(exprs, X), default=_mpf_strict_json_default), flush=True)
    print(json.dumps(bond_identity(), default=_mpf_strict_json_default), flush=True)
    return 0


def bond_identity():
    """(B - 1)(B^2 + (2+x) B + 1) on every irrep of H_5 at four q (B = the bond word)."""
    from hoefsmit_mpmath import BlockCacheMP, seminormal_matrices_mp

    mp.mp.dps = 300
    out = {}
    for qs in ("1.25", "1.5", "2", "3.75"):
        q = mp.mpf(qs)
        h = q - 1 / q
        cache = BlockCacheMP(q, h)
        worst = mp.mpf(0)
        for lam in ((5,), (4, 1), (3, 2), (3, 1, 1), (2, 2, 1), (2, 1, 1, 1), (1, 1, 1, 1, 1)):
            sig, dim, _ = seminormal_matrices_mp(lam, cache=cache)
            eye = mp.eye(dim)
            b = mp.eye(dim)
            for c, d, g in P.bond(0, h):
                b = b * (c * sig[g] + d * eye)
            z = (b - eye) * (b * b + (2 + h * h) * b + eye)
            worst = max([worst] + [abs(z[i, j]) for i in range(dim) for j in range(dim)])
        out[qs] = mp.nstr(worst, 3)
    return {"bond_cubic_identity_max_entry_dps300": out}


def all_m(exprs, X):
    """Bond recurrence chi_{m+3} = -(1+x) chi_{m+2} + (1+x) chi_{m+1} + chi_m (the bond word has
    eigenvalues 1 and the roots of mu^2 + (2+x) mu + 1), checked as exact polynomial identities,
    then the large-m sign of the even pairs and a sign scan of every m <= MBIG on the window."""
    rec = {b: [sp.expand(exprs[m + 3][b] + (1 + X) * exprs[m + 2][b] - (1 + X) * exprs[m + 1][b]
                         - exprs[m][b]) == 0 for m in range(1, 6)] for b in BLOCKS[1:]}
    c51 = {m: exprs[m]["(5,1)"] for m in exprs}
    c42 = {m: exprs[m]["(4,2)"] for m in exprs}
    c51[0] = sp.expand(c51[3] + (1 + X) * c51[2] - (1 + X) * c51[1])
    c42[0] = sp.expand(c42[3] + (1 + X) * c42[2] - (1 + X) * c42[1])
    # leading coefficient of mu^m on (5,1): zero where (1-x^2)^2 (x+4) = x^3 (x+2)^2
    lim = sp.expand((1 - X ** 2) ** 2 * (X + 4) - X ** 3 * (X + 2) ** 2)
    xinf = [r for r in sp.Poly(lim, X).real_roots() if 0 < r < 1][0]
    mp.mp.dps = 60
    xd, xn = (mp.sqrt(19) - 3) / 2, mp.sqrt(3) - 1
    bad = []
    for i in range(1, GRID + 1):
        x = xd + (xn - xd) * i / GRID
        seqs = []
        for c in (c51, c42):
            v = [mp.mpf(sp.N(c[k].subs(X, sp.Float(mp.nstr(x, 55), 55)), 55)) for k in range(3)]
            for k in range(3, MBIG + 1):
                v.append(-(1 + x) * v[k - 1] + (1 + x) * v[k - 2] + v[k - 3])
            seqs.append(v)
        bad += [m for m in range(1, MBIG + 1) if seqs[0][m] >= 0 and seqs[1][m] >= 0]
    return {"recurrence_exact": rec, "even_limit_polynomial": str(sp.factor(lim)),
            "even_limit_edge_x": str(sp.N(xinf, 25)),
            "window_scan": {"grid": GRID, "m_max": MBIG,
                            "pairs_with_both_(5,1)_and_(4,2)_nonnegative": bad}}


if __name__ == "__main__":
    raise SystemExit(main())
