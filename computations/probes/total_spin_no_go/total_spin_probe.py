"""Exact feasibility of the magic ladder for energies w(N) + f(j) [+ a(l)]. See PREREGISTRATION.md.

Usage: python3 total_spin_probe.py [T1 T2 ...]   (default: all). Exact rationals (z3) only.
"""
import sys
from fractions import Fraction
from z3 import And, Bool, If, Implies, Not, Or, Real, RealVal, Solver, Sum, sat

MAGIC = [2, 8, 20, 28, 50, 82, 126]
MJ_INTRUDER = {4: (3, 7), 5: (4, 9), 6: (5, 11), 7: (6, 13), 8: (7, 15)}  # group -> (N, 2j)


def mj_groups():
    """Mayer-Jensen groups as lists of (N, 2j); group 8 is everything listed above 126."""
    shells = {n: [(n, d) for d in range(1, 2 * n + 2, 2)] for n in range(8)}
    tops = set(MJ_INTRUDER.values())
    low = lambda n: [x for x in shells[n] if x not in tops]
    return [shells[0], shells[1], shells[2], [(3, 7)], low(3) + [(4, 9)], low(4) + [(5, 11)],
            low(5) + [(6, 13)], low(6) + [(7, 15)]]


def constrain(s, groups, e, m):
    """Magic gaps >= m, all other gaps below 126 < m."""
    s.add(m > 0)
    for lo, hi in zip(groups, groups[1:]):
        s.add(*[e(v) - e(u) >= m for u in lo for v in hi])
    for g in groups[:7]:
        for u in g:
            s.add(Or(And(*[e(v) <= e(u) for v in g]),
                     Or(*[And(e(u) < e(v), e(v) < e(u) + m) for v in g if v != u])))


def with_l(groups):
    """Replace (N, 2j) by (N, 2j, l): l is the one of j -+ 1/2 with the parity of N."""
    def l_of(n, d):
        a = (d - 1) // 2
        return a if (a - n) % 2 == 0 else a + 1
    return [[(n, d, l_of(n, d)) for n, d in g] for g in groups]


def report(name, s, names):
    r = s.check()
    print(name, r)
    if r == sat:
        mod = s.model()
        print("   ", {str(v): str(mod.eval(v, model_completion=True)) for v in names})
    return r


