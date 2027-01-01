#!/usr/bin/env python3
"""Pre-registered probe: weight-3 3-blocks of S_n, closed form and concave order.

Bean qou-ogrk. Follows covariance_kernel_a2_weight2_closed_form_probe.py and the
weight-2 certificate (PR 21528). Exact integer arithmetic; sympy only to build the
closed form once (covariance_kernel_a2_block_closed_form.py).

A weight-3 block has 22 members (3-multipartitions of 3). In the closed form each f is
1 / (constant * six linear factors among x, y, x+y shifted by 0, +-3, +-6), and the
content sums are block constant + quadratic D. As for weight 2,
w_i = f_i^2 (D_i - Dbar), Dbar the f^2-weighted mean of D.

PRE-REGISTRATION (committed before any run).
  V3: the closed form matches the exact dimensions and characters in every weight-3
      block with n <= 45, in both residue classes (as in the weight-2 check: same
      sorted f ratios, w proportional with one positive constant).
  H9: every weight-3 block with gaps x, y <= 600 is in concave order:
      Sum_i w_i min(f_i, f_j) <= 0 for every j. PASS / FAIL with first (x, y, j).
      Also report: the set of members carrying negative weight in the generic region
      x, y >= 7, and the smallest normalised slack and where.
  Expectation: none beyond H7 (which covered weight-3 blocks only to n = 40).
  RESULTS: V3 PASS (45 weight-3 blocks, n <= 45). H9 PASS for every x, y <= 600.
  Smallest normalised slack again on the edge x = 1 (2.6e-23 at y = 598).
  Negative weight (x, y >= 7) always sits on the three members with all beads on the
  middle runner, ((), (3), ()), ((), (2,1), ()), ((), (1,1,1), ()), plus in some regions
  the pair ((), (2), (1)), ((), (1,1), (1)) or its mirror. Positive members fall between
  negative ones in 82 different (member, set-above) patterns for y >= x >= 7, against
  one for weight 2, so the weight-2 certificate does not carry over cell by cell.

  H10 (registered after the H9 results, before any weight-4 run): every weight-4 block
  with x, y <= 150 is in concave order. Run: `... 150 4`.
  RESULT: H10 PASS, smallest normalised slack 5.0e-24 at (1, 148), edge x = 1 again.
  Negative weight for x, y >= 7 sits on 8 to 13 members in 20 different sets.
"""
import math
import sys
from fractions import Fraction

import sympy as sp

from covariance_kernel_a2_block_closed_form import block, x as X, y as Y


def compile_block(w):
    mps, R, D = block(w)
    members = []
    for r, d in zip(R, D):
        num, den = sp.fraction(sp.factor(r))
        assert num.is_number
        c, facs = sp.factor_list(den)
        lin = []
        for fct, e in facs:
            p = sp.Poly(fct, X, Y)
            assert p.total_degree() == 1
            lin += [(int(p.coeff_monomial(X)), int(p.coeff_monomial(Y)),
                     int(p.coeff_monomial(1)))] * e
        cst = Fraction(int(sp.fraction(c / num)[0]), int(sp.fraction(c / num)[1]))
        dp = sp.Poly(d, X, Y)
        members.append((cst, lin, [(m, int(cf)) for m, cf in zip(dp.monoms(), dp.coeffs())]))
    return mps, members


def wf(members, x, y):
    P = []
    for cst, lin, _ in members:
        v = cst
        for a, b, c in lin:
            v *= a * x + b * y + c
        P.append(abs(v))
    Dv = [sum(cf * x**i * y**j for (i, j), cf in dpoly) for _, _, dpoly in members]
    if any(p == 0 for p in P):
        return None
    f = [1 / p for p in P]                                     # Fractions
    L = 1
    for v in f:
        L = L * v.denominator // math.gcd(L, v.denominator)
    f = [int(v * L) for v in f]
    g = math.gcd(*f)
    f = [v // g for v in f]
    s2 = sum(v * v for v in f)
    s2d = sum(f[i] * f[i] * Dv[i] for i in range(len(f)))
    w = [f[i] * f[i] * (Dv[i] * s2 - s2d) for i in range(len(f))]
    return w, f


def check_exact(members, nmax=45):
    from covariance_kernel_a2_block_dominance_probe import blocks
    from covariance_kernel_a2_weight2_closed_form_probe import core_from_xy
    want = {}
    for x in range(1, nmax):
        for y in range(1, nmax):
            if x % 3 == 0 or (x - y) % 3:
                continue
            k = core_from_xy(x, y)
            if sum(k) + 9 <= nmax:
                want[k] = (x, y)
    checked = 0
    for n in range(9, nmax + 1):
        dims, chi, B = blocks(n)
        for k, lams in B.items():
            if (n - sum(k)) // 3 != 3:
                continue
            x, y = want[tuple(k)]
            w, f = wf(members, x, y)
            a = sorted((Fraction(f[i]), Fraction(w[i])) for i in range(len(f)))
            e = sorted((Fraction(dims[l]), Fraction(dims[l] * chi[l])) for l in lams)
            ra = [p[0] / a[0][0] for p in a]
            re = [p[0] / e[0][0] for p in e]
            assert ra == re, ("f", n, k, x, y)
            cw = {a[i][1] / e[i][1] for i in range(len(a)) if e[i][1] != 0}
            assert len(cw) == 1 and next(iter(cw)) > 0, ("w", n, k)
            assert all((a[i][1] == 0) == (e[i][1] == 0) for i in range(len(a)))
            checked += 1
    return checked


def slack(w, f):
    f_min = min(f)
    worst = None
    for j in range(len(f)):
        if f[j] == f_min:
            continue
        G = sum(w[i] * min(f[i], f[j]) for i in range(len(f)))
        r = Fraction(-G, sum(abs(v) for v in w) * max(f))
        if worst is None or r < worst[0]:
            worst = (r, j)
    return worst


def main(M=600, wt=3):
    mps, members = compile_block(wt)
    if wt == 3:
        print("V3: closed form matches exact data in", check_exact(members), "weight-3 blocks", flush=True)
    first, worst, negsets = None, None, set()
    for x in range(1, M + 1):
        if x % 3 == 0:
            continue
        for y in range(x % 3, M + 1, 3):
            if y < 1:
                continue
            r = wf(members, x, y)
            if r is None:
                continue
            w, f = r
            assert sum(w) == 0
            if x >= 7 and y >= 7:
                negsets.add(tuple(i for i in range(len(w)) if w[i] < 0))
            s, j = slack(w, f)
            if s < 0 and first is None:
                first = (x, y, j)
            if worst is None or s < worst[0]:
                worst = (s, x, y, j)
        if x % 50 in (1, 2):
            print(f"x={x} first fail {first} worst {float(worst[0]):.3e} at {worst[1:]}", flush=True)
    print("negative-weight member sets for x, y >= 7:",
          [[mps[i] for i in ns] for ns in sorted(negsets)])
    print(f"H{6 + wt} (weight {wt})", "PASS" if first is None else f"FAIL {first}",
          "min normalised slack", float(worst[0]), "at", worst[1:])


if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 600, int(sys.argv[2]) if len(sys.argv) > 2 else 3)
