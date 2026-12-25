#!/usr/bin/env python3
# polynomial_q_not_applicable: exact H_3(q) Gram algebra over Q(q), no Jones evaluation.
"""
The H_3(q) NF-basis Markov Gram over Q(q), exactly (bean qou-vhbw, epic qou-n72n).

G_{ij} = tr_M(b_i b_j) on the NF basis {1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀}
(`pyhecke.gram.NF_BASIS`), Convention D (z = q³/(q²+1)), built from the same
right-multiplication structure constants as `pyhecke.gram._hm_mp`, with
h = q − q⁻¹. Everything here is a rational function of q:

* det G = 0; the radical is v_w = (−1/q)^{len w} (the sign representation);
* the characteristic polynomial factors over Q(q), so the spectrum is exact:
      0                                      (×1, the radical)
      (q⁴+q²+1)/(q²+1)²                      (×3)
      −(q⁴+q²+1)/(q²+1)²                     (×1)
      (q⁸+q⁶+2q⁴+q²+1)/(q²+1)                (×1)
  (asserted against the characteristic polynomial, not assumed);
* the Moore–Penrose (quotient) inverse is (G + P)⁻¹ − P with P = v vᵀ/(vᵀv),
  exact over Q(q).

`at_pin(expr, digits)` evaluates at the pin's exact decimal q
(`q_parameter.Q_50_DIGIT_STR`, read as a rational) and returns an mpf.
"""
from __future__ import annotations

from functools import lru_cache

import mpmath as mp
import sympy as sp

Q = sp.Symbol("q", positive=True)
_H = Q - 1 / Q
_Z = Q ** 3 / (Q ** 2 + 1)
NF_BASIS = [(), (0,), (1,), (0, 1), (1, 0), (0, 1, 0)]
TR_M = [sp.Integer(1), _Z, _Z, _Z ** 2, _Z ** 2, _H * _Z ** 2 + _Z]
_RIGHT_MUL = {
    0: [(0, [(1, 1)]), (1, [(1, _H), (0, 1)]), (2, [(3, 1)]),
        (3, [(3, _H), (2, 1)]), (4, [(5, 1)]), (5, [(5, _H), (4, 1)])],
    1: [(0, [(2, 1)]), (1, [(4, 1)]), (2, [(2, _H), (0, 1)]),
        (3, [(5, 1)]), (4, [(4, _H), (1, 1)]), (5, [(5, _H), (3, 1)])],
}


def nf_of_word(word):
    nf = [sp.Integer(1)] + [sp.Integer(0)] * 5
    for g in word:
        out = [sp.Integer(0)] * 6
        for src, tgts in _RIGHT_MUL[g]:
            for tgt, co in tgts:
                out[tgt] += nf[src] * co
        nf = out
    return nf


@lru_cache(maxsize=1)
def gram():
    return sp.Matrix(6, 6, lambda i, j: sp.cancel(sum(
        c * t for c, t in zip(nf_of_word(NF_BASIS[i] + NF_BASIS[j]), TR_M))))


@lru_cache(maxsize=1)
def radical():
    v = sp.Matrix([(-1 / Q) ** len(w) for w in NF_BASIS])
    if any(sp.cancel(e) != 0 for e in gram() * v):
        raise AssertionError("sign vector is not in the radical")
    return v


_W = (Q ** 4 + Q ** 2 + 1) / (Q ** 2 + 1) ** 2
SPECTRUM = [  # (eigenvalue, multiplicity)
    (sp.Integer(0), 1),
    (_W, 3),
    (-_W, 1),
    ((Q ** 8 + Q ** 6 + 2 * Q ** 4 + Q ** 2 + 1) / (Q ** 2 + 1), 1),
]


@lru_cache(maxsize=1)
def spectrum():
    """The exact spectrum, checked: Π (x − λ)^m equals the characteristic
    polynomial of G identically in q."""
    x = sp.Symbol("x")
    cp = gram().charpoly(x).as_expr()
    prod = sp.Integer(1)
    for lam, m in SPECTRUM:
        prod *= (x - lam) ** m
    if sp.cancel(sp.together(cp - prod)) != 0:
        raise AssertionError("closed-form spectrum does not match charpoly")
    return SPECTRUM


@lru_cache(maxsize=1)
def quotient_inverse():
    v = radical()
    P = (v * v.T) / sp.cancel((v.T * v)[0])
    from sympy.polys.matrices import DomainMatrix
    dm = DomainMatrix.from_Matrix(gram() + P).to_field()
    Ginv = dm.inv().to_Matrix() - P
    return Ginv.applyfunc(sp.cancel)


