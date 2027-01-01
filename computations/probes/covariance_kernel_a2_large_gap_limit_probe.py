"""Large-gap limit of a 3-block of any weight (bean qou-ogrk). Exact rationals, no float math.

THE LIMIT MODEL (derived from covariance_kernel_a2_block_closed_form.py). Put the runner
tops at p = (0, a, a + b) scaled by s and let s -> infinity. Each member of a weight-w block
is a 3-multipartition (lam0, lam1, lam2) with bead counts n = (|lam0|, |lam1|, |lam2|).
To leading order in s:

  f  ~  binom(w; n) * f_lam0 * f_lam1 * f_lam2 * prod_r g_r^(n_r),
        g_r = 1 / prod_{r' != r} |p_r - p_r'|          (each linear factor of the closed
                                                         form is a runner distance)
  D  ~  sum_r n_r * u_r,   u_r = (p_r - pbar)^2        (content sum of the 3k boxes of a
                                                         slide on runner r, each content
                                                         ~ p_r - pbar)

so the f^2-weighted measure is Multinomial(w; pi), pi_r ~ g_r^2, times an independent
Plancherel measure on each runner. Exact fact used below: with P(t) = prod (t - p_r),
1/g_r = |P'(p_r)| = |3 u_r - e| (e from the depressed cubic), the middle runner has the
smallest u and the largest g, and the two outer runners have u and 1/g in the same order.
So the bead "energy" u_r and the log-weight -ln g_r are ordered the same way.

The concave-order claim in this model: G(t) = sum_i w_i min(f_i, t) <= 0 for every t,
where w_i = f_i^2 (D_i - Dbar).

EXPLORATORY (run once, before this file was written, so NOT a preregistered result):
  - f ratios of the limit model agree with the closed form at s = 1e7 to relative 4.5e-7
    (weight 3, rays (1,1) and (1,3)): the model is the leading order.
  - G(t) < 0 for every t above min f, weights 2..7, a, b in 1..8.
  - On interior rays of the exact blocks the normalised slack falls like 1/s; that is the
    near-tie of the lowest-f members inside one class, not a degenerate inequality.

H11 (PREREGISTERED; this text committed before the run): in the limit model, for every
weight 1 <= w <= 9 and every a, b in 1..15, G(t) <= 0 for all t, and G(t) < 0 for every t
strictly between min f and max f. Expectation: PASS. Report the largest normalised G over
t > min f per weight.

REDUCTION TO TWO ONE-RUNNER STATEMENTS. Write c_r(t) = Cov_mu(n_r, min(f, t)) (mu ~ f^2).
Since sum_r n_r = w, sum_r c_r = 0, and G(t) = Z * sum_r u_r c_r(t). Order the runners
lo, mid, hi by g (so u is ordered hi < mid < lo). Abel summation:
  sum_r u_r c_r = (u_lo - u_mid) c_lo + (u_mid - u_hi) (c_lo + c_mid)
                = (u_lo - u_mid) c_lo - (u_mid - u_hi) c_hi.
So G(t) <= 0 for every t follows from
  (A) c_lo(t) <= 0  (beads on the lowest-weight runner go with smaller f), and
  (B) c_hi(t) >= 0  (beads on the highest-weight runner, the middle one, go with larger f).
EXPLORATORY (one run before this text): (A) and (B) held in all 13194 cases
(w <= 6, a, b <= 9, every t). The stronger full ordering c_lo <= c_mid <= c_hi FAILS in
724 of 30082 pair comparisons, and "c <= 0 on both outer runners" fails in 3454 of 26388,
so the Abel form is the one to prove.

H12 (PREREGISTERED; committed before the run): (A) and (B) hold for every t, every
1 <= w <= 8 and a, b in 1..12. Expectation: PASS. Run: `... abel 8 12`.
"""
import itertools
import math
import sys
from fractions import Fraction as Fr


