#!/usr/bin/env python3
"""Pre-registered probe: which scale law does the A2 covariance follow, on NEW n?

Bean qou-ogrk. Follows covariance_kernel_a2_growth_exponent_probe.py (PR #19927),
whose preregistered H2 failed: A(n) = -Cov_Planch(ln f, omega3) = sum_v nu_v ln v
grows faster than n^{3/2} over n = 20..40 (local exponent 1.56-1.70).

After that run (so NOT a prediction about n <= 40) it was noticed that
c(n) = A(n) / (n^{3/2} sqrt(ln n)) is nearly flat on n = 20..40: 0.0708 (n=20),
0.0717 (n=30), 0.0712 (n=40), while d(n) = A(n) / n^{3/2} rises 0.1226 -> 0.1368.
This probe tests that observation on data not yet computed, n = 41..48.

Why sqrt(ln n) is plausible: if ln f, to leading order, is a LINEAR functional of
Kerov's Gaussian field with coefficient of order 1/k on the k-th Chebyshev mode,
its variance is of order sum_{k <= sqrt n} 1/k ~ log n, which matches the known
sqrt(log n) size of bulk fluctuations (Bogachev-Su, math/0607635). Whether the
covariance with omega3 (a single low mode) then carries a sqrt(log n) factor is
NOT derived; this probe only measures.

PRE-REGISTRATION (written before any run on n >= 41).
  H3: c(n) lies in [0.0700, 0.0725] for every n = 41..48.
  H4: d(48) > d(40), i.e. A(n)/n^{3/2} is still rising (so the plain n^{3/2} law
      has not yet set in).
  Report: PASS/FAIL for each, the rational enclosures of c(n) and d(n), and the
  first n at which H3 fails, if any. Bands are fixed here and not retuned.
  Exact arithmetic: A(n) enclosed in Q; sqrt and powers handled by squaring,
  c in [a, b]  <=>  a^2 n^3 ln n <= A^2 <= b^2 n^3 ln n  (all positive).
"""
import sys
from fractions import Fraction

sys.path.insert(0, __import__("os").path.dirname(__file__))
from covariance_kernel_a2_growth_exponent_probe import A_bounds, ln_bounds  # noqa: E402

C_LO, C_HI = Fraction(700, 10000), Fraction(725, 10000)


def c_in_band(A, n):
    """True / False / None (undecided) for C_LO <= A/(n^{3/2} sqrt(ln n)) <= C_HI."""
    l_lo, l_hi = ln_bounds(n)
    A2lo, A2hi = A[0] ** 2, A[1] ** 2
    n3 = Fraction(n) ** 3
    if A2lo >= C_LO ** 2 * n3 * l_hi and A2hi <= C_HI ** 2 * n3 * l_lo:
        return True
    if A2hi < C_LO ** 2 * n3 * l_lo or A2lo > C_HI ** 2 * n3 * l_hi:
        return False
    return None


def main(nmin=41, nmax=48):
    A40 = A_bounds(40)
    print(f"n=40  A in [{float(A40[0]):.10g}, {float(A40[1]):.10g}]", flush=True)  # display only
    h3, first_fail, last = True, None, None
    for n in range(nmin, nmax + 1):
        A = A_bounds(n)
        ok = c_in_band(A, n)
        l = ln_bounds(n)[0]
        # display only
        c_disp = float(A[0]) / (n ** 1.5 * float(l) ** 0.5)
        d_disp = float(A[0]) / n ** 1.5
        print(f"n={n}  A in [{float(A[0]):.10g}, {float(A[1]):.10g}]  c~{c_disp:.5f}  d~{d_disp:.5f}  "
              f"H3 {'ok' if ok else ('FAIL' if ok is False else 'undecided')}", flush=True)
        if ok is not True:
            h3 = False
            if first_fail is None:
                first_fail = n
        last = (n, A)
    n, A = last
    # d(n) > d(40)  <=>  A(n)^2 * 40^3 > A(40)^2 * n^3
    h4 = A[0] ** 2 * 40 ** 3 > A40[1] ** 2 * n ** 3
    print(f"H3 (c in [0.0700, 0.0725] for n={nmin}..{nmax}): {'PASS' if h3 else f'FAIL (first n={first_fail})'}")
    print(f"H4 (d({n}) > d(40)): {'PASS' if h4 else 'FAIL'}")
    return 0


if __name__ == "__main__":
    a = [int(x) for x in sys.argv[1:]]
    sys.exit(main(*a) if a else main())
