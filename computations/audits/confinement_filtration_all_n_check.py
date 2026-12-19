#!/usr/bin/env python3
"""qou-sw8n: the all-n separation check (preregistered in
docs/audits/2026-12-19-qou-sw8n-confinement-filtration-all-n.md, commit 5a1045350).

K1  d_q(λ) has non-negative integer coefficients summing to f^λ (SYM: palindromic).
K2  gbDepth (n) = gbDepth (n-1,1) = n and E((n-1,1)) > E((n)) = 0 at q0.
K3  d_q(λ) >= f^λ at q0 for every λ ⊢ n.
Exact sympy over Q(q); mpmath at 60 dps at the proton q0. No float.
"""
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / "computations" / "audits"))
sys.path.insert(0, str(REPO / "tools" / "qou-substrate" / "python"))
import sympy as sp                                           # noqa: E402
from mpmath import mp                                        # noqa: E402
import confinement_filtration_vs_gbdepth_probe as P          # noqa: E402
from qou_substrate.constants import Q_50_DIGIT_STR           # noqa: E402

mp.dps = 60
q = P.q
Q0 = mp.mpf(Q_50_DIGIT_STR)
NMAX = 12


def qint(m, conv):
    if conv == "sym":
        return sum(q**(m - 1 - 2 * i) for i in range(m))
    return sum(q**i for i in range(m))


def dq(lam, conv):
    n = sum(lam)
    num = sp.Integer(1)
    for m in range(1, n + 1):
        num *= qint(m, conv)
    den = sp.Integer(1)
    for h in P.hooks(lam):
        den *= qint(h, conv)
    out = sp.cancel(num / den)
    if conv == "fake":
        out = sp.expand(q**P.n_lambda(lam) * out)
    return sp.expand(out)


def coeffs(expr):
    """Laurent coefficients {exponent: coeff}."""
    d = {}
    for term in sp.Add.make_args(sp.expand(expr)):
        c, e = term.as_coeff_exponent(q)
        d[int(e)] = d.get(int(e), 0) + c
    return d


def main():
    fails, checks = [], 0
    for n in range(3, NMAX + 1):
        parts = list(P.partitions(n))
        for conv in ("sym", "fake"):
            E = {}
            for lam in parts:
                d = dq(lam, conv)
                cf = coeffs(d)
                f = P.f_lambda(lam)
                ok1 = all(c.is_integer and c >= 0 for c in cf.values()) and sum(cf.values()) == f
                if conv == "sym":
                    ok1 = ok1 and all(cf.get(a, 0) == cf.get(-a, 0) for a in cf)
                dv = sp.lambdify(q, d, "mpmath")(Q0)
                ok3 = dv >= f
                E[lam] = dv - 1          # positive multiple of E; [n]_q! > 0
                checks += 2
                if not ok1:
                    fails.append(f"K1 n={n} {conv} {lam}")
                if not ok3:
                    fails.append(f"K3 n={n} {conv} {lam}")
            top, hook = (n,), (n - 1, 1)
            ok2 = (P.gb_depth(top) == P.gb_depth(hook) == n and E[top] == 0 and E[hook] > 0)
            checks += 1
            if not ok2:
                fails.append(f"K2 n={n} {conv}")
            print(f"n={n:2d} {conv:4s}  p(n)={len(parts):3d}  E(n-1,1)/[n]!^-1 = {mp.nstr(E[hook], 8)}"
                  f"  gbDepth strata={len({P.gb_depth(l) for l in parts})}"
                  f"  E groups={len({mp.nstr(v, 40) for v in E.values()})}", flush=True)
    print(f"{checks} checks, {len(fails)} failures")
    for f in fails:
        print("  FAIL", f)
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
