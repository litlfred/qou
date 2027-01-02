#!/usr/bin/env python3
"""Pre-registered probe: closed form of a weight-2 3-block of S_n, and concave order.

Bean qou-ogrk; follows covariance_kernel_a2_block_dominance_probe.py (H7 PASS).

Closed form (derived 2026-12-29 by telescoping the beta-set dimension formula over
the abacus; checked symbolically against exact dimensions and characters, see
check_against_exact). A 3-core is fixed by two integers x, y >= 1 with
x = y (mod 3), 3 not dividing x; z = x + y. The 9 partitions of its weight-2
block have, up to one positive factor common to the block,
    f_i = 1 / P_i,      P_i = |product| below,
    0: 18 x (x-3) z (z-3)      1: 18 x y (x+3) (y-3)    2: 18 y z (y+3) (z+3)
    3: 18 x (x+3) z (z+3)      4: 18 x y (x-3) (y+3)    5: 18 y z (y-3) (z-3)
    6:  9 y (x-3) (x+3) z      7:  9 x y (z-3) (z+3)    8:  9 x z (y-3) (y+3)
and Sum c^2 over the cells of member i is a block constant plus D_i,
    D = [0, -2x(x+2y-9), -2z(x-y-9), 12(2x+y), -2(x-3)(x+2y), -2(x-y)(z-3),
         -(x-3)(x+2y-9), -(x-y-9)(z-3), -2x^2-2xy+12x+y^2+6y-27].
Since omega_3 = Sum c^2 - C(n,2) = |C_3| chi(3-cycle)/f and the block sum of
f chi vanishes, w_i = f_i^2 (D_i - Dbar) with Dbar = Sum f^2 D / Sum f^2.

PRE-REGISTRATION (committed before any run).
  H8: every (x, y) in the domain with x, y <= 2000 is in concave order:
      Sum_i w_i min(f_i, f_j) <= 0 for every j. Exact Fraction arithmetic.
      PASS if no violation. FAIL: report the first (x, y) and the j.
      Also report the smallest normalised slack  -G_j / (Sum |w_i| f_max) over the
      run, and where it occurs, to see whether it tends to 0 (a proof must then be
      exact at leading order) or stays away from 0.
  Expectation: none. H7 covered only blocks with n <= 60, i.e. x + y small.
  Harness fix after a 60-range smoke run, before the H8 run: the slack minimum must skip
  j with f_j = min f, where G_j = min f * Sum w = 0 identically (it reported 0 there).
  RESULTS: the closed form matches the exact data in all 43 weight-2 blocks with
  n <= 40. H8 PASS for every admissible (x, y) with x, y <= 2000. The smallest
  normalised slack is on the edge x = 1 (core with a single 3-gap of 1), j = 5,
  and falls like y^-6 there (3.3e-10 at y = 58, 2.5e-19 at y = 1999). That
  normaliser is crude (f spreads by a factor y^2 on that edge), so this says the
  edge x in {1, 2} needs its own exact treatment in a proof, not that it fails.
"""
import sys
from fractions import Fraction


def members(x, y):
    z = x + y
    P = [18*x*(x-3)*z*(z-3), 18*x*y*(x+3)*(y-3), 18*y*z*(y+3)*(z+3),
         18*x*(x+3)*z*(z+3), 18*x*y*(x-3)*(y+3), 18*y*z*(y-3)*(z-3),
         9*y*(x-3)*(x+3)*z, 9*x*y*(z-3)*(z+3), 9*x*z*(y-3)*(y+3)]
    D = [0, -2*x*(x+2*y-9), -2*z*(x-y-9), 12*(2*x+y), -2*(x-3)*(x+2*y),
         -2*(x-y)*(z-3), -(x-3)*(x+2*y-9), -(x-y-9)*(z-3),
         -2*x*x-2*x*y+12*x+y*y+6*y-27]
    return [abs(p) for p in P], D