@lru_cache(maxsize=4)
def operator_selection_certificate(n_target=1, box_m=10 ** 6):
    """Exact optimum of the operator-selection LP on this Gram
    (prop:operator-selection-lp; bean qou-wqm3):

        min t.x  s.t.  1.x = n,  G x >= 0,  x_i >= -M,   t_i = tr_M(b_i).

    t is the first column of G (b_0 = 1), so t.x = (Gx)_0 >= 0 on the feasible
    set and y = e_0, y_0 = 0, w = 0 is dual-feasible with value 0. The radical
    point x = n v/(1.v) has G x = 0 and value 0: zero gap, exactly. The dual
    optimum is unique: x is strictly inside the box, so w = 0; pairing
    G(y - e_0) = -y_0 1 with v gives y_0 = 0; y = e_0 + c v >= 0 forces c = 0
    because v has entries of both signs off index 0. So A* = {0}.

    Every identity is checked symbolically in q; 1.v != 0 and the box are
    checked at the pin's exact rational q. Returns a dict of exact sympy values.
    """
    from q_parameter import Q_50_DIGIT_STR
    G, v = gram(), radical()
    n = sp.Integer(n_target)
    t = [G[i, 0] for i in range(6)]
    if any(sp.cancel(t[i] - TR_M[i]) != 0 for i in range(6)):
        raise AssertionError("t_i != G_(i,0): the certificate's premise fails")
    one_v = sp.cancel(sum(v))
    x = [sp.cancel(n * v[i] / one_v) for i in range(6)]
    y = [sp.Integer(1)] + [sp.Integer(0)] * 5
    y0 = sp.Integer(0)
    gx = G * sp.Matrix(x)
    if any(sp.cancel(e) != 0 for e in gx) or sp.cancel(sum(x) - n) != 0:
        raise AssertionError("radical point is not primal-feasible")
    gy = G * sp.Matrix(y)
    if any(sp.cancel(y0 + gy[j] - t[j]) != 0 for j in range(6)):
        raise AssertionError("e_0 is not dual-feasible")
    primal = sp.cancel(sum(t[i] * x[i] for i in range(6)))
    dual = n * y0
    gap = sp.cancel(sum(y[i] * gx[i] for i in range(6)) + primal - dual)
    if primal != 0 or dual != 0 or gap != 0:
        raise AssertionError((primal, dual, gap))
    qr = sp.Rational(Q_50_DIGIT_STR)
    if one_v.subs(Q, qr) == 0:
        raise AssertionError("1.v = 0 at the pin")
    if any(abs(e.subs(Q, qr)) >= box_m for e in x):
        raise AssertionError("radical point leaves the box at the pin")
    return {"x": x, "y": y, "y0": y0, "t": t, "primal": primal,
            "dual": dual, "gap": gap, "active_set": [0]}


def certificate_as_lp_dict(cert, digits=50):
    """The certificate in `LpDualResult.to_dict()` field names: floats at the
    pin for the gate fields, *_str at `digits`, *_exact as rational functions."""
    with mp.workdps(digits + 10):
        xs = [at_pin(e, digits) for e in cert["x"]]
        return {
            "x_star": [float(e) for e in xs],
            "y0_star": 0.0,
            "y_star": [float(e) for e in cert["y"]],
            "active_set": list(cert["active_set"]),
            "primal_obj": 0.0, "dual_obj": 0.0, "duality_gap": 0.0,
            "feasible": True,
            "backend": "exact-certificate-Q(q)",
            "x_star_str": [mp.nstr(e, digits) for e in xs],
            "y0_star_str": "0",
            "y_star_str": [str(e) for e in cert["y"]],
            "primal_obj_str": "0", "dual_obj_str": "0", "duality_gap_str": "0",
            "gap_recomputed_str": str(cert["gap"]),
            "x_star_exact": [str(sp.factor(e)) for e in cert["x"]],
            "y_star_exact": [str(e) for e in cert["y"]],
        }


def at_pin(expr, digits=80):
    from q_parameter import Q_50_DIGIT_STR
    with mp.workdps(digits + 20):
        v = sp.N(sp.sympify(expr).subs(Q, sp.Rational(Q_50_DIGIT_STR)), digits + 20)
        return mp.mpf(str(v))


if __name__ == "__main__":
    print("spectrum check:", [(str(l), m) for l, m in spectrum()])
    c = operator_selection_certificate()
    print("LP certificate: gap", c["gap"], "x*", [str(sp.factor(e)) for e in c["x"]])
    G, Gi = gram(), quotient_inverse()
    from sympy.polys.matrices import DomainMatrix
    dG = DomainMatrix.from_Matrix(G).to_field()
    dGi = DomainMatrix.from_Matrix(Gi).to_field()
    print("G·G⁺·G = G:", (dG * dGi * dG - dG).to_Matrix().is_zero_matrix)
    print("G⁺·G·G⁺ = G⁺:", (dGi * dG * dGi - dGi).to_Matrix().is_zero_matrix)
