#!/usr/bin/env python3
"""Why level 4, and is there a real-q0 analogue of the D4 condensation?

Preregistered in PREREGISTRATION_flavour_level_four.md (commit ad8f52590d).

Question A: the weak su(2) sits in su(3) through an irreducible 3-dimensional
representation (W = Sym^2 V), whose Dynkin index is I(1) = 4.  SU(3)_l
therefore restricts to SU(2)_{4l}; the condensation is conformal (equal
central charges) only at l = 1, so k = 4.

Question B: at real q > 1 every simple L_j (j >= 1) of Rep U_q(sl2) has
theta_j^2 = q^{j(j+2)} > 1 and dim L_j = [j+1]_q > 1, so no L_j is a
summand of a connected etale algebra and no simple current exists.

Exact arithmetic only (Fraction, sympy).  No float, no mpmath, no measured input.
"""
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
import json, os, sys
from fractions import Fraction

import sympy as sp


def dynkin_index(two_j):
    """I(j) = (2/3) j (j+1) (2j+1), normalised so I(1/2) = 1; argument is 2j."""
    j = Fraction(two_j, 2)
    return Fraction(2, 3) * j * (j + 1) * (2 * j + 1)


def three_dim_reps():
    # all su(2) representations of total dimension 3, as lists of 2j
    return {"spin 1": [2], "spin 1/2 + 0": [1, 0], "0 + 0 + 0": [0, 0, 0]}


def c_su2(k):
    return Fraction(3 * k, k + 2)


def c_su3(l):
    return Fraction(8 * l, l + 3)


def qint(n, q):
    return sum(q ** (n - 1 - 2 * a) for a in range(n))


def main():
    checks = []
    # A1
    idx = {name: sum(dynkin_index(t) for t in reps) for name, reps in three_dim_reps().items()}
    checks.append(("A1 I(1/2) = 1", dynkin_index(1) == 1))
    checks.append(("A1 index of spin 1 is 4", idx["spin 1"] == 4))
    checks.append(("A1 indices 4, 1, 0 for the three 3-dim reps",
                   [idx[n] for n in ("spin 1", "spin 1/2 + 0", "0 + 0 + 0")] == [4, 1, 0]))
    irreducible = [n for n, reps in three_dim_reps().items() if len(reps) == 1]
    checks.append(("A1 only spin 1 is irreducible", irreducible == ["spin 1"]))
    # su(3) fundamental has index 1 in the same normalisation, so k = 4 l (A2)
    embedding_index = idx["spin 1"] / 1
    checks.append(("A2 SU(3)_l restricts to SU(2)_{4l}", embedding_index == 4))
    # A3 symbolic and exact
    l = sp.Symbol("l", positive=True, integer=True)
    sol = sp.solve(sp.Eq(sp.Rational(3) * 4 * l / (4 * l + 2), 8 * l / (l + 3)), l)
    checks.append(("A3 c(SU(2)_{4l}) = c(SU(3)_l) iff l = 1 (symbolic)", sol == [1]))
    conformal = [ll for ll in range(1, 201) if c_su2(4 * ll) == c_su3(ll)]
    checks.append(("A3 exact scan l = 1..200: only l = 1", conformal == [1]))
    checks.append(("A3 c = 2 at k = 4", c_su2(4) == 2 == c_su3(1)))
    # other 3-dim reps: index m, does c(SU(2)_{m l}) = c(SU(3)_l) for any l?
    other = {n: [ll for ll in range(1, 201) if idx[n] > 0 and c_su2(int(idx[n]) * ll) == c_su3(ll)]
             for n in ("spin 1/2 + 0",)}
    checks.append(("A3 the reducible index-1 embedding is never conformal", other["spin 1/2 + 0"] == []))
    # A4: D-type levels k = 4n, conformal into SU(3)_n only at n = 1
    a4 = [n for n in range(1, 7) if c_su2(4 * n) == c_su3(n)]
    checks.append(("A4 among k = 4n, n = 1..6, only n = 1 is conformal into SU(3)_n", a4 == [1]))

    # B1, B2 symbolic in q
    q = sp.Symbol("q", positive=True)
    b1_sym, b2_sym = [], []
    for jj in range(1, 21):
        t = sp.factor(q ** (jj * (jj + 2)) - 1)
        # q^N - 1 = (q - 1) * (1 + q + ... + q^{N-1}); second factor has positive coefficients
        quotient = sp.Poly(sp.cancel((q ** (jj * (jj + 2)) - 1) / (q - 1)), q)
        b1_sym.append(all(c > 0 for c in quotient.coeffs()))
        # pair the terms a and j - a: q^{2a} + q^{2(j-a)} - 2 q^j = (q^{2a} - q^j)^2 / q^{2a}
        lhs = sp.expand(q ** jj * qint(jj + 1, q) - (jj + 1) * q ** jj)
        pairs = sum((q ** (2 * a) - q ** jj) * (q ** (2 * a) - q ** jj) / q ** (2 * a)
                    for a in range(0, (jj + 1) // 2))
        b2_sym.append(sp.simplify(lhs - pairs) == 0)
    checks.append(("B1 q^{j(j+2)} - 1 = (q - 1) * (positive-coefficient poly), j = 1..20", all(b1_sym)))
    checks.append(("B2 q^j([j+1]_q - (j+1)) = sum of squares (q^{2a} - q^j)^2 / q^{2a}, j = 1..20", all(b2_sym)))
    samples = [Fraction(11, 10), Fraction(3, 2), Fraction(2)]
    b1_num = all(qq ** (jj * (jj + 2)) > 1 for qq in samples for jj in range(1, 21))
    b2_num = all(qint(jj + 1, qq) > jj + 1 for qq in samples for jj in range(1, 21))
    checks.append(("B1 exact at q = 11/10, 3/2, 2: theta_j^2 > 1", b1_num))
    checks.append(("B2 exact at q = 11/10, 3/2, 2: [j+1]_q > j+1", b2_num))
    # contrast: at the root of unity q = exp(i pi/6), theta_4 = q^12 = 1
    checks.append(("contrast k = 4: theta_4 exponent j(j+2)/2 = 12 = 2(k+2)", 4 * 6 // 2 == 2 * (4 + 2)))

    for name, ok in checks:
        print(("PASS " if ok else "FAIL ") + name)
    wit = {
        "schema": "witness/v1",
        "producer": "computations/eightfold_way/flavour_level_four_probe.py",
        "preregistration": "computations/eightfold_way/PREREGISTRATION_flavour_level_four.md",
        "q0Anchor": "independent",
        "q0AnchorReason": "exact Fraction and sympy rational arithmetic for level-four flavour fusion; no q0 evaluation",
        "arithmetic": "exact: Fraction and sympy rationals",
        "fitted_parameters": 0,
        "dynkin_indices_3dim": {k: str(v) for k, v in idx.items()},
        "conformal_levels_l_upto_200": conformal,
        "central_charge_k4": str(c_su2(4)),
        "checks": {n: bool(ok) for n, ok in checks},
        "allPassed": all(ok for _, ok in checks),
    }
    path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "flavour-level-four.witness.json")
    with open(path, "w") as fh:
        json.dump(_WB.stamp_staleness_metadata(wit, script_path=__file__, engine="sympy", q0_anchor=False), fh, indent=2, sort_keys=True)
        fh.write("\n")
    return 0 if wit["allPassed"] else 1


if __name__ == "__main__":
    sys.exit(main())