def partitions(n, m=None):
    if m is None:
        m = n
    if n == 0:
        yield ()
        return
    for k in range(min(n, m), 0, -1):
        for p in partitions(n - k, k):
            yield (k,) + p


def flam(p):
    n = sum(p)
    if n == 0:
        return 1
    conj = [sum(1 for r in p if r > j) for j in range(p[0])]
    H = 1
    for i, r in enumerate(p):
        for j in range(r):
            H *= (r - j - 1) + (conj[j] - i - 1) + 1
    return math.factorial(n) // H


def members(w, a, b):
    P = [Fr(0), Fr(a), Fr(a + b)]
    pb = sum(P) / 3
    g = [1 / abs((P[r] - P[(r + 1) % 3]) * (P[r] - P[(r + 2) % 3])) for r in range(3)]
    u = [(P[r] - pb) ** 2 for r in range(3)]
    out = []
    for n0 in range(w + 1):
        for n1 in range(w - n0 + 1):
            n = (n0, n1, w - n0 - n1)
            bn = math.factorial(w) // math.prod(math.factorial(k) for k in n)
            for lam in itertools.product(*[list(partitions(k)) for k in n]):
                f = bn * math.prod(flam(l) for l in lam) * math.prod(g[r] ** n[r] for r in range(3))
                out.append((f, sum(n[r] * u[r] for r in range(3)), n, lam))
    return out


def worst_G(w, a, b):
    M = members(w, a, b)
    Z = sum(f * f for f, *_ in M)
    Db = sum(f * f * D for f, D, *_ in M) / Z
    W = [f * f * (D - Db) for f, D, *_ in M]
    F = [m[0] for m in M]
    lo, hi = min(F), max(F)
    norm = sum(abs(v) for v in W) * hi
    ok = all(sum(W[i] * min(F[i], t) for i in range(len(F))) <= 0 for t in set(F))
    inner = [sum(W[i] * min(F[i], t) for i in range(len(F))) / norm for t in set(F) if lo < t < hi]
    return ok, (max(inner) if inner else None)


def main(wmax=9, gmax=15):
    allok = True
    for w in range(1, wmax + 1):
        worst = None
        for a in range(1, gmax + 1):
            for b in range(1, gmax + 1):
                ok, m = worst_G(w, a, b)
                allok &= ok and (m is None or m < 0)
                if m is not None and (worst is None or m > worst[0]):
                    worst = (m, a, b)
        print("w", w, "largest normalised G over min f < t < max f:",
              None if worst is None else (f"{float(worst[0]):.3e}", worst[1:]), flush=True)
    print("H11", "PASS" if allok else "FAIL")


def abel(wmax=8, gmax=12):
    bad = 0
    tot = 0
    for w in range(1, wmax + 1):
        for a in range(1, gmax + 1):
            for b in range(1, gmax + 1):
                M = members(w, a, b)
                P = [0, a, a + b]
                g = [Fr(1, abs((P[r] - P[(r + 1) % 3]) * (P[r] - P[(r + 2) % 3]))) for r in range(3)]
                lo = min(range(3), key=lambda r: g[r])
                hi = max(range(3), key=lambda r: g[r])
                Z = sum(f * f for f, *_ in M)
                En = [sum(f * f * n[r] for f, D, n, l in M) / Z for r in range(3)]
                for t in set(m[0] for m in M):
                    tot += 1
                    c = [sum(f * f * (n[r] - En[r]) * min(f, t) for f, D, n, l in M) for r in range(3)]
                    if c[lo] > 0 or c[hi] < 0:
                        bad += 1
                        print("violation", w, a, b, t, flush=True)
        print("w", w, "checked so far", tot, "violations", bad, flush=True)
    print("H12", "PASS" if bad == 0 else "FAIL")


if __name__ == "__main__":
    if sys.argv[1:2] == ["abel"]:
        abel(*(int(v) for v in sys.argv[2:]))
    else:
        main(*(int(v) for v in sys.argv[1:]))
