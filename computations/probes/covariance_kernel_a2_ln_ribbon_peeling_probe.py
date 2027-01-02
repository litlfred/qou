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
  Harness notes (fixed after the first run, before any result was used; the hypothesis
  and thresholds are unchanged): the consistency check read nu_vector's tuple as a
  list; ln enclosures are now reduced by powers of 2 so they stay tight at large
  ratios; a straddling enclosure is settled exactly by prime coefficients, since
  B(mu) = sum_p c_p ln p with integer c_p and the ln p are Q-linearly independent.

  H2, registered after the H result (H failed at m = 6, mu = (3,2,1)) and before any
  H2 run: group cores by their 3-core kappa (lambda and mu share it). For every n
  <= 40 and every 3-core kappa, S(kappa) = sum over mu |- n-3 with 3-core kappa of
  f_mu B(mu) <= 0. PASS / FAIL / UNDECIDED as for H. No prior expectation; H2 is a
  coarser certificate than H and finer than A2 itself (A2 = sum over kappa).
  RESULTS through n = 40 (fast and slow evaluators agree on every count to n = 30):
  H FAILS (first m = 6, mu = (3,2,1); 2217 of 21637 cores fail at n = 40).
  H2 PASSES: every 3-block S(kappa) < 0 strictly, n = 6..40.

  H3, registered after the H2 result and before any run past n = 40: H2 continues to
  hold, with every block strictly negative, for n = 41..60. Same PASS / FAIL rules.
  RESULT: H3 PASSES (every block strictly negative at every n = 41..60; run with
  `python3 covariance_kernel_a2_ln_ribbon_peeling_probe.py 60 fast 41`, 60 s per n at
  the top). Audit: docs/audits/2026-12-29-qou-ogrk-a2-splits-over-3-blocks.md
  Consistency check, required for the run to count: sum_mu f_mu B(mu) * |C3|/n!
  must agree, as an enclosure, with -A(n) computed from nu_vector at n = 6..20.
