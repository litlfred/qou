#!/usr/bin/env python3
"""Pre-registered probe: how fast does the A2 covariance grow with n?

Bean qou-ogrk (covariance-kernel epic, A2 leg). Pure Plancherel combinatorics.
Exact arithmetic only: int / Fraction, with ln v enclosed between rational
bounds from the atanh series (rigorous tail bound). No float, no mpmath.

Setup. nu_v = Cov_Planch(N_v, omega3), N_v = number of boxes of hook length v,
omega3 = sum of squared contents - C(n,2). By the hook-length formula
Cov_Planch(ln f, omega3) = -A(n), where A(n) = sum_v nu_v ln v; the A2 leg is A(n) >= 0.

Mechanism under test (stated before any run). ln f is, to leading order, the
Vershik-Kerov hook functional of the diagram, and the limit shape Omega is its
constrained maximiser, so its first variation vanishes: ln f fluctuations are
QUADRATIC in the profile fluctuation, while omega3 is LINEAR in it (Kerov's CLT,
Gaussian at scale n^{3/2}). For a centred Gaussian, Cov(quadratic, linear) = 0, so
the Gaussian-order covariance cancels and the sign of A(n) comes from a sub-leading
term. If the sub-leading term is the discrete (1/sqrt(n)) correction to the hook
functional, which is linear in the fluctuation, A(n) grows like n^{3/2} * n^{-1/2} = n.

PRE-REGISTRATION (written before any run).
  H1 (consistency): A(n) > 0 for every n = 3..40 (the corpus already reports this).
  H2 (scale): the local exponent e(n) = ln(A(n)/A(n-5)) / ln(n/(n-5)), taken at
      n = 40, lies in [0.75, 1.25].
  PASS: H1 and H2 hold, with the whole rational enclosure of e(40) inside [0.75, 1.25].
  FAIL H2: the enclosure lies outside [0.75, 1.25]; report it. In particular an
      e(40) near 1.5 or above would mean no Gaussian-order cancellation and would
      refute the mechanism above (scope a: this mechanism, as stated).
  UNDECIDED: the enclosure straddles an endpoint.
  e(n) is printed for every n = 8..40 as context. No threshold is tuned after the run;
  n <= 40 is the range on which the corpus already computed nu exactly.
"""
import sys
from fractions import Fraction
from math import factorial

sys.path.insert(0, __import__("os").path.dirname(__file__))
from covariance_kernel_a2_concave_order_probe import nu_vector  # noqa: E402

K_TERMS = 60  # atanh series terms; tail bound below makes the enclosure rigorous


def ln_bounds(x):
    """Rational lo <= ln x <= hi for rational x > 0, via ln x = 2 atanh((x-1)/(x+1))."""
    x = Fraction(x)
    if x == 1:
        return Fraction(0), Fraction(0)
    neg = x < 1
    if neg:
        x = 1 / x
    y = (x - 1) / (x + 1)          # 0 < y < 1
    s, p = Fraction(0), y
    y2 = y * y
    for k in range(K_TERMS):
        s += p / (2 * k + 1)
        p *= y2
    # tail sum_{k>=K} y^{2k+1}/(2k+1) <= y^{2K+1} / ((2K+1)(1-y^2))
    tail = p / ((2 * K_TERMS + 1) * (1 - y2))
    lo, hi = 2 * s, 2 * (s + tail)
    return (-hi, -lo) if neg else (lo, hi)


LN = {}


def A_bounds(n):
    nu, tw = nu_vector(n)
    assert tw == 0 and sum(nu[1:]) == 0
    lo = hi = Fraction(0)
    for v in range(2, n + 1):
        if nu[v] == 0:
            continue
        if v not in LN:
            LN[v] = ln_bounds(v)
        a, b = LN[v]
        if nu[v] > 0:
            lo += nu[v] * a
            hi += nu[v] * b
        else:
            lo += nu[v] * b
            hi += nu[v] * a
    return lo, hi


def exponent_bounds(A_now, A_prev, n, m):
    """Enclosure of ln(A_now/A_prev)/ln(n/m), all quantities positive."""
    r_lo = ln_bounds(A_now[0] / A_prev[1])[0]
    r_hi = ln_bounds(A_now[1] / A_prev[0])[1]
    d_lo, d_hi = ln_bounds(Fraction(n, m))
    return r_lo / d_hi, r_hi / d_lo


def dec(q, digits=6):
    return f"{float(q):.{digits}g}"  # display only


def main(nmax=40):
    A = {}
    h1 = True
    for n in range(3, nmax + 1):
        A[n] = A_bounds(n)
        pos = A[n][0] > 0
        h1 &= pos
        line = f"n={n:2d}  A in [{dec(A[n][0], 10)}, {dec(A[n][1], 10)}]  A/n={dec(A[n][0] / n)}"
        if n - 5 in A and A[n - 5][0] > 0 and pos:
            e = exponent_bounds(A[n], A[n - 5], n, n - 5)
            line += f"  e in [{dec(e[0])}, {dec(e[1])}]"
        print(line + ("" if pos else "  NOT POSITIVE"), flush=True)
    e40 = exponent_bounds(A[nmax], A[nmax - 5], nmax, nmax - 5)
    lo, hi = Fraction(3, 4), Fraction(5, 4)
    if e40[0] >= lo and e40[1] <= hi:
        h2 = "PASS"
    elif e40[1] < lo or e40[0] > hi:
        h2 = "FAIL"
    else:
        h2 = "UNDECIDED"
    print(f"H1 (A>0 all n): {'PASS' if h1 else 'FAIL'}")
    print(f"H2 e({nmax}) in [{dec(e40[0], 8)}, {dec(e40[1], 8)}] vs [0.75, 1.25]: {h2}")
    return 0


if __name__ == "__main__":
    sys.exit(main(int(sys.argv[1]) if len(sys.argv) > 1 else 40))
