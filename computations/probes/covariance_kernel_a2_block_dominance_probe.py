#!/usr/bin/env python3
"""Pre-registered probe: is the A2 block term negative for a reason that ignores ln?

Bean qou-ogrk. Follows docs/audits/2026-12-29-qou-ogrk-a2-splits-over-3-blocks.md:
Cov(ln f, omega3) = (|C3|/n!) sum_kappa S(kappa), S(kappa) = sum_{lambda in block}
w_lambda ln f_lambda with w_lambda = f_lambda chi^lambda(3-cycle) and sum w_lambda = 0.
Exact integer arithmetic only.

Two sufficient conditions for S(kappa) <= 0 that use only that ln is increasing:
  SEP (separation): max{f : w > 0} <= min{f : w < 0}.
  DOM (first-order dominance): for every t, D(t) = sum_{lambda : f_lambda > t} w_lambda <= 0.
  SEP implies DOM implies S <= 0 for EVERY increasing function in place of ln.
  (Weight-1 blocks satisfy SEP: w = (+a f_k, -(a+c) f_k, +c f_k) with a, c < a+c.)

PRE-REGISTRATION (committed before any run).
  H4: SEP holds in every block of weight 2, n <= 60.
  H5: DOM holds in every block of weight 2, n <= 60.
  H6: DOM holds in every block of every weight, n <= 40.
  Each: PASS if no block violates it; FAIL otherwise, reporting the first n, core and
  weight, and the count of failing blocks per weight. No prior expectation for H4/H5.
  H6 likely FAILS at some weight: Bernstein-class test functions already failed for A2
  as a whole from n = 29 (2026-07-25 audit), and DOM would cover all increasing
  functions, a larger class. A FAIL of H6 at weight w >= 3 does not touch H5.
"""
import sys
from fractions import Fraction  # noqa: F401  (exact ints only below)

sys.path.insert(0, __import__("os").path.dirname(__file__))
from covariance_kernel_a2_ln_ribbon_peeling_probe import (  # noqa: E402
    partitions, dim, remove_3ribbons, core3)


def blocks(n):
    dims, chi, B = {}, {}, {}
    for lam in partitions(n):
        f = dim(lam)
        dims[lam] = f
        x = 0
        for mu, ht in remove_3ribbons(lam):
            x += (-1 if ht % 2 else 1) * dim(mu)
        chi[lam] = x
        B.setdefault(core3(lam), []).append(lam)
    return dims, chi, B


def check(n, wmax):
    dims, chi, B = blocks(n)
    out = []
    for k, lams in B.items():
        w = (n - sum(k)) // 3
        if w == 0 or w > wmax:
            continue
        ws = {l: dims[l] * chi[l] for l in lams}
        assert sum(ws.values()) == 0
        pos = [dims[l] for l in lams if ws[l] > 0]
        neg = [dims[l] for l in lams if ws[l] < 0]
        sep = max(pos) <= min(neg)
        dom = True
        for t in sorted(set(dims[l] for l in lams)):
            if sum(ws[l] for l in lams if dims[l] > t) > 0:
                dom = False
                break
        out.append((k, w, sep, dom))
    return out


def main(nmax2=60, nmax_all=40):
    first = {"H4": None, "H5": None, "H6": None}
    perw = {}
    for n in range(6, nmax2 + 1):
        for k, w, sep, dom in check(n, 99 if n <= nmax_all else 2):
            if w == 2 and not sep and first["H4"] is None:
                first["H4"] = (n, k)
            if w == 2 and not dom and first["H5"] is None:
                first["H5"] = (n, k)
            if n <= nmax_all:
                t = perw.setdefault(w, [0, 0, 0])
                t[0] += 1
                t[1] += (not sep)
                t[2] += (not dom)
                if not dom and first["H6"] is None:
                    first["H6"] = (n, k, w)
        print(f"n={n} first fails so far: {first}", flush=True)
    print("per weight (n<=%d): blocks, SEP fails, DOM fails:" % nmax_all,
          dict(sorted(perw.items())))
    print("H4", "PASS" if first["H4"] is None else f"FAIL {first['H4']}")
    print("H5", "PASS" if first["H5"] is None else f"FAIL {first['H5']}")
    print("H6", "PASS" if first["H6"] is None else f"FAIL {first['H6']}")


if __name__ == "__main__":
    main()