"""
import sys
from fractions import Fraction
from math import factorial

sys.path.insert(0, __import__("os").path.dirname(__file__))
from covariance_kernel_a2_growth_exponent_probe import ln_bounds as _ln_raw  # noqa: E402

_LN2 = _ln_raw(2)


def ln_bounds(x):
    """Tight rational enclosure of ln x: reduce x to [1, 2) by powers of 2 first."""
    x = Fraction(x)
    k = x.numerator.bit_length() - x.denominator.bit_length()
    y = x / Fraction(2) ** k
    while y >= 2:
        y /= 2
        k += 1
    while y < 1:
        y *= 2
        k -= 1
    lo, hi = _ln_raw(y)
    a, b = (k * _LN2[0], k * _LN2[1]) if k >= 0 else (k * _LN2[1], k * _LN2[0])
    return lo + a, hi + b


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


def _vp(x, p):
    k = 0
    while x % p == 0:
        x //= p
        k += 1
    return k


def exactly_zero(mu, n, dims):
    """B(mu) = sum_p c_p ln p with integer c_p (f | n!, so only primes <= n); ln of
    distinct primes are Q-linearly independent, so B(mu) = 0 iff every c_p = 0."""
    primes = [p for p in range(2, n + 1) if all(p % d for d in range(2, p))]
    coef = {p: 0 for p in primes}
    for lam in partitions(n):
        for nu, ht in remove_3ribbons(lam):
            if nu != mu:
                continue
            s = -1 if ht % 2 else 1
            f = dims[lam]
            for p in primes:
                coef[p] += s * f * _vp(f, p)
    return all(c == 0 for c in coef.values())


def core3(mu):
    L = len(mu)
    beads = [mu[i] + (L - 1 - i) for i in range(L)]
    runners = [sorted(b for b in beads if b % 3 == r) for r in range(3)]
    newb = []
    for r in range(3):
        newb += [r + 3 * j for j in range(len(runners[r]))]
    newb.sort(reverse=True)
    core = tuple(x - (L - 1 - i) for i, x in enumerate(newb))
    return tuple(p for p in core if p > 0)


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
        fails, und, zeros = [], [], []
        S = {}
        for mu, (lo, hi, z) in B.items():
            assert z == 0, (mu, z)
            if lo > 0:
                fails.append(mu)
            elif hi > 0:
                (zeros if exactly_zero(mu, n, dims) else und).append(mu)
            fm = dims[mu]
            e2 = S.setdefault(core3(mu), [Fraction(0), Fraction(0)])
            e2[0] += fm * lo
            e2[1] += fm * hi
            lo_tot += fm * lo
            hi_tot += fm * hi
        c3 = n * (n - 1) * (n - 2) // 3
        scale = Fraction(c3, factorial(n))
        cov_lo, cov_hi = scale * lo_tot, scale * hi_tot
        print(f"n={n:2d} cores={len(B):5d} fail={len(fails):4d} undecided={len(und)} exact0={len(zeros)} "
              f"Cov(lnf,w3) in [{float(cov_lo):.6f}, {float(cov_hi):.6f}]"
              + (f"  failing: {sorted(fails)[:6]}" if fails else "") + (f"  undecided: {und}" if und else ""), flush=True)
        h2 = [k for k, (lo, hi) in S.items() if lo > 0]
        h2u = [k for k, (lo, hi) in S.items() if lo <= 0 < hi]
        print(f"      H2: 3-cores={len(S)} fail={len(h2)} straddle={len(h2u)}"
              + (f" failing cores: {sorted(h2)}" if h2 else ""), flush=True)
        if h2 and H2_FIRST[0] is None:
            H2_FIRST[0] = (n, sorted(h2))
        if fails and first_fail is None:
            first_fail = (n - 3, sorted(fails))
        if n <= 20:
            yield_check(n, cov_lo, cov_hi)
    print("FIRST FAIL (m, mus):", first_fail if first_fail else "none: PASS")
    print("H2 FIRST FAIL (n, cores):", H2_FIRST[0] if H2_FIRST[0] else "none: PASS")


H2_FIRST = [None]


def yield_check(n, cov_lo, cov_hi):
    if n < 6:
        return
    from covariance_kernel_a2_concave_order_probe import nu_vector
    nu = nu_vector(n)[0]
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


if __name__ == "__main__" and not (len(sys.argv) > 2 and sys.argv[2] == "fast"):
    run(int(sys.argv[1]) if len(sys.argv) > 1 else 40)


# ---------------------------------------------------------------------------
# Fast exact evaluator (added after n = 30, same hypotheses H and H2): every
# f_lambda divides n!, so ln f_lambda = sum_{p <= n} v_p(f_lambda) ln p and
# B(mu) = sum_p c_p(mu) ln p with INTEGER c_p(mu) = sum (-1)^ht f_lambda v_p(f_lambda).
# Signs then need only 12 rational ln p enclosures. B = 0 exactly iff all c_p = 0.

def _primes(n):
    return [p for p in range(2, n + 1) if all(p % d for d in range(2, p))]


def vp_dim(lam, n, primes):
    conj = [sum(1 for r in lam if r > j) for j in range(lam[0])] if lam else []
    v = {p: 0 for p in primes}
    for p in primes:
        q = p
        while q <= n:
            v[p] += n // q
            q *= p
    for i, r in enumerate(lam):
        for j in range(r):
            h = (r - j - 1) + (conj[j] - i - 1) + 1
            for p in primes:
                while h % p == 0:
                    h //= p
                    v[p] -= 1
    return v


def sign_of(c, LN):
    lo = sum(c[p] * (LN[p][0] if c[p] > 0 else LN[p][1]) for p in c)
    hi = sum(c[p] * (LN[p][1] if c[p] > 0 else LN[p][0]) for p in c)
    if all(x == 0 for x in c.values()):
        return 0
    return 1 if lo > 0 else (-1 if hi < 0 else None)


def run_fast(n0=3, nmax=40):
    for n in range(n0, nmax + 1):
        primes = _primes(n)
        LN = {p: ln_bounds(p) for p in primes}
        dims = {}
        C = {}
        for lam in partitions(n):
            f = dims.setdefault(lam, dim(lam))
            v = vp_dim(lam, n, primes)
            for mu, ht in remove_3ribbons(lam):
                s = -1 if ht % 2 else 1
                c = C.setdefault(mu, {p: 0 for p in primes})
                for p in primes:
                    c[p] += s * f * v[p]
        Hf, Hz, Hu = [], 0, 0
        S = {}
        for mu, c in C.items():
            sg = sign_of(c, LN)
            if sg == 1:
                Hf.append(mu)
            elif sg == 0:
                Hz += 1
            elif sg is None:
                Hu += 1
            fm = dims.get(mu) or dim(mu)
            agg = S.setdefault(core3(mu), {p: 0 for p in primes})
            for p in primes:
                agg[p] += fm * c[p]
        H2s = {k: sign_of(c, LN) for k, c in S.items()}
        h2f = sorted(k for k, s in H2s.items() if s == 1)
        h2u = sorted(k for k, s in H2s.items() if s is None)
        h2z = sorted(k for k, s in H2s.items() if s == 0)
        tot = {p: sum(S[k][p] for k in S) for p in primes}
        print(f"n={n:2d} H: cores={len(C)} fail={len(Hf)} exact0={Hz} undecided={Hu} | "
              f"H2: blocks={len(S)} fail={len(h2f)} exact0={len(h2z)} undecided={len(h2u)}"
              f" | A2 sign={sign_of(tot, LN)}" + (f" H2 failing: {h2f}" if h2f else ""),
              flush=True)


if __name__ == "__main__" and len(sys.argv) > 2 and sys.argv[2] == "fast":
    run_fast(int(sys.argv[3]) if len(sys.argv) > 3 else 3, int(sys.argv[1]))