def run(which):
    f = {d: Real(f"f{d}") for d in range(1, 24, 2)}
    m, t = Real("m"), Real("t")
    g = mj_groups()
    assert [sum(d + 1 for grp in g[:k] for _, d in grp) for k in range(1, 8)] == MAGIC
    base = [f[d] for d in range(1, 16, 2)] + [m]
    if "T1" in which:
        s = Solver(); constrain(s, g, lambda u: RealVal(u[0]) + f[u[1]], m); report("T1", s, base)
    if "T3" in which:
        w = [Real(f"w{n}") for n in range(8)]
        s = Solver(); s.add(w[0] == 0, *[w[n + 1] > w[n] for n in range(7)])
        constrain(s, g, lambda u: w[u[0]] + f[u[1]], m); report("T3", s, base + w)
    if "T4" in which:
        s = Solver(); s.add(t >= 0)
        constrain(s, g, lambda u: u[0] + t * RealVal(Fraction(u[0] * (u[0] + 3), 2)) + f[u[1]], m)
        report("T4", s, base + [t])
    if "T5" in which:
        a = {l: Real(f"a{l}") for l in range(8)}
        gl = with_l(g)
        e = lambda u: RealVal(u[0]) + f[u[1]] + a[u[2]]
        s = Solver(); constrain(s, gl, e, m); report("T5", s, base + list(a.values()))
        s = Solver(); constrain(s, gl, e, m); s.add(a[5] <= a[4]); report("T5 with a5 <= a4", s, base)
    if "T2" in which:
        top = 9
        lev = [(n, d) for n in range(top + 1) for d in range(1, 2 * n + 2, 2)]
        e = lambda u: RealVal(u[0]) + f[u[1]]
        s = Solver(); s.add(m > 0)
        occ = [{u: Bool(f"o{k}_{u[0]}_{u[1]}") for u in lev} for k in range(7)]
        for k, o in enumerate(occ):
            s.add(Sum([If(o[u], u[1] + 1, 0) for u in lev]) == MAGIC[k])
            for (n, d) in lev:                       # a filled level has the same j below it filled
                if (n + 1, d) in o:
                    s.add(Implies(o[(n + 1, d)], o[(n, d)]))
            if k:
                s.add(*[Implies(occ[k - 1][u], o[u]) for u in lev])
            s.add(*[Implies(And(o[u], Not(o[v])), e(v) - e(u) >= m) for u in lev for v in lev if u != v])
            in_g = lambda u: And(o[u], Not(occ[k - 1][u])) if k else o[u]
            for u in lev:
                s.add(Implies(in_g(u), Or(
                    And(*[Implies(in_g(v), e(v) <= e(u)) for v in lev if v != u]),
                    Or(*[And(in_g(v), e(u) < e(v), e(v) < e(u) + m) for v in lev if v != u]))))
        report("T2", s, list(f.values()) + [m])
    if "T8" in which:
        # e = w(N) - (2 l.s) - r l(l+1), strength of l.s set to 1; T8 is r = 0, T9 the range of r
        w, r, gl = [Real(f"w{n}") for n in range(8)], Real("r"), with_l(g)
        ls = lambda u: u[2] if u[1] == 2 * u[2] + 1 else -(u[2] + 1)
        e = lambda u: w[u[0]] - ls(u) - r * u[2] * (u[2] + 1)
        s = Solver(); constrain(s, gl, e, m); s.add(r == 0); report("T8 double braiding only", s, w)
        eps = Fraction(1, 10**6)
        for label, c in (("D/C <= 1/4", r <= RealVal(Fraction(1, 4))), ("D/C >= 4/5", r >= RealVal(Fraction(4, 5))),
                         ("D/C = 1/4 + 1e-6", r == RealVal(Fraction(1, 4) + eps)),
                         ("D/C = 4/5 - 1e-6", r == RealVal(Fraction(4, 5) - eps))):
            s = Solver(); constrain(s, gl, e, m); s.add(c); print("T9", label, s.check())
        # controls: a point of the proved chamber, with and without the shell average of l(l+1)
        for cent in (1, 0):
            e = lambda u: RealVal(Fraction(u[0]) - Fraction(7, 100) * ls(u) - Fraction(11, 500)
                                  * (u[2] * (u[2] + 1) - cent * Fraction(u[0] * (u[0] + 3), 2)))
            s = Solver(); constrain(s, gl, e, m)
            print("control C = 7/100, D = 11/500,", "centroid" if cent else "plain", s.check())
    if "T6" in which:
        # chamber facets at omega = 1 (prop:framing-spin-orbit-belt-scale, item 3): L < 1
        lt = [(12, 5), (8, 18), (-3, 47)]
        gt = [(14, 6), (8, 23), (5, 33)]
        hits = []
        for a in range(1, 9):
            for b in range(0, a + 1):
                lo, hi = Fraction(0), None
                ok = True
                for c, d in gt:
                    k = c * a + d * (a - b)
                    lo = max(lo, Fraction(1, k)) if k > 0 else lo
                    ok &= k > 0
                for c, d in lt:
                    k = c * a + d * (a - b)
                    if k > 0:
                        hi = Fraction(1, k) if hi is None else min(hi, Fraction(1, k))
                if ok and (hi is None or lo < hi):
                    hits.append((a, b, str(lo), str(hi)))
        print("T6 (a, b, unit interval):", hits)
        print("T7 unit > 43/39 log bound: ln(43/39) > 2(x) with x = (43-39)/(43+39):",
              Fraction(2 * 4, 82), "> 4/53:", Fraction(8, 82) > Fraction(4, 53))


if __name__ == "__main__":
    run(sys.argv[1:] or ["T1", "T3", "T4", "T5", "T6", "T8", "T2"])
