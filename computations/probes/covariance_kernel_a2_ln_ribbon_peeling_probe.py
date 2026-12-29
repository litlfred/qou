#!/usr/bin/env python3
"""Pre-registered probe: does the A2 covariance split into a sign per 3-ribbon core?

Bean qou-ogrk (covariance-kernel epic, A2 leg). Pure Plancherel combinatorics.
Exact arithmetic only: int / Fraction, with ln enclosed between rational bounds
(ln_bounds from covariance_kernel_a2_growth_exponent_probe). No float, no mpmath.

Identity used (standard, checked below at every n). omega3 = sum of squared contents
- C(n,2) equals |C3| chi_lambda(3-cycle)/f_lambda, and Murnaghan-Nakayama gives
chi_lambda(3-cycle) = sum over mu with lambda/mu a 3-ribbon of (-1)^ht f_mu. So

    Cov_Planch(ln f, omega3) = (|C3| / n!) * sum_{mu |- n-3} f_mu * B(mu),
    B(mu) = sum over lambda with lambda/mu a 3-ribbon of (-1)^ht f_lambda ln f_lambda.

For each mu the signed sum of f_lambda is zero (p3-perp kills p1^n), so B(mu) does not
depend on how ln f is normalised: B(mu) = sum (-1)^ht f_lambda ln(f_lambda / f_mu).

This differs from eliminated route 4 of the 2026-11-24 synthesis, which peeled the
kernel cov(k) with weights (f_lambda)^2 and failed at nu = (3,2,1). Here the weight is
f_lambda ln f_lambda and the target is the A2 leg, not the kernel.

PRE-REGISTRATION (written and committed before any run).
  H (local certificate): B(mu) <= 0 for every mu |- m, m = 0..37 (n = m+3 <= 40).
  PASS: every enclosure of B(mu) lies in (-inf, 0].  Then A2 holds on n <= 40 by a
      per-core inequality, and the next step is to prove B(mu) <= 0 for all mu.
  FAIL: some enclosure lies in (0, inf). Report the first m, every failing mu at
      that m, and the count of failing mu for each m (scope a: this certificate, as
      stated, is excluded; A2 itself is untouched).
  UNDECIDED: an enclosure straddles 0 (none expected: B(mu) is a sum of logs of
      integers with integer weights).
  Prior expectation, stated so the result can be read against it: route 4 failed on
  the self-conjugate core (3,2,1), so a failure at small m is the likely outcome.
  Consistency check, required for the run to count: sum_mu f_mu B(mu) * |C3|/n!
  must agree, as an enclosure, with -A(n) computed from nu_vector at n = 6..20.
"""
import sys
from fractions import Fraction
from math import factorial

sys.path.insert(0, __import__("os").path.dirname(__file__))
from covariance_kernel_a2_growth_exponent_probe import ln_bounds  # noqa: E402


def partitions(n, maxp=None):
    if maxp is None:
        maxp = n
    if n == 0:
        yield ()
        return
    for p in range(min(n, maxp), 0, -1):
        for rest in partitions(n - p, p):
            yield (p,) + rest


def dim(lam):
    n = sum(lam)
    if n == 0:
        return 1
    conj = [sum(1 for r in lam if r > j) for j in range(lam[0])]
    prod = 1
    for i, r in enumerate(lam):
        for j in range(r):
            prod *= (r - j - 1) + (conj[j] - i - 1) + 1
    return factorial(n) // prod


def remove_3ribbons(lam):
    """Yield (mu, height) for every 3-ribbon lambda/mu, via beta numbers."""
    L = len(lam)
    beta = [lam[i] + (L - 1 - i) for i in range(L)]
    bset = set(beta)
    for b in beta:
        c = b - 3
        if c < 0 or c in bset:
            continue
        ht = sum(1 for x in beta if c < x < b)
        nb = sorted((bset - {b}) | {c}, reverse=True)
        mu = tuple(x - (L - 1 - i) for i, x in enumerate(nb))
        mu = tuple(p for p in mu if p > 0)
        yield mu, ht


def run(nmax=40):
    dims = {}
    first_fail = None
    for n in range(3, nmax + 1):
        lo_tot, hi_tot = Fraction(0), Fraction(0)
        B = {}  # mu -> [lo, hi, signed f sum]
        for lam in partitions(n):
            f = dims.setdefault(lam, dim(lam))
            for mu, ht in remove_3ribbons(lam):
                fm = dims.setdefault(mu, dim(mu))
                s = -1 if ht % 2 else 1
                lo, hi = ln_bounds(Fraction(f, fm))
                e = B.setdefault(mu, [Fraction(0), Fraction(0), 0])
                if s > 0:
                    e[0] += f * lo
                    e[1] += f * hi
                else:
                    e[0] -= f * hi
                    e[1] -= f * lo
                e[2] += s * f
        fails, und = [], []
        for mu, (lo, hi, z) in B.items():
            assert z == 0, (mu, z)
            if lo > 0:
                fails.append(mu)
            elif hi > 0:
                und.append(mu)
            fm = dims[mu]
            lo_tot += fm * lo
            hi_tot += fm * hi
        c3 = n * (n - 1) * (n - 2) // 3
        scale = Fraction(c3, factorial(n))
        cov_lo, cov_hi = scale * lo_tot, scale * hi_tot
        print(f"n={n:2d} cores={len(B):5d} fail={len(fails):4d} undecided={len(und)} "
              f"Cov(lnf,w3) in [{float(cov_lo):.6f}, {float(cov_hi):.6f}]"
              + (f"  failing: {sorted(fails)[:6]}" if fails else ""), flush=True)
        if fails and first_fail is None:
            first_fail = (n - 3, sorted(fails))
        if n <= 20:
            yield_check(n, cov_lo, cov_hi)
    print("FIRST FAIL (m, mus):", first_fail if first_fail else "none: PASS")


def yield_check(n, cov_lo, cov_hi):
    if n < 6:
        return
    from covariance_kernel_a2_concave_order_probe import nu_vector
    nu = nu_vector(n)
    items = nu.items() if isinstance(nu, dict) else enumerate(nu)
    alo, ahi = Fraction(0), Fraction(0)
    for v, w in items:
        if v <= 1 or w == 0:
            continue
        lo, hi = ln_bounds(v)
        if w > 0:
            alo += w * lo
            ahi += w * hi
        else:
            alo += w * hi
            ahi += w * lo
    ok = cov_lo <= -alo and -ahi <= cov_hi
    print(f"   check n={n}: -A(n) in [{float(-ahi):.6f}, {float(-alo):.6f}] -> {'OK' if ok else 'MISMATCH'}",
          flush=True)
    assert ok


if __name__ == "__main__":
    run(int(sys.argv[1]) if len(sys.argv) > 1 else 40)
