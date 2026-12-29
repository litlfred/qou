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
  RESULTS: H4 FAIL (n = 6, empty core); H5 FAIL (n = 16, core (5,3,1,1)); H6 FAIL
  (n = 10, core (1,), weight 3). DOM fails in 18 of 43 weight-2 blocks, n <= 40.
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


if __name__ == "__main__" and len(sys.argv) == 1:
    main()


# ---------------------------------------------------------------------------
# H7, registered after the H4-H6 results (all FAIL; first-order dominance fails in
# 18 of 43 weight-2 blocks to n = 40) and before any H7 run. ln is concave in f, so a
# second sufficient condition is concave order in f:
#   CONC: sum_lambda w_lambda min(f_lambda, t) <= 0 for every t > 0, and
#         sum_lambda w_lambda f_lambda <= 0 (the t -> infinity case).
#   CONC implies sum w phi(f) <= 0 for every increasing concave phi, ln included.
# H7a: CONC holds in every weight-2 block, n <= 60.  H7b: in every block, n <= 40.
# PASS / FAIL as above. No prior expectation.
# RESULTS: H7a PASS (all weight-2 blocks, n <= 60); H7b PASS (all 400 blocks of
# weight 1..13, n <= 40). Concave order holds in every block tested.
# Note sum w f = sum f^2 chi(3-cycle) per
# block, the block piece of the kernel quantity of route 4; its sign is not known here.

def conc(dims, ws, lams):
    if sum(ws[l] * dims[l] for l in lams) > 0:
        return False
    for t in sorted(set(dims[l] for l in lams)):
        if sum(ws[l] * min(dims[l], t) for l in lams) > 0:
            return False
    return True


def main7(nmax2=60, nmax_all=40):
    f7a = f7b = None
    perw = {}
    for n in range(6, nmax2 + 1):
        dims, chi, B = blocks(n)
        for k, lams in B.items():
            w = (n - sum(k)) // 3
            if w == 0 or (n > nmax_all and w != 2):
                continue
            ws = {l: dims[l] * chi[l] for l in lams}
            ok = conc(dims, ws, lams)
            if w == 2 and not ok and f7a is None:
                f7a = (n, k)
            if n <= nmax_all:
                t = perw.setdefault(w, [0, 0])
                t[0] += 1
                t[1] += (not ok)
                if not ok and f7b is None:
                    f7b = (n, k, w)
        print(f"n={n} H7a first fail {f7a} H7b first fail {f7b}", flush=True)
    print("per weight (n<=%d): blocks, CONC fails:" % nmax_all, dict(sorted(perw.items())))
    print("H7a", "PASS" if f7a is None else f"FAIL {f7a}")
    print("H7b", "PASS" if f7b is None else f"FAIL {f7b}")


if __name__ == "__main__" and len(sys.argv) > 1 and sys.argv[1] == "h7":
    main7()