def wf(x, y):
    P, D = members(x, y)
    L = 1
    for p in P:
        L = L * p // __import__("math").gcd(L, p)
    f = [L // p for p in P]                      # integers, common scale
    s2 = sum(v*v for v in f)
    s2d = sum(f[i]*f[i]*D[i] for i in range(9))
    w = [f[i]*f[i]*(D[i]*s2 - s2d) for i in range(9)]   # scaled by s2 > 0
    return w, f


def slack(x, y):
    w, f = wf(x, y)
    assert sum(w) == 0
    worst = None
    f_min = min(f)
    for j in range(9):
        if f[j] == f_min:     # t <= min f gives G = f_min * Sum w = 0 identically
            continue
        G = sum(w[i]*min(f[i], f[j]) for i in range(9))
        r = Fraction(-G, sum(abs(v) for v in w) * max(f))
        if worst is None or r < worst[0]:
            worst = (r, j)
    return worst


def core_from_xy(x, y):
    """3-core with tops X1 = 3, X2 = 3 + x, X3 = 3 + x + y (beta set, 2 beads on runner 0)."""
    T = [3, 3 + x, 3 + x + y]
    S = set()
    for t in T:
        S |= set(range(t % 3, t + 1, 3))
    s = sorted(S, reverse=True)
    N = len(s)
    return tuple(v for v in (s[i] - (N - 1 - i) for i in range(N)) if v > 0)


def check_against_exact(nmax=40):
    """Closed form vs exact dims/characters, every weight-2 block with n <= nmax.
    Compares the sorted list of (f, w) after dividing by the block's first entry."""
    from covariance_kernel_a2_block_dominance_probe import blocks
    from covariance_kernel_a2_ln_ribbon_peeling_probe import core3
    want = {}
    for x in range(1, nmax):
        for y in range(1, nmax):
            if x % 3 == 0 or (x - y) % 3:
                continue
            k = core_from_xy(x, y)
            if sum(k) + 6 <= nmax:
                want[k] = (x, y)
    checked = 0
    for n in range(6, nmax + 1):
        dims, chi, B = blocks(n)
        for k, lams in B.items():
            if (n - sum(k)) // 3 != 2:
                continue
            x, y = want[tuple(k)]
            w, f = wf(x, y)
            a = sorted((Fraction(f[i], f[0]), Fraction(w[i], f[0] * f[0])) for i in range(9))
            l0 = lams[0]
            e = sorted((Fraction(dims[l], 1), Fraction(dims[l] * chi[l], 1)) for l in lams)
            # normalise both to the member of smallest f, both coordinates
            sa = (a[0][0], a[-1][1] / e[-1][1] if e[-1][1] else None)
            ra = [(p[0] / a[0][0], p[1]) for p in a]
            re = [(p[0] / e[0][0], p[1]) for p in e]
            cw = [ra[i][1] / re[i][1] for i in range(9) if re[i][1] != 0]
            assert [p[0] for p in ra] == [p[0] for p in re], (n, k)
            assert len(set(cw)) == 1 and cw[0] > 0, (n, k)
            assert all((ra[i][1] == 0) == (re[i][1] == 0) for i in range(9))
            checked += 1
    return checked


def main(M=2000):
    first, worst = None, None
    for x in range(1, M + 1):
        if x % 3 == 0:
            continue
        for y in range(x % 3, M + 1, 3):
            if y < 1:
                continue
            r, j = slack(x, y)
            if r < 0 and first is None:
                first = (x, y, j)
            if worst is None or r < worst[0]:
                worst = (r, x, y, j)
        if x % 100 in (1, 2):
            print(f"x={x} first fail {first} worst slack {float(worst[0]):.3e} "
                  f"at {worst[1:]}", flush=True)
    print("H8", "PASS" if first is None else f"FAIL {first}",
          "min normalised slack", worst[0], "at", worst[1:])


if __name__ == "__main__":
    print("closed form matches exact data in", check_against_exact(), "weight-2 blocks (n <= 40)")
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 2000)
