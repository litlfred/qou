#!/usr/bin/env python3
"""Exact check: dim W_w = 2 dim S_{w+2} + 1 for small even w.

W_w is the space of period polynomials of degree <= w: p with
p|(1+S) = 0 and p|(1+U+U^2) = 0, where (p|g)(X) = (cX+d)^w p((aX+b)/(cX+d)),
S = [[0,-1],[1,0]], U = TS = [[1,-1],[1,0]]. These are the two cocycle
conditions proved abstractly in MathlibExt/BraidModular.lean
(period_relation_S, period_relation_U). Exact rational arithmetic (sympy);
no floats. Output: period_polynomial_dims_probe.witness.json.
"""
import json
import sympy as sp
from qou_substrate.witness import q0_stamped  # noqa: E402

X = sp.Symbol("X")


def slash(p, g, w):
    (a, b), (c, d) = g
    return sp.expand(sp.cancel((c * X + d) ** w * p.subs(X, (a * X + b) / (c * X + d))))


def dim_cusp(k):
    # dim S_k(SL2(Z)) for even k >= 4: floor(k/12) - 1 if k = 2 mod 12, else floor(k/12).
    return k // 12 - 1 if k % 12 == 2 else k // 12


def dim_W(w):
    S = ((0, -1), (1, 0))
    U = ((1, -1), (1, 0))
    U2 = ((0, -1), (1, -1))
    rows = []
    basis = [X**i for i in range(w + 1)]
    cols = []
    for m in basis:
        e1 = sp.Poly(m + slash(m, S, w), X).all_coeffs()[::-1]
        e2 = sp.Poly(m + slash(m, U, w) + slash(m, U2, w), X).all_coeffs()[::-1]
        e1 += [0] * (w + 1 - len(e1))
        e2 += [0] * (w + 1 - len(e2))
        cols.append(e1 + e2)
    M = sp.Matrix(cols).T
    return (w + 1) - M.rank()


if __name__ == "__main__":
    out = []
    for w in range(2, 31, 2):
        dw = dim_W(w)
        ds = dim_cusp(w + 2)
        out.append({"w": w, "dim_W": dw, "dim_S_w_plus_2": ds,
                    "matches_2dimS_plus_1": dw == 2 * ds + 1})
        print(w, dw, ds, dw == 2 * ds + 1)
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = q0_stamped({"probe": "period_polynomial_dims", "arithmetic": "exact (sympy)",
               "rows": out, "all_match": all(r["matches_2dimS_plus_1"] for r in out)}, "independent", "exact/symbolic computation; reads no q0 anchor")
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="sympy", q0_anchor="independent")
    with open(__file__.replace(".py", ".witness.json"), "w") as f:
        json.dump(_payload, f, indent=2)
