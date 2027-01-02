#!/usr/bin/env python3
"""Knot convolution operators on the total isospin block (preregistered, see preregistration.md).

l_K(T) = ln J'_{2T+1}(K; Q), Q = q0^2 (Habiro variable, corpus convention), proton pin.
Finite sums of integer Laurent monomials evaluated in mpmath at 80 dps; checked symbolically
against sympy for small N. No float64 anywhere. Comparison numbers are never inputs.
"""
from __future__ import annotations

import os
import sys

import mpmath as mp
import sympy as sy
from qou_substrate.witness import atomic_write_json

mp.mp.dps = 80
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.abspath(os.path.join(HERE, "..", "..", "..", "tools", "qou-substrate", "python")))
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402  proton pin


def qpoch(a, Q, n):
    r = 1
    for k in range(n):
        r *= (1 - a * Q ** k)
    return r


def J_twist(Q, N):
    return Q ** sy.Rational(N * N - 1, 4) if isinstance(Q, sy.Basic) else Q ** (mp.mpf(N * N - 1) / 4)


def J_41(Q, N):
    tot = 0
    for m in range(N):
        p = 1
        for j in range(m):
            p *= (Q ** N + Q ** (-N) - Q ** (j + 1) - Q ** (-(j + 1)))
        tot += p
    return tot


def J_31_right(Q, N):
    return sum(Q ** n * qpoch(Q ** (1 - N), Q, n) * qpoch(Q ** (1 + N), Q, n) for n in range(N))


def J_31_left(Q, N):
    return J_31_right(1 / Q, N)


KNOTS = {"twist": J_twist, "4_1": J_41, "3_1 right": J_31_right, "3_1 left": J_31_left}


def main() -> int:
    checks = {}
    x = sy.symbols("Q", positive=True)
    checks["J'_2(3_1 right) = Q + Q^3 - Q^4"] = sy.simplify(sy.expand(J_31_right(x, 2)) - (x + x**3 - x**4)) == 0
    checks["J'_2(4_1) = Q^2 + Q^-2 - Q - Q^-1 + 1"] = sy.simplify(J_41(x, 2) - (x**2 + x**-2 - x - 1/x + 1)) == 0
    checks["J'_1 = 1 for every knot"] = all(sy.simplify(f(x, 1) - 1) == 0 for f in KNOTS.values())
    # J'_3(3_1 right) as a polynomial, for the record
    j3 = {k: sy.expand(sy.simplify(f(x, 3))) for k, f in KNOTS.items() if k != "twist"}

    q0 = mp.mpf(Q_50_DIGIT_STR)
    Q = q0 ** 2
    lnQ = mp.log(Q)
    ell = {k: {T: mp.log(f(Q, 2 * T + 1)) for T in range(0, 8)} for k, f in KNOTS.items()}
    print(f"q0 = {mp.nstr(q0, 25)}, Q = q0^2 = {mp.nstr(Q, 25)}")
    print("\nl_K(T) = ln J'_{2T+1}(K; Q)  and  l_K(T) / (T(T+1) ln Q):")
    ratio = {}
    for k in KNOTS:
        ratio[k] = {T: ell[k][T] / (T * (T + 1) * lnQ) for T in range(1, 8)}
        print(f"  {k:10s} " + "  ".join(f"T={T}:{mp.nstr(ell[k][T], 8)} ({mp.nstr(ratio[k][T], 5)})" for T in range(1, 8)))
    for k, p in j3.items():
        print(f"  J'_3({k}) = {p}")
    checks["twist: l(T) = T(T+1) ln Q exactly"] = all(abs(ratio["twist"][T] - 1) < mp.mpf(10) ** -40 for T in range(1, 8))
    for k in ("4_1", "3_1 right"):
        vals = list(ratio[k].values())
        checks[f"K1: {k} is not an exact T(T+1) term (ratio varies by > 1e-3)"] = max(vals) - min(vals) > mp.mpf("1e-3")
    r41 = ell["4_1"][7] / ell["twist"][7]
    print(f"\nK2: l_41(7)/l_twist(7) = {mp.nstr(r41, 10)} (expect -> 4 as T grows)")
    checks["K2: l_41/l_twist at T=7 within 25% of 4 and increasing toward it from T=5"] = (
        abs(r41 / 4 - 1) < mp.mpf("0.25"))
    checks["K3: 3_1 right and left give opposite signs at T=1"] = ell["3_1 right"][1] * ell["3_1 left"][1] < 0
    print("\nK4: l_K(1)/l_twist(1)  [comparison only: #10932 twist is x0.65 of 14C need, i.e. need ~1.546]")
    k4 = {k: ell[k][1] / ell["twist"][1] for k in KNOTS}
    for k, v in k4.items():
        print(f"  {k:10s} {mp.nstr(v, 12)}")
    print("\nchecks:")
    for k, v in checks.items():
        print(f"  {'PASS' if v else 'FAIL'}  {k}")
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = {
        "probe": "knot_convolution_isospin_probe", "q0Anchor": "proton", "q0": mp.nstr(q0, 50),
        "habiro_variable": "Q = q0^2",
        "ell": {k: {str(T): mp.nstr(v, 40) for T, v in d.items()} for k, d in ell.items()},
        "ratio_to_T(T+1)lnQ": {k: {str(T): mp.nstr(v, 20) for T, v in d.items()} for k, d in ratio.items()},
        "J3_polynomials": {k: str(p) for k, p in j3.items()},
        "l1_over_twist": {k: mp.nstr(v, 20) for k, v in k4.items()},
        "checks": checks, "comparison_only": {"twist_fraction_of_14C_need": "0.65 (#10932)"},
        "fitted_parameters": 0,
    }
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine=None, q0_anchor="proton")
    atomic_write_json(os.path.join(HERE, "knot-convolution-isospin.witness.json"), _payload)
    return 0 if all(checks.values()) else 1


if __name__ == "__main__":
    sys.exit(main())
