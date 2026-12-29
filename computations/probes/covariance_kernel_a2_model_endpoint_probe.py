#!/usr/bin/env python3
"""Pre-registered probe: the endpoint G(infinity) of the large-gap model, coefficient by coefficient.

Bean qou-ogrk. Model as in audit addenda 4-5 (covariance_kernel_a2_large_gap_limit_probe.py,
covariance_kernel_a2_model_stein_identity_probe.py): beads on three runners with weights
g_a, g_m, g_b, g_m = g_a + g_b; a state is three Young diagrams of total size w and
f = w! * prod_r g_r^{|lambda^r|} dim(lambda^r) / |lambda^r|!; the block weight is
proportional to f^2 * Y with Y = n_a/g_a + n_b/g_b - n_m/g_m (addendum 5, D = (we + Y)/3).

Reformulation used here. The runners differ only through g, so
Sum_states f^3 = (w!)^3 [z^w] C(g_a^3 z) C(g_m^3 z) C(g_b^3 z), with
C(u) = Sum_k c_k u^k, c_k = Sum_{|lambda| = k} (dim lambda / k!)^3, and
3 Sum_states f^3 Y = (d/dg_a + d/dg_b - d/dg_m) Sum_states f^3.
So G(infinity) = Sum_l w_l f_l is a positive multiple of
  E_w(x, y) = [z^{w-1}] ( x^2 C'(x^3 z) C(y^3 z) C(m^3 z) + y^2 C'(y^3 z) C(x^3 z) C(m^3 z)
                          - m^2 C'(m^3 z) C(x^3 z) C(y^3 z) ),   x = g_a, y = g_b, m = x + y,
a homogeneous polynomial in x, y once m is expanded.

PRE-REGISTRATION (committed before any run of this file).
  H14: for every w = 1..18, every coefficient of E_w(x, y) is <= 0. Then
       G(infinity) <= 0 in the model for every pair of runner weights, not only those that
       come from runner gaps. PASS / FAIL with the first (w, monomial).
  Note: an exploratory run outside this file (same formula, w <= 14) already showed it;
  this file is the reproducible record and extends the range. It says nothing about
  G(t) for finite t.
  RESULT: H14 PASS. For every w = 1..18 all 3w - 2 coefficients of E_w are <= 0 (12 s).
  So in the model the endpoint G(infinity) <= 0 holds for all runner weights, w <= 18.
  Why it is suggestive: if every coefficient of x^2 C'(x^3 z)/C(x^3 z) were >= 0, the
  bracket would split as h(x) + h(y) - h(x + y) with h superadditive, and E_w <= 0 would
  follow for every w. That fails already at z^1 (c_2 - c_1^2 / 2 = -1/4), so a general
  proof needs a different grouping of the terms.
"""
import sys
from fractions import Fraction
from math import factorial

import sympy as sp


def partitions(n, m=None):
    if m is None:
        m = n
    if n == 0:
        yield ()
        return
    for k in range(min(n, m), 0, -1):
        for rest in partitions(n - k, k):
            yield (k,) + rest


def dim(l):
    n = sum(l)
    conj = [sum(1 for r in l if r > j) for j in range(l[0])] if l else []
    h = 1
    for i, r in enumerate(l):
        for j in range(r):
            h *= (r - j - 1) + (conj[j] - i - 1) + 1
    return factorial(n) // h


def main(N=18):
    c = [Fraction(1)] + [sum(Fraction(dim(l), factorial(k))**3 for l in partitions(k))
                         for k in range(1, N + 1)]
    x, y, z = sp.symbols("x y z")
    m = x + y
    R = lambda q: sp.Rational(q.numerator, q.denominator)
    C = lambda u: sum(R(c[k]) * u**k for k in range(N + 1))
    Cp = lambda u: sum(k * R(c[k]) * u**(k - 1) for k in range(1, N + 1))
    E = (x**2 * Cp(x**3 * z) * C(y**3 * z) * C(m**3 * z)
         + y**2 * Cp(y**3 * z) * C(x**3 * z) * C(m**3 * z)
         - m**2 * Cp(m**3 * z) * C(x**3 * z) * C(y**3 * z))
    E = sp.Poly(sp.expand(E), z)
    first = None
    for w in range(1, N + 1):
        P = sp.Poly(E.coeff_monomial(z**(w - 1)), x, y)
        bad = [(mo, v) for mo, v in zip(P.monoms(), P.coeffs()) if v > 0]
        print(f"w = {w}: {len(P.coeffs())} coefficients, positive: {len(bad)}", flush=True)
        if bad and first is None:
            first = (w, bad[0])
    print("H14", "PASS" if first is None else f"FAIL at {first}")
    return first is None


if __name__ == "__main__":
    sys.exit(0 if main(int(sys.argv[1]) if len(sys.argv) > 1 else 18) else 1)
