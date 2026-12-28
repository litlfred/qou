#!/usr/bin/env python3
"""Formal Bridge A (bean qou-5ufw, item 1.2): DrinfeldJimboConj 3 (phiPoly (1/24)), exactly.

Exact (sympy) check of the hypothesis stated in
lean/QOU/BraidsAndKnots/HAdicDrinfeld/FormalBridgeA.lean at N = 3, the first level at which the
associator enters. Over Q[c]/(c^3), V = Q^2, t_ij = P_ij:

    d1 = P12 E(c P12),   d2 = Phi(cP23, cP12) P23 E(c P23) Phi(cP12, cP23),
    E(x) = 1 + x/2 + x^2/8,   Phi = 1 + [A, B]/24,   q = E(c), q^-1 = E(-c),

and Jimbo's rc1, rc2 (BraidKnotOctonion.RMatrixSl2) at (q, q^-1). Solves the linear system for a
weight-preserving F = 1 + c X1 + c^2 X2 with F d_j = R_j F mod c^3, j = 1, 2, and reports one
solution with all free parameters set to 0 (PYTHONHASHSEED-independent: free symbols are sorted).
Also checks that with Phi = 1 there is no F at all, weight-preserving or not.

Writes formal-bridge-a-three-strand-conj.witness.json next to this file. No measured value.
"""

import itertools
import json
from pathlib import Path

import sympy as sp


def _stamp(d):  # provenance stamp (bean qou-7aum): engine, scriptFile, commitSha
    import sys as _sys
    _sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools/qou-substrate/python"))
    from qou_substrate.witness import WitnessBuilder as _WB
    d.setdefault("scriptFile", Path(__file__).name)
    _WB.stamp_staleness_metadata(d, script_path=__file__, engine="sympy " + sp.__version__,
                                 q0_anchor=False, q0_anchor_reason=d.get("q0AnchorReason"))
    return d

T = list(itertools.product([0, 1], repeat=3))
c = sp.Symbol("c")
ONE = sp.eye(8)


def mat(f):
    return sp.Matrix(8, 8, lambda i, j: f(T[i], T[j]))


def r_check(q, qi, a, b):
    if a == b:
        return q if b[0] == b[1] else (q - qi if b[0] < b[1] else 0)
    return 1 if a == (b[1], b[0]) else 0


def mod_c3(m):
    return m.applyfunc(lambda e: sp.series(sp.expand(e), c, 0, 3).removeO())


Q, QI = 1 + c / 2 + c ** 2 / 8, 1 - c / 2 + c ** 2 / 8
R1 = mat(lambda a, b: r_check(Q, QI, (a[0], a[1]), (b[0], b[1])) * (1 if a[2] == b[2] else 0))
R2 = mat(lambda a, b: (1 if a[0] == b[0] else 0) * r_check(Q, QI, (a[1], a[2]), (b[1], b[2])))
P12 = mat(lambda a, b: 1 if a == (b[1], b[0], b[2]) else 0)
P23 = mat(lambda a, b: 1 if a == (b[0], b[2], b[1]) else 0)


def expo(x):
    return ONE + x / 2 + x * x / 8


def gens(with_phi):
    comm = (c * P12) * (c * P23) - (c * P23) * (c * P12)
    phi = ONE + comm / 24 if with_phi else ONE
    phi_inv = ONE - comm / 24 if with_phi else ONE
    return P12 * expo(c * P12), mod_c3(phi_inv * P23 * expo(c * P23) * phi)


def solve(d1, d2, weight_preserving):
    def unknown(name):
        return sp.Matrix(8, 8, lambda i, j: sp.Symbol(f"{name}_{i}_{j}")
                         if (not weight_preserving or sum(T[i]) == sum(T[j])) else 0)
    x1, x2 = unknown("x"), unknown("y")
    f = ONE + c * x1 + c ** 2 * x2
    eqs = []
    for d, r in ((d1, R1), (d2, R2)):
        for e in mod_c3(f * d - r * f):
            e = sp.expand(e)
            eqs += [e.coeff(c, k) for k in range(3) if e.coeff(c, k) != 0]
    syms = sorted(x1.free_symbols | x2.free_symbols, key=str)
    return x1, x2, syms, sp.solve(eqs, syms, dict=True)


def entries(m):
    return [[str(T[i]), str(T[j]), str(m[i, j])] for i in range(8) for j in range(8) if m[i, j] != 0]


def main():
    d1, d2 = gens(True)
    x1, x2, syms, sol = solve(d1, d2, True)
    s = sol[0]
    zero = {v: 0 for v in syms}
    x1s, x2s = x1.subs(s).subs(zero), x2.subs(s).subs(zero)
    f = ONE + c * x1s + c ** 2 * x2s
    g = ONE - c * x1s + c ** 2 * (x1s * x1s - x2s)
    checks = {
        "solutions_found": len(sol),
        "F_d1_eq_R1_F_mod_c3": mod_c3(f * d1 - R1 * f) == sp.zeros(8, 8),
        "F_d2_eq_R2_F_mod_c3": mod_c3(f * d2 - R2 * f) == sp.zeros(8, 8),
        "F_G_eq_1_mod_c3": mod_c3(f * g) == ONE and mod_c3(g * f) == ONE,
    }
    e1, e2 = gens(False)
    checks["braid_relation_without_Phi_mod_c3"] = mod_c3(e1 * e2 * e1 - e2 * e1 * e2) == sp.zeros(8, 8)
    checks["conjugator_without_Phi_any_F"] = len(solve(e1, e2, False)[3])
    witness = {"computation": "formal-bridge-a-three-strand-conj", "engine": "sympy " + sp.__version__,
               "exact": True, "measured_values_used": False, "checks": checks,
               "q0Anchor": "independent", "q0AnchorReason": "exact symbolic sympy algebra mod c^3; no q0 is read",
               "X1": entries(x1s), "X2": entries(x2s)}
    Path(__file__).with_name("formal-bridge-a-three-strand-conj.witness.json").write_text(
        json.dumps(_stamp(witness), indent=2) + "\n")
    print(json.dumps(checks, indent=2))


if __name__ == "__main__":
    main()
