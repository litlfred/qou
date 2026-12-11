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


def at_pin(expr, digits=80):
    from q_parameter import Q_50_DIGIT_STR
    with mp.workdps(digits + 20):
        v = sp.N(sp.sympify(expr).subs(Q, sp.Rational(Q_50_DIGIT_STR)), digits + 20)
        return mp.mpf(str(v))


if __name__ == "__main__":
    print("spectrum check:", [(str(l), m) for l, m in spectrum()])
    G, Gi = gram(), quotient_inverse()
    from sympy.polys.matrices import DomainMatrix
    dG = DomainMatrix.from_Matrix(G).to_field()
    dGi = DomainMatrix.from_Matrix(Gi).to_field()
    print("G·G⁺·G = G:", (dG * dGi * dG - dG).to_Matrix().is_zero_matrix)
    print("G⁺·G·G⁺ = G⁺:", (dGi * dG * dGi - dGi).to_Matrix().is_zero_matrix)
