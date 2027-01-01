#!/usr/bin/env python3
"""Rank-3 companion of the figure-eight coloured-Jones recurrence: q-order profile.

Bean `qou-kbr1`. Scope remark of
`thm:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes` says a palindromic
valuation profile (0, -1, -1, 0) is "expected" at r = 1 from a z-graded companion of
the coloured-Jones recurrence, but no companion was written down. This probe writes it
down and computes the profile.

PREREGISTERED QUESTION (2026-12-19, before this file was committed; a scratch run of
the same code preceded it in the session and is reported in the audit note):
  Q1. Does the third-order homogeneous recurrence of Garoufalidis-Le 2005, Section 6.2
      (Out[7], "MakeHomRec"), annihilate J_n(4_1) for every n checked?
  Q2. With z = q^n treated as an independent variable and the operator made monic in
      the top shift, what are the lowest q-orders (v0, v1, v2, v3) of its coefficients?
  Q3. Is that profile (0, -1, -1, 0)? If not, does any gauge J_n -> q^{a n^2 + b n} J_n
      make it palindromic (v0 = v3 = 0, v1 = v2)?
No value is matched to a target. Exact arithmetic only (sympy over Q(q, z)).

Source: S. Garoufalidis and T. T. Q. Le, "The colored Jones function is q-holonomic",
Geom. Topol. 9 (2005) 1253-1293, Section 6.2 "Recursion relations for the colored
Jones function of the figure 8 knot", equation (eq.figure8) and Out[7]
(library/0309214v3/sections/sec-020-62-recursion-relations-for-the-colored-jones-fun.md).
"""
import sys

import sympy as sp

q, z = sp.symbols("q z")


def J(n):
    """GL 2005 eq. (figure8): sum_k q^{nk} (q^{-n-1}; q^{-1})_k (q^{-n+1}; q)_k."""
    s = 0
    for k in range(n + 1):
        t = q ** (n * k)
        for j in range(k):
            t *= (1 - q ** (-n - 1 - j)) * (1 - q ** (-n + 1 + j))
        s += t
    return sp.expand(s)


# GL 2005 Section 6.2, Out[7], with z = q^n; a_k multiplies SUM[n - 3 + k].
a0 = q**2 * z * (-q**3 + z) / ((q**2 + z) * (-q**5 + z**2))
a1 = -q**-2 * z**-1 * (q**2 - z) * (q**8 + z**4 - 2*q**6*z + q**7*z - q**3*z**2
                                   + q**4*z**2 - q**5*z**2 + q*z**3 - 2*q**2*z**3) \
    / ((q + z) * (q**5 - z**2))
a2 = q**-1 * z**-1 * (-q + z) * (q**4 + z**4 + q**2*z - 2*q**3*z - q*z**2 + q**2*z**2
                                 - q**3*z**2 - 2*q*z**3 + q**2*z**3) \
    / ((q**2 + z) * (-q + z**2))
a3 = q * z * (-1 + z) / ((q + z) * (q - z**2))
A = [a0, a1, a2, a3]


def lowest_q_order(expr):
    num, den = sp.fraction(sp.factor(sp.together(expr)))

    def lo(p):
        P = sp.Poly(sp.expand(p), q, 1 / q) if p.has(1 / q) else sp.Poly(sp.expand(p), q)
        return min(m[0] - (m[1] if len(m) > 1 else 0) for m in P.monoms())
    return lo(num) - lo(den)


def main():
    fails = 0

    print("Q1. recurrence check, exact, n = 4..12")
    for n in range(4, 13):
        r = sum(A[k].subs(z, q**n) * J(n - 3 + k) for k in range(4))
        ok = sp.simplify(sp.together(r)) == 0
        print(f"  n = {n:2d}: annihilated = {ok}")
        fails += not ok
    anchor = sp.simplify(J(2) - (q**-2 - q**-1 + 1 - q + q**2)) == 0
    print(f"  anchor J_2 = Jones(4_1): {anchor}")
    fails += not anchor

    print("\nQ2. monic companion, z independent")
    M = [sp.factor(sp.together(a / a3)) for a in A]
    for k, m in enumerate(M):
        print(f"  A{k} = {m}")
    v = [lowest_q_order(m) for m in M]
    print(f"  lowest q-orders (v0, v1, v2, v3) = {tuple(v)}")
    print(f"  slopes (v1-v0, v2-v1, v3-v2) = {(v[1]-v[0], v[2]-v[1], v[3]-v[2])}")
    expect = (1, -3, -2, 0)
    ok = tuple(v) == expect
    print(f"  equals {expect}: {ok}")
    fails += not ok

    # The cleared polynomials stated in
    # QOU/EightfoldWay/Fig8ColouredJonesCompanionValuations.lean (P_k = D * A_k).
    D = q**3 * z**2 * (q**2 + z) * (z**2 - q**5) * (z - 1)
    P_lean = [
        q**4 * -(z**2 * (z**2 - q) * (q + z) * (z - q**3)),
        (z**2 - q) * (z - q**2) * (q**2 + z) * (q**8 + q**7*z - 2*q**6*z - q**5*z**2
            + q**4*z**2 - q**3*z**2 - 2*q**2*z**3 + q*z**3 + z**4),
        q * -((z - q) * (q + z) * (z**2 - q**5) * (q**4 - q**3*z**2 - 2*q**3*z + q**2*z**3
            + q**2*z**2 + q**2*z - 2*q*z**3 - q*z**2 + z**4)),
        q**3 * z**2 * (q**2 + z) * (z**2 - q**5) * (z - 1),
    ]
    for k in range(4):
        ok = sp.simplify(sp.together(D * M[k] - P_lean[k])) == 0
        print(f"  Lean P{k} = D * A{k}: {ok}")
        fails += not ok

    print("\n   same profile at z = q^n (depends on n)")
    for n in range(4, 11):
        vn = [lowest_q_order(m.subs(z, q**n)) for m in M]
        ok = tuple(vn) == (-1, 3 - 2*n, 2 - 2*n, 0)
        print(f"  n = {n:2d}: {tuple(vn)}  matches (-1, 3-2n, 2-2n, 0): {ok}")
        fails += not ok

    print("\nQ3. palindromic (0, -1, -1, 0)?  ", tuple(v) == (0, -1, -1, 0))
    a, b = sp.symbols("a b")
    shifted = [v[k] + (-a * (3 - k)**2 + b * (3 - k)) for k in range(4)]
    inv = sp.simplify(shifted[0] - 3 * (shifted[1] - shifted[2]))
    print(f"  gauge q^(a n^2 + b n) shifts the profile to {shifted}")
    print(f"  invariant I = v0 - 3(v1 - v2) = {inv} for every a, b")
    print("  a palindromic profile (0, -r, -r, 0) has I = 0, so no such gauge reaches it")
    fails += not (inv == 4)

    print(f"\n{'PASS' if fails == 0 else 'FAIL'} ({fails} failures)")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
