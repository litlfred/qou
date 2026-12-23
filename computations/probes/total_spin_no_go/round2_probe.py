"""Second round (PREREGISTRATION.md, Addendum 3). Usage: python3 round2_probe.py U V1 V2 V3a V3b"""
import sys
from fractions import Fraction
from z3 import And, Bool, If, Implies, Not, Or, Real, RealVal, Solver, Sum, sat, set_param

from total_spin_probe import MAGIC, constrain, mj_groups, with_l


def ls(u):
    return u[2] if u[1] == 2 * u[2] + 1 else -(u[2] + 1)


def one_object(k):
    """Exact set of t > 0 for which the ladder holds. Levels are linear in t."""
    g = with_l(mj_groups())
    line = lambda u: (Fraction(u[0]), Fraction(u[0] * (u[0] + 1) - u[2] * (u[2] + 1) - k * ls(u)))

    def ok(t):
        v = [sorted(a + b * t for a, b in map(line, x)) for x in g]
        mag = min(q[0] - p[-1] for p, q in zip(v, v[1:]))
        mi = max([b - a for x in v[:7] for a, b in zip(x, x[1:])])
        return mag > mi
    lines = [line(u) for x in g for u in x]
    diffs = sorted({(a1 - a0, b1 - b0) for a0, b0 in lines for a1, b1 in lines})
    pts = {Fraction(0)}
    for i, (a, b) in enumerate(diffs):
        if b and -a / b > 0:
            pts.add(-a / b)
        for a1, b1 in diffs[:i]:
            if b != b1 and (a1 - a) / (b - b1) > 0:
                pts.add((a1 - a) / (b - b1))
    pts = sorted(p for p in pts if p <= 1)
    runs = []
    for p, q in zip(pts, pts[1:]):
        if ok((p + q) / 2):
            if runs and runs[-1][1] == p and ok(p):
                runs[-1][1] = q
            else:
                runs.append([p, q])
    return len(pts), runs


def any_filling(mode, top=8):
    lev = with_l([[(n, d) for n in range(top + 1) for d in range(1, 2 * n + 2, 2)]])[0]
    w = [Real(f"w{n}") for n in range(top + 1)]
    f = {d: Real(f"f{d}") for d in range(1, 2 * top + 2, 2)}
    m = Real("m")
    s = Solver(); s.add(m > 0, w[0] == 0, *[a < b for a, b in zip(w, w[1:])])
    ds = sorted(f)
    if mode in ("V1", "V2"):
        e = {u: w[u[0]] + f[u[1]] for u in lev}
        s.add(*[(f[b] <= f[a]) if mode == "V1" else (f[b] >= f[a]) for a, b in zip(ds, ds[1:])])
    else:
        r = {"V3a": 1, "V3b": 0}[mode]
        e = {u: w[u[0]] - ls(u) - r * u[2] * (u[2] + 1) for u in lev}
    occ = [{u: Bool(f"o{k}_{u}") for u in lev} for k in range(7)]
    for k, o in enumerate(occ):
        s.add(Sum([If(o[u], u[1] + 1, 0) for u in lev]) == MAGIC[k])
        if k:
            s.add(*[Implies(occ[k - 1][u], o[u]) for u in lev])
        s.add(*[Implies(And(o[u], Not(o[v])), e[v] - e[u] >= m) for u in lev for v in lev if u != v])
        ing = {u: And(o[u], Not(occ[k - 1][u])) if k else o[u] for u in lev}
        for u in lev:
            s.add(Implies(ing[u], Or(And(*[Implies(ing[v], e[v] <= e[u]) for v in lev if v != u]),
                                     Or(*[And(ing[v], e[u] < e[v], e[v] < e[u] + m)
                                          for v in lev if v != u]))))
    c = s.check(); print(mode, c, flush=True)
    if c == sat:
        mo = s.model()
        print("   w", [str(mo.eval(x)) for x in w], "m", mo[m])
        for k in range(7):
            print("   group", k + 1, [u for u in lev if mo.eval(occ[k][u]) and
                                      not (k and mo.eval(occ[k - 1][u]))])


for a in sys.argv[1:]:
    if a == "U":
        for k in range(1, 7):
            n, runs = one_object(k)
            print("U k =", k, "breakpoints", n, "t-intervals", [(str(x), str(y), float(x), float(y)) for x, y in runs], flush=True)
    else:
        any_filling(a)
