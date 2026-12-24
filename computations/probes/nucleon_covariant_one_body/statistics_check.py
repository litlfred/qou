"""Exact check of the braid-statistics cases.

Rational arithmetic, no measured input. For spin and isospin 1/2 it computes the dimension of the
vectors that every crossing fixes, or changes the sign of, for equal and for opposite braiding.
The Lean statements are in QOU/StandardModel/NucleonBraidStatistics.lean.
"""
import json
import pathlib

import sympy as sp


def dims(q):
    h = q - 1 / q
    r1 = sp.Matrix([[h, 1, 0], [1, 0, 0], [0, 0, q]])  # basis: down spin on strand 1, 2, 3
    r2 = sp.Matrix([[q, 0, 0], [0, h, 1], [0, 1, 0]])
    raising = sp.Matrix([[q, 1, 1 / q]])
    x = sp.symbols("x:9")
    P = sp.Matrix(3, 3, x)
    out = {}
    for name, inv in (("equal", False), ("opposite", True)):
        for sign in (1, -1):
            eqs = list(raising * P) + list(P * raising.T)
            for r in (r1, r2):
                iso = r.inv() if inv else r
                eqs += list(r * P * iso.T - sign * P)
            A, _ = sp.linear_eq_to_matrix(eqs, list(x))
            out[f"{name}, {'fixed' if sign == 1 else 'sign'}"] = 9 - A.rank()
    return out


res = []
for q in (sp.Integer(1), sp.Rational(3, 2), sp.Rational(2, 3), sp.Rational(11, 10)):
    d = dims(q)
    if q != 1:
        assert d == {"equal, fixed": 0, "equal, sign": 1, "opposite, fixed": 1, "opposite, sign": 0}
    res.append({"q": str(q), **{k: int(v) for k, v in d.items()}})
pathlib.Path(__file__).with_name("statistics_result.json").write_text(json.dumps(res, indent=1) + "\n")
print(json.dumps(res))
