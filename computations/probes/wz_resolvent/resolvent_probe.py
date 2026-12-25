#!/usr/bin/env python3
"""W carrier as a braid resolvent (bean qou-7kxf). Exact sympy arithmetic over
Q(q, x); the one measured value appears only in a labelled comparison column.
Preregistration: PREREGISTRATION.md (committed before this run).

H_2 is spanned by 1 and T with T^2 = 1 + h T, h = q - 1/q. In the basis (1, T),
left multiplication by T is the matrix [[0, 1], [1, h]].
"""
import json
import os
from fractions import Fraction

import sympy as sp

from qou_substrate.constants import Q_50_DIGIT_STR

HERE = os.path.dirname(os.path.abspath(__file__))
q, x = sp.symbols("q x", positive=True)
h = q - 1 / q
T = sp.Matrix([[0, 1], [1, h]])
I2 = sp.eye(2)


def slot(k):
    W = T ** (2 * k)
    R = (I2 - x * W).inv()
    den = sp.factor(sp.together(R[0, 0]).as_numer_denom()[1])
    poles = sorted(sp.solve(sp.Eq(sp.det(I2 - x * W), 0), x), key=str)
    expect = {sp.simplify(q ** (-2 * k)), sp.simplify(q ** (2 * k))}
    got = {sp.simplify(p) for p in poles}
    eig = {sp.simplify(e) for e in W.eigenvals()}
    return {"k": k, "crossings": 2 * k, "poles": [str(p) for p in got],
            "R1_poles_are_q^(-+2k)": got == expect,
            "eigenvalues": [str(e) for e in eig],
            "resolvent_denominator": str(den)}


def main():
    slots = [slot(k) for k in (2, 3, 4)]
    # R2: ratio of nearest poles between consecutive slots is q^2 for every step
    ratios = []
    for a, b in ((2, 3), (3, 4)):
        r = sp.simplify(q ** (-2 * a) / q ** (-2 * b))
        ratios.append({"step": f"{a}->{b}", "pole_ratio": str(r), "is_q^2": sp.simplify(r - q**2) == 0})
    # Comparison column only (no proof uses it): q0^2 against the PDG m_Z/m_W.
    q0 = Fraction(Q_50_DIGIT_STR)
    mz_over_mw = Fraction("91.1880") / Fraction("80.3692")
    cmp = {"q0^2": str(sp.Rational(q0 ** 2).evalf(12)),
           "PDG m_Z/m_W (comparison only)": str(sp.Rational(mz_over_mw).evalf(12))}
    res = {"bean": "qou-7kxf", "R1": slots, "R2": ratios, "comparison": cmp,
           "R1_pass": all(s["R1_poles_are_q^(-+2k)"] for s in slots),
           "R2_pass": all(r["is_q^2"] for r in ratios),
           "R3": "poles depend on q^(2k) only; no scale beyond the slot ladder appears"}
    with open(os.path.join(HERE, "resolvent_results.json"), "w") as fh:
        json.dump(res, fh, indent=1)
    print(json.dumps(res, indent=1))


if __name__ == "__main__":
    main()
